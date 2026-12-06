# Lean doğrulama kaydı

- `Lean (version 4.19.0, x86_64-unknown-linux-gnu, commit 6caaee842e94, Release)`
- `Lake version 5.0.0-6caaee8 (Lean version 4.19.0)`
- `pdfTeX 3.141592653-2.6-1.40.25 (TeX Live 2023/Debian)`
- `lake build` başarılı.
- Her modül `lake env lean -DwarningAsError=true` ile ayrıca doğrulandı.

## CryptoLean/Common/BitStrings.lean

- `xorBits_cancel_right` — `Quot.sound`
- `xorBits_solve` — `propext`, `Quot.sound`
- `xorBits_same_mask` — `Quot.sound`

## CryptoLean/Common/FiniteExperiment.lean

- `count_union_le` — `propext`, `Quot.sound`
- `countP_eq_of_point_counts` — `propext`, `Classical.choice`, `Quot.sound`
- `nodup_map_of_injective` — `propext`, `Quot.sound`
- `nodup_subset_length` — `propext`, `Classical.choice`, `Quot.sound`
- `count_eq_one_of_nodup` — `propext`, `Quot.sound`
- `complete_of_nodup_subset_same_length` — `propext`, `Classical.choice`, `Quot.sound`
- `count_map_eq_count_preimage` — `propext`

## CryptoLean/Common/Group.lean

- `power_add` — aksiyom yok
- `power_mul` — aksiyom yok

## CryptoLean/Lecture01/Kaydirma/Proof.lean

- `shift_correct` — `propext`
- `shift_correct_on_alphabet` — `propext`

## CryptoLean/Lecture01/YerineKoyma/Proof.lean

- `substitution_correct` — `propext`
- `substitution_preserves_equality` — aksiyom yok

## CryptoLean/Lecture01/Vigenere/Proof.lean

- `vigenere_correct` — `propext`, `Quot.sound`

## CryptoLean/Lecture01/Frekans/Proof.lean

- `substitution_frequency` — `propext`

## CryptoLean/Lecture01/BayesBirlesim/Proof.lean

- `bayes_cross_product` — `propext`, `Quot.sound`
- `union_bound` — `propext`, `Quot.sound`

## CryptoLean/Lecture01/DogumGunu/Proof.lean

- `all_draws_length` — `propext`
- `distinct_draws_length` — `propext`, `Classical.choice`, `Quot.sound`
- `distinct_draws_filter` — `propext`, `Classical.choice`, `Quot.sound`
- `birthday_exact_counts` — `propext`, `Classical.choice`, `Quot.sound`
- `flatMap_length_constant` — `propext`
- `flatMap_agrees_on_members` — `propext`
- `restrict_draws` — `propext`, `Classical.choice`, `Quot.sound`

## CryptoLean/Lecture02/GizlilikEsdegerlikleri/Proof.lean

- `equal_conditionals_iff_unchanged_posterior` — aksiyom yok
- `posterior_unchanged_iff_constant` — `propext`, `Quot.sound`

## CryptoLean/Lecture02/AyirtEdilemezlik/Proof.lean

- `challenge_half_iff_same_distribution` — `propext`, `Classical.choice`, `Quot.sound`

## CryptoLean/Lecture02/TekKullanimlikPed/Proof.lean

- `otp_correct` — `Quot.sound`
- `otp_unique_key` — `propext`, `Quot.sound`
- `otp_reindex_ciphertext` — `propext`, `Quot.sound`
- `otp_reindex_inverse` — `propext`, `Quot.sound`
- `otp_uniform_key_coupling` — `propext`, `Quot.sound`
- `otp_ciphertext_count` — `propext`, `Quot.sound`

## CryptoLean/Lecture02/AnahtarAltSiniri/Proof.lean

- `key_space_lower_bound` — `propext`, `Classical.choice`, `Quot.sound`
- `perfect_secrecy_key_space_lower_bound` — `propext`, `Classical.choice`, `Quot.sound`

## CryptoLean/Lecture02/Shannon/Proof.lean

- `shannon_equal_spaces` — `propext`, `Classical.choice`, `Quot.sound`

## CryptoLean/Lecture02/AnahtarTekrari/Proof.lean

- `otp_reuse_xor` — `Quot.sound`

## CryptoLean/Lecture03/IhmalEdilebilir/Proof.lean

- `negligible_add` — `propext`, `Quot.sound`
- `negligible_mul_poly_bounded` — `propext`, `Quot.sound`

## CryptoLean/Lecture03/PrgEav/Proof.lean

- `mask_distinguisher_count` — `propext`, `Quot.sound`
- `uniform_mask_success_half` — `propext`, `Classical.choice`, `Quot.sound`

## CryptoLean/Lecture03/DeterministikSifreleme/Proof.lean

- `enc_injective_of_correct` — aksiyom yok
- `deterministic_multiple_eav` — `propext`
- `deterministic_cpa_guess` — `propext`

## CryptoLean/Lecture04/KanonikMac/Proof.lean

- `canonical_mac_fresh_message` — `propext`, `Quot.sound`

## CryptoLean/Lecture04/MerkleDamgard/Proof.lean

- `compress_equal_length_collision` — `propext`, `Classical.choice`, `Quot.sound`
- `merkle_damgard_collision` — `propext`, `Classical.choice`, `Quot.sound`

## CryptoLean/Lecture06/Feistel/Proof.lean

- `feistel_left_inverse` — `propext`, `Quot.sound`
- `feistel_right_inverse` — `propext`, `Quot.sound`

## CryptoLean/Lecture06/HibritZincir/Proof.lean

- `hybrid_chain_bound` — `propext`, `Classical.choice`, `Quot.sound`

## CryptoLean/Lecture07/OklidBolmesi/Proof.lean

- `euclidean_division` — `propext`
- `bezout_nat` — `propext`, `Quot.sound`

## CryptoLean/Lecture07/GrupKurallari/Proof.lean

- `group_identity_unique` — aksiyom yok
- `group_inverse_unique` — aksiyom yok
- `group_cancel_right` — aksiyom yok

## CryptoLean/Lecture07/CinKalan/Proof.lean

- `crt_representative` — `propext`, `Quot.sound`

## CryptoLean/Lecture07/ModIndirgeme/Proof.lean

- `reduce_through_multiple` — `propext`
- `reduce_reverse_counterexample` — aksiyom yok

## CryptoLean/Lecture09/DiffieHellman/Proof.lean

- `diffie_hellman_agreement` — aksiyom yok

## CryptoLean/Lecture09/GrupCarpimi/Proof.lean

- `group_left_translation` — aksiyom yok
- `group_left_translation_count` — `propext`, `Quot.sound`

## CryptoLean/Lecture09/ElGamal/Proof.lean

- `elgamal_correct` — aksiyom yok

## CryptoLean/Lecture09/TuzakKapisi/Proof.lean

- `trapdoor_bit_correct` — aksiyom yok

## CryptoLean/Lecture09/HashVeImza/Proof.lean

- `hash_and_sign_cases` — `propext`, `Classical.choice`, `Quot.sound`

## CryptoLean/Lecture13/OracleOnbellek/Proof.lean

- `memo_query_correct` — `propext`
- `memo_oracle_transcript` — `propext`
