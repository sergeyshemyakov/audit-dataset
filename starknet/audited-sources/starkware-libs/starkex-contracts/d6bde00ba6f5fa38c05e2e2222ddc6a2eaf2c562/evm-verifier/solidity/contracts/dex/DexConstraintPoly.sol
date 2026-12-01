// ---------- The following code was auto-generated. PLEASE DO NOT EDIT. ----------
pragma solidity ^0.5.2;

contract DexConstraintPoly {
    // The Memory map during the execution of this contract is as follows:
    // [0x0, 0x20) - periodic_column/hash_pool_points/x.
    // [0x20, 0x40) - periodic_column/hash_pool_points/y.
    // [0x40, 0x60) - periodic_column/vaults_merkle_hash_points/x.
    // [0x60, 0x80) - periodic_column/vaults_merkle_hash_points/y.
    // [0x80, 0xa0) - periodic_column/boundary_base.
    // [0xa0, 0xc0) - periodic_column/is_modification.
    // [0xc0, 0xe0) - periodic_column/is_settlement.
    // [0xe0, 0x100) - periodic_column/boundary_key.
    // [0x100, 0x120) - periodic_column/boundary_token.
    // [0x120, 0x140) - periodic_column/boundary_amount0.
    // [0x140, 0x160) - periodic_column/boundary_amount1.
    // [0x160, 0x180) - periodic_column/boundary_vault_id.
    // [0x180, 0x1a0) - periodic_column/settlement_merkle_hash_points/x.
    // [0x1a0, 0x1c0) - periodic_column/settlement_merkle_hash_points/y.
    // [0x1c0, 0x1e0) - periodic_column/ecdsa_points/x.
    // [0x1e0, 0x200) - periodic_column/ecdsa_points/y.
    // [0x200, 0x220) - trace_length.
    // [0x220, 0x240) - shift_point.x.
    // [0x240, 0x260) - shift_point.y.
    // [0x260, 0x280) - vaults_path_length.
    // [0x280, 0x2a0) - n_modifications.
    // [0x2a0, 0x2c0) - n_settlements.
    // [0x2c0, 0x2e0) - amount_shift.
    // [0x2e0, 0x300) - global_expiration_timestamp_elm.
    // [0x300, 0x320) - sig_config.alpha.
    // [0x320, 0x340) - sig_config.beta.
    // [0x340, 0x360) - vault_shift.
    // [0x360, 0x380) - nonce_shift.
    // [0x380, 0x3a0) - expiration_timestamp_shift.
    // [0x3a0, 0x3c0) - initial_vaults_root.
    // [0x3c0, 0x3e0) - initial_settlement_root.
    // [0x3e0, 0x400) - final_vaults_root.
    // [0x400, 0x420) - n_transactions.
    // [0x420, 0x440) - final_settlement_root.
    // [0x440, 0x460) - trace_generator.
    // [0x460, 0x480) - oods_point.
    // [0x480, 0x3180) - coefficients.
    // [0x3180, 0x49a0) - oods_values.
    // ----------------------- end of input data - -------------------------
    // [0x49a0, 0x49c0) - composition_degree_bound.
    // [0x49c0, 0x49e0) - intermediate_value/hash_pool/hash/ec_subset_sum/bit.
    // [0x49e0, 0x4a00) - intermediate_value/hash_pool/hash/ec_subset_sum/bit_neg.
    // [0x4a00, 0x4a20) - intermediate_value/vaults_state_transition/merkle_update/side_bit_extraction/bit_0.
    // [0x4a20, 0x4a40) - intermediate_value/vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/bit.
    // [0x4a40, 0x4a60) - intermediate_value/vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/bit_neg.
    // [0x4a60, 0x4a80) - intermediate_value/vaults_state_transition/merkle_update/side_bit_extraction/bit_1.
    // [0x4a80, 0x4aa0) - intermediate_value/vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/bit.
    // [0x4aa0, 0x4ac0) - intermediate_value/vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/bit_neg.
    // [0x4ac0, 0x4ae0) - intermediate_value/vaults_state_transition/merkle_update/prev_authentication/sibling_0.
    // [0x4ae0, 0x4b00) - intermediate_value/vaults_state_transition/merkle_update/new_authentication/sibling_0.
    // [0x4b00, 0x4b20) - intermediate_value/vaults_state_transition/merkle_update/prev_authentication/leaf_0.
    // [0x4b20, 0x4b40) - intermediate_value/vaults_state_transition/merkle_update/new_authentication/leaf_0.
    // [0x4b40, 0x4b60) - intermediate_value/settlement_state_transition/merkle_update/side_bit_extraction/bit_0.
    // [0x4b60, 0x4b80) - intermediate_value/settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/bit.
    // [0x4b80, 0x4ba0) - intermediate_value/settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/bit_neg.
    // [0x4ba0, 0x4bc0) - intermediate_value/settlement_state_transition/merkle_update/side_bit_extraction/bit_1.
    // [0x4bc0, 0x4be0) - intermediate_value/settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/bit.
    // [0x4be0, 0x4c00) - intermediate_value/settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/bit_neg.
    // [0x4c00, 0x4c20) - intermediate_value/settlement_state_transition/merkle_update/prev_authentication/sibling_0.
    // [0x4c20, 0x4c40) - intermediate_value/settlement_state_transition/merkle_update/new_authentication/sibling_0.
    // [0x4c40, 0x4c60) - intermediate_value/settlement_state_transition/merkle_update/prev_authentication/leaf_0.
    // [0x4c60, 0x4c80) - intermediate_value/settlement_state_transition/merkle_update/new_authentication/leaf_0.
    // [0x4c80, 0x4ca0) - intermediate_value/amounts_range_check/bit_0.
    // [0x4ca0, 0x4cc0) - intermediate_value/expiration_timestamp_range_check/bit_0.
    // [0x4cc0, 0x4ce0) - intermediate_value/nonce_range_check/bit_0.
    // [0x4ce0, 0x4d00) - intermediate_value/sig_verify/doubling_key/x_squared.
    // [0x4d00, 0x4d20) - intermediate_value/sig_verify/exponentiate_generator/bit.
    // [0x4d20, 0x4d40) - intermediate_value/sig_verify/exponentiate_generator/bit_neg.
    // [0x4d40, 0x4d60) - intermediate_value/sig_verify/exponentiate_key/bit.
    // [0x4d60, 0x4d80) - intermediate_value/sig_verify/exponentiate_key/bit_neg.
    // [0x4d80, 0x4da0) - intermediate_value/party_a_packed_msg/partial.
    // [0x4da0, 0x4dc0) - intermediate_value/party_b_packed_msg/partial.
    // [0x4dc0, 0x4de0) - intermediate_value/party_b_packed_msg_transfer/partial.
    // [0x4de0, 0x50e0) - expmods.
    // [0x50e0, 0x5460) - denominator_invs.
    // [0x5460, 0x57e0) - denominators.
    // [0x57e0, 0x59a0) - numerators.
    // [0x59a0, 0x5d60) - adjustments.
    // [0x5d60, 0x5e20) - expmod_context.

    function() external;
    // Copy input from calldata to memory.
    /*Input data size*/ /*oods_point*/
    // Initialize composition_degree_bound to 2 * trace_length.
    /*trace_length*/ /*expmod_context*/ // Length of Base.
    // Length of Exponent.
    // Length of Modulus.
    // Base.
    // Exponent.
    // Modulus.
    // Call modexp precompile.


    // Prepare expmods for denominators and numerators.

    // expmods[0] = point^(trace_length / 4).
    /*trace_length*/

    // expmods[1] = point^(trace_length / 1024).
    /*trace_length*/

    // expmods[2] = point^(trace_length / 2048).
    /*trace_length*/

    // expmods[3] = point^(trace_length / 4096).
    /*trace_length*/

    // expmods[4] = point^(trace_length / 512).
    /*trace_length*/

    // expmods[5] = point^(trace_length / 16384).
    /*trace_length*/

    // expmods[6] = point^trace_length.
    /*trace_length*/

    // expmods[7] = point^(trace_length / 256).
    /*trace_length*/

    // expmods[8] = point^(trace_length / 65536).
    /*trace_length*/

    // expmods[9] = point^(trace_length / 32768).
    /*trace_length*/

    // expmods[10] = point^(trace_length / 64).
    /*trace_length*/

    // expmods[11] = point^(trace_length / 128).
    /*trace_length*/

    // expmods[12] = point^(trace_length / 8192).
    /*trace_length*/

    // expmods[13] = trace_generator^(255 * trace_length / 256).
    /*trace_generator*/ /*trace_length*/

    // expmods[14] = trace_generator^(63 * trace_length / 64).
    /*trace_generator*/ /*trace_length*/

    // expmods[15] = trace_generator^(trace_length / 2).
    /*trace_generator*/ /*trace_length*/

    // expmods[16] = trace_generator^(31 * trace_length / 32).
    /*trace_generator*/ /*trace_length*/

    // expmods[17] = trace_generator^(vaults_path_length * trace_length / 32).
    /*trace_generator*/ /*vaults_path_length*/ /*trace_length*/

    // expmods[18] = trace_generator^(15 * trace_length / 16).
    /*trace_generator*/ /*trace_length*/

    // expmods[19] = trace_generator^(11 * trace_length / 16).
    /*trace_generator*/ /*trace_length*/

    // expmods[20] = trace_generator^(251 * trace_length / 256).
    /*trace_generator*/ /*trace_length*/

    // expmods[21] = trace_generator^(65536 * (n_transactions - 1)).
    /*trace_generator*/ /*n_transactions*/

    // expmods[22] = trace_generator^(65536 * (trace_length / 65536 - 1) + 49152).
    /*trace_generator*/ /*trace_length*/

    // expmods[23] = trace_generator^(65536 * (trace_length / 65536 - 1)).
    /*trace_generator*/ /*trace_length*/


    // Prepare denominators for batch inverse.

    // Denominator for constraints: 'hash_pool/hash/ec_subset_sum/booleanity_test', 'hash_pool/hash/ec_subset_sum/add_points/slope', 'hash_pool/hash/ec_subset_sum/add_points/x', 'hash_pool/hash/ec_subset_sum/add_points/y', 'hash_pool/hash/ec_subset_sum/copy_point/x', 'hash_pool/hash/ec_subset_sum/copy_point/y'.
    // denominators[0] = point^(trace_length / 4) - 1.
    /*point^(trace_length / 4)*/

    // Denominator for constraints: 'hash_pool/hash/ec_subset_sum/bit_extraction_end'.
    // denominators[1] = point^(trace_length / 1024) - trace_generator^(63 * trace_length / 64).
    /*point^(trace_length / 1024)*/ /*trace_generator^(63 * trace_length / 64)*/

    // Denominator for constraints: 'hash_pool/hash/ec_subset_sum/zeros_tail'.
    // denominators[2] = point^(trace_length / 1024) - trace_generator^(255 * trace_length / 256).
    /*point^(trace_length / 1024)*/ /*trace_generator^(255 * trace_length / 256)*/

    // Denominator for constraints: 'hash_pool/hash/copy_point/x', 'hash_pool/hash/copy_point/y', 'nonce_range_check/bit'.
    // denominators[3] = point^(trace_length / 1024) - 1.
    /*point^(trace_length / 1024)*/

    // Denominator for constraints: 'hash_pool/hash/init/x', 'hash_pool/hash/init/y'.
    // denominators[4] = point^(trace_length / 2048) - 1.
    /*point^(trace_length / 2048)*/

    // Denominator for constraints: 'hash_pool/output_to_input'.
    // denominators[5] = point^(trace_length / 4096) - 1.
    /*point^(trace_length / 4096)*/

    // Denominator for constraints: 'vaults_state_transition/merkle_update/side_bit_extraction/bit', 'vaults_state_transition/merkle_update/prev_authentication/hashes/init/x', 'vaults_state_transition/merkle_update/prev_authentication/hashes/init/y', 'vaults_state_transition/merkle_update/prev_authentication/copy_prev_to_left', 'vaults_state_transition/merkle_update/prev_authentication/copy_prev_to_right', 'vaults_state_transition/merkle_update/new_authentication/hashes/init/x', 'vaults_state_transition/merkle_update/new_authentication/hashes/init/y', 'vaults_state_transition/merkle_update/new_authentication/copy_prev_to_left', 'vaults_state_transition/merkle_update/new_authentication/copy_prev_to_right', 'vaults_state_transition/merkle_update/same_siblings', 'settlement_state_transition/merkle_update/side_bit_extraction/bit', 'settlement_state_transition/merkle_update/prev_authentication/hashes/init/x', 'settlement_state_transition/merkle_update/prev_authentication/hashes/init/y', 'settlement_state_transition/merkle_update/prev_authentication/copy_prev_to_left', 'settlement_state_transition/merkle_update/prev_authentication/copy_prev_to_right', 'settlement_state_transition/merkle_update/new_authentication/hashes/init/x', 'settlement_state_transition/merkle_update/new_authentication/hashes/init/y', 'settlement_state_transition/merkle_update/new_authentication/copy_prev_to_left', 'settlement_state_transition/merkle_update/new_authentication/copy_prev_to_right', 'settlement_state_transition/merkle_update/same_siblings', 'expiration_timestamp_range_check/bit'.
    // denominators[6] = point^(trace_length / 512) - 1.
    /*point^(trace_length / 512)*/

    // Denominator for constraints: 'vaults_state_transition/merkle_update/side_bit_extraction/zero'.
    // denominators[7] = point^(trace_length / 16384) - trace_generator^(vaults_path_length * trace_length / 32).
    /*point^(trace_length / 16384)*/ /*trace_generator^(vaults_path_length * trace_length / 32)*/

    // Denominator for constraints: 'vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/booleanity_test', 'vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/add_points/slope', 'vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/add_points/x', 'vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/add_points/y', 'vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/copy_point/x', 'vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/copy_point/y', 'vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/booleanity_test', 'vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/add_points/slope', 'vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/add_points/x', 'vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/add_points/y', 'vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/copy_point/x', 'vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/copy_point/y', 'settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/booleanity_test', 'settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/add_points/slope', 'settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/add_points/x', 'settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/add_points/y', 'settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/copy_point/x', 'settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/copy_point/y', 'settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/booleanity_test', 'settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/add_points/slope', 'settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/add_points/x', 'settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/add_points/y', 'settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/copy_point/x', 'settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/copy_point/y'.
    // denominators[8] = point^trace_length - 1.
    /*point^trace_length*/

    // Denominator for constraints: 'vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/bit_extraction_end', 'vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/bit_extraction_end', 'settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/bit_extraction_end', 'settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/bit_extraction_end'.
    // denominators[9] = point^(trace_length / 256) - trace_generator^(63 * trace_length / 64).
    /*point^(trace_length / 256)*/ /*trace_generator^(63 * trace_length / 64)*/

    // Denominator for constraints: 'vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/zeros_tail', 'vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/zeros_tail', 'settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/zeros_tail', 'settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/zeros_tail'.
    // denominators[10] = point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    /*point^(trace_length / 256)*/ /*trace_generator^(255 * trace_length / 256)*/

    // Denominator for constraints: 'vaults_state_transition/merkle_update/prev_authentication/hashes/copy_point/x', 'vaults_state_transition/merkle_update/prev_authentication/hashes/copy_point/y', 'vaults_state_transition/merkle_update/new_authentication/hashes/copy_point/x', 'vaults_state_transition/merkle_update/new_authentication/hashes/copy_point/y', 'settlement_state_transition/merkle_update/prev_authentication/hashes/copy_point/x', 'settlement_state_transition/merkle_update/prev_authentication/hashes/copy_point/y', 'settlement_state_transition/merkle_update/new_authentication/hashes/copy_point/x', 'settlement_state_transition/merkle_update/new_authentication/hashes/copy_point/y'.
    // denominators[11] = point^(trace_length / 256) - 1.
    /*point^(trace_length / 256)*/

    // Denominator for constraints: 'vaults_state_transition/merkle_set_prev_leaf', 'vaults_state_transition/merkle_set_new_leaf', 'amounts_range_check_inputs', 'sig_verify/init_key/x', 'sig_verify/init_key/y', 'sig_verify/r_and_w_nonzero', 'handle_empty_vault/consistency_key_stage0', 'handle_empty_vault/consistency_token_stage0', 'handle_empty_vault/consistency_key_stage1', 'handle_empty_vault/consistency_token_stage1', 'copy_merkle_roots'.
    // denominators[12] = point^(trace_length / 16384) - 1.
    /*point^(trace_length / 16384)*/

    // Denominator for constraints: 'modification_boundary_key', 'modification_boundary_token', 'modification_boundary_amount0', 'modification_boundary_amount1', 'modification_boundary_vault_id', 'settlement_state_transition/set_prev_root', 'settlement_state_transition/root_consistency', 'settlement_state_transition/set_new_root', 'settlement_state_transition/dont_change_if_modification', 'total_token_a_not_changed', 'total_token_b_not_changed', 'party_a_fulfilled_amount', 'party_b_fulfilled_amount', 'amount_a_range_check_input', 'amount_b_range_check_input', 'ratio_party_a', 'ratio_party_b', 'capacity_party_a', 'capacity_party_b', 'is_transfer/bit', 'is_transfer/modification', 'transfer/party_a_sold', 'transfer/party_b_buy', 'transfer/party_a_sell', 'transfer/party_b_exact_transferred', 'party_a_sig_input_packed', 'party_b_sig_input_packed', 'signatures/party_b_hash_sec_msg', 'signatures/copy_token_b', 'copy_signature_input_party_a', 'copy_signature_input_party_b', 'message_hash_determines_order_id_party_a', 'message_hash_determines_order_id_party_b', 'party_a_public_key_copy', 'handle_empty_vault/consistency_key_change0', 'handle_empty_vault/consistency_token_change0', 'handle_empty_vault/consistency_key_change3', 'handle_empty_vault/consistency_token_change3', 'handle_empty_vault/consistency_key_change1', 'handle_empty_vault/consistency_token_change1', 'handle_empty_vault/consistency_key_change2', 'handle_empty_vault/consistency_token_change2', 'copy_settlement_merkle_roots', 'copy_merkle_roots_modification'.
    // denominators[13] = point^(trace_length / 65536) - 1.
    /*point^(trace_length / 65536)*/

    // Denominator for constraints: 'settlement_state_transition/merkle_update/side_bit_extraction/zero'.
    // denominators[14] = point^(trace_length / 32768) - trace_generator^(63 * trace_length / 64).
    /*point^(trace_length / 32768)*/ /*trace_generator^(63 * trace_length / 64)*/

    // Denominator for constraints: 'settlement_state_transition/merkle_set_prev_leaf', 'settlement_state_transition/merkle_set_new_leaf', 'expiration_timestamp_range_check_input', 'sig_verify/init_gen/x', 'sig_verify/init_gen/y', 'sig_verify/add_results/slope', 'sig_verify/add_results/x', 'sig_verify/add_results/y', 'sig_verify/add_results/x_diff_inv', 'sig_verify/extract_r/slope', 'sig_verify/extract_r/x', 'sig_verify/extract_r/x_diff_inv', 'sig_verify/z_nonzero', 'sig_verify/q_on_curve/x_squared', 'sig_verify/q_on_curve/on_curve'.
    // denominators[15] = point^(trace_length / 32768) - 1.
    /*point^(trace_length / 32768)*/

    // Denominator for constraints: 'amounts_range_check/bit', 'sig_verify/doubling_key/slope', 'sig_verify/doubling_key/x', 'sig_verify/doubling_key/y', 'sig_verify/exponentiate_key/booleanity_test', 'sig_verify/exponentiate_key/add_points/slope', 'sig_verify/exponentiate_key/add_points/x', 'sig_verify/exponentiate_key/add_points/y', 'sig_verify/exponentiate_key/add_points/x_diff_inv', 'sig_verify/exponentiate_key/copy_point/x', 'sig_verify/exponentiate_key/copy_point/y'.
    // denominators[16] = point^(trace_length / 64) - 1.
    /*point^(trace_length / 64)*/

    // Denominator for constraints: 'amounts_range_check/zero'.
    // denominators[17] = point^(trace_length / 4096) - trace_generator^(63 * trace_length / 64).
    /*point^(trace_length / 4096)*/ /*trace_generator^(63 * trace_length / 64)*/

    // Denominator for constraints: 'expiration_timestamp_range_check/zero'.
    // denominators[18] = point^(trace_length / 16384) - trace_generator^(11 * trace_length / 16).
    /*point^(trace_length / 16384)*/ /*trace_generator^(11 * trace_length / 16)*/

    // Denominator for constraints: 'nonce_range_check/zero'.
    // denominators[19] = point^(trace_length / 32768) - trace_generator^(31 * trace_length / 32).
    /*point^(trace_length / 32768)*/ /*trace_generator^(31 * trace_length / 32)*/

    // Denominator for constraints: 'sig_verify/exponentiate_generator/booleanity_test', 'sig_verify/exponentiate_generator/add_points/slope', 'sig_verify/exponentiate_generator/add_points/x', 'sig_verify/exponentiate_generator/add_points/y', 'sig_verify/exponentiate_generator/add_points/x_diff_inv', 'sig_verify/exponentiate_generator/copy_point/x', 'sig_verify/exponentiate_generator/copy_point/y'.
    // denominators[20] = point^(trace_length / 128) - 1.
    /*point^(trace_length / 128)*/

    // Denominator for constraints: 'sig_verify/exponentiate_generator/bit_extraction_end'.
    // denominators[21] = point^(trace_length / 32768) - trace_generator^(251 * trace_length / 256).
    /*point^(trace_length / 32768)*/ /*trace_generator^(251 * trace_length / 256)*/

    // Denominator for constraints: 'sig_verify/exponentiate_generator/zeros_tail'.
    // denominators[22] = point^(trace_length / 32768) - trace_generator^(255 * trace_length / 256).
    /*point^(trace_length / 32768)*/ /*trace_generator^(255 * trace_length / 256)*/

    // Denominator for constraints: 'sig_verify/exponentiate_key/bit_extraction_end'.
    // denominators[23] = point^(trace_length / 16384) - trace_generator^(251 * trace_length / 256).
    /*point^(trace_length / 16384)*/ /*trace_generator^(251 * trace_length / 256)*/

    // Denominator for constraints: 'sig_verify/exponentiate_key/zeros_tail'.
    // denominators[24] = point^(trace_length / 16384) - trace_generator^(255 * trace_length / 256).
    /*point^(trace_length / 16384)*/ /*trace_generator^(255 * trace_length / 256)*/

    // Denominator for constraints: 'handle_empty_vault/vault_empty/empty_vault_booleanity', 'handle_empty_vault/vault_empty/amount_zero_when_empty', 'handle_empty_vault/vault_empty/amount_inv_zero_when_empty', 'handle_empty_vault/vault_empty/empty_when_amount_zero'.
    // denominators[25] = point^(trace_length / 8192) - 1.
    /*point^(trace_length / 8192)*/

    // Denominator for constraints: 'initial_vaults_root', 'initial_settlement_root'.
    // denominators[26] = point - 1.

    // Denominator for constraints: 'final_vaults_root', 'final_settlement_root'.
    // denominators[27] = point - trace_generator^(65536 * (n_transactions - 1)).
    /*trace_generator^(65536 * (n_transactions - 1))*/


    // Compute the inverses of the denominators into denominatorInvs using batch inverse.

    // Start by computing the cumulative product.
    // Let (d_0, d_1, d_2, ..., d_{n-1}) be the values in denominators. After this loop
    // denominatorInvs will be (1, d_0, d_0 * d_1, ...) and prod will contain the value of
    // d_0 * ... * d_{n-1}.
    // Compute the offset between the partialProducts array and the input values array.
    // prod *= d_{i}.

    // Compute the inverse of the product.

    // Solidity generates reverts with reason that look as follows:
    // 1. 4 bytes with the constant 0x08c379a0 (== Keccak256(b'Error(string)')[:4]).
    // 2. 32 bytes offset bytes (always 0x20 as far as i can tell).
    // 3. 32 bytes with the length of the revert reason.
    // 4. Revert reason string.


    // Compute the inverses.
    // Loop over denominator_invs in reverse order.
    // currentPartialProductPtr is initialized to one past the end.
    // Store 1/d_{i} = (d_0 * ... * d_{i-1}) * 1/(d_0 * ... * d_{i}).
    // Update prodInv to be 1/(d_0 * ... * d_{i-1}) by multiplying by d_i.

    // Compute numerators and adjustment polynomials.

    // Numerator for constraints 'hash_pool/hash/ec_subset_sum/booleanity_test', 'hash_pool/hash/ec_subset_sum/add_points/slope', 'hash_pool/hash/ec_subset_sum/add_points/x', 'hash_pool/hash/ec_subset_sum/add_points/y', 'hash_pool/hash/ec_subset_sum/copy_point/x', 'hash_pool/hash/ec_subset_sum/copy_point/y'.
    // numerators[0] = point^(trace_length / 1024) - trace_generator^(255 * trace_length / 256).
    /*point^(trace_length / 1024)*/ /*trace_generator^(255 * trace_length / 256)*/

    // Numerator for constraints 'hash_pool/hash/copy_point/x', 'hash_pool/hash/copy_point/y'.
    // numerators[1] = point^(trace_length / 2048) - trace_generator^(trace_length / 2).
    /*point^(trace_length / 2048)*/ /*trace_generator^(trace_length / 2)*/

    // Numerator for constraints 'vaults_state_transition/merkle_update/side_bit_extraction/bit', 'vaults_state_transition/merkle_update/same_siblings', 'expiration_timestamp_range_check/bit'.
    // numerators[2] = point^(trace_length / 16384) - trace_generator^(31 * trace_length / 32).
    /*point^(trace_length / 16384)*/ /*trace_generator^(31 * trace_length / 32)*/

    // Numerator for constraints 'vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/booleanity_test', 'vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/add_points/slope', 'vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/add_points/x', 'vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/add_points/y', 'vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/copy_point/x', 'vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/copy_point/y', 'vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/booleanity_test', 'vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/add_points/slope', 'vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/add_points/x', 'vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/add_points/y', 'vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/copy_point/x', 'vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/copy_point/y', 'settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/booleanity_test', 'settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/add_points/slope', 'settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/add_points/x', 'settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/add_points/y', 'settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/copy_point/x', 'settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/copy_point/y', 'settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/booleanity_test', 'settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/add_points/slope', 'settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/add_points/x', 'settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/add_points/y', 'settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/copy_point/x', 'settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/copy_point/y'.
    // numerators[3] = point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    /*point^(trace_length / 256)*/ /*trace_generator^(255 * trace_length / 256)*/

    // Numerator for constraints 'vaults_state_transition/merkle_update/prev_authentication/hashes/copy_point/x', 'vaults_state_transition/merkle_update/prev_authentication/hashes/copy_point/y', 'vaults_state_transition/merkle_update/new_authentication/hashes/copy_point/x', 'vaults_state_transition/merkle_update/new_authentication/hashes/copy_point/y', 'settlement_state_transition/merkle_update/prev_authentication/hashes/copy_point/x', 'settlement_state_transition/merkle_update/prev_authentication/hashes/copy_point/y', 'settlement_state_transition/merkle_update/new_authentication/hashes/copy_point/x', 'settlement_state_transition/merkle_update/new_authentication/hashes/copy_point/y'.
    // numerators[4] = point^(trace_length / 512) - trace_generator^(trace_length / 2).
    /*point^(trace_length / 512)*/ /*trace_generator^(trace_length / 2)*/

    // Numerator for constraints 'vaults_state_transition/merkle_update/prev_authentication/copy_prev_to_left', 'vaults_state_transition/merkle_update/prev_authentication/copy_prev_to_right', 'vaults_state_transition/merkle_update/new_authentication/copy_prev_to_left', 'vaults_state_transition/merkle_update/new_authentication/copy_prev_to_right'.
    // numerators[5] = (point^(trace_length / 16384) - trace_generator^(31 * trace_length / 32)) * (point^(trace_length / 16384) - trace_generator^(15 * trace_length / 16)).
    /*point^(trace_length / 16384)*/ /*trace_generator^(31 * trace_length / 32)*/ /*point^(trace_length / 16384)*/ /*trace_generator^(15 * trace_length / 16)*/

    // Numerator for constraints 'settlement_state_transition/merkle_update/side_bit_extraction/bit', 'settlement_state_transition/merkle_update/same_siblings'.
    // numerators[6] = point^(trace_length / 32768) - trace_generator^(63 * trace_length / 64).
    /*point^(trace_length / 32768)*/ /*trace_generator^(63 * trace_length / 64)*/

    // Numerator for constraints 'settlement_state_transition/merkle_update/prev_authentication/copy_prev_to_left', 'settlement_state_transition/merkle_update/prev_authentication/copy_prev_to_right', 'settlement_state_transition/merkle_update/new_authentication/copy_prev_to_left', 'settlement_state_transition/merkle_update/new_authentication/copy_prev_to_right'.
    // numerators[7] = (point^(trace_length / 32768) - trace_generator^(63 * trace_length / 64)) * (point^(trace_length / 32768) - trace_generator^(31 * trace_length / 32)).
    /*point^(trace_length / 32768)*/ /*trace_generator^(63 * trace_length / 64)*/ /*point^(trace_length / 32768)*/ /*trace_generator^(31 * trace_length / 32)*/

    // Numerator for constraints 'amounts_range_check/bit'.
    // numerators[8] = point^(trace_length / 4096) - trace_generator^(63 * trace_length / 64).
    /*point^(trace_length / 4096)*/ /*trace_generator^(63 * trace_length / 64)*/

    // Numerator for constraints 'nonce_range_check/bit'.
    // numerators[9] = point^(trace_length / 32768) - trace_generator^(31 * trace_length / 32).
    /*point^(trace_length / 32768)*/ /*trace_generator^(31 * trace_length / 32)*/

    // Numerator for constraints 'sig_verify/doubling_key/slope', 'sig_verify/doubling_key/x', 'sig_verify/doubling_key/y', 'sig_verify/exponentiate_key/booleanity_test', 'sig_verify/exponentiate_key/add_points/slope', 'sig_verify/exponentiate_key/add_points/x', 'sig_verify/exponentiate_key/add_points/y', 'sig_verify/exponentiate_key/add_points/x_diff_inv', 'sig_verify/exponentiate_key/copy_point/x', 'sig_verify/exponentiate_key/copy_point/y'.
    // numerators[10] = point^(trace_length / 16384) - trace_generator^(255 * trace_length / 256).
    /*point^(trace_length / 16384)*/ /*trace_generator^(255 * trace_length / 256)*/

    // Numerator for constraints 'sig_verify/exponentiate_generator/booleanity_test', 'sig_verify/exponentiate_generator/add_points/slope', 'sig_verify/exponentiate_generator/add_points/x', 'sig_verify/exponentiate_generator/add_points/y', 'sig_verify/exponentiate_generator/add_points/x_diff_inv', 'sig_verify/exponentiate_generator/copy_point/x', 'sig_verify/exponentiate_generator/copy_point/y'.
    // numerators[11] = point^(trace_length / 32768) - trace_generator^(255 * trace_length / 256).
    /*point^(trace_length / 32768)*/ /*trace_generator^(255 * trace_length / 256)*/

    // Numerator for constraints 'copy_merkle_roots'.
    // numerators[12] = point - trace_generator^(65536 * (trace_length / 65536 - 1) + 49152).
    /*trace_generator^(65536 * (trace_length / 65536 - 1) + 49152)*/

    // Numerator for constraints 'copy_settlement_merkle_roots'.
    // numerators[13] = point - trace_generator^(65536 * (trace_length / 65536 - 1)).
    /*trace_generator^(65536 * (trace_length / 65536 - 1))*/

    // Adjustment polynomial for constraints 'hash_pool/hash/ec_subset_sum/booleanity_test', 'hash_pool/hash/ec_subset_sum/add_points/slope', 'hash_pool/hash/ec_subset_sum/add_points/x', 'hash_pool/hash/ec_subset_sum/add_points/y', 'hash_pool/hash/ec_subset_sum/copy_point/x', 'hash_pool/hash/ec_subset_sum/copy_point/y'.
    // adjustments[0] = point^degreeAdjustment(composition_degree_bound, 2 * (trace_length - 1), trace_length / 1024, trace_length / 4).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'hash_pool/hash/ec_subset_sum/bit_extraction_end', 'hash_pool/hash/ec_subset_sum/zeros_tail'.
    // adjustments[1] = point^degreeAdjustment(composition_degree_bound, trace_length - 1, 0, trace_length / 1024).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'hash_pool/hash/copy_point/x', 'hash_pool/hash/copy_point/y'.
    // adjustments[2] = point^degreeAdjustment(composition_degree_bound, trace_length - 1, trace_length / 2048, trace_length / 1024).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'hash_pool/hash/init/x', 'hash_pool/hash/init/y'.
    // adjustments[3] = point^degreeAdjustment(composition_degree_bound, trace_length - 1, 0, trace_length / 2048).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'hash_pool/output_to_input', 'amounts_range_check/zero'.
    // adjustments[4] = point^degreeAdjustment(composition_degree_bound, trace_length - 1, 0, trace_length / 4096).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'vaults_state_transition/merkle_update/side_bit_extraction/bit', 'vaults_state_transition/merkle_update/same_siblings', 'expiration_timestamp_range_check/bit'.
    // adjustments[5] = point^degreeAdjustment(composition_degree_bound, 2 * (trace_length - 1), trace_length / 16384, trace_length / 512).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'vaults_state_transition/merkle_update/side_bit_extraction/zero', 'amounts_range_check_inputs', 'expiration_timestamp_range_check/zero', 'sig_verify/exponentiate_key/bit_extraction_end', 'sig_verify/exponentiate_key/zeros_tail', 'sig_verify/init_key/x', 'sig_verify/init_key/y'.
    // adjustments[6] = point^degreeAdjustment(composition_degree_bound, trace_length - 1, 0, trace_length / 16384).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/booleanity_test', 'vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/add_points/slope', 'vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/add_points/x', 'vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/add_points/y', 'vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/copy_point/x', 'vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/copy_point/y', 'vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/booleanity_test', 'vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/add_points/slope', 'vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/add_points/x', 'vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/add_points/y', 'vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/copy_point/x', 'vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/copy_point/y', 'settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/booleanity_test', 'settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/add_points/slope', 'settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/add_points/x', 'settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/add_points/y', 'settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/copy_point/x', 'settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/copy_point/y', 'settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/booleanity_test', 'settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/add_points/slope', 'settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/add_points/x', 'settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/add_points/y', 'settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/copy_point/x', 'settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/copy_point/y'.
    // adjustments[7] = point^degreeAdjustment(composition_degree_bound, 2 * (trace_length - 1), trace_length / 256, trace_length).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/bit_extraction_end', 'vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/zeros_tail', 'vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/bit_extraction_end', 'vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/zeros_tail', 'settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/bit_extraction_end', 'settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/zeros_tail', 'settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/bit_extraction_end', 'settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/zeros_tail'.
    // adjustments[8] = point^degreeAdjustment(composition_degree_bound, trace_length - 1, 0, trace_length / 256).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'vaults_state_transition/merkle_update/prev_authentication/hashes/copy_point/x', 'vaults_state_transition/merkle_update/prev_authentication/hashes/copy_point/y', 'vaults_state_transition/merkle_update/new_authentication/hashes/copy_point/x', 'vaults_state_transition/merkle_update/new_authentication/hashes/copy_point/y', 'settlement_state_transition/merkle_update/prev_authentication/hashes/copy_point/x', 'settlement_state_transition/merkle_update/prev_authentication/hashes/copy_point/y', 'settlement_state_transition/merkle_update/new_authentication/hashes/copy_point/x', 'settlement_state_transition/merkle_update/new_authentication/hashes/copy_point/y'.
    // adjustments[9] = point^degreeAdjustment(composition_degree_bound, trace_length - 1, trace_length / 512, trace_length / 256).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'vaults_state_transition/merkle_update/prev_authentication/hashes/init/x', 'vaults_state_transition/merkle_update/prev_authentication/hashes/init/y', 'vaults_state_transition/merkle_update/new_authentication/hashes/init/x', 'vaults_state_transition/merkle_update/new_authentication/hashes/init/y', 'settlement_state_transition/merkle_update/prev_authentication/hashes/init/x', 'settlement_state_transition/merkle_update/prev_authentication/hashes/init/y', 'settlement_state_transition/merkle_update/new_authentication/hashes/init/x', 'settlement_state_transition/merkle_update/new_authentication/hashes/init/y'.
    // adjustments[10] = point^degreeAdjustment(composition_degree_bound, trace_length - 1, 0, trace_length / 512).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'vaults_state_transition/merkle_update/prev_authentication/copy_prev_to_left', 'vaults_state_transition/merkle_update/prev_authentication/copy_prev_to_right', 'vaults_state_transition/merkle_update/new_authentication/copy_prev_to_left', 'vaults_state_transition/merkle_update/new_authentication/copy_prev_to_right'.
    // adjustments[11] = point^degreeAdjustment(composition_degree_bound, 2 * (trace_length - 1), trace_length / 16384 + trace_length / 16384, trace_length / 512).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'vaults_state_transition/merkle_set_prev_leaf', 'vaults_state_transition/merkle_set_new_leaf', 'sig_verify/r_and_w_nonzero', 'handle_empty_vault/consistency_key_stage0', 'handle_empty_vault/consistency_token_stage0', 'handle_empty_vault/consistency_key_stage1', 'handle_empty_vault/consistency_token_stage1'.
    // adjustments[12] = point^degreeAdjustment(composition_degree_bound, 2 * (trace_length - 1), 0, trace_length / 16384).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'modification_boundary_key', 'modification_boundary_token', 'modification_boundary_amount0', 'modification_boundary_amount1', 'modification_boundary_vault_id'.
    // adjustments[13] = point^degreeAdjustment(composition_degree_bound, trace_length + trace_length / 65536 - 2, 0, trace_length / 65536).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'settlement_state_transition/merkle_update/side_bit_extraction/bit', 'settlement_state_transition/merkle_update/same_siblings'.
    // adjustments[14] = point^degreeAdjustment(composition_degree_bound, 2 * (trace_length - 1), trace_length / 32768, trace_length / 512).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'settlement_state_transition/merkle_update/side_bit_extraction/zero', 'expiration_timestamp_range_check_input', 'nonce_range_check/zero', 'sig_verify/exponentiate_generator/bit_extraction_end', 'sig_verify/exponentiate_generator/zeros_tail', 'sig_verify/init_gen/x', 'sig_verify/init_gen/y'.
    // adjustments[15] = point^degreeAdjustment(composition_degree_bound, trace_length - 1, 0, trace_length / 32768).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'settlement_state_transition/merkle_update/prev_authentication/copy_prev_to_left', 'settlement_state_transition/merkle_update/prev_authentication/copy_prev_to_right', 'settlement_state_transition/merkle_update/new_authentication/copy_prev_to_left', 'settlement_state_transition/merkle_update/new_authentication/copy_prev_to_right'.
    // adjustments[16] = point^degreeAdjustment(composition_degree_bound, 2 * (trace_length - 1), trace_length / 32768 + trace_length / 32768, trace_length / 512).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'settlement_state_transition/merkle_set_prev_leaf', 'settlement_state_transition/merkle_set_new_leaf', 'sig_verify/add_results/slope', 'sig_verify/add_results/x', 'sig_verify/add_results/y', 'sig_verify/add_results/x_diff_inv', 'sig_verify/extract_r/slope', 'sig_verify/extract_r/x', 'sig_verify/extract_r/x_diff_inv', 'sig_verify/z_nonzero', 'sig_verify/q_on_curve/x_squared', 'sig_verify/q_on_curve/on_curve'.
    // adjustments[17] = point^degreeAdjustment(composition_degree_bound, 2 * (trace_length - 1), 0, trace_length / 32768).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'settlement_state_transition/set_prev_root', 'settlement_state_transition/root_consistency', 'settlement_state_transition/set_new_root', 'total_token_a_not_changed', 'total_token_b_not_changed', 'party_a_fulfilled_amount', 'party_b_fulfilled_amount', 'amount_a_range_check_input', 'amount_b_range_check_input', 'party_a_sig_input_packed', 'copy_signature_input_party_b', 'message_hash_determines_order_id_party_b', 'handle_empty_vault/consistency_key_change0', 'handle_empty_vault/consistency_token_change0', 'handle_empty_vault/consistency_key_change3', 'handle_empty_vault/consistency_token_change3', 'handle_empty_vault/consistency_key_change1', 'handle_empty_vault/consistency_token_change1', 'handle_empty_vault/consistency_key_change2', 'handle_empty_vault/consistency_token_change2'.
    // adjustments[18] = point^degreeAdjustment(composition_degree_bound, trace_length + n_modifications - 1, 0, trace_length / 65536).
    /*composition_degree_bound*/ /*trace_length*/ /*n_modifications*/ /*trace_length*/

    // Adjustment polynomial for constraints 'settlement_state_transition/dont_change_if_modification', 'is_transfer/modification', 'copy_merkle_roots_modification'.
    // adjustments[19] = point^degreeAdjustment(composition_degree_bound, trace_length + n_settlements - 1, 0, trace_length / 65536).
    /*composition_degree_bound*/ /*trace_length*/ /*n_settlements*/ /*trace_length*/

    // Adjustment polynomial for constraints 'amounts_range_check/bit'.
    // adjustments[20] = point^degreeAdjustment(composition_degree_bound, 2 * (trace_length - 1), trace_length / 4096, trace_length / 64).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'ratio_party_a', 'ratio_party_b', 'is_transfer/bit', 'transfer/party_a_sold', 'transfer/party_b_buy', 'transfer/party_a_sell', 'transfer/party_b_exact_transferred', 'party_b_sig_input_packed', 'signatures/party_b_hash_sec_msg', 'copy_signature_input_party_a', 'message_hash_determines_order_id_party_a', 'party_a_public_key_copy'.
    // adjustments[21] = point^degreeAdjustment(composition_degree_bound, 2 * (trace_length - 1), 0, trace_length / 65536).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'capacity_party_a', 'capacity_party_b', 'signatures/copy_token_b'.
    // adjustments[22] = point^degreeAdjustment(composition_degree_bound, trace_length - 1, 0, trace_length / 65536).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'nonce_range_check/bit'.
    // adjustments[23] = point^degreeAdjustment(composition_degree_bound, 2 * (trace_length - 1), trace_length / 32768, trace_length / 1024).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'sig_verify/doubling_key/slope', 'sig_verify/doubling_key/x', 'sig_verify/doubling_key/y', 'sig_verify/exponentiate_key/booleanity_test', 'sig_verify/exponentiate_key/add_points/slope', 'sig_verify/exponentiate_key/add_points/x', 'sig_verify/exponentiate_key/add_points/y', 'sig_verify/exponentiate_key/add_points/x_diff_inv', 'sig_verify/exponentiate_key/copy_point/x', 'sig_verify/exponentiate_key/copy_point/y'.
    // adjustments[24] = point^degreeAdjustment(composition_degree_bound, 2 * (trace_length - 1), trace_length / 16384, trace_length / 64).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'sig_verify/exponentiate_generator/booleanity_test', 'sig_verify/exponentiate_generator/add_points/slope', 'sig_verify/exponentiate_generator/add_points/x', 'sig_verify/exponentiate_generator/add_points/y', 'sig_verify/exponentiate_generator/add_points/x_diff_inv', 'sig_verify/exponentiate_generator/copy_point/x', 'sig_verify/exponentiate_generator/copy_point/y'.
    // adjustments[25] = point^degreeAdjustment(composition_degree_bound, 2 * (trace_length - 1), trace_length / 32768, trace_length / 128).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'handle_empty_vault/vault_empty/empty_vault_booleanity', 'handle_empty_vault/vault_empty/amount_zero_when_empty', 'handle_empty_vault/vault_empty/amount_inv_zero_when_empty', 'handle_empty_vault/vault_empty/empty_when_amount_zero'.
    // adjustments[26] = point^degreeAdjustment(composition_degree_bound, 2 * (trace_length - 1), 0, trace_length / 8192).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'initial_vaults_root', 'initial_settlement_root', 'final_vaults_root', 'final_settlement_root'.
    // adjustments[27] = point^degreeAdjustment(composition_degree_bound, trace_length - 1, 0, 1).
    /*composition_degree_bound*/ /*trace_length*/

    // Adjustment polynomial for constraints 'copy_merkle_roots'.
    // adjustments[28] = point^degreeAdjustment(composition_degree_bound, trace_length - 1, 1, trace_length / 16384).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'copy_settlement_merkle_roots'.
    // adjustments[29] = point^degreeAdjustment(composition_degree_bound, trace_length - 1, 1, trace_length / 65536).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/


    // Compute the result of the composition polynomial.

    // hash_pool/hash/ec_subset_sum/bit = column16_row3 - (column16_row7 + column16_row7).
    /*column16_row3*/ /*column16_row7*/ /*column16_row7*/

    // hash_pool/hash/ec_subset_sum/bit_neg = 1 - hash_pool__hash__ec_subset_sum__bit.
    /*intermediate_value/hash_pool/hash/ec_subset_sum/bit*/

    // vaults_state_transition/merkle_update/side_bit_extraction/bit_0 = column14_row255 - (column14_row767 + column14_row767).
    /*column14_row255*/ /*column14_row767*/ /*column14_row767*/

    // vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/bit = column3_row0 - (column3_row1 + column3_row1).
    /*column3_row0*/ /*column3_row1*/ /*column3_row1*/

    // vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/bit_neg = 1 - vaults_state_transition__merkle_update__prev_authentication__hashes__ec_subset_sum__bit.
    /*intermediate_value/vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/bit*/

    // vaults_state_transition/merkle_update/side_bit_extraction/bit_1 = column14_row767 - (column14_row1279 + column14_row1279).
    /*column14_row767*/ /*column14_row1279*/ /*column14_row1279*/

    // vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/bit = column7_row0 - (column7_row1 + column7_row1).
    /*column7_row0*/ /*column7_row1*/ /*column7_row1*/

    // vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/bit_neg = 1 - vaults_state_transition__merkle_update__new_authentication__hashes__ec_subset_sum__bit.
    /*intermediate_value/vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/bit*/

    // vaults_state_transition/merkle_update/prev_authentication/sibling_0 = vaults_state_transition__merkle_update__side_bit_extraction__bit_0 * column3_row0 + (1 - vaults_state_transition__merkle_update__side_bit_extraction__bit_0) * column3_row256.
    /*intermediate_value/vaults_state_transition/merkle_update/side_bit_extraction/bit_0*/ /*column3_row0*/ /*intermediate_value/vaults_state_transition/merkle_update/side_bit_extraction/bit_0*/ /*column3_row256*/

    // vaults_state_transition/merkle_update/new_authentication/sibling_0 = vaults_state_transition__merkle_update__side_bit_extraction__bit_0 * column7_row0 + (1 - vaults_state_transition__merkle_update__side_bit_extraction__bit_0) * column7_row256.
    /*intermediate_value/vaults_state_transition/merkle_update/side_bit_extraction/bit_0*/ /*column7_row0*/ /*intermediate_value/vaults_state_transition/merkle_update/side_bit_extraction/bit_0*/ /*column7_row256*/

    // vaults_state_transition/merkle_update/prev_authentication/leaf_0 = (1 - vaults_state_transition__merkle_update__side_bit_extraction__bit_0) * column3_row0 + vaults_state_transition__merkle_update__side_bit_extraction__bit_0 * column3_row256.
    /*intermediate_value/vaults_state_transition/merkle_update/side_bit_extraction/bit_0*/ /*column3_row0*/ /*intermediate_value/vaults_state_transition/merkle_update/side_bit_extraction/bit_0*/ /*column3_row256*/

    // vaults_state_transition/merkle_update/new_authentication/leaf_0 = (1 - vaults_state_transition__merkle_update__side_bit_extraction__bit_0) * column7_row0 + vaults_state_transition__merkle_update__side_bit_extraction__bit_0 * column7_row256.
    /*intermediate_value/vaults_state_transition/merkle_update/side_bit_extraction/bit_0*/ /*column7_row0*/ /*intermediate_value/vaults_state_transition/merkle_update/side_bit_extraction/bit_0*/ /*column7_row256*/

    // settlement_state_transition/merkle_update/side_bit_extraction/bit_0 = column14_row511 - (column14_row1023 + column14_row1023).
    /*column14_row511*/ /*column14_row1023*/ /*column14_row1023*/

    // settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/bit = column11_row0 - (column11_row1 + column11_row1).
    /*column11_row0*/ /*column11_row1*/ /*column11_row1*/

    // settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/bit_neg = 1 - settlement_state_transition__merkle_update__prev_authentication__hashes__ec_subset_sum__bit.
    /*intermediate_value/settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/bit*/

    // settlement_state_transition/merkle_update/side_bit_extraction/bit_1 = column14_row1023 - (column14_row1535 + column14_row1535).
    /*column14_row1023*/ /*column14_row1535*/ /*column14_row1535*/

    // settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/bit = column15_row0 - (column15_row1 + column15_row1).
    /*column15_row0*/ /*column15_row1*/ /*column15_row1*/

    // settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/bit_neg = 1 - settlement_state_transition__merkle_update__new_authentication__hashes__ec_subset_sum__bit.
    /*intermediate_value/settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/bit*/

    // settlement_state_transition/merkle_update/prev_authentication/sibling_0 = settlement_state_transition__merkle_update__side_bit_extraction__bit_0 * column11_row0 + (1 - settlement_state_transition__merkle_update__side_bit_extraction__bit_0) * column11_row256.
    /*intermediate_value/settlement_state_transition/merkle_update/side_bit_extraction/bit_0*/ /*column11_row0*/ /*intermediate_value/settlement_state_transition/merkle_update/side_bit_extraction/bit_0*/ /*column11_row256*/

    // settlement_state_transition/merkle_update/new_authentication/sibling_0 = settlement_state_transition__merkle_update__side_bit_extraction__bit_0 * column15_row0 + (1 - settlement_state_transition__merkle_update__side_bit_extraction__bit_0) * column15_row256.
    /*intermediate_value/settlement_state_transition/merkle_update/side_bit_extraction/bit_0*/ /*column15_row0*/ /*intermediate_value/settlement_state_transition/merkle_update/side_bit_extraction/bit_0*/ /*column15_row256*/

    // settlement_state_transition/merkle_update/prev_authentication/leaf_0 = (1 - settlement_state_transition__merkle_update__side_bit_extraction__bit_0) * column11_row0 + settlement_state_transition__merkle_update__side_bit_extraction__bit_0 * column11_row256.
    /*intermediate_value/settlement_state_transition/merkle_update/side_bit_extraction/bit_0*/ /*column11_row0*/ /*intermediate_value/settlement_state_transition/merkle_update/side_bit_extraction/bit_0*/ /*column11_row256*/

    // settlement_state_transition/merkle_update/new_authentication/leaf_0 = (1 - settlement_state_transition__merkle_update__side_bit_extraction__bit_0) * column15_row0 + settlement_state_transition__merkle_update__side_bit_extraction__bit_0 * column15_row256.
    /*intermediate_value/settlement_state_transition/merkle_update/side_bit_extraction/bit_0*/ /*column15_row0*/ /*intermediate_value/settlement_state_transition/merkle_update/side_bit_extraction/bit_0*/ /*column15_row256*/

    // amounts_range_check/bit_0 = column17_row0 - (column17_row64 + column17_row64).
    /*column17_row0*/ /*column17_row64*/ /*column17_row64*/

    // expiration_timestamp_range_check/bit_0 = column10_row255 - (column10_row767 + column10_row767).
    /*column10_row255*/ /*column10_row767*/ /*column10_row767*/

    // nonce_range_check/bit_0 = column16_row1021 - (column16_row2045 + column16_row2045).
    /*column16_row1021*/ /*column16_row2045*/ /*column16_row2045*/

    // sig_verify/doubling_key/x_squared = column17_row32 * column17_row32.
    /*column17_row32*/ /*column17_row32*/

    // sig_verify/exponentiate_generator/bit = column17_row84 - (column17_row212 + column17_row212).
    /*column17_row84*/ /*column17_row212*/ /*column17_row212*/

    // sig_verify/exponentiate_generator/bit_neg = 1 - sig_verify__exponentiate_generator__bit.
    /*intermediate_value/sig_verify/exponentiate_generator/bit*/

    // sig_verify/exponentiate_key/bit = column17_row56 - (column17_row120 + column17_row120).
    /*column17_row56*/ /*column17_row120*/ /*column17_row120*/

    // sig_verify/exponentiate_key/bit_neg = 1 - sig_verify__exponentiate_key__bit.
    /*intermediate_value/sig_verify/exponentiate_key/bit*/

    // party_a_packed_msg/partial = ((column14_row255 * vault_shift + column14_row49407) * amount_shift + column17_row4096) * amount_shift + column17_row36864.
    /*column14_row255*/ /*vault_shift*/ /*column14_row49407*/ /*amount_shift*/ /*column17_row4096*/ /*amount_shift*/ /*column17_row36864*/

    // party_b_packed_msg/partial = ((column14_row33023 * vault_shift + column14_row16639) * amount_shift + column17_row53248) * amount_shift + column17_row20480.
    /*column14_row33023*/ /*vault_shift*/ /*column14_row16639*/ /*amount_shift*/ /*column17_row53248*/ /*amount_shift*/ /*column17_row20480*/

    // party_b_packed_msg_transfer/partial = (((vault_shift + column14_row33023) * vault_shift + column14_row49407) * amount_shift + column17_row53248) * amount_shift + column17_row20480.
    /*vault_shift*/ /*column14_row33023*/ /*vault_shift*/ /*column14_row49407*/ /*amount_shift*/ /*column17_row53248*/ /*amount_shift*/ /*column17_row20480*/

    // Constraint expression for hash_pool/hash/ec_subset_sum/booleanity_test: hash_pool__hash__ec_subset_sum__bit * (hash_pool__hash__ec_subset_sum__bit - 1).
    /*intermediate_value/hash_pool/hash/ec_subset_sum/bit*/ /*intermediate_value/hash_pool/hash/ec_subset_sum/bit*/

    // Numerator: point^(trace_length / 1024) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[0].
    // Denominator: point^(trace_length / 4) - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[0] + coefficients[1] * adjustments[0]).
    /*coefficients[0]*/ /*coefficients[1]*/ /*adjustments[0]*/

    // Constraint expression for hash_pool/hash/ec_subset_sum/bit_extraction_end: column16_row3.
    /*column16_row3*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 1024) - trace_generator^(63 * trace_length / 64).
    // val *= denominator_invs[1].

    // res += val * (coefficients[2] + coefficients[3] * adjustments[1]).
    /*coefficients[2]*/ /*coefficients[3]*/ /*adjustments[1]*/

    // Constraint expression for hash_pool/hash/ec_subset_sum/zeros_tail: column16_row3.
    /*column16_row3*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 1024) - trace_generator^(255 * trace_length / 256).
    // val *= denominator_invs[2].

    // res += val * (coefficients[4] + coefficients[5] * adjustments[1]).
    /*coefficients[4]*/ /*coefficients[5]*/ /*adjustments[1]*/

    // Constraint expression for hash_pool/hash/ec_subset_sum/add_points/slope: hash_pool__hash__ec_subset_sum__bit * (column16_row2 - hash_pool_points__y) - column16_row1 * (column16_row0 - hash_pool_points__x).
    /*intermediate_value/hash_pool/hash/ec_subset_sum/bit*/ /*column16_row2*/ /*periodic_column/hash_pool_points/y*/ /*column16_row1*/ /*column16_row0*/ /*periodic_column/hash_pool_points/x*/

    // Numerator: point^(trace_length / 1024) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[0].
    // Denominator: point^(trace_length / 4) - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[6] + coefficients[7] * adjustments[0]).
    /*coefficients[6]*/ /*coefficients[7]*/ /*adjustments[0]*/

    // Constraint expression for hash_pool/hash/ec_subset_sum/add_points/x: column16_row1 * column16_row1 - hash_pool__hash__ec_subset_sum__bit * (column16_row0 + hash_pool_points__x + column16_row4).
    /*column16_row1*/ /*column16_row1*/ /*intermediate_value/hash_pool/hash/ec_subset_sum/bit*/ /*column16_row0*/ /*periodic_column/hash_pool_points/x*/ /*column16_row4*/

    // Numerator: point^(trace_length / 1024) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[0].
    // Denominator: point^(trace_length / 4) - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[8] + coefficients[9] * adjustments[0]).
    /*coefficients[8]*/ /*coefficients[9]*/ /*adjustments[0]*/

    // Constraint expression for hash_pool/hash/ec_subset_sum/add_points/y: hash_pool__hash__ec_subset_sum__bit * (column16_row2 + column16_row6) - column16_row1 * (column16_row0 - column16_row4).
    /*intermediate_value/hash_pool/hash/ec_subset_sum/bit*/ /*column16_row2*/ /*column16_row6*/ /*column16_row1*/ /*column16_row0*/ /*column16_row4*/

    // Numerator: point^(trace_length / 1024) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[0].
    // Denominator: point^(trace_length / 4) - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[10] + coefficients[11] * adjustments[0]).
    /*coefficients[10]*/ /*coefficients[11]*/ /*adjustments[0]*/

    // Constraint expression for hash_pool/hash/ec_subset_sum/copy_point/x: hash_pool__hash__ec_subset_sum__bit_neg * (column16_row4 - column16_row0).
    /*intermediate_value/hash_pool/hash/ec_subset_sum/bit_neg*/ /*column16_row4*/ /*column16_row0*/

    // Numerator: point^(trace_length / 1024) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[0].
    // Denominator: point^(trace_length / 4) - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[12] + coefficients[13] * adjustments[0]).
    /*coefficients[12]*/ /*coefficients[13]*/ /*adjustments[0]*/

    // Constraint expression for hash_pool/hash/ec_subset_sum/copy_point/y: hash_pool__hash__ec_subset_sum__bit_neg * (column16_row6 - column16_row2).
    /*intermediate_value/hash_pool/hash/ec_subset_sum/bit_neg*/ /*column16_row6*/ /*column16_row2*/

    // Numerator: point^(trace_length / 1024) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[0].
    // Denominator: point^(trace_length / 4) - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[14] + coefficients[15] * adjustments[0]).
    /*coefficients[14]*/ /*coefficients[15]*/ /*adjustments[0]*/

    // Constraint expression for hash_pool/hash/copy_point/x: column16_row1024 - column16_row1020.
    /*column16_row1024*/ /*column16_row1020*/

    // Numerator: point^(trace_length / 2048) - trace_generator^(trace_length / 2).
    // val *= numerators[1].
    // Denominator: point^(trace_length / 1024) - 1.
    // val *= denominator_invs[3].

    // res += val * (coefficients[16] + coefficients[17] * adjustments[2]).
    /*coefficients[16]*/ /*coefficients[17]*/ /*adjustments[2]*/

    // Constraint expression for hash_pool/hash/copy_point/y: column16_row1026 - column16_row1022.
    /*column16_row1026*/ /*column16_row1022*/

    // Numerator: point^(trace_length / 2048) - trace_generator^(trace_length / 2).
    // val *= numerators[1].
    // Denominator: point^(trace_length / 1024) - 1.
    // val *= denominator_invs[3].

    // res += val * (coefficients[18] + coefficients[19] * adjustments[2]).
    /*coefficients[18]*/ /*coefficients[19]*/ /*adjustments[2]*/

    // Constraint expression for hash_pool/hash/init/x: column16_row0 - shift_point.x.
    /*column16_row0*/ /*shift_point.x*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 2048) - 1.
    // val *= denominator_invs[4].

    // res += val * (coefficients[20] + coefficients[21] * adjustments[3]).
    /*coefficients[20]*/ /*coefficients[21]*/ /*adjustments[3]*/

    // Constraint expression for hash_pool/hash/init/y: column16_row2 - shift_point.y.
    /*column16_row2*/ /*shift_point.y*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 2048) - 1.
    // val *= denominator_invs[4].

    // res += val * (coefficients[22] + coefficients[23] * adjustments[3]).
    /*coefficients[22]*/ /*coefficients[23]*/ /*adjustments[3]*/

    // Constraint expression for hash_pool/output_to_input: column16_row2044 - column16_row2051.
    /*column16_row2044*/ /*column16_row2051*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 4096) - 1.
    // val *= denominator_invs[5].

    // res += val * (coefficients[24] + coefficients[25] * adjustments[4]).
    /*coefficients[24]*/ /*coefficients[25]*/ /*adjustments[4]*/

    // Constraint expression for vaults_state_transition/merkle_update/side_bit_extraction/bit: vaults_state_transition__merkle_update__side_bit_extraction__bit_0 * vaults_state_transition__merkle_update__side_bit_extraction__bit_0 - vaults_state_transition__merkle_update__side_bit_extraction__bit_0.
    /*intermediate_value/vaults_state_transition/merkle_update/side_bit_extraction/bit_0*/ /*intermediate_value/vaults_state_transition/merkle_update/side_bit_extraction/bit_0*/ /*intermediate_value/vaults_state_transition/merkle_update/side_bit_extraction/bit_0*/

    // Numerator: point^(trace_length / 16384) - trace_generator^(31 * trace_length / 32).
    // val *= numerators[2].
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[6].

    // res += val * (coefficients[26] + coefficients[27] * adjustments[5]).
    /*coefficients[26]*/ /*coefficients[27]*/ /*adjustments[5]*/

    // Constraint expression for vaults_state_transition/merkle_update/side_bit_extraction/zero: column14_row255.
    /*column14_row255*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 16384) - trace_generator^(vaults_path_length * trace_length / 32).
    // val *= denominator_invs[7].

    // res += val * (coefficients[28] + coefficients[29] * adjustments[6]).
    /*coefficients[28]*/ /*coefficients[29]*/ /*adjustments[6]*/

    // Constraint expression for vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/booleanity_test: vaults_state_transition__merkle_update__prev_authentication__hashes__ec_subset_sum__bit * (vaults_state_transition__merkle_update__prev_authentication__hashes__ec_subset_sum__bit - 1).
    /*intermediate_value/vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/bit*/ /*intermediate_value/vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/bit*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[3].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[8].

    // res += val * (coefficients[30] + coefficients[31] * adjustments[7]).
    /*coefficients[30]*/ /*coefficients[31]*/ /*adjustments[7]*/

    // Constraint expression for vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/bit_extraction_end: column3_row0.
    /*column3_row0*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 256) - trace_generator^(63 * trace_length / 64).
    // val *= denominator_invs[9].

    // res += val * (coefficients[32] + coefficients[33] * adjustments[8]).
    /*coefficients[32]*/ /*coefficients[33]*/ /*adjustments[8]*/

    // Constraint expression for vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/zeros_tail: column3_row0.
    /*column3_row0*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= denominator_invs[10].

    // res += val * (coefficients[34] + coefficients[35] * adjustments[8]).
    /*coefficients[34]*/ /*coefficients[35]*/ /*adjustments[8]*/

    // Constraint expression for vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/add_points/slope: vaults_state_transition__merkle_update__prev_authentication__hashes__ec_subset_sum__bit * (column1_row0 - vaults_merkle_hash_points__y) - column2_row0 * (column0_row0 - vaults_merkle_hash_points__x).
    /*intermediate_value/vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/bit*/ /*column1_row0*/ /*periodic_column/vaults_merkle_hash_points/y*/ /*column2_row0*/ /*column0_row0*/ /*periodic_column/vaults_merkle_hash_points/x*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[3].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[8].

    // res += val * (coefficients[36] + coefficients[37] * adjustments[7]).
    /*coefficients[36]*/ /*coefficients[37]*/ /*adjustments[7]*/

    // Constraint expression for vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/add_points/x: column2_row0 * column2_row0 - vaults_state_transition__merkle_update__prev_authentication__hashes__ec_subset_sum__bit * (column0_row0 + vaults_merkle_hash_points__x + column0_row1).
    /*column2_row0*/ /*column2_row0*/ /*intermediate_value/vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/bit*/ /*column0_row0*/ /*periodic_column/vaults_merkle_hash_points/x*/ /*column0_row1*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[3].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[8].

    // res += val * (coefficients[38] + coefficients[39] * adjustments[7]).
    /*coefficients[38]*/ /*coefficients[39]*/ /*adjustments[7]*/

    // Constraint expression for vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/add_points/y: vaults_state_transition__merkle_update__prev_authentication__hashes__ec_subset_sum__bit * (column1_row0 + column1_row1) - column2_row0 * (column0_row0 - column0_row1).
    /*intermediate_value/vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/bit*/ /*column1_row0*/ /*column1_row1*/ /*column2_row0*/ /*column0_row0*/ /*column0_row1*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[3].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[8].

    // res += val * (coefficients[40] + coefficients[41] * adjustments[7]).
    /*coefficients[40]*/ /*coefficients[41]*/ /*adjustments[7]*/

    // Constraint expression for vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/copy_point/x: vaults_state_transition__merkle_update__prev_authentication__hashes__ec_subset_sum__bit_neg * (column0_row1 - column0_row0).
    /*intermediate_value/vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/bit_neg*/ /*column0_row1*/ /*column0_row0*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[3].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[8].

    // res += val * (coefficients[42] + coefficients[43] * adjustments[7]).
    /*coefficients[42]*/ /*coefficients[43]*/ /*adjustments[7]*/

    // Constraint expression for vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/copy_point/y: vaults_state_transition__merkle_update__prev_authentication__hashes__ec_subset_sum__bit_neg * (column1_row1 - column1_row0).
    /*intermediate_value/vaults_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/bit_neg*/ /*column1_row1*/ /*column1_row0*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[3].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[8].

    // res += val * (coefficients[44] + coefficients[45] * adjustments[7]).
    /*coefficients[44]*/ /*coefficients[45]*/ /*adjustments[7]*/

    // Constraint expression for vaults_state_transition/merkle_update/prev_authentication/hashes/copy_point/x: column0_row256 - column0_row255.
    /*column0_row256*/ /*column0_row255*/

    // Numerator: point^(trace_length / 512) - trace_generator^(trace_length / 2).
    // val *= numerators[4].
    // Denominator: point^(trace_length / 256) - 1.
    // val *= denominator_invs[11].

    // res += val * (coefficients[46] + coefficients[47] * adjustments[9]).
    /*coefficients[46]*/ /*coefficients[47]*/ /*adjustments[9]*/

    // Constraint expression for vaults_state_transition/merkle_update/prev_authentication/hashes/copy_point/y: column1_row256 - column1_row255.
    /*column1_row256*/ /*column1_row255*/

    // Numerator: point^(trace_length / 512) - trace_generator^(trace_length / 2).
    // val *= numerators[4].
    // Denominator: point^(trace_length / 256) - 1.
    // val *= denominator_invs[11].

    // res += val * (coefficients[48] + coefficients[49] * adjustments[9]).
    /*coefficients[48]*/ /*coefficients[49]*/ /*adjustments[9]*/

    // Constraint expression for vaults_state_transition/merkle_update/prev_authentication/hashes/init/x: column0_row0 - shift_point.x.
    /*column0_row0*/ /*shift_point.x*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[6].

    // res += val * (coefficients[50] + coefficients[51] * adjustments[10]).
    /*coefficients[50]*/ /*coefficients[51]*/ /*adjustments[10]*/

    // Constraint expression for vaults_state_transition/merkle_update/prev_authentication/hashes/init/y: column1_row0 - shift_point.y.
    /*column1_row0*/ /*shift_point.y*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[6].

    // res += val * (coefficients[52] + coefficients[53] * adjustments[10]).
    /*coefficients[52]*/ /*coefficients[53]*/ /*adjustments[10]*/

    // Constraint expression for vaults_state_transition/merkle_update/prev_authentication/copy_prev_to_left: (1 - vaults_state_transition__merkle_update__side_bit_extraction__bit_1) * (column0_row511 - column3_row512).
    /*intermediate_value/vaults_state_transition/merkle_update/side_bit_extraction/bit_1*/ /*column0_row511*/ /*column3_row512*/

    // Numerator: (point^(trace_length / 16384) - trace_generator^(31 * trace_length / 32)) * (point^(trace_length / 16384) - trace_generator^(15 * trace_length / 16)).
    // val *= numerators[5].
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[6].

    // res += val * (coefficients[54] + coefficients[55] * adjustments[11]).
    /*coefficients[54]*/ /*coefficients[55]*/ /*adjustments[11]*/

    // Constraint expression for vaults_state_transition/merkle_update/prev_authentication/copy_prev_to_right: vaults_state_transition__merkle_update__side_bit_extraction__bit_1 * (column0_row511 - column3_row768).
    /*intermediate_value/vaults_state_transition/merkle_update/side_bit_extraction/bit_1*/ /*column0_row511*/ /*column3_row768*/

    // Numerator: (point^(trace_length / 16384) - trace_generator^(31 * trace_length / 32)) * (point^(trace_length / 16384) - trace_generator^(15 * trace_length / 16)).
    // val *= numerators[5].
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[6].

    // res += val * (coefficients[56] + coefficients[57] * adjustments[11]).
    /*coefficients[56]*/ /*coefficients[57]*/ /*adjustments[11]*/

    // Constraint expression for vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/booleanity_test: vaults_state_transition__merkle_update__new_authentication__hashes__ec_subset_sum__bit * (vaults_state_transition__merkle_update__new_authentication__hashes__ec_subset_sum__bit - 1).
    /*intermediate_value/vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/bit*/ /*intermediate_value/vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/bit*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[3].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[8].

    // res += val * (coefficients[58] + coefficients[59] * adjustments[7]).
    /*coefficients[58]*/ /*coefficients[59]*/ /*adjustments[7]*/

    // Constraint expression for vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/bit_extraction_end: column7_row0.
    /*column7_row0*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 256) - trace_generator^(63 * trace_length / 64).
    // val *= denominator_invs[9].

    // res += val * (coefficients[60] + coefficients[61] * adjustments[8]).
    /*coefficients[60]*/ /*coefficients[61]*/ /*adjustments[8]*/

    // Constraint expression for vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/zeros_tail: column7_row0.
    /*column7_row0*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= denominator_invs[10].

    // res += val * (coefficients[62] + coefficients[63] * adjustments[8]).
    /*coefficients[62]*/ /*coefficients[63]*/ /*adjustments[8]*/

    // Constraint expression for vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/add_points/slope: vaults_state_transition__merkle_update__new_authentication__hashes__ec_subset_sum__bit * (column5_row0 - vaults_merkle_hash_points__y) - column6_row0 * (column4_row0 - vaults_merkle_hash_points__x).
    /*intermediate_value/vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/bit*/ /*column5_row0*/ /*periodic_column/vaults_merkle_hash_points/y*/ /*column6_row0*/ /*column4_row0*/ /*periodic_column/vaults_merkle_hash_points/x*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[3].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[8].

    // res += val * (coefficients[64] + coefficients[65] * adjustments[7]).
    /*coefficients[64]*/ /*coefficients[65]*/ /*adjustments[7]*/

    // Constraint expression for vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/add_points/x: column6_row0 * column6_row0 - vaults_state_transition__merkle_update__new_authentication__hashes__ec_subset_sum__bit * (column4_row0 + vaults_merkle_hash_points__x + column4_row1).
    /*column6_row0*/ /*column6_row0*/ /*intermediate_value/vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/bit*/ /*column4_row0*/ /*periodic_column/vaults_merkle_hash_points/x*/ /*column4_row1*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[3].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[8].

    // res += val * (coefficients[66] + coefficients[67] * adjustments[7]).
    /*coefficients[66]*/ /*coefficients[67]*/ /*adjustments[7]*/

    // Constraint expression for vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/add_points/y: vaults_state_transition__merkle_update__new_authentication__hashes__ec_subset_sum__bit * (column5_row0 + column5_row1) - column6_row0 * (column4_row0 - column4_row1).
    /*intermediate_value/vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/bit*/ /*column5_row0*/ /*column5_row1*/ /*column6_row0*/ /*column4_row0*/ /*column4_row1*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[3].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[8].

    // res += val * (coefficients[68] + coefficients[69] * adjustments[7]).
    /*coefficients[68]*/ /*coefficients[69]*/ /*adjustments[7]*/

    // Constraint expression for vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/copy_point/x: vaults_state_transition__merkle_update__new_authentication__hashes__ec_subset_sum__bit_neg * (column4_row1 - column4_row0).
    /*intermediate_value/vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/bit_neg*/ /*column4_row1*/ /*column4_row0*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[3].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[8].

    // res += val * (coefficients[70] + coefficients[71] * adjustments[7]).
    /*coefficients[70]*/ /*coefficients[71]*/ /*adjustments[7]*/

    // Constraint expression for vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/copy_point/y: vaults_state_transition__merkle_update__new_authentication__hashes__ec_subset_sum__bit_neg * (column5_row1 - column5_row0).
    /*intermediate_value/vaults_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/bit_neg*/ /*column5_row1*/ /*column5_row0*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[3].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[8].

    // res += val * (coefficients[72] + coefficients[73] * adjustments[7]).
    /*coefficients[72]*/ /*coefficients[73]*/ /*adjustments[7]*/

    // Constraint expression for vaults_state_transition/merkle_update/new_authentication/hashes/copy_point/x: column4_row256 - column4_row255.
    /*column4_row256*/ /*column4_row255*/

    // Numerator: point^(trace_length / 512) - trace_generator^(trace_length / 2).
    // val *= numerators[4].
    // Denominator: point^(trace_length / 256) - 1.
    // val *= denominator_invs[11].

    // res += val * (coefficients[74] + coefficients[75] * adjustments[9]).
    /*coefficients[74]*/ /*coefficients[75]*/ /*adjustments[9]*/

    // Constraint expression for vaults_state_transition/merkle_update/new_authentication/hashes/copy_point/y: column5_row256 - column5_row255.
    /*column5_row256*/ /*column5_row255*/

    // Numerator: point^(trace_length / 512) - trace_generator^(trace_length / 2).
    // val *= numerators[4].
    // Denominator: point^(trace_length / 256) - 1.
    // val *= denominator_invs[11].

    // res += val * (coefficients[76] + coefficients[77] * adjustments[9]).
    /*coefficients[76]*/ /*coefficients[77]*/ /*adjustments[9]*/

    // Constraint expression for vaults_state_transition/merkle_update/new_authentication/hashes/init/x: column4_row0 - shift_point.x.
    /*column4_row0*/ /*shift_point.x*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[6].

    // res += val * (coefficients[78] + coefficients[79] * adjustments[10]).
    /*coefficients[78]*/ /*coefficients[79]*/ /*adjustments[10]*/

    // Constraint expression for vaults_state_transition/merkle_update/new_authentication/hashes/init/y: column5_row0 - shift_point.y.
    /*column5_row0*/ /*shift_point.y*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[6].

    // res += val * (coefficients[80] + coefficients[81] * adjustments[10]).
    /*coefficients[80]*/ /*coefficients[81]*/ /*adjustments[10]*/

    // Constraint expression for vaults_state_transition/merkle_update/new_authentication/copy_prev_to_left: (1 - vaults_state_transition__merkle_update__side_bit_extraction__bit_1) * (column4_row511 - column7_row512).
    /*intermediate_value/vaults_state_transition/merkle_update/side_bit_extraction/bit_1*/ /*column4_row511*/ /*column7_row512*/

    // Numerator: (point^(trace_length / 16384) - trace_generator^(31 * trace_length / 32)) * (point^(trace_length / 16384) - trace_generator^(15 * trace_length / 16)).
    // val *= numerators[5].
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[6].

    // res += val * (coefficients[82] + coefficients[83] * adjustments[11]).
    /*coefficients[82]*/ /*coefficients[83]*/ /*adjustments[11]*/

    // Constraint expression for vaults_state_transition/merkle_update/new_authentication/copy_prev_to_right: vaults_state_transition__merkle_update__side_bit_extraction__bit_1 * (column4_row511 - column7_row768).
    /*intermediate_value/vaults_state_transition/merkle_update/side_bit_extraction/bit_1*/ /*column4_row511*/ /*column7_row768*/

    // Numerator: (point^(trace_length / 16384) - trace_generator^(31 * trace_length / 32)) * (point^(trace_length / 16384) - trace_generator^(15 * trace_length / 16)).
    // val *= numerators[5].
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[6].

    // res += val * (coefficients[84] + coefficients[85] * adjustments[11]).
    /*coefficients[84]*/ /*coefficients[85]*/ /*adjustments[11]*/

    // Constraint expression for vaults_state_transition/merkle_update/same_siblings: vaults_state_transition__merkle_update__prev_authentication__sibling_0 - vaults_state_transition__merkle_update__new_authentication__sibling_0.
    /*intermediate_value/vaults_state_transition/merkle_update/prev_authentication/sibling_0*/ /*intermediate_value/vaults_state_transition/merkle_update/new_authentication/sibling_0*/

    // Numerator: point^(trace_length / 16384) - trace_generator^(31 * trace_length / 32).
    // val *= numerators[2].
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[6].

    // res += val * (coefficients[86] + coefficients[87] * adjustments[5]).
    /*coefficients[86]*/ /*coefficients[87]*/ /*adjustments[5]*/

    // Constraint expression for vaults_state_transition/merkle_set_prev_leaf: vaults_state_transition__merkle_update__prev_authentication__leaf_0 - column16_row4092.
    /*intermediate_value/vaults_state_transition/merkle_update/prev_authentication/leaf_0*/ /*column16_row4092*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 16384) - 1.
    // val *= denominator_invs[12].

    // res += val * (coefficients[88] + coefficients[89] * adjustments[12]).
    /*coefficients[88]*/ /*coefficients[89]*/ /*adjustments[12]*/

    // Constraint expression for vaults_state_transition/merkle_set_new_leaf: vaults_state_transition__merkle_update__new_authentication__leaf_0 - column16_row12284.
    /*intermediate_value/vaults_state_transition/merkle_update/new_authentication/leaf_0*/ /*column16_row12284*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 16384) - 1.
    // val *= denominator_invs[12].

    // res += val * (coefficients[90] + coefficients[91] * adjustments[12]).
    /*coefficients[90]*/ /*coefficients[91]*/ /*adjustments[12]*/

    // Constraint expression for modification_boundary_key: is_modification * (column17_row16324 * boundary_base - boundary_key).
    /*periodic_column/is_modification*/ /*column17_row16324*/ /*periodic_column/boundary_base*/ /*periodic_column/boundary_key*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[92] + coefficients[93] * adjustments[13]).
    /*coefficients[92]*/ /*coefficients[93]*/ /*adjustments[13]*/

    // Constraint expression for modification_boundary_token: is_modification * (column17_row16344 * boundary_base - boundary_token).
    /*periodic_column/is_modification*/ /*column17_row16344*/ /*periodic_column/boundary_base*/ /*periodic_column/boundary_token*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[94] + coefficients[95] * adjustments[13]).
    /*coefficients[94]*/ /*coefficients[95]*/ /*adjustments[13]*/

    // Constraint expression for modification_boundary_amount0: is_modification * (column16_row3075 * boundary_base - boundary_amount0).
    /*periodic_column/is_modification*/ /*column16_row3075*/ /*periodic_column/boundary_base*/ /*periodic_column/boundary_amount0*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[96] + coefficients[97] * adjustments[13]).
    /*coefficients[96]*/ /*coefficients[97]*/ /*adjustments[13]*/

    // Constraint expression for modification_boundary_amount1: is_modification * (column16_row11267 * boundary_base - boundary_amount1).
    /*periodic_column/is_modification*/ /*column16_row11267*/ /*periodic_column/boundary_base*/ /*periodic_column/boundary_amount1*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[98] + coefficients[99] * adjustments[13]).
    /*coefficients[98]*/ /*coefficients[99]*/ /*adjustments[13]*/

    // Constraint expression for modification_boundary_vault_id: is_modification * (column14_row255 * boundary_base - boundary_vault_id).
    /*periodic_column/is_modification*/ /*column14_row255*/ /*periodic_column/boundary_base*/ /*periodic_column/boundary_vault_id*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[100] + coefficients[101] * adjustments[13]).
    /*coefficients[100]*/ /*coefficients[101]*/ /*adjustments[13]*/

    // Constraint expression for settlement_state_transition/merkle_update/side_bit_extraction/bit: settlement_state_transition__merkle_update__side_bit_extraction__bit_0 * settlement_state_transition__merkle_update__side_bit_extraction__bit_0 - settlement_state_transition__merkle_update__side_bit_extraction__bit_0.
    /*intermediate_value/settlement_state_transition/merkle_update/side_bit_extraction/bit_0*/ /*intermediate_value/settlement_state_transition/merkle_update/side_bit_extraction/bit_0*/ /*intermediate_value/settlement_state_transition/merkle_update/side_bit_extraction/bit_0*/

    // Numerator: point^(trace_length / 32768) - trace_generator^(63 * trace_length / 64).
    // val *= numerators[6].
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[6].

    // res += val * (coefficients[102] + coefficients[103] * adjustments[14]).
    /*coefficients[102]*/ /*coefficients[103]*/ /*adjustments[14]*/

    // Constraint expression for settlement_state_transition/merkle_update/side_bit_extraction/zero: column14_row511.
    /*column14_row511*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 32768) - trace_generator^(63 * trace_length / 64).
    // val *= denominator_invs[14].

    // res += val * (coefficients[104] + coefficients[105] * adjustments[15]).
    /*coefficients[104]*/ /*coefficients[105]*/ /*adjustments[15]*/

    // Constraint expression for settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/booleanity_test: settlement_state_transition__merkle_update__prev_authentication__hashes__ec_subset_sum__bit * (settlement_state_transition__merkle_update__prev_authentication__hashes__ec_subset_sum__bit - 1).
    /*intermediate_value/settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/bit*/ /*intermediate_value/settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/bit*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[3].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[8].

    // res += val * (coefficients[106] + coefficients[107] * adjustments[7]).
    /*coefficients[106]*/ /*coefficients[107]*/ /*adjustments[7]*/

    // Constraint expression for settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/bit_extraction_end: column11_row0.
    /*column11_row0*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 256) - trace_generator^(63 * trace_length / 64).
    // val *= denominator_invs[9].

    // res += val * (coefficients[108] + coefficients[109] * adjustments[8]).
    /*coefficients[108]*/ /*coefficients[109]*/ /*adjustments[8]*/

    // Constraint expression for settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/zeros_tail: column11_row0.
    /*column11_row0*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= denominator_invs[10].

    // res += val * (coefficients[110] + coefficients[111] * adjustments[8]).
    /*coefficients[110]*/ /*coefficients[111]*/ /*adjustments[8]*/

    // Constraint expression for settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/add_points/slope: settlement_state_transition__merkle_update__prev_authentication__hashes__ec_subset_sum__bit * (column9_row0 - settlement_merkle_hash_points__y) - column10_row0 * (column8_row0 - settlement_merkle_hash_points__x).
    /*intermediate_value/settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/bit*/ /*column9_row0*/ /*periodic_column/settlement_merkle_hash_points/y*/ /*column10_row0*/ /*column8_row0*/ /*periodic_column/settlement_merkle_hash_points/x*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[3].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[8].

    // res += val * (coefficients[112] + coefficients[113] * adjustments[7]).
    /*coefficients[112]*/ /*coefficients[113]*/ /*adjustments[7]*/

    // Constraint expression for settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/add_points/x: column10_row0 * column10_row0 - settlement_state_transition__merkle_update__prev_authentication__hashes__ec_subset_sum__bit * (column8_row0 + settlement_merkle_hash_points__x + column8_row1).
    /*column10_row0*/ /*column10_row0*/ /*intermediate_value/settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/bit*/ /*column8_row0*/ /*periodic_column/settlement_merkle_hash_points/x*/ /*column8_row1*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[3].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[8].

    // res += val * (coefficients[114] + coefficients[115] * adjustments[7]).
    /*coefficients[114]*/ /*coefficients[115]*/ /*adjustments[7]*/

    // Constraint expression for settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/add_points/y: settlement_state_transition__merkle_update__prev_authentication__hashes__ec_subset_sum__bit * (column9_row0 + column9_row1) - column10_row0 * (column8_row0 - column8_row1).
    /*intermediate_value/settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/bit*/ /*column9_row0*/ /*column9_row1*/ /*column10_row0*/ /*column8_row0*/ /*column8_row1*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[3].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[8].

    // res += val * (coefficients[116] + coefficients[117] * adjustments[7]).
    /*coefficients[116]*/ /*coefficients[117]*/ /*adjustments[7]*/

    // Constraint expression for settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/copy_point/x: settlement_state_transition__merkle_update__prev_authentication__hashes__ec_subset_sum__bit_neg * (column8_row1 - column8_row0).
    /*intermediate_value/settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/bit_neg*/ /*column8_row1*/ /*column8_row0*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[3].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[8].

    // res += val * (coefficients[118] + coefficients[119] * adjustments[7]).
    /*coefficients[118]*/ /*coefficients[119]*/ /*adjustments[7]*/

    // Constraint expression for settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/copy_point/y: settlement_state_transition__merkle_update__prev_authentication__hashes__ec_subset_sum__bit_neg * (column9_row1 - column9_row0).
    /*intermediate_value/settlement_state_transition/merkle_update/prev_authentication/hashes/ec_subset_sum/bit_neg*/ /*column9_row1*/ /*column9_row0*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[3].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[8].

    // res += val * (coefficients[120] + coefficients[121] * adjustments[7]).
    /*coefficients[120]*/ /*coefficients[121]*/ /*adjustments[7]*/

    // Constraint expression for settlement_state_transition/merkle_update/prev_authentication/hashes/copy_point/x: column8_row256 - column8_row255.
    /*column8_row256*/ /*column8_row255*/

    // Numerator: point^(trace_length / 512) - trace_generator^(trace_length / 2).
    // val *= numerators[4].
    // Denominator: point^(trace_length / 256) - 1.
    // val *= denominator_invs[11].

    // res += val * (coefficients[122] + coefficients[123] * adjustments[9]).
    /*coefficients[122]*/ /*coefficients[123]*/ /*adjustments[9]*/

    // Constraint expression for settlement_state_transition/merkle_update/prev_authentication/hashes/copy_point/y: column9_row256 - column9_row255.
    /*column9_row256*/ /*column9_row255*/

    // Numerator: point^(trace_length / 512) - trace_generator^(trace_length / 2).
    // val *= numerators[4].
    // Denominator: point^(trace_length / 256) - 1.
    // val *= denominator_invs[11].

    // res += val * (coefficients[124] + coefficients[125] * adjustments[9]).
    /*coefficients[124]*/ /*coefficients[125]*/ /*adjustments[9]*/

    // Constraint expression for settlement_state_transition/merkle_update/prev_authentication/hashes/init/x: column8_row0 - shift_point.x.
    /*column8_row0*/ /*shift_point.x*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[6].

    // res += val * (coefficients[126] + coefficients[127] * adjustments[10]).
    /*coefficients[126]*/ /*coefficients[127]*/ /*adjustments[10]*/

    // Constraint expression for settlement_state_transition/merkle_update/prev_authentication/hashes/init/y: column9_row0 - shift_point.y.
    /*column9_row0*/ /*shift_point.y*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[6].

    // res += val * (coefficients[128] + coefficients[129] * adjustments[10]).
    /*coefficients[128]*/ /*coefficients[129]*/ /*adjustments[10]*/

    // Constraint expression for settlement_state_transition/merkle_update/prev_authentication/copy_prev_to_left: (1 - settlement_state_transition__merkle_update__side_bit_extraction__bit_1) * (column8_row511 - column11_row512).
    /*intermediate_value/settlement_state_transition/merkle_update/side_bit_extraction/bit_1*/ /*column8_row511*/ /*column11_row512*/

    // Numerator: (point^(trace_length / 32768) - trace_generator^(63 * trace_length / 64)) * (point^(trace_length / 32768) - trace_generator^(31 * trace_length / 32)).
    // val *= numerators[7].
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[6].

    // res += val * (coefficients[130] + coefficients[131] * adjustments[16]).
    /*coefficients[130]*/ /*coefficients[131]*/ /*adjustments[16]*/

    // Constraint expression for settlement_state_transition/merkle_update/prev_authentication/copy_prev_to_right: settlement_state_transition__merkle_update__side_bit_extraction__bit_1 * (column8_row511 - column11_row768).
    /*intermediate_value/settlement_state_transition/merkle_update/side_bit_extraction/bit_1*/ /*column8_row511*/ /*column11_row768*/

    // Numerator: (point^(trace_length / 32768) - trace_generator^(63 * trace_length / 64)) * (point^(trace_length / 32768) - trace_generator^(31 * trace_length / 32)).
    // val *= numerators[7].
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[6].

    // res += val * (coefficients[132] + coefficients[133] * adjustments[16]).
    /*coefficients[132]*/ /*coefficients[133]*/ /*adjustments[16]*/

    // Constraint expression for settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/booleanity_test: settlement_state_transition__merkle_update__new_authentication__hashes__ec_subset_sum__bit * (settlement_state_transition__merkle_update__new_authentication__hashes__ec_subset_sum__bit - 1).
    /*intermediate_value/settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/bit*/ /*intermediate_value/settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/bit*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[3].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[8].

    // res += val * (coefficients[134] + coefficients[135] * adjustments[7]).
    /*coefficients[134]*/ /*coefficients[135]*/ /*adjustments[7]*/

    // Constraint expression for settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/bit_extraction_end: column15_row0.
    /*column15_row0*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 256) - trace_generator^(63 * trace_length / 64).
    // val *= denominator_invs[9].

    // res += val * (coefficients[136] + coefficients[137] * adjustments[8]).
    /*coefficients[136]*/ /*coefficients[137]*/ /*adjustments[8]*/

    // Constraint expression for settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/zeros_tail: column15_row0.
    /*column15_row0*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= denominator_invs[10].

    // res += val * (coefficients[138] + coefficients[139] * adjustments[8]).
    /*coefficients[138]*/ /*coefficients[139]*/ /*adjustments[8]*/

    // Constraint expression for settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/add_points/slope: settlement_state_transition__merkle_update__new_authentication__hashes__ec_subset_sum__bit * (column13_row0 - settlement_merkle_hash_points__y) - column14_row0 * (column12_row0 - settlement_merkle_hash_points__x).
    /*intermediate_value/settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/bit*/ /*column13_row0*/ /*periodic_column/settlement_merkle_hash_points/y*/ /*column14_row0*/ /*column12_row0*/ /*periodic_column/settlement_merkle_hash_points/x*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[3].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[8].

    // res += val * (coefficients[140] + coefficients[141] * adjustments[7]).
    /*coefficients[140]*/ /*coefficients[141]*/ /*adjustments[7]*/

    // Constraint expression for settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/add_points/x: column14_row0 * column14_row0 - settlement_state_transition__merkle_update__new_authentication__hashes__ec_subset_sum__bit * (column12_row0 + settlement_merkle_hash_points__x + column12_row1).
    /*column14_row0*/ /*column14_row0*/ /*intermediate_value/settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/bit*/ /*column12_row0*/ /*periodic_column/settlement_merkle_hash_points/x*/ /*column12_row1*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[3].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[8].

    // res += val * (coefficients[142] + coefficients[143] * adjustments[7]).
    /*coefficients[142]*/ /*coefficients[143]*/ /*adjustments[7]*/

    // Constraint expression for settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/add_points/y: settlement_state_transition__merkle_update__new_authentication__hashes__ec_subset_sum__bit * (column13_row0 + column13_row1) - column14_row0 * (column12_row0 - column12_row1).
    /*intermediate_value/settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/bit*/ /*column13_row0*/ /*column13_row1*/ /*column14_row0*/ /*column12_row0*/ /*column12_row1*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[3].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[8].

    // res += val * (coefficients[144] + coefficients[145] * adjustments[7]).
    /*coefficients[144]*/ /*coefficients[145]*/ /*adjustments[7]*/

    // Constraint expression for settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/copy_point/x: settlement_state_transition__merkle_update__new_authentication__hashes__ec_subset_sum__bit_neg * (column12_row1 - column12_row0).
    /*intermediate_value/settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/bit_neg*/ /*column12_row1*/ /*column12_row0*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[3].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[8].

    // res += val * (coefficients[146] + coefficients[147] * adjustments[7]).
    /*coefficients[146]*/ /*coefficients[147]*/ /*adjustments[7]*/

    // Constraint expression for settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/copy_point/y: settlement_state_transition__merkle_update__new_authentication__hashes__ec_subset_sum__bit_neg * (column13_row1 - column13_row0).
    /*intermediate_value/settlement_state_transition/merkle_update/new_authentication/hashes/ec_subset_sum/bit_neg*/ /*column13_row1*/ /*column13_row0*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[3].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[8].

    // res += val * (coefficients[148] + coefficients[149] * adjustments[7]).
    /*coefficients[148]*/ /*coefficients[149]*/ /*adjustments[7]*/

    // Constraint expression for settlement_state_transition/merkle_update/new_authentication/hashes/copy_point/x: column12_row256 - column12_row255.
    /*column12_row256*/ /*column12_row255*/

    // Numerator: point^(trace_length / 512) - trace_generator^(trace_length / 2).
    // val *= numerators[4].
    // Denominator: point^(trace_length / 256) - 1.
    // val *= denominator_invs[11].

    // res += val * (coefficients[150] + coefficients[151] * adjustments[9]).
    /*coefficients[150]*/ /*coefficients[151]*/ /*adjustments[9]*/

    // Constraint expression for settlement_state_transition/merkle_update/new_authentication/hashes/copy_point/y: column13_row256 - column13_row255.
    /*column13_row256*/ /*column13_row255*/

    // Numerator: point^(trace_length / 512) - trace_generator^(trace_length / 2).
    // val *= numerators[4].
    // Denominator: point^(trace_length / 256) - 1.
    // val *= denominator_invs[11].

    // res += val * (coefficients[152] + coefficients[153] * adjustments[9]).
    /*coefficients[152]*/ /*coefficients[153]*/ /*adjustments[9]*/

    // Constraint expression for settlement_state_transition/merkle_update/new_authentication/hashes/init/x: column12_row0 - shift_point.x.
    /*column12_row0*/ /*shift_point.x*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[6].

    // res += val * (coefficients[154] + coefficients[155] * adjustments[10]).
    /*coefficients[154]*/ /*coefficients[155]*/ /*adjustments[10]*/

    // Constraint expression for settlement_state_transition/merkle_update/new_authentication/hashes/init/y: column13_row0 - shift_point.y.
    /*column13_row0*/ /*shift_point.y*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[6].

    // res += val * (coefficients[156] + coefficients[157] * adjustments[10]).
    /*coefficients[156]*/ /*coefficients[157]*/ /*adjustments[10]*/

    // Constraint expression for settlement_state_transition/merkle_update/new_authentication/copy_prev_to_left: (1 - settlement_state_transition__merkle_update__side_bit_extraction__bit_1) * (column12_row511 - column15_row512).
    /*intermediate_value/settlement_state_transition/merkle_update/side_bit_extraction/bit_1*/ /*column12_row511*/ /*column15_row512*/

    // Numerator: (point^(trace_length / 32768) - trace_generator^(63 * trace_length / 64)) * (point^(trace_length / 32768) - trace_generator^(31 * trace_length / 32)).
    // val *= numerators[7].
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[6].

    // res += val * (coefficients[158] + coefficients[159] * adjustments[16]).
    /*coefficients[158]*/ /*coefficients[159]*/ /*adjustments[16]*/

    // Constraint expression for settlement_state_transition/merkle_update/new_authentication/copy_prev_to_right: settlement_state_transition__merkle_update__side_bit_extraction__bit_1 * (column12_row511 - column15_row768).
    /*intermediate_value/settlement_state_transition/merkle_update/side_bit_extraction/bit_1*/ /*column12_row511*/ /*column15_row768*/

    // Numerator: (point^(trace_length / 32768) - trace_generator^(63 * trace_length / 64)) * (point^(trace_length / 32768) - trace_generator^(31 * trace_length / 32)).
    // val *= numerators[7].
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[6].

    // res += val * (coefficients[160] + coefficients[161] * adjustments[16]).
    /*coefficients[160]*/ /*coefficients[161]*/ /*adjustments[16]*/

    // Constraint expression for settlement_state_transition/merkle_update/same_siblings: settlement_state_transition__merkle_update__prev_authentication__sibling_0 - settlement_state_transition__merkle_update__new_authentication__sibling_0.
    /*intermediate_value/settlement_state_transition/merkle_update/prev_authentication/sibling_0*/ /*intermediate_value/settlement_state_transition/merkle_update/new_authentication/sibling_0*/

    // Numerator: point^(trace_length / 32768) - trace_generator^(63 * trace_length / 64).
    // val *= numerators[6].
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[6].

    // res += val * (coefficients[162] + coefficients[163] * adjustments[14]).
    /*coefficients[162]*/ /*coefficients[163]*/ /*adjustments[14]*/

    // Constraint expression for settlement_state_transition/merkle_set_prev_leaf: settlement_state_transition__merkle_update__prev_authentication__leaf_0 - column17_row16368.
    /*intermediate_value/settlement_state_transition/merkle_update/prev_authentication/leaf_0*/ /*column17_row16368*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 32768) - 1.
    // val *= denominator_invs[15].

    // res += val * (coefficients[164] + coefficients[165] * adjustments[17]).
    /*coefficients[164]*/ /*coefficients[165]*/ /*adjustments[17]*/

    // Constraint expression for settlement_state_transition/merkle_set_new_leaf: settlement_state_transition__merkle_update__new_authentication__leaf_0 - column17_row32752.
    /*intermediate_value/settlement_state_transition/merkle_update/new_authentication/leaf_0*/ /*column17_row32752*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 32768) - 1.
    // val *= denominator_invs[15].

    // res += val * (coefficients[166] + coefficients[167] * adjustments[17]).
    /*coefficients[166]*/ /*coefficients[167]*/ /*adjustments[17]*/

    // Constraint expression for settlement_state_transition/set_prev_root: is_settlement * (column8_row32255 - column10_row14847).
    /*periodic_column/is_settlement*/ /*column8_row32255*/ /*column10_row14847*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[168] + coefficients[169] * adjustments[18]).
    /*coefficients[168]*/ /*coefficients[169]*/ /*adjustments[18]*/

    // Constraint expression for settlement_state_transition/root_consistency: is_settlement * (column8_row65023 - column12_row32255).
    /*periodic_column/is_settlement*/ /*column8_row65023*/ /*column12_row32255*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[170] + coefficients[171] * adjustments[18]).
    /*coefficients[170]*/ /*coefficients[171]*/ /*adjustments[18]*/

    // Constraint expression for settlement_state_transition/set_new_root: is_settlement * (column12_row65023 - column10_row47615).
    /*periodic_column/is_settlement*/ /*column12_row65023*/ /*column10_row47615*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[172] + coefficients[173] * adjustments[18]).
    /*coefficients[172]*/ /*coefficients[173]*/ /*adjustments[18]*/

    // Constraint expression for settlement_state_transition/dont_change_if_modification: is_modification * (column10_row14847 - column10_row47615).
    /*periodic_column/is_modification*/ /*column10_row14847*/ /*column10_row47615*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[174] + coefficients[175] * adjustments[19]).
    /*coefficients[174]*/ /*coefficients[175]*/ /*adjustments[19]*/

    // Constraint expression for amounts_range_check/bit: amounts_range_check__bit_0 * amounts_range_check__bit_0 - amounts_range_check__bit_0.
    /*intermediate_value/amounts_range_check/bit_0*/ /*intermediate_value/amounts_range_check/bit_0*/ /*intermediate_value/amounts_range_check/bit_0*/

    // Numerator: point^(trace_length / 4096) - trace_generator^(63 * trace_length / 64).
    // val *= numerators[8].
    // Denominator: point^(trace_length / 64) - 1.
    // val *= denominator_invs[16].

    // res += val * (coefficients[176] + coefficients[177] * adjustments[20]).
    /*coefficients[176]*/ /*coefficients[177]*/ /*adjustments[20]*/

    // Constraint expression for amounts_range_check/zero: column17_row0.
    /*column17_row0*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 4096) - trace_generator^(63 * trace_length / 64).
    // val *= denominator_invs[17].

    // res += val * (coefficients[178] + coefficients[179] * adjustments[4]).
    /*coefficients[178]*/ /*coefficients[179]*/ /*adjustments[4]*/

    // Constraint expression for total_token_a_not_changed: is_settlement * (column16_row3075 + column16_row19459 - (column16_row11267 + column16_row27651)).
    /*periodic_column/is_settlement*/ /*column16_row3075*/ /*column16_row19459*/ /*column16_row11267*/ /*column16_row27651*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[180] + coefficients[181] * adjustments[18]).
    /*coefficients[180]*/ /*coefficients[181]*/ /*adjustments[18]*/

    // Constraint expression for total_token_b_not_changed: is_settlement * (column16_row35843 + column16_row52227 - (column16_row44035 + column16_row60419)).
    /*periodic_column/is_settlement*/ /*column16_row35843*/ /*column16_row52227*/ /*column16_row44035*/ /*column16_row60419*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[182] + coefficients[183] * adjustments[18]).
    /*coefficients[182]*/ /*coefficients[183]*/ /*adjustments[18]*/

    // Constraint expression for party_a_fulfilled_amount: is_settlement * (column17_row32752 - (column17_row16368 + column17_row8192)).
    /*periodic_column/is_settlement*/ /*column17_row32752*/ /*column17_row16368*/ /*column17_row8192*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[184] + coefficients[185] * adjustments[18]).
    /*coefficients[184]*/ /*coefficients[185]*/ /*adjustments[18]*/

    // Constraint expression for party_b_fulfilled_amount: is_settlement * (column17_row65520 - (column17_row49136 + column17_row40960)).
    /*periodic_column/is_settlement*/ /*column17_row65520*/ /*column17_row49136*/ /*column17_row40960*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[186] + coefficients[187] * adjustments[18]).
    /*coefficients[186]*/ /*coefficients[187]*/ /*adjustments[18]*/

    // Constraint expression for amount_a_range_check_input: (column17_row8192 + column16_row11267 - column16_row3075) * is_settlement.
    /*column17_row8192*/ /*column16_row11267*/ /*column16_row3075*/ /*periodic_column/is_settlement*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[188] + coefficients[189] * adjustments[18]).
    /*coefficients[188]*/ /*coefficients[189]*/ /*adjustments[18]*/

    // Constraint expression for amount_b_range_check_input: (column17_row40960 + column16_row44035 - column16_row35843) * is_settlement.
    /*column17_row40960*/ /*column16_row44035*/ /*column16_row35843*/ /*periodic_column/is_settlement*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[190] + coefficients[191] * adjustments[18]).
    /*coefficients[190]*/ /*coefficients[191]*/ /*adjustments[18]*/

    // Constraint expression for amounts_range_check_inputs: column17_row0 - column16_row11267.
    /*column17_row0*/ /*column16_row11267*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 16384) - 1.
    // val *= denominator_invs[12].

    // res += val * (coefficients[192] + coefficients[193] * adjustments[6]).
    /*coefficients[192]*/ /*coefficients[193]*/ /*adjustments[6]*/

    // Constraint expression for ratio_party_a: column17_row40960 * column17_row4096 - (column17_row8192 * column17_row36864 + column17_row12288 + column17_row28672 * amount_shift).
    /*column17_row40960*/ /*column17_row4096*/ /*column17_row8192*/ /*column17_row36864*/ /*column17_row12288*/ /*column17_row28672*/ /*amount_shift*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[194] + coefficients[195] * adjustments[21]).
    /*coefficients[194]*/ /*coefficients[195]*/ /*adjustments[21]*/

    // Constraint expression for ratio_party_b: column17_row8192 * column17_row53248 - (column17_row40960 * column17_row20480 + column17_row45056 + column17_row61440 * amount_shift).
    /*column17_row8192*/ /*column17_row53248*/ /*column17_row40960*/ /*column17_row20480*/ /*column17_row45056*/ /*column17_row61440*/ /*amount_shift*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[196] + coefficients[197] * adjustments[21]).
    /*coefficients[196]*/ /*coefficients[197]*/ /*adjustments[21]*/

    // Constraint expression for capacity_party_a: column17_row24576 + column17_row32752 - column17_row4096.
    /*column17_row24576*/ /*column17_row32752*/ /*column17_row4096*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[198] + coefficients[199] * adjustments[22]).
    /*coefficients[198]*/ /*coefficients[199]*/ /*adjustments[22]*/

    // Constraint expression for capacity_party_b: column17_row57344 + column17_row65520 - column17_row53248.
    /*column17_row57344*/ /*column17_row65520*/ /*column17_row53248*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[200] + coefficients[201] * adjustments[22]).
    /*coefficients[200]*/ /*coefficients[201]*/ /*adjustments[22]*/

    // Constraint expression for expiration_timestamp_range_check/bit: expiration_timestamp_range_check__bit_0 * expiration_timestamp_range_check__bit_0 - expiration_timestamp_range_check__bit_0.
    /*intermediate_value/expiration_timestamp_range_check/bit_0*/ /*intermediate_value/expiration_timestamp_range_check/bit_0*/ /*intermediate_value/expiration_timestamp_range_check/bit_0*/

    // Numerator: point^(trace_length / 16384) - trace_generator^(31 * trace_length / 32).
    // val *= numerators[2].
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[6].

    // res += val * (coefficients[202] + coefficients[203] * adjustments[5]).
    /*coefficients[202]*/ /*coefficients[203]*/ /*adjustments[5]*/

    // Constraint expression for expiration_timestamp_range_check/zero: column10_row255.
    /*column10_row255*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 16384) - trace_generator^(11 * trace_length / 16).
    // val *= denominator_invs[18].

    // res += val * (coefficients[204] + coefficients[205] * adjustments[6]).
    /*coefficients[204]*/ /*coefficients[205]*/ /*adjustments[6]*/

    // Constraint expression for expiration_timestamp_range_check_input: column10_row16639 + global_expiration_timestamp_elm - column10_row255.
    /*column10_row16639*/ /*global_expiration_timestamp_elm*/ /*column10_row255*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 32768) - 1.
    // val *= denominator_invs[15].

    // res += val * (coefficients[206] + coefficients[207] * adjustments[15]).
    /*coefficients[206]*/ /*coefficients[207]*/ /*adjustments[15]*/

    // Constraint expression for nonce_range_check/bit: nonce_range_check__bit_0 * nonce_range_check__bit_0 - nonce_range_check__bit_0.
    /*intermediate_value/nonce_range_check/bit_0*/ /*intermediate_value/nonce_range_check/bit_0*/ /*intermediate_value/nonce_range_check/bit_0*/

    // Numerator: point^(trace_length / 32768) - trace_generator^(31 * trace_length / 32).
    // val *= numerators[9].
    // Denominator: point^(trace_length / 1024) - 1.
    // val *= denominator_invs[3].

    // res += val * (coefficients[208] + coefficients[209] * adjustments[23]).
    /*coefficients[208]*/ /*coefficients[209]*/ /*adjustments[23]*/

    // Constraint expression for nonce_range_check/zero: column16_row1021.
    /*column16_row1021*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 32768) - trace_generator^(31 * trace_length / 32).
    // val *= denominator_invs[19].

    // res += val * (coefficients[210] + coefficients[211] * adjustments[15]).
    /*coefficients[210]*/ /*coefficients[211]*/ /*adjustments[15]*/

    // Constraint expression for is_transfer/bit: column10_row31231 * column10_row31231 - column10_row31231.
    /*column10_row31231*/ /*column10_row31231*/ /*column10_row31231*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[212] + coefficients[213] * adjustments[21]).
    /*coefficients[212]*/ /*coefficients[213]*/ /*adjustments[21]*/

    // Constraint expression for is_transfer/modification: is_modification * (1 - column10_row31231).
    /*periodic_column/is_modification*/ /*column10_row31231*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[214] + coefficients[215] * adjustments[19]).
    /*coefficients[214]*/ /*coefficients[215]*/ /*adjustments[19]*/

    // Constraint expression for transfer/party_a_sold: column17_row8192 * column10_row31231.
    /*column17_row8192*/ /*column10_row31231*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[216] + coefficients[217] * adjustments[21]).
    /*coefficients[216]*/ /*coefficients[217]*/ /*adjustments[21]*/

    // Constraint expression for transfer/party_b_buy: column17_row20480 * column10_row31231.
    /*column17_row20480*/ /*column10_row31231*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[218] + coefficients[219] * adjustments[21]).
    /*coefficients[218]*/ /*coefficients[219]*/ /*adjustments[21]*/

    // Constraint expression for transfer/party_a_sell: (column17_row4096 + 1 - amount_shift) * column10_row31231.
    /*column17_row4096*/ /*amount_shift*/ /*column10_row31231*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[220] + coefficients[221] * adjustments[21]).
    /*coefficients[220]*/ /*coefficients[221]*/ /*adjustments[21]*/

    // Constraint expression for transfer/party_b_exact_transferred: column10_row31231 * (column17_row40960 - column17_row53248).
    /*column10_row31231*/ /*column17_row40960*/ /*column17_row53248*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[222] + coefficients[223] * adjustments[21]).
    /*coefficients[222]*/ /*coefficients[223]*/ /*adjustments[21]*/

    // Constraint expression for sig_verify/doubling_key/slope: sig_verify__doubling_key__x_squared + sig_verify__doubling_key__x_squared + sig_verify__doubling_key__x_squared + sig_config.alpha - (column17_row16 + column17_row16) * column17_row48.
    /*intermediate_value/sig_verify/doubling_key/x_squared*/ /*intermediate_value/sig_verify/doubling_key/x_squared*/ /*intermediate_value/sig_verify/doubling_key/x_squared*/ /*sig_config.alpha*/ /*column17_row16*/ /*column17_row16*/ /*column17_row48*/

    // Numerator: point^(trace_length / 16384) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[10].
    // Denominator: point^(trace_length / 64) - 1.
    // val *= denominator_invs[16].

    // res += val * (coefficients[224] + coefficients[225] * adjustments[24]).
    /*coefficients[224]*/ /*coefficients[225]*/ /*adjustments[24]*/

    // Constraint expression for sig_verify/doubling_key/x: column17_row48 * column17_row48 - (column17_row32 + column17_row32 + column17_row96).
    /*column17_row48*/ /*column17_row48*/ /*column17_row32*/ /*column17_row32*/ /*column17_row96*/

    // Numerator: point^(trace_length / 16384) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[10].
    // Denominator: point^(trace_length / 64) - 1.
    // val *= denominator_invs[16].

    // res += val * (coefficients[226] + coefficients[227] * adjustments[24]).
    /*coefficients[226]*/ /*coefficients[227]*/ /*adjustments[24]*/

    // Constraint expression for sig_verify/doubling_key/y: column17_row16 + column17_row80 - column17_row48 * (column17_row32 - column17_row96).
    /*column17_row16*/ /*column17_row80*/ /*column17_row48*/ /*column17_row32*/ /*column17_row96*/

    // Numerator: point^(trace_length / 16384) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[10].
    // Denominator: point^(trace_length / 64) - 1.
    // val *= denominator_invs[16].

    // res += val * (coefficients[228] + coefficients[229] * adjustments[24]).
    /*coefficients[228]*/ /*coefficients[229]*/ /*adjustments[24]*/

    // Constraint expression for sig_verify/exponentiate_generator/booleanity_test: sig_verify__exponentiate_generator__bit * (sig_verify__exponentiate_generator__bit - 1).
    /*intermediate_value/sig_verify/exponentiate_generator/bit*/ /*intermediate_value/sig_verify/exponentiate_generator/bit*/

    // Numerator: point^(trace_length / 32768) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[11].
    // Denominator: point^(trace_length / 128) - 1.
    // val *= denominator_invs[20].

    // res += val * (coefficients[230] + coefficients[231] * adjustments[25]).
    /*coefficients[230]*/ /*coefficients[231]*/ /*adjustments[25]*/

    // Constraint expression for sig_verify/exponentiate_generator/bit_extraction_end: column17_row84.
    /*column17_row84*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 32768) - trace_generator^(251 * trace_length / 256).
    // val *= denominator_invs[21].

    // res += val * (coefficients[232] + coefficients[233] * adjustments[15]).
    /*coefficients[232]*/ /*coefficients[233]*/ /*adjustments[15]*/

    // Constraint expression for sig_verify/exponentiate_generator/zeros_tail: column17_row84.
    /*column17_row84*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 32768) - trace_generator^(255 * trace_length / 256).
    // val *= denominator_invs[22].

    // res += val * (coefficients[234] + coefficients[235] * adjustments[15]).
    /*coefficients[234]*/ /*coefficients[235]*/ /*adjustments[15]*/

    // Constraint expression for sig_verify/exponentiate_generator/add_points/slope: sig_verify__exponentiate_generator__bit * (column17_row100 - ecdsa_points__y) - column17_row20 * (column17_row36 - ecdsa_points__x).
    /*intermediate_value/sig_verify/exponentiate_generator/bit*/ /*column17_row100*/ /*periodic_column/ecdsa_points/y*/ /*column17_row20*/ /*column17_row36*/ /*periodic_column/ecdsa_points/x*/

    // Numerator: point^(trace_length / 32768) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[11].
    // Denominator: point^(trace_length / 128) - 1.
    // val *= denominator_invs[20].

    // res += val * (coefficients[236] + coefficients[237] * adjustments[25]).
    /*coefficients[236]*/ /*coefficients[237]*/ /*adjustments[25]*/

    // Constraint expression for sig_verify/exponentiate_generator/add_points/x: column17_row20 * column17_row20 - sig_verify__exponentiate_generator__bit * (column17_row36 + ecdsa_points__x + column17_row164).
    /*column17_row20*/ /*column17_row20*/ /*intermediate_value/sig_verify/exponentiate_generator/bit*/ /*column17_row36*/ /*periodic_column/ecdsa_points/x*/ /*column17_row164*/

    // Numerator: point^(trace_length / 32768) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[11].
    // Denominator: point^(trace_length / 128) - 1.
    // val *= denominator_invs[20].

    // res += val * (coefficients[238] + coefficients[239] * adjustments[25]).
    /*coefficients[238]*/ /*coefficients[239]*/ /*adjustments[25]*/

    // Constraint expression for sig_verify/exponentiate_generator/add_points/y: sig_verify__exponentiate_generator__bit * (column17_row100 + column17_row228) - column17_row20 * (column17_row36 - column17_row164).
    /*intermediate_value/sig_verify/exponentiate_generator/bit*/ /*column17_row100*/ /*column17_row228*/ /*column17_row20*/ /*column17_row36*/ /*column17_row164*/

    // Numerator: point^(trace_length / 32768) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[11].
    // Denominator: point^(trace_length / 128) - 1.
    // val *= denominator_invs[20].

    // res += val * (coefficients[240] + coefficients[241] * adjustments[25]).
    /*coefficients[240]*/ /*coefficients[241]*/ /*adjustments[25]*/

    // Constraint expression for sig_verify/exponentiate_generator/add_points/x_diff_inv: column17_row52 * (column17_row36 - ecdsa_points__x) - 1.
    /*column17_row52*/ /*column17_row36*/ /*periodic_column/ecdsa_points/x*/

    // Numerator: point^(trace_length / 32768) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[11].
    // Denominator: point^(trace_length / 128) - 1.
    // val *= denominator_invs[20].

    // res += val * (coefficients[242] + coefficients[243] * adjustments[25]).
    /*coefficients[242]*/ /*coefficients[243]*/ /*adjustments[25]*/

    // Constraint expression for sig_verify/exponentiate_generator/copy_point/x: sig_verify__exponentiate_generator__bit_neg * (column17_row164 - column17_row36).
    /*intermediate_value/sig_verify/exponentiate_generator/bit_neg*/ /*column17_row164*/ /*column17_row36*/

    // Numerator: point^(trace_length / 32768) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[11].
    // Denominator: point^(trace_length / 128) - 1.
    // val *= denominator_invs[20].

    // res += val * (coefficients[244] + coefficients[245] * adjustments[25]).
    /*coefficients[244]*/ /*coefficients[245]*/ /*adjustments[25]*/

    // Constraint expression for sig_verify/exponentiate_generator/copy_point/y: sig_verify__exponentiate_generator__bit_neg * (column17_row228 - column17_row100).
    /*intermediate_value/sig_verify/exponentiate_generator/bit_neg*/ /*column17_row228*/ /*column17_row100*/

    // Numerator: point^(trace_length / 32768) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[11].
    // Denominator: point^(trace_length / 128) - 1.
    // val *= denominator_invs[20].

    // res += val * (coefficients[246] + coefficients[247] * adjustments[25]).
    /*coefficients[246]*/ /*coefficients[247]*/ /*adjustments[25]*/

    // Constraint expression for sig_verify/exponentiate_key/booleanity_test: sig_verify__exponentiate_key__bit * (sig_verify__exponentiate_key__bit - 1).
    /*intermediate_value/sig_verify/exponentiate_key/bit*/ /*intermediate_value/sig_verify/exponentiate_key/bit*/

    // Numerator: point^(trace_length / 16384) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[10].
    // Denominator: point^(trace_length / 64) - 1.
    // val *= denominator_invs[16].

    // res += val * (coefficients[248] + coefficients[249] * adjustments[24]).
    /*coefficients[248]*/ /*coefficients[249]*/ /*adjustments[24]*/

    // Constraint expression for sig_verify/exponentiate_key/bit_extraction_end: column17_row56.
    /*column17_row56*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 16384) - trace_generator^(251 * trace_length / 256).
    // val *= denominator_invs[23].

    // res += val * (coefficients[250] + coefficients[251] * adjustments[6]).
    /*coefficients[250]*/ /*coefficients[251]*/ /*adjustments[6]*/

    // Constraint expression for sig_verify/exponentiate_key/zeros_tail: column17_row56.
    /*column17_row56*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 16384) - trace_generator^(255 * trace_length / 256).
    // val *= denominator_invs[24].

    // res += val * (coefficients[252] + coefficients[253] * adjustments[6]).
    /*coefficients[252]*/ /*coefficients[253]*/ /*adjustments[6]*/

    // Constraint expression for sig_verify/exponentiate_key/add_points/slope: sig_verify__exponentiate_key__bit * (column17_row40 - column17_row16) - column17_row24 * (column17_row8 - column17_row32).
    /*intermediate_value/sig_verify/exponentiate_key/bit*/ /*column17_row40*/ /*column17_row16*/ /*column17_row24*/ /*column17_row8*/ /*column17_row32*/

    // Numerator: point^(trace_length / 16384) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[10].
    // Denominator: point^(trace_length / 64) - 1.
    // val *= denominator_invs[16].

    // res += val * (coefficients[254] + coefficients[255] * adjustments[24]).
    /*coefficients[254]*/ /*coefficients[255]*/ /*adjustments[24]*/

    // Constraint expression for sig_verify/exponentiate_key/add_points/x: column17_row24 * column17_row24 - sig_verify__exponentiate_key__bit * (column17_row8 + column17_row32 + column17_row72).
    /*column17_row24*/ /*column17_row24*/ /*intermediate_value/sig_verify/exponentiate_key/bit*/ /*column17_row8*/ /*column17_row32*/ /*column17_row72*/

    // Numerator: point^(trace_length / 16384) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[10].
    // Denominator: point^(trace_length / 64) - 1.
    // val *= denominator_invs[16].

    // res += val * (coefficients[256] + coefficients[257] * adjustments[24]).
    /*coefficients[256]*/ /*coefficients[257]*/ /*adjustments[24]*/

    // Constraint expression for sig_verify/exponentiate_key/add_points/y: sig_verify__exponentiate_key__bit * (column17_row40 + column17_row104) - column17_row24 * (column17_row8 - column17_row72).
    /*intermediate_value/sig_verify/exponentiate_key/bit*/ /*column17_row40*/ /*column17_row104*/ /*column17_row24*/ /*column17_row8*/ /*column17_row72*/

    // Numerator: point^(trace_length / 16384) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[10].
    // Denominator: point^(trace_length / 64) - 1.
    // val *= denominator_invs[16].

    // res += val * (coefficients[258] + coefficients[259] * adjustments[24]).
    /*coefficients[258]*/ /*coefficients[259]*/ /*adjustments[24]*/

    // Constraint expression for sig_verify/exponentiate_key/add_points/x_diff_inv: column17_row4 * (column17_row8 - column17_row32) - 1.
    /*column17_row4*/ /*column17_row8*/ /*column17_row32*/

    // Numerator: point^(trace_length / 16384) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[10].
    // Denominator: point^(trace_length / 64) - 1.
    // val *= denominator_invs[16].

    // res += val * (coefficients[260] + coefficients[261] * adjustments[24]).
    /*coefficients[260]*/ /*coefficients[261]*/ /*adjustments[24]*/

    // Constraint expression for sig_verify/exponentiate_key/copy_point/x: sig_verify__exponentiate_key__bit_neg * (column17_row72 - column17_row8).
    /*intermediate_value/sig_verify/exponentiate_key/bit_neg*/ /*column17_row72*/ /*column17_row8*/

    // Numerator: point^(trace_length / 16384) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[10].
    // Denominator: point^(trace_length / 64) - 1.
    // val *= denominator_invs[16].

    // res += val * (coefficients[262] + coefficients[263] * adjustments[24]).
    /*coefficients[262]*/ /*coefficients[263]*/ /*adjustments[24]*/

    // Constraint expression for sig_verify/exponentiate_key/copy_point/y: sig_verify__exponentiate_key__bit_neg * (column17_row104 - column17_row40).
    /*intermediate_value/sig_verify/exponentiate_key/bit_neg*/ /*column17_row104*/ /*column17_row40*/

    // Numerator: point^(trace_length / 16384) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[10].
    // Denominator: point^(trace_length / 64) - 1.
    // val *= denominator_invs[16].

    // res += val * (coefficients[264] + coefficients[265] * adjustments[24]).
    /*coefficients[264]*/ /*coefficients[265]*/ /*adjustments[24]*/

    // Constraint expression for sig_verify/init_gen/x: column17_row36 - sig_config.shift_point.x.
    /*column17_row36*/ /*shift_point.x*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 32768) - 1.
    // val *= denominator_invs[15].

    // res += val * (coefficients[266] + coefficients[267] * adjustments[15]).
    /*coefficients[266]*/ /*coefficients[267]*/ /*adjustments[15]*/

    // Constraint expression for sig_verify/init_gen/y: column17_row100 + sig_config.shift_point.y.
    /*column17_row100*/ /*shift_point.y*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 32768) - 1.
    // val *= denominator_invs[15].

    // res += val * (coefficients[268] + coefficients[269] * adjustments[15]).
    /*coefficients[268]*/ /*coefficients[269]*/ /*adjustments[15]*/

    // Constraint expression for sig_verify/init_key/x: column17_row8 - sig_config.shift_point.x.
    /*column17_row8*/ /*shift_point.x*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 16384) - 1.
    // val *= denominator_invs[12].

    // res += val * (coefficients[270] + coefficients[271] * adjustments[6]).
    /*coefficients[270]*/ /*coefficients[271]*/ /*adjustments[6]*/

    // Constraint expression for sig_verify/init_key/y: column17_row40 - sig_config.shift_point.y.
    /*column17_row40*/ /*shift_point.y*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 16384) - 1.
    // val *= denominator_invs[12].

    // res += val * (coefficients[272] + coefficients[273] * adjustments[6]).
    /*coefficients[272]*/ /*coefficients[273]*/ /*adjustments[6]*/

    // Constraint expression for sig_verify/add_results/slope: column17_row32740 - (column17_row16360 + column17_row32692 * (column17_row32676 - column17_row16328)).
    /*column17_row32740*/ /*column17_row16360*/ /*column17_row32692*/ /*column17_row32676*/ /*column17_row16328*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 32768) - 1.
    // val *= denominator_invs[15].

    // res += val * (coefficients[274] + coefficients[275] * adjustments[17]).
    /*coefficients[274]*/ /*coefficients[275]*/ /*adjustments[17]*/

    // Constraint expression for sig_verify/add_results/x: column17_row32692 * column17_row32692 - (column17_row32676 + column17_row16328 + column17_row16416).
    /*column17_row32692*/ /*column17_row32692*/ /*column17_row32676*/ /*column17_row16328*/ /*column17_row16416*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 32768) - 1.
    // val *= denominator_invs[15].

    // res += val * (coefficients[276] + coefficients[277] * adjustments[17]).
    /*coefficients[276]*/ /*coefficients[277]*/ /*adjustments[17]*/

    // Constraint expression for sig_verify/add_results/y: column17_row32740 + column17_row16400 - column17_row32692 * (column17_row32676 - column17_row16416).
    /*column17_row32740*/ /*column17_row16400*/ /*column17_row32692*/ /*column17_row32676*/ /*column17_row16416*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 32768) - 1.
    // val *= denominator_invs[15].

    // res += val * (coefficients[278] + coefficients[279] * adjustments[17]).
    /*coefficients[278]*/ /*coefficients[279]*/ /*adjustments[17]*/

    // Constraint expression for sig_verify/add_results/x_diff_inv: column17_row32660 * (column17_row32676 - column17_row16328) - 1.
    /*column17_row32660*/ /*column17_row32676*/ /*column17_row16328*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 32768) - 1.
    // val *= denominator_invs[15].

    // res += val * (coefficients[280] + coefficients[281] * adjustments[17]).
    /*coefficients[280]*/ /*coefficients[281]*/ /*adjustments[17]*/

    // Constraint expression for sig_verify/extract_r/slope: column17_row32744 + sig_config.shift_point.y - column10_row10751 * (column17_row32712 - sig_config.shift_point.x).
    /*column17_row32744*/ /*shift_point.y*/ /*column10_row10751*/ /*column17_row32712*/ /*shift_point.x*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 32768) - 1.
    // val *= denominator_invs[15].

    // res += val * (coefficients[282] + coefficients[283] * adjustments[17]).
    /*coefficients[282]*/ /*coefficients[283]*/ /*adjustments[17]*/

    // Constraint expression for sig_verify/extract_r/x: column10_row10751 * column10_row10751 - (column17_row32712 + sig_config.shift_point.x + column17_row56).
    /*column10_row10751*/ /*column10_row10751*/ /*column17_row32712*/ /*shift_point.x*/ /*column17_row56*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 32768) - 1.
    // val *= denominator_invs[15].

    // res += val * (coefficients[284] + coefficients[285] * adjustments[17]).
    /*coefficients[284]*/ /*coefficients[285]*/ /*adjustments[17]*/

    // Constraint expression for sig_verify/extract_r/x_diff_inv: column10_row27135 * (column17_row32712 - sig_config.shift_point.x) - 1.
    /*column10_row27135*/ /*column17_row32712*/ /*shift_point.x*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 32768) - 1.
    // val *= denominator_invs[15].

    // res += val * (coefficients[286] + coefficients[287] * adjustments[17]).
    /*coefficients[286]*/ /*coefficients[287]*/ /*adjustments[17]*/

    // Constraint expression for sig_verify/z_nonzero: column17_row84 * column10_row6655 - 1.
    /*column17_row84*/ /*column10_row6655*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 32768) - 1.
    // val *= denominator_invs[15].

    // res += val * (coefficients[288] + coefficients[289] * adjustments[17]).
    /*coefficients[288]*/ /*coefficients[289]*/ /*adjustments[17]*/

    // Constraint expression for sig_verify/r_and_w_nonzero: column17_row56 * column10_row2559 - 1.
    /*column17_row56*/ /*column10_row2559*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 16384) - 1.
    // val *= denominator_invs[12].

    // res += val * (coefficients[290] + coefficients[291] * adjustments[12]).
    /*coefficients[290]*/ /*coefficients[291]*/ /*adjustments[12]*/

    // Constraint expression for sig_verify/q_on_curve/x_squared: column10_row23039 - column17_row32 * column17_row32.
    /*column10_row23039*/ /*column17_row32*/ /*column17_row32*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 32768) - 1.
    // val *= denominator_invs[15].

    // res += val * (coefficients[292] + coefficients[293] * adjustments[17]).
    /*coefficients[292]*/ /*coefficients[293]*/ /*adjustments[17]*/

    // Constraint expression for sig_verify/q_on_curve/on_curve: column17_row16 * column17_row16 - (column17_row32 * column10_row23039 + sig_config.alpha * column17_row32 + sig_config.beta).
    /*column17_row16*/ /*column17_row16*/ /*column17_row32*/ /*column10_row23039*/ /*sig_config.alpha*/ /*column17_row32*/ /*sig_config.beta*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 32768) - 1.
    // val *= denominator_invs[15].

    // res += val * (coefficients[294] + coefficients[295] * adjustments[17]).
    /*coefficients[294]*/ /*coefficients[295]*/ /*adjustments[17]*/

    // Constraint expression for party_a_sig_input_packed: is_settlement * (column16_row7171 - ((party_a_packed_msg__partial * nonce_shift + column16_row1021) * expiration_timestamp_shift + column10_row255)).
    /*periodic_column/is_settlement*/ /*column16_row7171*/ /*intermediate_value/party_a_packed_msg/partial*/ /*nonce_shift*/ /*column16_row1021*/ /*expiration_timestamp_shift*/ /*column10_row255*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[296] + coefficients[297] * adjustments[18]).
    /*coefficients[296]*/ /*coefficients[297]*/ /*adjustments[18]*/

    // Constraint expression for party_b_sig_input_packed: column16_row39939 - ((1 - column10_row31231) * ((party_b_packed_msg__partial * nonce_shift + column16_row33789) * expiration_timestamp_shift + column10_row33023) + column10_row31231 * ((party_b_packed_msg_transfer__partial * nonce_shift + column16_row33789) * expiration_timestamp_shift + column10_row33023)).
    /*column16_row39939*/ /*column10_row31231*/ /*intermediate_value/party_b_packed_msg/partial*/ /*nonce_shift*/ /*column16_row33789*/ /*expiration_timestamp_shift*/ /*column10_row33023*/ /*column10_row31231*/ /*intermediate_value/party_b_packed_msg_transfer/partial*/ /*nonce_shift*/ /*column16_row33789*/ /*expiration_timestamp_shift*/ /*column10_row33023*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[298] + coefficients[299] * adjustments[21]).
    /*coefficients[298]*/ /*coefficients[299]*/ /*adjustments[21]*/

    // Constraint expression for signatures/party_b_hash_sec_msg: column16_row37891 - (column10_row31231 * column10_row63999 + (1 - column10_row31231) * column16_row4099).
    /*column16_row37891*/ /*column10_row31231*/ /*column10_row63999*/ /*column10_row31231*/ /*column16_row4099*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[300] + coefficients[301] * adjustments[21]).
    /*coefficients[300]*/ /*coefficients[301]*/ /*adjustments[21]*/

    // Constraint expression for signatures/copy_token_b: column16_row5123 - column16_row36867.
    /*column16_row5123*/ /*column16_row36867*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[302] + coefficients[303] * adjustments[22]).
    /*coefficients[302]*/ /*coefficients[303]*/ /*adjustments[22]*/

    // Constraint expression for copy_signature_input_party_a: (1 - column10_row31231) * (column16_row8188 - column17_row84).
    /*column10_row31231*/ /*column16_row8188*/ /*column17_row84*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[304] + coefficients[305] * adjustments[21]).
    /*coefficients[304]*/ /*coefficients[305]*/ /*adjustments[21]*/

    // Constraint expression for copy_signature_input_party_b: is_settlement * (column16_row40956 - column17_row32852).
    /*periodic_column/is_settlement*/ /*column16_row40956*/ /*column17_row32852*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[306] + coefficients[307] * adjustments[18]).
    /*coefficients[306]*/ /*coefficients[307]*/ /*adjustments[18]*/

    // Constraint expression for message_hash_determines_order_id_party_a: column14_row511 - (1 - column10_row31231) * column17_row24148.
    /*column14_row511*/ /*column10_row31231*/ /*column17_row24148*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[308] + coefficients[309] * adjustments[21]).
    /*coefficients[308]*/ /*coefficients[309]*/ /*adjustments[21]*/

    // Constraint expression for message_hash_determines_order_id_party_b: is_settlement * (column14_row33279 - column17_row56916).
    /*periodic_column/is_settlement*/ /*column14_row33279*/ /*column17_row56916*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[310] + coefficients[311] * adjustments[18]).
    /*coefficients[310]*/ /*coefficients[311]*/ /*adjustments[18]*/

    // Constraint expression for party_a_public_key_copy: (1 - column10_row31231) * (column17_row32 - column10_row63999).
    /*column10_row31231*/ /*column17_row32*/ /*column10_row63999*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[312] + coefficients[313] * adjustments[21]).
    /*coefficients[312]*/ /*coefficients[313]*/ /*adjustments[21]*/

    // Constraint expression for handle_empty_vault/consistency_key_change0: is_settlement * (column10_row63999 - column17_row16324).
    /*periodic_column/is_settlement*/ /*column10_row63999*/ /*column17_row16324*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[314] + coefficients[315] * adjustments[18]).
    /*coefficients[314]*/ /*coefficients[315]*/ /*adjustments[18]*/

    // Constraint expression for handle_empty_vault/consistency_token_change0: is_settlement * (column16_row4099 - column17_row16344).
    /*periodic_column/is_settlement*/ /*column16_row4099*/ /*column17_row16344*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[316] + coefficients[317] * adjustments[18]).
    /*coefficients[316]*/ /*coefficients[317]*/ /*adjustments[18]*/

    // Constraint expression for handle_empty_vault/consistency_key_change3: is_settlement * (column10_row63999 - column17_row65476).
    /*periodic_column/is_settlement*/ /*column10_row63999*/ /*column17_row65476*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[318] + coefficients[319] * adjustments[18]).
    /*coefficients[318]*/ /*coefficients[319]*/ /*adjustments[18]*/

    // Constraint expression for handle_empty_vault/consistency_token_change3: is_settlement * (column16_row5123 - column17_row65496).
    /*periodic_column/is_settlement*/ /*column16_row5123*/ /*column17_row65496*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[320] + coefficients[321] * adjustments[18]).
    /*coefficients[320]*/ /*coefficients[321]*/ /*adjustments[18]*/

    // Constraint expression for handle_empty_vault/consistency_key_change1: is_settlement * (column17_row32800 - column17_row32708).
    /*periodic_column/is_settlement*/ /*column17_row32800*/ /*column17_row32708*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[322] + coefficients[323] * adjustments[18]).
    /*coefficients[322]*/ /*coefficients[323]*/ /*adjustments[18]*/

    // Constraint expression for handle_empty_vault/consistency_token_change1: is_settlement * (column16_row4099 - column17_row32728).
    /*periodic_column/is_settlement*/ /*column16_row4099*/ /*column17_row32728*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[324] + coefficients[325] * adjustments[18]).
    /*coefficients[324]*/ /*coefficients[325]*/ /*adjustments[18]*/

    // Constraint expression for handle_empty_vault/consistency_key_change2: is_settlement * (column17_row32800 - column17_row49092).
    /*periodic_column/is_settlement*/ /*column17_row32800*/ /*column17_row49092*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[326] + coefficients[327] * adjustments[18]).
    /*coefficients[326]*/ /*coefficients[327]*/ /*adjustments[18]*/

    // Constraint expression for handle_empty_vault/consistency_token_change2: is_settlement * (column16_row5123 - column17_row49112).
    /*periodic_column/is_settlement*/ /*column16_row5123*/ /*column17_row49112*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[328] + coefficients[329] * adjustments[18]).
    /*coefficients[328]*/ /*coefficients[329]*/ /*adjustments[18]*/

    // Constraint expression for handle_empty_vault/vault_empty/empty_vault_booleanity: column10_row511 * (1 - column10_row511).
    /*column10_row511*/ /*column10_row511*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 8192) - 1.
    // val *= denominator_invs[25].

    // res += val * (coefficients[330] + coefficients[331] * adjustments[26]).
    /*coefficients[330]*/ /*coefficients[331]*/ /*adjustments[26]*/

    // Constraint expression for handle_empty_vault/vault_empty/amount_zero_when_empty: column10_row511 * column16_row3075.
    /*column10_row511*/ /*column16_row3075*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 8192) - 1.
    // val *= denominator_invs[25].

    // res += val * (coefficients[332] + coefficients[333] * adjustments[26]).
    /*coefficients[332]*/ /*coefficients[333]*/ /*adjustments[26]*/

    // Constraint expression for handle_empty_vault/vault_empty/amount_inv_zero_when_empty: column10_row511 * column10_row4607.
    /*column10_row511*/ /*column10_row4607*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 8192) - 1.
    // val *= denominator_invs[25].

    // res += val * (coefficients[334] + coefficients[335] * adjustments[26]).
    /*coefficients[334]*/ /*coefficients[335]*/ /*adjustments[26]*/

    // Constraint expression for handle_empty_vault/vault_empty/empty_when_amount_zero: column16_row3075 * column10_row4607 + column10_row511 - 1.
    /*column16_row3075*/ /*column10_row4607*/ /*column10_row511*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 8192) - 1.
    // val *= denominator_invs[25].

    // res += val * (coefficients[336] + coefficients[337] * adjustments[26]).
    /*coefficients[336]*/ /*coefficients[337]*/ /*adjustments[26]*/

    // Constraint expression for handle_empty_vault/consistency_key_stage0: (1 - column10_row511) * column17_row16324 - column16_row3.
    /*column10_row511*/ /*column17_row16324*/ /*column16_row3*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 16384) - 1.
    // val *= denominator_invs[12].

    // res += val * (coefficients[338] + coefficients[339] * adjustments[12]).
    /*coefficients[338]*/ /*coefficients[339]*/ /*adjustments[12]*/

    // Constraint expression for handle_empty_vault/consistency_token_stage0: (1 - column10_row511) * column17_row16344 - column16_row1027.
    /*column10_row511*/ /*column17_row16344*/ /*column16_row1027*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 16384) - 1.
    // val *= denominator_invs[12].

    // res += val * (coefficients[340] + coefficients[341] * adjustments[12]).
    /*coefficients[340]*/ /*coefficients[341]*/ /*adjustments[12]*/

    // Constraint expression for handle_empty_vault/consistency_key_stage1: (1 - column10_row8703) * column17_row16324 - column16_row8195.
    /*column10_row8703*/ /*column17_row16324*/ /*column16_row8195*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 16384) - 1.
    // val *= denominator_invs[12].

    // res += val * (coefficients[342] + coefficients[343] * adjustments[12]).
    /*coefficients[342]*/ /*coefficients[343]*/ /*adjustments[12]*/

    // Constraint expression for handle_empty_vault/consistency_token_stage1: (1 - column10_row8703) * column17_row16344 - column16_row9219.
    /*column10_row8703*/ /*column17_row16344*/ /*column16_row9219*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 16384) - 1.
    // val *= denominator_invs[12].

    // res += val * (coefficients[344] + coefficients[345] * adjustments[12]).
    /*coefficients[344]*/ /*coefficients[345]*/ /*adjustments[12]*/

    // Constraint expression for initial_vaults_root: column0_row_expr0 - initial_vaults_root.
    /*column0_row_expr0*/ /*initial_vaults_root*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point - 1.
    // val *= denominator_invs[26].

    // res += val * (coefficients[346] + coefficients[347] * adjustments[27]).
    /*coefficients[346]*/ /*coefficients[347]*/ /*adjustments[27]*/

    // Constraint expression for initial_settlement_root: column10_row14847 - initial_settlement_root.
    /*column10_row14847*/ /*initial_settlement_root*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point - 1.
    // val *= denominator_invs[26].

    // res += val * (coefficients[348] + coefficients[349] * adjustments[27]).
    /*coefficients[348]*/ /*coefficients[349]*/ /*adjustments[27]*/

    // Constraint expression for final_vaults_root: column4_row_expr1 - final_vaults_root.
    /*column4_row_expr1*/ /*final_vaults_root*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point - trace_generator^(65536 * (n_transactions - 1)).
    // val *= denominator_invs[27].

    // res += val * (coefficients[350] + coefficients[351] * adjustments[27]).
    /*coefficients[350]*/ /*coefficients[351]*/ /*adjustments[27]*/

    // Constraint expression for final_settlement_root: column10_row47615 - final_settlement_root.
    /*column10_row47615*/ /*final_settlement_root*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point - trace_generator^(65536 * (n_transactions - 1)).
    // val *= denominator_invs[27].

    // res += val * (coefficients[352] + coefficients[353] * adjustments[27]).
    /*coefficients[352]*/ /*coefficients[353]*/ /*adjustments[27]*/

    // Constraint expression for copy_merkle_roots: column4_row_expr0 - column0_row_expr2.
    /*column4_row_expr0*/ /*column0_row_expr2*/

    // Numerator: point - trace_generator^(65536 * (trace_length / 65536 - 1) + 49152).
    // val *= numerators[12].
    // Denominator: point^(trace_length / 16384) - 1.
    // val *= denominator_invs[12].

    // res += val * (coefficients[354] + coefficients[355] * adjustments[28]).
    /*coefficients[354]*/ /*coefficients[355]*/ /*adjustments[28]*/

    // Constraint expression for copy_settlement_merkle_roots: column10_row47615 - column10_row80383.
    /*column10_row47615*/ /*column10_row80383*/

    // Numerator: point - trace_generator^(65536 * (trace_length / 65536 - 1)).
    // val *= numerators[13].
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[356] + coefficients[357] * adjustments[29]).
    /*coefficients[356]*/ /*coefficients[357]*/ /*adjustments[29]*/

    // Constraint expression for copy_merkle_roots_modification: is_modification * (column4_row_expr0 - column4_row_expr1).
    /*periodic_column/is_modification*/ /*column4_row_expr0*/ /*column4_row_expr1*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 65536) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[358] + coefficients[359] * adjustments[19]).
    /*coefficients[358]*/ /*coefficients[359]*/ /*adjustments[19]*/

}
// ---------- End of auto-generated code. ----------
