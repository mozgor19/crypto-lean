import Lean

open Lean Elab

private partial def collect (tree : InfoTree) (ctx? : Option ContextInfo := none)
    (steps : Array Json := #[]) : IO (Array Json) := do
  match tree with
  | .hole _ => return steps
  | .context ctx child => collect child (ctx.mergeIntoOuter? ctx?) steps
  | .node info children =>
    let mut result := steps
    if let some ctx := ctx? then
      if let .ofCommandInfo command := info then
        if let (some start, some stop) := (command.stx.getPos? true, command.stx.getTailPos? true) then
          result := result.push <| Json.mkObj [
            ("command", toJson true), ("line", toJson (ctx.fileMap.toPosition start).line),
            ("endLine", toJson (ctx.fileMap.toPosition stop).line)]
      if let .ofTacticInfo tactic := info then
        if let (some start, some stop) := (tactic.stx.getPos? true, tactic.stx.getTailPos? true) then
          let pos := ctx.fileMap.toPosition start
          let finish := ctx.fileMap.toPosition stop
          let before ← { ctx with mctx := tactic.mctxBefore }.ppGoals tactic.goalsBefore
          let after ← { ctx with mctx := tactic.mctxAfter }.ppGoals tactic.goalsAfter
          result := result.push <| Json.mkObj [
            ("line", toJson pos.line), ("column", toJson pos.column),
            ("endLine", toJson finish.line), ("endColumn", toJson finish.column),
            ("kind", toJson tactic.stx.getKind.toString),
            ("before", toJson before.pretty), ("after", toJson after.pretty)]
    for child in children do
      result ← collect child (info.updateContext? ctx?) result
    return result

private unsafe def traceFile (path : String) : IO Json := do
  let input := Parser.mkInputContext (← IO.FS.readFile path) path
  let (header, parserState, messages) ← Parser.parseHeader input
  let opts := Elab.async.set {} false
  let (env, messages) ← processHeader header opts messages input
  let state ← IO.processCommands input parserState (Command.mkState env messages opts)
  if state.commandState.messages.hasErrors then
    for message in state.commandState.messages.toList do
      IO.eprintln (← message.toString)
    throw <| IO.userError s!"Lean elaboration failed for {path}"
  let trees := state.commandState.infoState.substituteLazy.get.trees
  let mut result := #[]
  for tree in trees do
    result ← collect tree none result
  return Json.arr result

unsafe def main (paths : List String) : IO Unit := do
  initSearchPath (← findSysroot)
  enableInitializersExecution
  let traces ← paths.mapM fun path => do return (path, ← traceFile path)
  IO.println (Json.mkObj traces).compress
