// ---------- The following code was auto-generated. PLEASE DO NOT EDIT. ----------
pragma solidity ^0.5.2;

contract CpuConstraintPoly {
    // The Memory map during the execution of this contract is as follows:
    // [0x0, 0x20) - periodic_column/pedersen/points/x.
    // [0x20, 0x40) - periodic_column/pedersen/points/y.
    // [0x40, 0x60) - periodic_column/ecdsa/generator_points/x.
    // [0x60, 0x80) - periodic_column/ecdsa/generator_points/y.
    // [0x80, 0xa0) - trace_length.
    // [0xa0, 0xc0) - offset_size.
    // [0xc0, 0xe0) - half_offset_size.
    // [0xe0, 0x100) - initial_ap.
    // [0x100, 0x120) - initial_pc.
    // [0x120, 0x140) - final_ap.
    // [0x140, 0x160) - final_pc.
    // [0x160, 0x180) - memory/multi_column_perm/perm/interaction_elm.
    // [0x180, 0x1a0) - memory/multi_column_perm/hash_interaction_elm0.
    // [0x1a0, 0x1c0) - memory/multi_column_perm/perm/public_memory_prod.
    // [0x1c0, 0x1e0) - rc16/perm/interaction_elm.
    // [0x1e0, 0x200) - rc16/perm/public_memory_prod.
    // [0x200, 0x220) - rc_min.
    // [0x220, 0x240) - rc_max.
    // [0x240, 0x260) - pedersen/shift_point.x.
    // [0x260, 0x280) - pedersen/shift_point.y.
    // [0x280, 0x2a0) - initial_pedersen_addr.
    // [0x2a0, 0x2c0) - initial_rc_addr.
    // [0x2c0, 0x2e0) - ecdsa/sig_config.alpha.
    // [0x2e0, 0x300) - ecdsa/sig_config.shift_point.x.
    // [0x300, 0x320) - ecdsa/sig_config.shift_point.y.
    // [0x320, 0x340) - ecdsa/sig_config.beta.
    // [0x340, 0x360) - initial_ecdsa_addr.
    // [0x360, 0x380) - initial_checkpoints_addr.
    // [0x380, 0x3a0) - final_checkpoints_addr.
    // [0x3a0, 0x3c0) - trace_generator.
    // [0x3c0, 0x3e0) - oods_point.
    // [0x3e0, 0x440) - interaction_elements.
    // [0x440, 0x2980) - coefficients.
    // [0x2980, 0x3f20) - oods_values.
    // ----------------------- end of input data - -------------------------
    // [0x3f20, 0x3f40) - composition_degree_bound.
    // [0x3f40, 0x3f60) - intermediate_value/cpu/decode/opcode_rc/bit_0.
    // [0x3f60, 0x3f80) - intermediate_value/cpu/decode/opcode_rc/bit_1.
    // [0x3f80, 0x3fa0) - intermediate_value/cpu/decode/opcode_rc/bit_2.
    // [0x3fa0, 0x3fc0) - intermediate_value/cpu/decode/opcode_rc/bit_4.
    // [0x3fc0, 0x3fe0) - intermediate_value/cpu/decode/opcode_rc/bit_3.
    // [0x3fe0, 0x4000) - intermediate_value/cpu/decode/opcode_rc/bit_9.
    // [0x4000, 0x4020) - intermediate_value/cpu/decode/opcode_rc/bit_5.
    // [0x4020, 0x4040) - intermediate_value/cpu/decode/opcode_rc/bit_6.
    // [0x4040, 0x4060) - intermediate_value/cpu/decode/opcode_rc/bit_7.
    // [0x4060, 0x4080) - intermediate_value/cpu/decode/opcode_rc/bit_8.
    // [0x4080, 0x40a0) - intermediate_value/npc_reg_0.
    // [0x40a0, 0x40c0) - intermediate_value/cpu/decode/opcode_rc/bit_10.
    // [0x40c0, 0x40e0) - intermediate_value/cpu/decode/opcode_rc/bit_11.
    // [0x40e0, 0x4100) - intermediate_value/cpu/decode/opcode_rc/bit_12.
    // [0x4100, 0x4120) - intermediate_value/cpu/decode/opcode_rc/bit_13.
    // [0x4120, 0x4140) - intermediate_value/cpu/decode/opcode_rc/bit_14.
    // [0x4140, 0x4160) - intermediate_value/memory/address_diff_0.
    // [0x4160, 0x4180) - intermediate_value/rc16/diff_0.
    // [0x4180, 0x41a0) - intermediate_value/pedersen/hash0/ec_subset_sum/bit_0.
    // [0x41a0, 0x41c0) - intermediate_value/pedersen/hash0/ec_subset_sum/bit_neg_0.
    // [0x41c0, 0x41e0) - intermediate_value/pedersen/hash1/ec_subset_sum/bit_0.
    // [0x41e0, 0x4200) - intermediate_value/pedersen/hash1/ec_subset_sum/bit_neg_0.
    // [0x4200, 0x4220) - intermediate_value/pedersen/hash2/ec_subset_sum/bit_0.
    // [0x4220, 0x4240) - intermediate_value/pedersen/hash2/ec_subset_sum/bit_neg_0.
    // [0x4240, 0x4260) - intermediate_value/pedersen/hash3/ec_subset_sum/bit_0.
    // [0x4260, 0x4280) - intermediate_value/pedersen/hash3/ec_subset_sum/bit_neg_0.
    // [0x4280, 0x42a0) - intermediate_value/rc_builtin/value0_0.
    // [0x42a0, 0x42c0) - intermediate_value/rc_builtin/value1_0.
    // [0x42c0, 0x42e0) - intermediate_value/rc_builtin/value2_0.
    // [0x42e0, 0x4300) - intermediate_value/rc_builtin/value3_0.
    // [0x4300, 0x4320) - intermediate_value/rc_builtin/value4_0.
    // [0x4320, 0x4340) - intermediate_value/rc_builtin/value5_0.
    // [0x4340, 0x4360) - intermediate_value/rc_builtin/value6_0.
    // [0x4360, 0x4380) - intermediate_value/rc_builtin/value7_0.
    // [0x4380, 0x43a0) - intermediate_value/ecdsa/signature0/doubling_key/x_squared.
    // [0x43a0, 0x43c0) - intermediate_value/ecdsa/signature0/exponentiate_generator/bit_0.
    // [0x43c0, 0x43e0) - intermediate_value/ecdsa/signature0/exponentiate_generator/bit_neg_0.
    // [0x43e0, 0x4400) - intermediate_value/ecdsa/signature0/exponentiate_key/bit_0.
    // [0x4400, 0x4420) - intermediate_value/ecdsa/signature0/exponentiate_key/bit_neg_0.
    // [0x4420, 0x46e0) - expmods.
    // [0x46e0, 0x49c0) - denominator_invs.
    // [0x49c0, 0x4ca0) - denominators.
    // [0x4ca0, 0x4e00) - numerators.
    // [0x4e00, 0x50e0) - adjustments.
    // [0x50e0, 0x51a0) - expmod_context.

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

    // expmods[0] = point^trace_length.
    /*trace_length*/

    // expmods[1] = point^(trace_length / 16).
    /*trace_length*/

    // expmods[2] = point^(trace_length / 2).
    /*trace_length*/

    // expmods[3] = point^(trace_length / 8).
    /*trace_length*/

    // expmods[4] = point^(trace_length / 4).
    /*trace_length*/

    // expmods[5] = point^(trace_length / 256).
    /*trace_length*/

    // expmods[6] = point^(trace_length / 512).
    /*trace_length*/

    // expmods[7] = point^(trace_length / 128).
    /*trace_length*/

    // expmods[8] = point^(trace_length / 4096).
    /*trace_length*/

    // expmods[9] = point^(trace_length / 32).
    /*trace_length*/

    // expmods[10] = point^(trace_length / 8192).
    /*trace_length*/

    // expmods[11] = trace_generator^(15 * trace_length / 16).
    /*trace_generator*/ /*trace_length*/

    // expmods[12] = trace_generator^(16 * (trace_length / 16 - 1)).
    /*trace_generator*/ /*trace_length*/

    // expmods[13] = trace_generator^(2 * (trace_length / 2 - 1)).
    /*trace_generator*/ /*trace_length*/

    // expmods[14] = trace_generator^(4 * (trace_length / 4 - 1)).
    /*trace_generator*/ /*trace_length*/

    // expmods[15] = trace_generator^(255 * trace_length / 256).
    /*trace_generator*/ /*trace_length*/

    // expmods[16] = trace_generator^(63 * trace_length / 64).
    /*trace_generator*/ /*trace_length*/

    // expmods[17] = trace_generator^(trace_length / 2).
    /*trace_generator*/ /*trace_length*/

    // expmods[18] = trace_generator^(128 * (trace_length / 128 - 1)).
    /*trace_generator*/ /*trace_length*/

    // expmods[19] = trace_generator^(251 * trace_length / 256).
    /*trace_generator*/ /*trace_length*/

    // expmods[20] = trace_generator^(8192 * (trace_length / 8192 - 1)).
    /*trace_generator*/ /*trace_length*/

    // expmods[21] = trace_generator^(256 * (trace_length / 256 - 1)).
    /*trace_generator*/ /*trace_length*/


    // Prepare denominators for batch inverse.

    // Denominator for constraints: 'cpu/decode/opcode_rc/bit', 'pedersen/hash0/ec_subset_sum/booleanity_test', 'pedersen/hash0/ec_subset_sum/add_points/slope', 'pedersen/hash0/ec_subset_sum/add_points/x', 'pedersen/hash0/ec_subset_sum/add_points/y', 'pedersen/hash0/ec_subset_sum/copy_point/x', 'pedersen/hash0/ec_subset_sum/copy_point/y', 'pedersen/hash1/ec_subset_sum/booleanity_test', 'pedersen/hash1/ec_subset_sum/add_points/slope', 'pedersen/hash1/ec_subset_sum/add_points/x', 'pedersen/hash1/ec_subset_sum/add_points/y', 'pedersen/hash1/ec_subset_sum/copy_point/x', 'pedersen/hash1/ec_subset_sum/copy_point/y', 'pedersen/hash2/ec_subset_sum/booleanity_test', 'pedersen/hash2/ec_subset_sum/add_points/slope', 'pedersen/hash2/ec_subset_sum/add_points/x', 'pedersen/hash2/ec_subset_sum/add_points/y', 'pedersen/hash2/ec_subset_sum/copy_point/x', 'pedersen/hash2/ec_subset_sum/copy_point/y', 'pedersen/hash3/ec_subset_sum/booleanity_test', 'pedersen/hash3/ec_subset_sum/add_points/slope', 'pedersen/hash3/ec_subset_sum/add_points/x', 'pedersen/hash3/ec_subset_sum/add_points/y', 'pedersen/hash3/ec_subset_sum/copy_point/x', 'pedersen/hash3/ec_subset_sum/copy_point/y'.
    // denominators[0] = point^trace_length - 1.
    /*point^trace_length*/

    // Denominator for constraints: 'cpu/decode/opcode_rc/last_bit'.
    // denominators[1] = point^(trace_length / 16) - trace_generator^(15 * trace_length / 16).
    /*point^(trace_length / 16)*/ /*trace_generator^(15 * trace_length / 16)*/

    // Denominator for constraints: 'cpu/decode/opcode_rc_input', 'cpu/operands/mem_dst_addr', 'cpu/operands/mem0_addr', 'cpu/operands/mem1_addr', 'cpu/operands/ops_mul', 'cpu/operands/res', 'cpu/update_registers/update_pc/tmp0', 'cpu/update_registers/update_pc/tmp1', 'cpu/update_registers/update_pc/pc_cond_negative', 'cpu/update_registers/update_pc/pc_cond_positive', 'cpu/update_registers/update_ap/ap_update', 'cpu/update_registers/update_fp/fp_update', 'cpu/opcodes/call/push_fp', 'cpu/opcodes/call/push_pc', 'cpu/opcodes/assert_eq/assert_eq', 'ecdsa/signature0/doubling_key/slope', 'ecdsa/signature0/doubling_key/x', 'ecdsa/signature0/doubling_key/y', 'ecdsa/signature0/exponentiate_key/booleanity_test', 'ecdsa/signature0/exponentiate_key/add_points/slope', 'ecdsa/signature0/exponentiate_key/add_points/x', 'ecdsa/signature0/exponentiate_key/add_points/y', 'ecdsa/signature0/exponentiate_key/add_points/x_diff_inv', 'ecdsa/signature0/exponentiate_key/copy_point/x', 'ecdsa/signature0/exponentiate_key/copy_point/y'.
    // denominators[2] = point^(trace_length / 16) - 1.
    /*point^(trace_length / 16)*/

    // Denominator for constraints: 'initial_ap', 'initial_fp', 'initial_pc', 'memory/multi_column_perm/perm/init0', 'rc16/perm/init0', 'rc16/minimum', 'pedersen/init_addr', 'rc_builtin/init_addr', 'ecdsa/init_addr', 'checkpoints/req_pc_init_addr'.
    // denominators[3] = point - 1.

    // Denominator for constraints: 'final_ap', 'final_pc'.
    // denominators[4] = point - trace_generator^(16 * (trace_length / 16 - 1)).
    /*trace_generator^(16 * (trace_length / 16 - 1))*/

    // Denominator for constraints: 'memory/multi_column_perm/perm/step0', 'memory/diff_is_bit', 'memory/is_func'.
    // denominators[5] = point^(trace_length / 2) - 1.
    /*point^(trace_length / 2)*/

    // Denominator for constraints: 'memory/multi_column_perm/perm/last'.
    // denominators[6] = point - trace_generator^(2 * (trace_length / 2 - 1)).
    /*trace_generator^(2 * (trace_length / 2 - 1))*/

    // Denominator for constraints: 'public_memory_addr_zero', 'public_memory_value_zero'.
    // denominators[7] = point^(trace_length / 8) - 1.
    /*point^(trace_length / 8)*/

    // Denominator for constraints: 'rc16/perm/step0', 'rc16/diff_is_bit'.
    // denominators[8] = point^(trace_length / 4) - 1.
    /*point^(trace_length / 4)*/

    // Denominator for constraints: 'rc16/perm/last', 'rc16/maximum'.
    // denominators[9] = point - trace_generator^(4 * (trace_length / 4 - 1)).
    /*trace_generator^(4 * (trace_length / 4 - 1))*/

    // Denominator for constraints: 'pedersen/hash0/ec_subset_sum/bit_extraction_end', 'pedersen/hash1/ec_subset_sum/bit_extraction_end', 'pedersen/hash2/ec_subset_sum/bit_extraction_end', 'pedersen/hash3/ec_subset_sum/bit_extraction_end'.
    // denominators[10] = point^(trace_length / 256) - trace_generator^(63 * trace_length / 64).
    /*point^(trace_length / 256)*/ /*trace_generator^(63 * trace_length / 64)*/

    // Denominator for constraints: 'pedersen/hash0/ec_subset_sum/zeros_tail', 'pedersen/hash1/ec_subset_sum/zeros_tail', 'pedersen/hash2/ec_subset_sum/zeros_tail', 'pedersen/hash3/ec_subset_sum/zeros_tail'.
    // denominators[11] = point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    /*point^(trace_length / 256)*/ /*trace_generator^(255 * trace_length / 256)*/

    // Denominator for constraints: 'pedersen/hash0/copy_point/x', 'pedersen/hash0/copy_point/y', 'pedersen/hash1/copy_point/x', 'pedersen/hash1/copy_point/y', 'pedersen/hash2/copy_point/x', 'pedersen/hash2/copy_point/y', 'pedersen/hash3/copy_point/x', 'pedersen/hash3/copy_point/y', 'checkpoints/required_fp_addr', 'checkpoints/required_pc_next_addr', 'checkpoints/req_pc', 'checkpoints/req_fp'.
    // denominators[12] = point^(trace_length / 256) - 1.
    /*point^(trace_length / 256)*/

    // Denominator for constraints: 'pedersen/hash0/init/x', 'pedersen/hash0/init/y', 'pedersen/hash1/init/x', 'pedersen/hash1/init/y', 'pedersen/hash2/init/x', 'pedersen/hash2/init/y', 'pedersen/hash3/init/x', 'pedersen/hash3/init/y', 'pedersen/input0_value0', 'pedersen/input0_value1', 'pedersen/input0_value2', 'pedersen/input0_value3', 'pedersen/input1_value0', 'pedersen/input1_value1', 'pedersen/input1_value2', 'pedersen/input1_value3', 'pedersen/output_value0', 'pedersen/output_value1', 'pedersen/output_value2', 'pedersen/output_value3'.
    // denominators[13] = point^(trace_length / 512) - 1.
    /*point^(trace_length / 512)*/

    // Denominator for constraints: 'pedersen/input0_addr', 'pedersen/input1_addr', 'pedersen/output_addr', 'rc_builtin/value', 'rc_builtin/addr_step'.
    // denominators[14] = point^(trace_length / 128) - 1.
    /*point^(trace_length / 128)*/

    // Denominator for constraints: 'ecdsa/signature0/exponentiate_generator/booleanity_test', 'ecdsa/signature0/exponentiate_generator/add_points/slope', 'ecdsa/signature0/exponentiate_generator/add_points/x', 'ecdsa/signature0/exponentiate_generator/add_points/y', 'ecdsa/signature0/exponentiate_generator/add_points/x_diff_inv', 'ecdsa/signature0/exponentiate_generator/copy_point/x', 'ecdsa/signature0/exponentiate_generator/copy_point/y'.
    // denominators[15] = point^(trace_length / 32) - 1.
    /*point^(trace_length / 32)*/

    // Denominator for constraints: 'ecdsa/signature0/exponentiate_generator/bit_extraction_end'.
    // denominators[16] = point^(trace_length / 8192) - trace_generator^(251 * trace_length / 256).
    /*point^(trace_length / 8192)*/ /*trace_generator^(251 * trace_length / 256)*/

    // Denominator for constraints: 'ecdsa/signature0/exponentiate_generator/zeros_tail'.
    // denominators[17] = point^(trace_length / 8192) - trace_generator^(255 * trace_length / 256).
    /*point^(trace_length / 8192)*/ /*trace_generator^(255 * trace_length / 256)*/

    // Denominator for constraints: 'ecdsa/signature0/exponentiate_key/bit_extraction_end'.
    // denominators[18] = point^(trace_length / 4096) - trace_generator^(251 * trace_length / 256).
    /*point^(trace_length / 4096)*/ /*trace_generator^(251 * trace_length / 256)*/

    // Denominator for constraints: 'ecdsa/signature0/exponentiate_key/zeros_tail'.
    // denominators[19] = point^(trace_length / 4096) - trace_generator^(255 * trace_length / 256).
    /*point^(trace_length / 4096)*/ /*trace_generator^(255 * trace_length / 256)*/

    // Denominator for constraints: 'ecdsa/signature0/init_gen/x', 'ecdsa/signature0/init_gen/y', 'ecdsa/signature0/add_results/slope', 'ecdsa/signature0/add_results/x', 'ecdsa/signature0/add_results/y', 'ecdsa/signature0/add_results/x_diff_inv', 'ecdsa/signature0/extract_r/slope', 'ecdsa/signature0/extract_r/x', 'ecdsa/signature0/extract_r/x_diff_inv', 'ecdsa/signature0/z_nonzero', 'ecdsa/signature0/q_on_curve/x_squared', 'ecdsa/signature0/q_on_curve/on_curve', 'ecdsa/message_addr', 'ecdsa/pubkey_addr', 'ecdsa/message_value0', 'ecdsa/pubkey_value0'.
    // denominators[20] = point^(trace_length / 8192) - 1.
    /*point^(trace_length / 8192)*/

    // Denominator for constraints: 'ecdsa/signature0/init_key/x', 'ecdsa/signature0/init_key/y', 'ecdsa/signature0/r_and_w_nonzero'.
    // denominators[21] = point^(trace_length / 4096) - 1.
    /*point^(trace_length / 4096)*/

    // Denominator for constraints: 'checkpoints/req_pc_final_addr'.
    // denominators[22] = point - trace_generator^(256 * (trace_length / 256 - 1)).
    /*trace_generator^(256 * (trace_length / 256 - 1))*/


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

    // Numerator for constraints 'cpu/decode/opcode_rc/bit'.
    // numerators[0] = point^(trace_length / 16) - trace_generator^(15 * trace_length / 16).
    /*point^(trace_length / 16)*/ /*trace_generator^(15 * trace_length / 16)*/

    // Numerator for constraints 'cpu/update_registers/update_pc/tmp0', 'cpu/update_registers/update_pc/tmp1', 'cpu/update_registers/update_pc/pc_cond_negative', 'cpu/update_registers/update_pc/pc_cond_positive', 'cpu/update_registers/update_ap/ap_update', 'cpu/update_registers/update_fp/fp_update'.
    // numerators[1] = point - trace_generator^(16 * (trace_length / 16 - 1)).
    /*trace_generator^(16 * (trace_length / 16 - 1))*/

    // Numerator for constraints 'memory/multi_column_perm/perm/step0', 'memory/diff_is_bit', 'memory/is_func'.
    // numerators[2] = point - trace_generator^(2 * (trace_length / 2 - 1)).
    /*trace_generator^(2 * (trace_length / 2 - 1))*/

    // Numerator for constraints 'rc16/perm/step0', 'rc16/diff_is_bit'.
    // numerators[3] = point - trace_generator^(4 * (trace_length / 4 - 1)).
    /*trace_generator^(4 * (trace_length / 4 - 1))*/

    // Numerator for constraints 'pedersen/hash0/ec_subset_sum/booleanity_test', 'pedersen/hash0/ec_subset_sum/add_points/slope', 'pedersen/hash0/ec_subset_sum/add_points/x', 'pedersen/hash0/ec_subset_sum/add_points/y', 'pedersen/hash0/ec_subset_sum/copy_point/x', 'pedersen/hash0/ec_subset_sum/copy_point/y', 'pedersen/hash1/ec_subset_sum/booleanity_test', 'pedersen/hash1/ec_subset_sum/add_points/slope', 'pedersen/hash1/ec_subset_sum/add_points/x', 'pedersen/hash1/ec_subset_sum/add_points/y', 'pedersen/hash1/ec_subset_sum/copy_point/x', 'pedersen/hash1/ec_subset_sum/copy_point/y', 'pedersen/hash2/ec_subset_sum/booleanity_test', 'pedersen/hash2/ec_subset_sum/add_points/slope', 'pedersen/hash2/ec_subset_sum/add_points/x', 'pedersen/hash2/ec_subset_sum/add_points/y', 'pedersen/hash2/ec_subset_sum/copy_point/x', 'pedersen/hash2/ec_subset_sum/copy_point/y', 'pedersen/hash3/ec_subset_sum/booleanity_test', 'pedersen/hash3/ec_subset_sum/add_points/slope', 'pedersen/hash3/ec_subset_sum/add_points/x', 'pedersen/hash3/ec_subset_sum/add_points/y', 'pedersen/hash3/ec_subset_sum/copy_point/x', 'pedersen/hash3/ec_subset_sum/copy_point/y'.
    // numerators[4] = point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    /*point^(trace_length / 256)*/ /*trace_generator^(255 * trace_length / 256)*/

    // Numerator for constraints 'pedersen/hash0/copy_point/x', 'pedersen/hash0/copy_point/y', 'pedersen/hash1/copy_point/x', 'pedersen/hash1/copy_point/y', 'pedersen/hash2/copy_point/x', 'pedersen/hash2/copy_point/y', 'pedersen/hash3/copy_point/x', 'pedersen/hash3/copy_point/y'.
    // numerators[5] = point^(trace_length / 512) - trace_generator^(trace_length / 2).
    /*point^(trace_length / 512)*/ /*trace_generator^(trace_length / 2)*/

    // Numerator for constraints 'pedersen/input0_addr', 'rc_builtin/addr_step'.
    // numerators[6] = point - trace_generator^(128 * (trace_length / 128 - 1)).
    /*trace_generator^(128 * (trace_length / 128 - 1))*/

    // Numerator for constraints 'ecdsa/signature0/doubling_key/slope', 'ecdsa/signature0/doubling_key/x', 'ecdsa/signature0/doubling_key/y', 'ecdsa/signature0/exponentiate_key/booleanity_test', 'ecdsa/signature0/exponentiate_key/add_points/slope', 'ecdsa/signature0/exponentiate_key/add_points/x', 'ecdsa/signature0/exponentiate_key/add_points/y', 'ecdsa/signature0/exponentiate_key/add_points/x_diff_inv', 'ecdsa/signature0/exponentiate_key/copy_point/x', 'ecdsa/signature0/exponentiate_key/copy_point/y'.
    // numerators[7] = point^(trace_length / 4096) - trace_generator^(255 * trace_length / 256).
    /*point^(trace_length / 4096)*/ /*trace_generator^(255 * trace_length / 256)*/

    // Numerator for constraints 'ecdsa/signature0/exponentiate_generator/booleanity_test', 'ecdsa/signature0/exponentiate_generator/add_points/slope', 'ecdsa/signature0/exponentiate_generator/add_points/x', 'ecdsa/signature0/exponentiate_generator/add_points/y', 'ecdsa/signature0/exponentiate_generator/add_points/x_diff_inv', 'ecdsa/signature0/exponentiate_generator/copy_point/x', 'ecdsa/signature0/exponentiate_generator/copy_point/y'.
    // numerators[8] = point^(trace_length / 8192) - trace_generator^(255 * trace_length / 256).
    /*point^(trace_length / 8192)*/ /*trace_generator^(255 * trace_length / 256)*/

    // Numerator for constraints 'ecdsa/pubkey_addr'.
    // numerators[9] = point - trace_generator^(8192 * (trace_length / 8192 - 1)).
    /*trace_generator^(8192 * (trace_length / 8192 - 1))*/

    // Numerator for constraints 'checkpoints/required_pc_next_addr', 'checkpoints/req_pc', 'checkpoints/req_fp'.
    // numerators[10] = point - trace_generator^(256 * (trace_length / 256 - 1)).
    /*trace_generator^(256 * (trace_length / 256 - 1))*/

    // Adjustment polynomial for constraints 'cpu/decode/opcode_rc/bit'.
    // adjustments[0] = point^degreeAdjustment(composition_degree_bound, 2 * (trace_length - 1), trace_length / 16, trace_length).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'cpu/decode/opcode_rc/last_bit', 'cpu/operands/mem_dst_addr', 'cpu/operands/mem0_addr', 'cpu/operands/mem1_addr', 'cpu/operands/ops_mul', 'cpu/operands/res', 'cpu/opcodes/call/push_fp', 'cpu/opcodes/call/push_pc', 'cpu/opcodes/assert_eq/assert_eq'.
    // adjustments[1] = point^degreeAdjustment(composition_degree_bound, 2 * (trace_length - 1), 0, trace_length / 16).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'cpu/decode/opcode_rc_input'.
    // adjustments[2] = point^degreeAdjustment(composition_degree_bound, trace_length - 1, 0, trace_length / 16).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'cpu/update_registers/update_pc/tmp0', 'cpu/update_registers/update_pc/tmp1', 'cpu/update_registers/update_pc/pc_cond_negative', 'cpu/update_registers/update_pc/pc_cond_positive', 'cpu/update_registers/update_ap/ap_update', 'cpu/update_registers/update_fp/fp_update'.
    // adjustments[3] = point^degreeAdjustment(composition_degree_bound, 2 * (trace_length - 1), 1, trace_length / 16).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'initial_ap', 'initial_fp', 'initial_pc', 'final_ap', 'final_pc', 'memory/multi_column_perm/perm/last', 'rc16/perm/last', 'rc16/minimum', 'rc16/maximum', 'pedersen/init_addr', 'rc_builtin/init_addr', 'ecdsa/init_addr', 'checkpoints/req_pc_init_addr', 'checkpoints/req_pc_final_addr'.
    // adjustments[4] = point^degreeAdjustment(composition_degree_bound, trace_length - 1, 0, 1).
    /*composition_degree_bound*/ /*trace_length*/

    // Adjustment polynomial for constraints 'memory/multi_column_perm/perm/init0', 'rc16/perm/init0'.
    // adjustments[5] = point^degreeAdjustment(composition_degree_bound, 2 * (trace_length - 1), 0, 1).
    /*composition_degree_bound*/ /*trace_length*/

    // Adjustment polynomial for constraints 'memory/multi_column_perm/perm/step0', 'memory/diff_is_bit', 'memory/is_func'.
    // adjustments[6] = point^degreeAdjustment(composition_degree_bound, 2 * (trace_length - 1), 1, trace_length / 2).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'public_memory_addr_zero', 'public_memory_value_zero'.
    // adjustments[7] = point^degreeAdjustment(composition_degree_bound, trace_length - 1, 0, trace_length / 8).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'rc16/perm/step0', 'rc16/diff_is_bit'.
    // adjustments[8] = point^degreeAdjustment(composition_degree_bound, 2 * (trace_length - 1), 1, trace_length / 4).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'pedersen/hash0/ec_subset_sum/booleanity_test', 'pedersen/hash0/ec_subset_sum/add_points/slope', 'pedersen/hash0/ec_subset_sum/add_points/x', 'pedersen/hash0/ec_subset_sum/add_points/y', 'pedersen/hash0/ec_subset_sum/copy_point/x', 'pedersen/hash0/ec_subset_sum/copy_point/y', 'pedersen/hash1/ec_subset_sum/booleanity_test', 'pedersen/hash1/ec_subset_sum/add_points/slope', 'pedersen/hash1/ec_subset_sum/add_points/x', 'pedersen/hash1/ec_subset_sum/add_points/y', 'pedersen/hash1/ec_subset_sum/copy_point/x', 'pedersen/hash1/ec_subset_sum/copy_point/y', 'pedersen/hash2/ec_subset_sum/booleanity_test', 'pedersen/hash2/ec_subset_sum/add_points/slope', 'pedersen/hash2/ec_subset_sum/add_points/x', 'pedersen/hash2/ec_subset_sum/add_points/y', 'pedersen/hash2/ec_subset_sum/copy_point/x', 'pedersen/hash2/ec_subset_sum/copy_point/y', 'pedersen/hash3/ec_subset_sum/booleanity_test', 'pedersen/hash3/ec_subset_sum/add_points/slope', 'pedersen/hash3/ec_subset_sum/add_points/x', 'pedersen/hash3/ec_subset_sum/add_points/y', 'pedersen/hash3/ec_subset_sum/copy_point/x', 'pedersen/hash3/ec_subset_sum/copy_point/y'.
    // adjustments[9] = point^degreeAdjustment(composition_degree_bound, 2 * (trace_length - 1), trace_length / 256, trace_length).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'pedersen/hash0/ec_subset_sum/bit_extraction_end', 'pedersen/hash0/ec_subset_sum/zeros_tail', 'pedersen/hash1/ec_subset_sum/bit_extraction_end', 'pedersen/hash1/ec_subset_sum/zeros_tail', 'pedersen/hash2/ec_subset_sum/bit_extraction_end', 'pedersen/hash2/ec_subset_sum/zeros_tail', 'pedersen/hash3/ec_subset_sum/bit_extraction_end', 'pedersen/hash3/ec_subset_sum/zeros_tail', 'checkpoints/required_fp_addr'.
    // adjustments[10] = point^degreeAdjustment(composition_degree_bound, trace_length - 1, 0, trace_length / 256).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'pedersen/hash0/copy_point/x', 'pedersen/hash0/copy_point/y', 'pedersen/hash1/copy_point/x', 'pedersen/hash1/copy_point/y', 'pedersen/hash2/copy_point/x', 'pedersen/hash2/copy_point/y', 'pedersen/hash3/copy_point/x', 'pedersen/hash3/copy_point/y'.
    // adjustments[11] = point^degreeAdjustment(composition_degree_bound, trace_length - 1, trace_length / 512, trace_length / 256).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'pedersen/hash0/init/x', 'pedersen/hash0/init/y', 'pedersen/hash1/init/x', 'pedersen/hash1/init/y', 'pedersen/hash2/init/x', 'pedersen/hash2/init/y', 'pedersen/hash3/init/x', 'pedersen/hash3/init/y', 'pedersen/input0_value0', 'pedersen/input0_value1', 'pedersen/input0_value2', 'pedersen/input0_value3', 'pedersen/input1_value0', 'pedersen/input1_value1', 'pedersen/input1_value2', 'pedersen/input1_value3', 'pedersen/output_value0', 'pedersen/output_value1', 'pedersen/output_value2', 'pedersen/output_value3'.
    // adjustments[12] = point^degreeAdjustment(composition_degree_bound, trace_length - 1, 0, trace_length / 512).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'pedersen/input0_addr', 'rc_builtin/addr_step'.
    // adjustments[13] = point^degreeAdjustment(composition_degree_bound, trace_length - 1, 1, trace_length / 128).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'pedersen/input1_addr', 'pedersen/output_addr', 'rc_builtin/value'.
    // adjustments[14] = point^degreeAdjustment(composition_degree_bound, trace_length - 1, 0, trace_length / 128).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'ecdsa/signature0/doubling_key/slope', 'ecdsa/signature0/doubling_key/x', 'ecdsa/signature0/doubling_key/y', 'ecdsa/signature0/exponentiate_key/booleanity_test', 'ecdsa/signature0/exponentiate_key/add_points/slope', 'ecdsa/signature0/exponentiate_key/add_points/x', 'ecdsa/signature0/exponentiate_key/add_points/y', 'ecdsa/signature0/exponentiate_key/add_points/x_diff_inv', 'ecdsa/signature0/exponentiate_key/copy_point/x', 'ecdsa/signature0/exponentiate_key/copy_point/y'.
    // adjustments[15] = point^degreeAdjustment(composition_degree_bound, 2 * (trace_length - 1), trace_length / 4096, trace_length / 16).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'ecdsa/signature0/exponentiate_generator/booleanity_test', 'ecdsa/signature0/exponentiate_generator/add_points/slope', 'ecdsa/signature0/exponentiate_generator/add_points/x', 'ecdsa/signature0/exponentiate_generator/add_points/y', 'ecdsa/signature0/exponentiate_generator/add_points/x_diff_inv', 'ecdsa/signature0/exponentiate_generator/copy_point/x', 'ecdsa/signature0/exponentiate_generator/copy_point/y'.
    // adjustments[16] = point^degreeAdjustment(composition_degree_bound, 2 * (trace_length - 1), trace_length / 8192, trace_length / 32).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'ecdsa/signature0/exponentiate_generator/bit_extraction_end', 'ecdsa/signature0/exponentiate_generator/zeros_tail', 'ecdsa/signature0/init_gen/x', 'ecdsa/signature0/init_gen/y', 'ecdsa/message_addr', 'ecdsa/message_value0', 'ecdsa/pubkey_value0'.
    // adjustments[17] = point^degreeAdjustment(composition_degree_bound, trace_length - 1, 0, trace_length / 8192).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'ecdsa/signature0/exponentiate_key/bit_extraction_end', 'ecdsa/signature0/exponentiate_key/zeros_tail', 'ecdsa/signature0/init_key/x', 'ecdsa/signature0/init_key/y'.
    // adjustments[18] = point^degreeAdjustment(composition_degree_bound, trace_length - 1, 0, trace_length / 4096).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'ecdsa/signature0/add_results/slope', 'ecdsa/signature0/add_results/x', 'ecdsa/signature0/add_results/y', 'ecdsa/signature0/add_results/x_diff_inv', 'ecdsa/signature0/extract_r/slope', 'ecdsa/signature0/extract_r/x', 'ecdsa/signature0/extract_r/x_diff_inv', 'ecdsa/signature0/z_nonzero', 'ecdsa/signature0/q_on_curve/x_squared', 'ecdsa/signature0/q_on_curve/on_curve'.
    // adjustments[19] = point^degreeAdjustment(composition_degree_bound, 2 * (trace_length - 1), 0, trace_length / 8192).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'ecdsa/signature0/r_and_w_nonzero'.
    // adjustments[20] = point^degreeAdjustment(composition_degree_bound, 2 * (trace_length - 1), 0, trace_length / 4096).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'ecdsa/pubkey_addr'.
    // adjustments[21] = point^degreeAdjustment(composition_degree_bound, trace_length - 1, 1, trace_length / 8192).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/

    // Adjustment polynomial for constraints 'checkpoints/required_pc_next_addr', 'checkpoints/req_pc', 'checkpoints/req_fp'.
    // adjustments[22] = point^degreeAdjustment(composition_degree_bound, 2 * (trace_length - 1), 1, trace_length / 256).
    /*composition_degree_bound*/ /*trace_length*/ /*trace_length*/


    // Compute the result of the composition polynomial.

    // cpu/decode/opcode_rc/bit_0 = column0_row0 - (column0_row1 + column0_row1).
    /*column0_row0*/ /*column0_row1*/ /*column0_row1*/

    // cpu/decode/opcode_rc/bit_1 = column0_row1 - (column0_row2 + column0_row2).
    /*column0_row1*/ /*column0_row2*/ /*column0_row2*/

    // cpu/decode/opcode_rc/bit_2 = column0_row2 - (column0_row3 + column0_row3).
    /*column0_row2*/ /*column0_row3*/ /*column0_row3*/

    // cpu/decode/opcode_rc/bit_4 = column0_row4 - (column0_row5 + column0_row5).
    /*column0_row4*/ /*column0_row5*/ /*column0_row5*/

    // cpu/decode/opcode_rc/bit_3 = column0_row3 - (column0_row4 + column0_row4).
    /*column0_row3*/ /*column0_row4*/ /*column0_row4*/

    // cpu/decode/opcode_rc/bit_9 = column0_row9 - (column0_row10 + column0_row10).
    /*column0_row9*/ /*column0_row10*/ /*column0_row10*/

    // cpu/decode/opcode_rc/bit_5 = column0_row5 - (column0_row6 + column0_row6).
    /*column0_row5*/ /*column0_row6*/ /*column0_row6*/

    // cpu/decode/opcode_rc/bit_6 = column0_row6 - (column0_row7 + column0_row7).
    /*column0_row6*/ /*column0_row7*/ /*column0_row7*/

    // cpu/decode/opcode_rc/bit_7 = column0_row7 - (column0_row8 + column0_row8).
    /*column0_row7*/ /*column0_row8*/ /*column0_row8*/

    // cpu/decode/opcode_rc/bit_8 = column0_row8 - (column0_row9 + column0_row9).
    /*column0_row8*/ /*column0_row9*/ /*column0_row9*/

    // npc_reg_0 = column17_row0 + cpu__decode__opcode_rc__bit_2 + 1.
    /*column17_row0*/ /*intermediate_value/cpu/decode/opcode_rc/bit_2*/

    // cpu/decode/opcode_rc/bit_10 = column0_row10 - (column0_row11 + column0_row11).
    /*column0_row10*/ /*column0_row11*/ /*column0_row11*/

    // cpu/decode/opcode_rc/bit_11 = column0_row11 - (column0_row12 + column0_row12).
    /*column0_row11*/ /*column0_row12*/ /*column0_row12*/

    // cpu/decode/opcode_rc/bit_12 = column0_row12 - (column0_row13 + column0_row13).
    /*column0_row12*/ /*column0_row13*/ /*column0_row13*/

    // cpu/decode/opcode_rc/bit_13 = column0_row13 - (column0_row14 + column0_row14).
    /*column0_row13*/ /*column0_row14*/ /*column0_row14*/

    // cpu/decode/opcode_rc/bit_14 = column0_row14 - (column0_row15 + column0_row15).
    /*column0_row14*/ /*column0_row15*/ /*column0_row15*/

    // memory/address_diff_0 = column18_row2 - column18_row0.
    /*column18_row2*/ /*column18_row0*/

    // rc16/diff_0 = column19_row6 - column19_row2.
    /*column19_row6*/ /*column19_row2*/

    // pedersen/hash0/ec_subset_sum/bit_0 = column4_row0 - (column4_row1 + column4_row1).
    /*column4_row0*/ /*column4_row1*/ /*column4_row1*/

    // pedersen/hash0/ec_subset_sum/bit_neg_0 = 1 - pedersen__hash0__ec_subset_sum__bit_0.
    /*intermediate_value/pedersen/hash0/ec_subset_sum/bit_0*/

    // pedersen/hash1/ec_subset_sum/bit_0 = column8_row0 - (column8_row1 + column8_row1).
    /*column8_row0*/ /*column8_row1*/ /*column8_row1*/

    // pedersen/hash1/ec_subset_sum/bit_neg_0 = 1 - pedersen__hash1__ec_subset_sum__bit_0.
    /*intermediate_value/pedersen/hash1/ec_subset_sum/bit_0*/

    // pedersen/hash2/ec_subset_sum/bit_0 = column12_row0 - (column12_row1 + column12_row1).
    /*column12_row0*/ /*column12_row1*/ /*column12_row1*/

    // pedersen/hash2/ec_subset_sum/bit_neg_0 = 1 - pedersen__hash2__ec_subset_sum__bit_0.
    /*intermediate_value/pedersen/hash2/ec_subset_sum/bit_0*/

    // pedersen/hash3/ec_subset_sum/bit_0 = column16_row0 - (column16_row1 + column16_row1).
    /*column16_row0*/ /*column16_row1*/ /*column16_row1*/

    // pedersen/hash3/ec_subset_sum/bit_neg_0 = 1 - pedersen__hash3__ec_subset_sum__bit_0.
    /*intermediate_value/pedersen/hash3/ec_subset_sum/bit_0*/

    // rc_builtin/value0_0 = column19_row12.
    /*column19_row12*/

    // rc_builtin/value1_0 = rc_builtin__value0_0 * offset_size + column19_row28.
    /*intermediate_value/rc_builtin/value0_0*/ /*offset_size*/ /*column19_row28*/

    // rc_builtin/value2_0 = rc_builtin__value1_0 * offset_size + column19_row44.
    /*intermediate_value/rc_builtin/value1_0*/ /*offset_size*/ /*column19_row44*/

    // rc_builtin/value3_0 = rc_builtin__value2_0 * offset_size + column19_row60.
    /*intermediate_value/rc_builtin/value2_0*/ /*offset_size*/ /*column19_row60*/

    // rc_builtin/value4_0 = rc_builtin__value3_0 * offset_size + column19_row76.
    /*intermediate_value/rc_builtin/value3_0*/ /*offset_size*/ /*column19_row76*/

    // rc_builtin/value5_0 = rc_builtin__value4_0 * offset_size + column19_row92.
    /*intermediate_value/rc_builtin/value4_0*/ /*offset_size*/ /*column19_row92*/

    // rc_builtin/value6_0 = rc_builtin__value5_0 * offset_size + column19_row108.
    /*intermediate_value/rc_builtin/value5_0*/ /*offset_size*/ /*column19_row108*/

    // rc_builtin/value7_0 = rc_builtin__value6_0 * offset_size + column19_row124.
    /*intermediate_value/rc_builtin/value6_0*/ /*offset_size*/ /*column19_row124*/

    // ecdsa/signature0/doubling_key/x_squared = column19_row7 * column19_row7.
    /*column19_row7*/ /*column19_row7*/

    // ecdsa/signature0/exponentiate_generator/bit_0 = column20_row30 - (column20_row62 + column20_row62).
    /*column20_row30*/ /*column20_row62*/ /*column20_row62*/

    // ecdsa/signature0/exponentiate_generator/bit_neg_0 = 1 - ecdsa__signature0__exponentiate_generator__bit_0.
    /*intermediate_value/ecdsa/signature0/exponentiate_generator/bit_0*/

    // ecdsa/signature0/exponentiate_key/bit_0 = column20_row2 - (column20_row18 + column20_row18).
    /*column20_row2*/ /*column20_row18*/ /*column20_row18*/

    // ecdsa/signature0/exponentiate_key/bit_neg_0 = 1 - ecdsa__signature0__exponentiate_key__bit_0.
    /*intermediate_value/ecdsa/signature0/exponentiate_key/bit_0*/

    // Constraint expression for cpu/decode/opcode_rc/bit: cpu__decode__opcode_rc__bit_0 * cpu__decode__opcode_rc__bit_0 - cpu__decode__opcode_rc__bit_0.
    /*intermediate_value/cpu/decode/opcode_rc/bit_0*/ /*intermediate_value/cpu/decode/opcode_rc/bit_0*/ /*intermediate_value/cpu/decode/opcode_rc/bit_0*/

    // Numerator: point^(trace_length / 16) - trace_generator^(15 * trace_length / 16).
    // val *= numerators[0].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[0] + coefficients[1] * adjustments[0]).
    /*coefficients[0]*/ /*coefficients[1]*/ /*adjustments[0]*/

    // Constraint expression for cpu/decode/opcode_rc/last_bit: column0_row0 * column0_row0 - column0_row0.
    /*column0_row0*/ /*column0_row0*/ /*column0_row0*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 16) - trace_generator^(15 * trace_length / 16).
    // val *= denominator_invs[1].

    // res += val * (coefficients[2] + coefficients[3] * adjustments[1]).
    /*coefficients[2]*/ /*coefficients[3]*/ /*adjustments[1]*/

    // Constraint expression for cpu/decode/opcode_rc_input: column17_row1 - (((column0_row0 * offset_size + column19_row4) * offset_size + column19_row8) * offset_size + column19_row0).
    /*column17_row1*/ /*column0_row0*/ /*offset_size*/ /*column19_row4*/ /*offset_size*/ /*column19_row8*/ /*offset_size*/ /*column19_row0*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 16) - 1.
    // val *= denominator_invs[2].

    // res += val * (coefficients[4] + coefficients[5] * adjustments[2]).
    /*coefficients[4]*/ /*coefficients[5]*/ /*adjustments[2]*/

    // Constraint expression for cpu/operands/mem_dst_addr: column17_row8 + half_offset_size - (cpu__decode__opcode_rc__bit_0 * column19_row9 + (1 - cpu__decode__opcode_rc__bit_0) * column19_row1 + column19_row0).
    /*column17_row8*/ /*half_offset_size*/ /*intermediate_value/cpu/decode/opcode_rc/bit_0*/ /*column19_row9*/ /*intermediate_value/cpu/decode/opcode_rc/bit_0*/ /*column19_row1*/ /*column19_row0*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 16) - 1.
    // val *= denominator_invs[2].

    // res += val * (coefficients[6] + coefficients[7] * adjustments[1]).
    /*coefficients[6]*/ /*coefficients[7]*/ /*adjustments[1]*/

    // Constraint expression for cpu/operands/mem0_addr: column17_row4 + half_offset_size - (cpu__decode__opcode_rc__bit_1 * column19_row9 + (1 - cpu__decode__opcode_rc__bit_1) * column19_row1 + column19_row8).
    /*column17_row4*/ /*half_offset_size*/ /*intermediate_value/cpu/decode/opcode_rc/bit_1*/ /*column19_row9*/ /*intermediate_value/cpu/decode/opcode_rc/bit_1*/ /*column19_row1*/ /*column19_row8*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 16) - 1.
    // val *= denominator_invs[2].

    // res += val * (coefficients[8] + coefficients[9] * adjustments[1]).
    /*coefficients[8]*/ /*coefficients[9]*/ /*adjustments[1]*/

    // Constraint expression for cpu/operands/mem1_addr: column17_row12 + half_offset_size - (cpu__decode__opcode_rc__bit_2 * column17_row0 + cpu__decode__opcode_rc__bit_4 * column19_row1 + cpu__decode__opcode_rc__bit_3 * column19_row9 + (1 - (cpu__decode__opcode_rc__bit_2 + cpu__decode__opcode_rc__bit_4 + cpu__decode__opcode_rc__bit_3)) * column17_row5 + column19_row4).
    /*column17_row12*/ /*half_offset_size*/ /*intermediate_value/cpu/decode/opcode_rc/bit_2*/ /*column17_row0*/ /*intermediate_value/cpu/decode/opcode_rc/bit_4*/ /*column19_row1*/ /*intermediate_value/cpu/decode/opcode_rc/bit_3*/ /*column19_row9*/ /*intermediate_value/cpu/decode/opcode_rc/bit_2*/ /*intermediate_value/cpu/decode/opcode_rc/bit_4*/ /*intermediate_value/cpu/decode/opcode_rc/bit_3*/ /*column17_row5*/ /*column19_row4*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 16) - 1.
    // val *= denominator_invs[2].

    // res += val * (coefficients[10] + coefficients[11] * adjustments[1]).
    /*coefficients[10]*/ /*coefficients[11]*/ /*adjustments[1]*/

    // Constraint expression for cpu/operands/ops_mul: column19_row5 - column17_row5 * column17_row13.
    /*column19_row5*/ /*column17_row5*/ /*column17_row13*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 16) - 1.
    // val *= denominator_invs[2].

    // res += val * (coefficients[12] + coefficients[13] * adjustments[1]).
    /*coefficients[12]*/ /*coefficients[13]*/ /*adjustments[1]*/

    // Constraint expression for cpu/operands/res: (1 - cpu__decode__opcode_rc__bit_9) * column19_row13 - (cpu__decode__opcode_rc__bit_5 * (column17_row5 + column17_row13) + cpu__decode__opcode_rc__bit_6 * column19_row5 + (1 - (cpu__decode__opcode_rc__bit_5 + cpu__decode__opcode_rc__bit_6 + cpu__decode__opcode_rc__bit_9)) * column17_row13).
    /*intermediate_value/cpu/decode/opcode_rc/bit_9*/ /*column19_row13*/ /*intermediate_value/cpu/decode/opcode_rc/bit_5*/ /*column17_row5*/ /*column17_row13*/ /*intermediate_value/cpu/decode/opcode_rc/bit_6*/ /*column19_row5*/ /*intermediate_value/cpu/decode/opcode_rc/bit_5*/ /*intermediate_value/cpu/decode/opcode_rc/bit_6*/ /*intermediate_value/cpu/decode/opcode_rc/bit_9*/ /*column17_row13*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 16) - 1.
    // val *= denominator_invs[2].

    // res += val * (coefficients[14] + coefficients[15] * adjustments[1]).
    /*coefficients[14]*/ /*coefficients[15]*/ /*adjustments[1]*/

    // Constraint expression for cpu/update_registers/update_pc/tmp0: column19_row3 - cpu__decode__opcode_rc__bit_9 * column17_row9.
    /*column19_row3*/ /*intermediate_value/cpu/decode/opcode_rc/bit_9*/ /*column17_row9*/

    // Numerator: point - trace_generator^(16 * (trace_length / 16 - 1)).
    // val *= numerators[1].
    // Denominator: point^(trace_length / 16) - 1.
    // val *= denominator_invs[2].

    // res += val * (coefficients[16] + coefficients[17] * adjustments[3]).
    /*coefficients[16]*/ /*coefficients[17]*/ /*adjustments[3]*/

    // Constraint expression for cpu/update_registers/update_pc/tmp1: column19_row11 - column19_row3 * column19_row13.
    /*column19_row11*/ /*column19_row3*/ /*column19_row13*/

    // Numerator: point - trace_generator^(16 * (trace_length / 16 - 1)).
    // val *= numerators[1].
    // Denominator: point^(trace_length / 16) - 1.
    // val *= denominator_invs[2].

    // res += val * (coefficients[18] + coefficients[19] * adjustments[3]).
    /*coefficients[18]*/ /*coefficients[19]*/ /*adjustments[3]*/

    // Constraint expression for cpu/update_registers/update_pc/pc_cond_negative: (1 - cpu__decode__opcode_rc__bit_9) * column17_row16 + column19_row3 * (column17_row16 - (column17_row0 + column17_row13)) - ((1 - (cpu__decode__opcode_rc__bit_7 + cpu__decode__opcode_rc__bit_8 + cpu__decode__opcode_rc__bit_9)) * npc_reg_0 + cpu__decode__opcode_rc__bit_7 * column19_row13 + cpu__decode__opcode_rc__bit_8 * (column17_row0 + column19_row13)).
    /*intermediate_value/cpu/decode/opcode_rc/bit_9*/ /*column17_row16*/ /*column19_row3*/ /*column17_row16*/ /*column17_row0*/ /*column17_row13*/ /*intermediate_value/cpu/decode/opcode_rc/bit_7*/ /*intermediate_value/cpu/decode/opcode_rc/bit_8*/ /*intermediate_value/cpu/decode/opcode_rc/bit_9*/ /*intermediate_value/npc_reg_0*/ /*intermediate_value/cpu/decode/opcode_rc/bit_7*/ /*column19_row13*/ /*intermediate_value/cpu/decode/opcode_rc/bit_8*/ /*column17_row0*/ /*column19_row13*/

    // Numerator: point - trace_generator^(16 * (trace_length / 16 - 1)).
    // val *= numerators[1].
    // Denominator: point^(trace_length / 16) - 1.
    // val *= denominator_invs[2].

    // res += val * (coefficients[20] + coefficients[21] * adjustments[3]).
    /*coefficients[20]*/ /*coefficients[21]*/ /*adjustments[3]*/

    // Constraint expression for cpu/update_registers/update_pc/pc_cond_positive: (column19_row11 - cpu__decode__opcode_rc__bit_9) * (column17_row16 - npc_reg_0).
    /*column19_row11*/ /*intermediate_value/cpu/decode/opcode_rc/bit_9*/ /*column17_row16*/ /*intermediate_value/npc_reg_0*/

    // Numerator: point - trace_generator^(16 * (trace_length / 16 - 1)).
    // val *= numerators[1].
    // Denominator: point^(trace_length / 16) - 1.
    // val *= denominator_invs[2].

    // res += val * (coefficients[22] + coefficients[23] * adjustments[3]).
    /*coefficients[22]*/ /*coefficients[23]*/ /*adjustments[3]*/

    // Constraint expression for cpu/update_registers/update_ap/ap_update: column19_row17 - (column19_row1 + cpu__decode__opcode_rc__bit_10 * column19_row13 + cpu__decode__opcode_rc__bit_11 + cpu__decode__opcode_rc__bit_12 * 2).
    /*column19_row17*/ /*column19_row1*/ /*intermediate_value/cpu/decode/opcode_rc/bit_10*/ /*column19_row13*/ /*intermediate_value/cpu/decode/opcode_rc/bit_11*/ /*intermediate_value/cpu/decode/opcode_rc/bit_12*/

    // Numerator: point - trace_generator^(16 * (trace_length / 16 - 1)).
    // val *= numerators[1].
    // Denominator: point^(trace_length / 16) - 1.
    // val *= denominator_invs[2].

    // res += val * (coefficients[24] + coefficients[25] * adjustments[3]).
    /*coefficients[24]*/ /*coefficients[25]*/ /*adjustments[3]*/

    // Constraint expression for cpu/update_registers/update_fp/fp_update: column19_row25 - ((1 - (cpu__decode__opcode_rc__bit_12 + cpu__decode__opcode_rc__bit_13)) * column19_row9 + cpu__decode__opcode_rc__bit_13 * column17_row9 + cpu__decode__opcode_rc__bit_12 * (column19_row1 + 2)).
    /*column19_row25*/ /*intermediate_value/cpu/decode/opcode_rc/bit_12*/ /*intermediate_value/cpu/decode/opcode_rc/bit_13*/ /*column19_row9*/ /*intermediate_value/cpu/decode/opcode_rc/bit_13*/ /*column17_row9*/ /*intermediate_value/cpu/decode/opcode_rc/bit_12*/ /*column19_row1*/

    // Numerator: point - trace_generator^(16 * (trace_length / 16 - 1)).
    // val *= numerators[1].
    // Denominator: point^(trace_length / 16) - 1.
    // val *= denominator_invs[2].

    // res += val * (coefficients[26] + coefficients[27] * adjustments[3]).
    /*coefficients[26]*/ /*coefficients[27]*/ /*adjustments[3]*/

    // Constraint expression for cpu/opcodes/call/push_fp: cpu__decode__opcode_rc__bit_12 * (column17_row9 - column19_row9).
    /*intermediate_value/cpu/decode/opcode_rc/bit_12*/ /*column17_row9*/ /*column19_row9*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 16) - 1.
    // val *= denominator_invs[2].

    // res += val * (coefficients[28] + coefficients[29] * adjustments[1]).
    /*coefficients[28]*/ /*coefficients[29]*/ /*adjustments[1]*/

    // Constraint expression for cpu/opcodes/call/push_pc: cpu__decode__opcode_rc__bit_12 * (column17_row5 - (column17_row0 + cpu__decode__opcode_rc__bit_2 + 1)).
    /*intermediate_value/cpu/decode/opcode_rc/bit_12*/ /*column17_row5*/ /*column17_row0*/ /*intermediate_value/cpu/decode/opcode_rc/bit_2*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 16) - 1.
    // val *= denominator_invs[2].

    // res += val * (coefficients[30] + coefficients[31] * adjustments[1]).
    /*coefficients[30]*/ /*coefficients[31]*/ /*adjustments[1]*/

    // Constraint expression for cpu/opcodes/assert_eq/assert_eq: cpu__decode__opcode_rc__bit_14 * (column17_row9 - column19_row13).
    /*intermediate_value/cpu/decode/opcode_rc/bit_14*/ /*column17_row9*/ /*column19_row13*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 16) - 1.
    // val *= denominator_invs[2].

    // res += val * (coefficients[32] + coefficients[33] * adjustments[1]).
    /*coefficients[32]*/ /*coefficients[33]*/ /*adjustments[1]*/

    // Constraint expression for initial_ap: column19_row1 - initial_ap.
    /*column19_row1*/ /*initial_ap*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point - 1.
    // val *= denominator_invs[3].

    // res += val * (coefficients[34] + coefficients[35] * adjustments[4]).
    /*coefficients[34]*/ /*coefficients[35]*/ /*adjustments[4]*/

    // Constraint expression for initial_fp: column19_row9 - initial_ap.
    /*column19_row9*/ /*initial_ap*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point - 1.
    // val *= denominator_invs[3].

    // res += val * (coefficients[36] + coefficients[37] * adjustments[4]).
    /*coefficients[36]*/ /*coefficients[37]*/ /*adjustments[4]*/

    // Constraint expression for initial_pc: column17_row0 - initial_pc.
    /*column17_row0*/ /*initial_pc*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point - 1.
    // val *= denominator_invs[3].

    // res += val * (coefficients[38] + coefficients[39] * adjustments[4]).
    /*coefficients[38]*/ /*coefficients[39]*/ /*adjustments[4]*/

    // Constraint expression for final_ap: column19_row1 - final_ap.
    /*column19_row1*/ /*final_ap*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point - trace_generator^(16 * (trace_length / 16 - 1)).
    // val *= denominator_invs[4].

    // res += val * (coefficients[40] + coefficients[41] * adjustments[4]).
    /*coefficients[40]*/ /*coefficients[41]*/ /*adjustments[4]*/

    // Constraint expression for final_pc: column17_row0 - final_pc.
    /*column17_row0*/ /*final_pc*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point - trace_generator^(16 * (trace_length / 16 - 1)).
    // val *= denominator_invs[4].

    // res += val * (coefficients[42] + coefficients[43] * adjustments[4]).
    /*coefficients[42]*/ /*coefficients[43]*/ /*adjustments[4]*/

    // Constraint expression for memory/multi_column_perm/perm/init0: (memory/multi_column_perm/perm/interaction_elm - (column18_row0 + memory/multi_column_perm/hash_interaction_elm0 * column18_row1)) * column21_inter1_row0 + column17_row0 + memory/multi_column_perm/hash_interaction_elm0 * column17_row1 - memory/multi_column_perm/perm/interaction_elm.
    /*memory/multi_column_perm/perm/interaction_elm*/ /*column18_row0*/ /*memory/multi_column_perm/hash_interaction_elm0*/ /*column18_row1*/ /*column21_inter1_row0*/ /*column17_row0*/ /*memory/multi_column_perm/hash_interaction_elm0*/ /*column17_row1*/ /*memory/multi_column_perm/perm/interaction_elm*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point - 1.
    // val *= denominator_invs[3].

    // res += val * (coefficients[44] + coefficients[45] * adjustments[5]).
    /*coefficients[44]*/ /*coefficients[45]*/ /*adjustments[5]*/

    // Constraint expression for memory/multi_column_perm/perm/step0: (memory/multi_column_perm/perm/interaction_elm - (column18_row2 + memory/multi_column_perm/hash_interaction_elm0 * column18_row3)) * column21_inter1_row2 - (memory/multi_column_perm/perm/interaction_elm - (column17_row2 + memory/multi_column_perm/hash_interaction_elm0 * column17_row3)) * column21_inter1_row0.
    /*memory/multi_column_perm/perm/interaction_elm*/ /*column18_row2*/ /*memory/multi_column_perm/hash_interaction_elm0*/ /*column18_row3*/ /*column21_inter1_row2*/ /*memory/multi_column_perm/perm/interaction_elm*/ /*column17_row2*/ /*memory/multi_column_perm/hash_interaction_elm0*/ /*column17_row3*/ /*column21_inter1_row0*/

    // Numerator: point - trace_generator^(2 * (trace_length / 2 - 1)).
    // val *= numerators[2].
    // Denominator: point^(trace_length / 2) - 1.
    // val *= denominator_invs[5].

    // res += val * (coefficients[46] + coefficients[47] * adjustments[6]).
    /*coefficients[46]*/ /*coefficients[47]*/ /*adjustments[6]*/

    // Constraint expression for memory/multi_column_perm/perm/last: column21_inter1_row0 - memory/multi_column_perm/perm/public_memory_prod.
    /*column21_inter1_row0*/ /*memory/multi_column_perm/perm/public_memory_prod*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point - trace_generator^(2 * (trace_length / 2 - 1)).
    // val *= denominator_invs[6].

    // res += val * (coefficients[48] + coefficients[49] * adjustments[4]).
    /*coefficients[48]*/ /*coefficients[49]*/ /*adjustments[4]*/

    // Constraint expression for memory/diff_is_bit: memory__address_diff_0 * memory__address_diff_0 - memory__address_diff_0.
    /*intermediate_value/memory/address_diff_0*/ /*intermediate_value/memory/address_diff_0*/ /*intermediate_value/memory/address_diff_0*/

    // Numerator: point - trace_generator^(2 * (trace_length / 2 - 1)).
    // val *= numerators[2].
    // Denominator: point^(trace_length / 2) - 1.
    // val *= denominator_invs[5].

    // res += val * (coefficients[50] + coefficients[51] * adjustments[6]).
    /*coefficients[50]*/ /*coefficients[51]*/ /*adjustments[6]*/

    // Constraint expression for memory/is_func: (memory__address_diff_0 - 1) * (column18_row1 - column18_row3).
    /*intermediate_value/memory/address_diff_0*/ /*column18_row1*/ /*column18_row3*/

    // Numerator: point - trace_generator^(2 * (trace_length / 2 - 1)).
    // val *= numerators[2].
    // Denominator: point^(trace_length / 2) - 1.
    // val *= denominator_invs[5].

    // res += val * (coefficients[52] + coefficients[53] * adjustments[6]).
    /*coefficients[52]*/ /*coefficients[53]*/ /*adjustments[6]*/

    // Constraint expression for public_memory_addr_zero: column17_row2.
    /*column17_row2*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 8) - 1.
    // val *= denominator_invs[7].

    // res += val * (coefficients[54] + coefficients[55] * adjustments[7]).
    /*coefficients[54]*/ /*coefficients[55]*/ /*adjustments[7]*/

    // Constraint expression for public_memory_value_zero: column17_row3.
    /*column17_row3*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 8) - 1.
    // val *= denominator_invs[7].

    // res += val * (coefficients[56] + coefficients[57] * adjustments[7]).
    /*coefficients[56]*/ /*coefficients[57]*/ /*adjustments[7]*/

    // Constraint expression for rc16/perm/init0: (rc16/perm/interaction_elm - column19_row2) * column21_inter1_row1 + column19_row0 - rc16/perm/interaction_elm.
    /*rc16/perm/interaction_elm*/ /*column19_row2*/ /*column21_inter1_row1*/ /*column19_row0*/ /*rc16/perm/interaction_elm*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point - 1.
    // val *= denominator_invs[3].

    // res += val * (coefficients[58] + coefficients[59] * adjustments[5]).
    /*coefficients[58]*/ /*coefficients[59]*/ /*adjustments[5]*/

    // Constraint expression for rc16/perm/step0: (rc16/perm/interaction_elm - column19_row6) * column21_inter1_row5 - (rc16/perm/interaction_elm - column19_row4) * column21_inter1_row1.
    /*rc16/perm/interaction_elm*/ /*column19_row6*/ /*column21_inter1_row5*/ /*rc16/perm/interaction_elm*/ /*column19_row4*/ /*column21_inter1_row1*/

    // Numerator: point - trace_generator^(4 * (trace_length / 4 - 1)).
    // val *= numerators[3].
    // Denominator: point^(trace_length / 4) - 1.
    // val *= denominator_invs[8].

    // res += val * (coefficients[60] + coefficients[61] * adjustments[8]).
    /*coefficients[60]*/ /*coefficients[61]*/ /*adjustments[8]*/

    // Constraint expression for rc16/perm/last: column21_inter1_row1 - rc16/perm/public_memory_prod.
    /*column21_inter1_row1*/ /*rc16/perm/public_memory_prod*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point - trace_generator^(4 * (trace_length / 4 - 1)).
    // val *= denominator_invs[9].

    // res += val * (coefficients[62] + coefficients[63] * adjustments[4]).
    /*coefficients[62]*/ /*coefficients[63]*/ /*adjustments[4]*/

    // Constraint expression for rc16/diff_is_bit: rc16__diff_0 * rc16__diff_0 - rc16__diff_0.
    /*intermediate_value/rc16/diff_0*/ /*intermediate_value/rc16/diff_0*/ /*intermediate_value/rc16/diff_0*/

    // Numerator: point - trace_generator^(4 * (trace_length / 4 - 1)).
    // val *= numerators[3].
    // Denominator: point^(trace_length / 4) - 1.
    // val *= denominator_invs[8].

    // res += val * (coefficients[64] + coefficients[65] * adjustments[8]).
    /*coefficients[64]*/ /*coefficients[65]*/ /*adjustments[8]*/

    // Constraint expression for rc16/minimum: column19_row2 - rc_min.
    /*column19_row2*/ /*rc_min*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point - 1.
    // val *= denominator_invs[3].

    // res += val * (coefficients[66] + coefficients[67] * adjustments[4]).
    /*coefficients[66]*/ /*coefficients[67]*/ /*adjustments[4]*/

    // Constraint expression for rc16/maximum: column19_row2 - rc_max.
    /*column19_row2*/ /*rc_max*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point - trace_generator^(4 * (trace_length / 4 - 1)).
    // val *= denominator_invs[9].

    // res += val * (coefficients[68] + coefficients[69] * adjustments[4]).
    /*coefficients[68]*/ /*coefficients[69]*/ /*adjustments[4]*/

    // Constraint expression for pedersen/hash0/ec_subset_sum/booleanity_test: pedersen__hash0__ec_subset_sum__bit_0 * (pedersen__hash0__ec_subset_sum__bit_0 - 1).
    /*intermediate_value/pedersen/hash0/ec_subset_sum/bit_0*/ /*intermediate_value/pedersen/hash0/ec_subset_sum/bit_0*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[4].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[70] + coefficients[71] * adjustments[9]).
    /*coefficients[70]*/ /*coefficients[71]*/ /*adjustments[9]*/

    // Constraint expression for pedersen/hash0/ec_subset_sum/bit_extraction_end: column4_row0.
    /*column4_row0*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 256) - trace_generator^(63 * trace_length / 64).
    // val *= denominator_invs[10].

    // res += val * (coefficients[72] + coefficients[73] * adjustments[10]).
    /*coefficients[72]*/ /*coefficients[73]*/ /*adjustments[10]*/

    // Constraint expression for pedersen/hash0/ec_subset_sum/zeros_tail: column4_row0.
    /*column4_row0*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= denominator_invs[11].

    // res += val * (coefficients[74] + coefficients[75] * adjustments[10]).
    /*coefficients[74]*/ /*coefficients[75]*/ /*adjustments[10]*/

    // Constraint expression for pedersen/hash0/ec_subset_sum/add_points/slope: pedersen__hash0__ec_subset_sum__bit_0 * (column2_row0 - pedersen__points__y) - column3_row0 * (column1_row0 - pedersen__points__x).
    /*intermediate_value/pedersen/hash0/ec_subset_sum/bit_0*/ /*column2_row0*/ /*periodic_column/pedersen/points/y*/ /*column3_row0*/ /*column1_row0*/ /*periodic_column/pedersen/points/x*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[4].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[76] + coefficients[77] * adjustments[9]).
    /*coefficients[76]*/ /*coefficients[77]*/ /*adjustments[9]*/

    // Constraint expression for pedersen/hash0/ec_subset_sum/add_points/x: column3_row0 * column3_row0 - pedersen__hash0__ec_subset_sum__bit_0 * (column1_row0 + pedersen__points__x + column1_row1).
    /*column3_row0*/ /*column3_row0*/ /*intermediate_value/pedersen/hash0/ec_subset_sum/bit_0*/ /*column1_row0*/ /*periodic_column/pedersen/points/x*/ /*column1_row1*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[4].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[78] + coefficients[79] * adjustments[9]).
    /*coefficients[78]*/ /*coefficients[79]*/ /*adjustments[9]*/

    // Constraint expression for pedersen/hash0/ec_subset_sum/add_points/y: pedersen__hash0__ec_subset_sum__bit_0 * (column2_row0 + column2_row1) - column3_row0 * (column1_row0 - column1_row1).
    /*intermediate_value/pedersen/hash0/ec_subset_sum/bit_0*/ /*column2_row0*/ /*column2_row1*/ /*column3_row0*/ /*column1_row0*/ /*column1_row1*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[4].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[80] + coefficients[81] * adjustments[9]).
    /*coefficients[80]*/ /*coefficients[81]*/ /*adjustments[9]*/

    // Constraint expression for pedersen/hash0/ec_subset_sum/copy_point/x: pedersen__hash0__ec_subset_sum__bit_neg_0 * (column1_row1 - column1_row0).
    /*intermediate_value/pedersen/hash0/ec_subset_sum/bit_neg_0*/ /*column1_row1*/ /*column1_row0*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[4].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[82] + coefficients[83] * adjustments[9]).
    /*coefficients[82]*/ /*coefficients[83]*/ /*adjustments[9]*/

    // Constraint expression for pedersen/hash0/ec_subset_sum/copy_point/y: pedersen__hash0__ec_subset_sum__bit_neg_0 * (column2_row1 - column2_row0).
    /*intermediate_value/pedersen/hash0/ec_subset_sum/bit_neg_0*/ /*column2_row1*/ /*column2_row0*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[4].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[84] + coefficients[85] * adjustments[9]).
    /*coefficients[84]*/ /*coefficients[85]*/ /*adjustments[9]*/

    // Constraint expression for pedersen/hash0/copy_point/x: column1_row256 - column1_row255.
    /*column1_row256*/ /*column1_row255*/

    // Numerator: point^(trace_length / 512) - trace_generator^(trace_length / 2).
    // val *= numerators[5].
    // Denominator: point^(trace_length / 256) - 1.
    // val *= denominator_invs[12].

    // res += val * (coefficients[86] + coefficients[87] * adjustments[11]).
    /*coefficients[86]*/ /*coefficients[87]*/ /*adjustments[11]*/

    // Constraint expression for pedersen/hash0/copy_point/y: column2_row256 - column2_row255.
    /*column2_row256*/ /*column2_row255*/

    // Numerator: point^(trace_length / 512) - trace_generator^(trace_length / 2).
    // val *= numerators[5].
    // Denominator: point^(trace_length / 256) - 1.
    // val *= denominator_invs[12].

    // res += val * (coefficients[88] + coefficients[89] * adjustments[11]).
    /*coefficients[88]*/ /*coefficients[89]*/ /*adjustments[11]*/

    // Constraint expression for pedersen/hash0/init/x: column1_row0 - pedersen/shift_point.x.
    /*column1_row0*/ /*pedersen/shift_point.x*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[90] + coefficients[91] * adjustments[12]).
    /*coefficients[90]*/ /*coefficients[91]*/ /*adjustments[12]*/

    // Constraint expression for pedersen/hash0/init/y: column2_row0 - pedersen/shift_point.y.
    /*column2_row0*/ /*pedersen/shift_point.y*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[92] + coefficients[93] * adjustments[12]).
    /*coefficients[92]*/ /*coefficients[93]*/ /*adjustments[12]*/

    // Constraint expression for pedersen/hash1/ec_subset_sum/booleanity_test: pedersen__hash1__ec_subset_sum__bit_0 * (pedersen__hash1__ec_subset_sum__bit_0 - 1).
    /*intermediate_value/pedersen/hash1/ec_subset_sum/bit_0*/ /*intermediate_value/pedersen/hash1/ec_subset_sum/bit_0*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[4].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[94] + coefficients[95] * adjustments[9]).
    /*coefficients[94]*/ /*coefficients[95]*/ /*adjustments[9]*/

    // Constraint expression for pedersen/hash1/ec_subset_sum/bit_extraction_end: column8_row0.
    /*column8_row0*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 256) - trace_generator^(63 * trace_length / 64).
    // val *= denominator_invs[10].

    // res += val * (coefficients[96] + coefficients[97] * adjustments[10]).
    /*coefficients[96]*/ /*coefficients[97]*/ /*adjustments[10]*/

    // Constraint expression for pedersen/hash1/ec_subset_sum/zeros_tail: column8_row0.
    /*column8_row0*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= denominator_invs[11].

    // res += val * (coefficients[98] + coefficients[99] * adjustments[10]).
    /*coefficients[98]*/ /*coefficients[99]*/ /*adjustments[10]*/

    // Constraint expression for pedersen/hash1/ec_subset_sum/add_points/slope: pedersen__hash1__ec_subset_sum__bit_0 * (column6_row0 - pedersen__points__y) - column7_row0 * (column5_row0 - pedersen__points__x).
    /*intermediate_value/pedersen/hash1/ec_subset_sum/bit_0*/ /*column6_row0*/ /*periodic_column/pedersen/points/y*/ /*column7_row0*/ /*column5_row0*/ /*periodic_column/pedersen/points/x*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[4].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[100] + coefficients[101] * adjustments[9]).
    /*coefficients[100]*/ /*coefficients[101]*/ /*adjustments[9]*/

    // Constraint expression for pedersen/hash1/ec_subset_sum/add_points/x: column7_row0 * column7_row0 - pedersen__hash1__ec_subset_sum__bit_0 * (column5_row0 + pedersen__points__x + column5_row1).
    /*column7_row0*/ /*column7_row0*/ /*intermediate_value/pedersen/hash1/ec_subset_sum/bit_0*/ /*column5_row0*/ /*periodic_column/pedersen/points/x*/ /*column5_row1*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[4].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[102] + coefficients[103] * adjustments[9]).
    /*coefficients[102]*/ /*coefficients[103]*/ /*adjustments[9]*/

    // Constraint expression for pedersen/hash1/ec_subset_sum/add_points/y: pedersen__hash1__ec_subset_sum__bit_0 * (column6_row0 + column6_row1) - column7_row0 * (column5_row0 - column5_row1).
    /*intermediate_value/pedersen/hash1/ec_subset_sum/bit_0*/ /*column6_row0*/ /*column6_row1*/ /*column7_row0*/ /*column5_row0*/ /*column5_row1*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[4].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[104] + coefficients[105] * adjustments[9]).
    /*coefficients[104]*/ /*coefficients[105]*/ /*adjustments[9]*/

    // Constraint expression for pedersen/hash1/ec_subset_sum/copy_point/x: pedersen__hash1__ec_subset_sum__bit_neg_0 * (column5_row1 - column5_row0).
    /*intermediate_value/pedersen/hash1/ec_subset_sum/bit_neg_0*/ /*column5_row1*/ /*column5_row0*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[4].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[106] + coefficients[107] * adjustments[9]).
    /*coefficients[106]*/ /*coefficients[107]*/ /*adjustments[9]*/

    // Constraint expression for pedersen/hash1/ec_subset_sum/copy_point/y: pedersen__hash1__ec_subset_sum__bit_neg_0 * (column6_row1 - column6_row0).
    /*intermediate_value/pedersen/hash1/ec_subset_sum/bit_neg_0*/ /*column6_row1*/ /*column6_row0*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[4].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[108] + coefficients[109] * adjustments[9]).
    /*coefficients[108]*/ /*coefficients[109]*/ /*adjustments[9]*/

    // Constraint expression for pedersen/hash1/copy_point/x: column5_row256 - column5_row255.
    /*column5_row256*/ /*column5_row255*/

    // Numerator: point^(trace_length / 512) - trace_generator^(trace_length / 2).
    // val *= numerators[5].
    // Denominator: point^(trace_length / 256) - 1.
    // val *= denominator_invs[12].

    // res += val * (coefficients[110] + coefficients[111] * adjustments[11]).
    /*coefficients[110]*/ /*coefficients[111]*/ /*adjustments[11]*/

    // Constraint expression for pedersen/hash1/copy_point/y: column6_row256 - column6_row255.
    /*column6_row256*/ /*column6_row255*/

    // Numerator: point^(trace_length / 512) - trace_generator^(trace_length / 2).
    // val *= numerators[5].
    // Denominator: point^(trace_length / 256) - 1.
    // val *= denominator_invs[12].

    // res += val * (coefficients[112] + coefficients[113] * adjustments[11]).
    /*coefficients[112]*/ /*coefficients[113]*/ /*adjustments[11]*/

    // Constraint expression for pedersen/hash1/init/x: column5_row0 - pedersen/shift_point.x.
    /*column5_row0*/ /*pedersen/shift_point.x*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[114] + coefficients[115] * adjustments[12]).
    /*coefficients[114]*/ /*coefficients[115]*/ /*adjustments[12]*/

    // Constraint expression for pedersen/hash1/init/y: column6_row0 - pedersen/shift_point.y.
    /*column6_row0*/ /*pedersen/shift_point.y*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[116] + coefficients[117] * adjustments[12]).
    /*coefficients[116]*/ /*coefficients[117]*/ /*adjustments[12]*/

    // Constraint expression for pedersen/hash2/ec_subset_sum/booleanity_test: pedersen__hash2__ec_subset_sum__bit_0 * (pedersen__hash2__ec_subset_sum__bit_0 - 1).
    /*intermediate_value/pedersen/hash2/ec_subset_sum/bit_0*/ /*intermediate_value/pedersen/hash2/ec_subset_sum/bit_0*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[4].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[118] + coefficients[119] * adjustments[9]).
    /*coefficients[118]*/ /*coefficients[119]*/ /*adjustments[9]*/

    // Constraint expression for pedersen/hash2/ec_subset_sum/bit_extraction_end: column12_row0.
    /*column12_row0*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 256) - trace_generator^(63 * trace_length / 64).
    // val *= denominator_invs[10].

    // res += val * (coefficients[120] + coefficients[121] * adjustments[10]).
    /*coefficients[120]*/ /*coefficients[121]*/ /*adjustments[10]*/

    // Constraint expression for pedersen/hash2/ec_subset_sum/zeros_tail: column12_row0.
    /*column12_row0*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= denominator_invs[11].

    // res += val * (coefficients[122] + coefficients[123] * adjustments[10]).
    /*coefficients[122]*/ /*coefficients[123]*/ /*adjustments[10]*/

    // Constraint expression for pedersen/hash2/ec_subset_sum/add_points/slope: pedersen__hash2__ec_subset_sum__bit_0 * (column10_row0 - pedersen__points__y) - column11_row0 * (column9_row0 - pedersen__points__x).
    /*intermediate_value/pedersen/hash2/ec_subset_sum/bit_0*/ /*column10_row0*/ /*periodic_column/pedersen/points/y*/ /*column11_row0*/ /*column9_row0*/ /*periodic_column/pedersen/points/x*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[4].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[124] + coefficients[125] * adjustments[9]).
    /*coefficients[124]*/ /*coefficients[125]*/ /*adjustments[9]*/

    // Constraint expression for pedersen/hash2/ec_subset_sum/add_points/x: column11_row0 * column11_row0 - pedersen__hash2__ec_subset_sum__bit_0 * (column9_row0 + pedersen__points__x + column9_row1).
    /*column11_row0*/ /*column11_row0*/ /*intermediate_value/pedersen/hash2/ec_subset_sum/bit_0*/ /*column9_row0*/ /*periodic_column/pedersen/points/x*/ /*column9_row1*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[4].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[126] + coefficients[127] * adjustments[9]).
    /*coefficients[126]*/ /*coefficients[127]*/ /*adjustments[9]*/

    // Constraint expression for pedersen/hash2/ec_subset_sum/add_points/y: pedersen__hash2__ec_subset_sum__bit_0 * (column10_row0 + column10_row1) - column11_row0 * (column9_row0 - column9_row1).
    /*intermediate_value/pedersen/hash2/ec_subset_sum/bit_0*/ /*column10_row0*/ /*column10_row1*/ /*column11_row0*/ /*column9_row0*/ /*column9_row1*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[4].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[128] + coefficients[129] * adjustments[9]).
    /*coefficients[128]*/ /*coefficients[129]*/ /*adjustments[9]*/

    // Constraint expression for pedersen/hash2/ec_subset_sum/copy_point/x: pedersen__hash2__ec_subset_sum__bit_neg_0 * (column9_row1 - column9_row0).
    /*intermediate_value/pedersen/hash2/ec_subset_sum/bit_neg_0*/ /*column9_row1*/ /*column9_row0*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[4].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[130] + coefficients[131] * adjustments[9]).
    /*coefficients[130]*/ /*coefficients[131]*/ /*adjustments[9]*/

    // Constraint expression for pedersen/hash2/ec_subset_sum/copy_point/y: pedersen__hash2__ec_subset_sum__bit_neg_0 * (column10_row1 - column10_row0).
    /*intermediate_value/pedersen/hash2/ec_subset_sum/bit_neg_0*/ /*column10_row1*/ /*column10_row0*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[4].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[132] + coefficients[133] * adjustments[9]).
    /*coefficients[132]*/ /*coefficients[133]*/ /*adjustments[9]*/

    // Constraint expression for pedersen/hash2/copy_point/x: column9_row256 - column9_row255.
    /*column9_row256*/ /*column9_row255*/

    // Numerator: point^(trace_length / 512) - trace_generator^(trace_length / 2).
    // val *= numerators[5].
    // Denominator: point^(trace_length / 256) - 1.
    // val *= denominator_invs[12].

    // res += val * (coefficients[134] + coefficients[135] * adjustments[11]).
    /*coefficients[134]*/ /*coefficients[135]*/ /*adjustments[11]*/

    // Constraint expression for pedersen/hash2/copy_point/y: column10_row256 - column10_row255.
    /*column10_row256*/ /*column10_row255*/

    // Numerator: point^(trace_length / 512) - trace_generator^(trace_length / 2).
    // val *= numerators[5].
    // Denominator: point^(trace_length / 256) - 1.
    // val *= denominator_invs[12].

    // res += val * (coefficients[136] + coefficients[137] * adjustments[11]).
    /*coefficients[136]*/ /*coefficients[137]*/ /*adjustments[11]*/

    // Constraint expression for pedersen/hash2/init/x: column9_row0 - pedersen/shift_point.x.
    /*column9_row0*/ /*pedersen/shift_point.x*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[138] + coefficients[139] * adjustments[12]).
    /*coefficients[138]*/ /*coefficients[139]*/ /*adjustments[12]*/

    // Constraint expression for pedersen/hash2/init/y: column10_row0 - pedersen/shift_point.y.
    /*column10_row0*/ /*pedersen/shift_point.y*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[140] + coefficients[141] * adjustments[12]).
    /*coefficients[140]*/ /*coefficients[141]*/ /*adjustments[12]*/

    // Constraint expression for pedersen/hash3/ec_subset_sum/booleanity_test: pedersen__hash3__ec_subset_sum__bit_0 * (pedersen__hash3__ec_subset_sum__bit_0 - 1).
    /*intermediate_value/pedersen/hash3/ec_subset_sum/bit_0*/ /*intermediate_value/pedersen/hash3/ec_subset_sum/bit_0*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[4].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[142] + coefficients[143] * adjustments[9]).
    /*coefficients[142]*/ /*coefficients[143]*/ /*adjustments[9]*/

    // Constraint expression for pedersen/hash3/ec_subset_sum/bit_extraction_end: column16_row0.
    /*column16_row0*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 256) - trace_generator^(63 * trace_length / 64).
    // val *= denominator_invs[10].

    // res += val * (coefficients[144] + coefficients[145] * adjustments[10]).
    /*coefficients[144]*/ /*coefficients[145]*/ /*adjustments[10]*/

    // Constraint expression for pedersen/hash3/ec_subset_sum/zeros_tail: column16_row0.
    /*column16_row0*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= denominator_invs[11].

    // res += val * (coefficients[146] + coefficients[147] * adjustments[10]).
    /*coefficients[146]*/ /*coefficients[147]*/ /*adjustments[10]*/

    // Constraint expression for pedersen/hash3/ec_subset_sum/add_points/slope: pedersen__hash3__ec_subset_sum__bit_0 * (column14_row0 - pedersen__points__y) - column15_row0 * (column13_row0 - pedersen__points__x).
    /*intermediate_value/pedersen/hash3/ec_subset_sum/bit_0*/ /*column14_row0*/ /*periodic_column/pedersen/points/y*/ /*column15_row0*/ /*column13_row0*/ /*periodic_column/pedersen/points/x*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[4].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[148] + coefficients[149] * adjustments[9]).
    /*coefficients[148]*/ /*coefficients[149]*/ /*adjustments[9]*/

    // Constraint expression for pedersen/hash3/ec_subset_sum/add_points/x: column15_row0 * column15_row0 - pedersen__hash3__ec_subset_sum__bit_0 * (column13_row0 + pedersen__points__x + column13_row1).
    /*column15_row0*/ /*column15_row0*/ /*intermediate_value/pedersen/hash3/ec_subset_sum/bit_0*/ /*column13_row0*/ /*periodic_column/pedersen/points/x*/ /*column13_row1*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[4].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[150] + coefficients[151] * adjustments[9]).
    /*coefficients[150]*/ /*coefficients[151]*/ /*adjustments[9]*/

    // Constraint expression for pedersen/hash3/ec_subset_sum/add_points/y: pedersen__hash3__ec_subset_sum__bit_0 * (column14_row0 + column14_row1) - column15_row0 * (column13_row0 - column13_row1).
    /*intermediate_value/pedersen/hash3/ec_subset_sum/bit_0*/ /*column14_row0*/ /*column14_row1*/ /*column15_row0*/ /*column13_row0*/ /*column13_row1*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[4].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[152] + coefficients[153] * adjustments[9]).
    /*coefficients[152]*/ /*coefficients[153]*/ /*adjustments[9]*/

    // Constraint expression for pedersen/hash3/ec_subset_sum/copy_point/x: pedersen__hash3__ec_subset_sum__bit_neg_0 * (column13_row1 - column13_row0).
    /*intermediate_value/pedersen/hash3/ec_subset_sum/bit_neg_0*/ /*column13_row1*/ /*column13_row0*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[4].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[154] + coefficients[155] * adjustments[9]).
    /*coefficients[154]*/ /*coefficients[155]*/ /*adjustments[9]*/

    // Constraint expression for pedersen/hash3/ec_subset_sum/copy_point/y: pedersen__hash3__ec_subset_sum__bit_neg_0 * (column14_row1 - column14_row0).
    /*intermediate_value/pedersen/hash3/ec_subset_sum/bit_neg_0*/ /*column14_row1*/ /*column14_row0*/

    // Numerator: point^(trace_length / 256) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[4].
    // Denominator: point^trace_length - 1.
    // val *= denominator_invs[0].

    // res += val * (coefficients[156] + coefficients[157] * adjustments[9]).
    /*coefficients[156]*/ /*coefficients[157]*/ /*adjustments[9]*/

    // Constraint expression for pedersen/hash3/copy_point/x: column13_row256 - column13_row255.
    /*column13_row256*/ /*column13_row255*/

    // Numerator: point^(trace_length / 512) - trace_generator^(trace_length / 2).
    // val *= numerators[5].
    // Denominator: point^(trace_length / 256) - 1.
    // val *= denominator_invs[12].

    // res += val * (coefficients[158] + coefficients[159] * adjustments[11]).
    /*coefficients[158]*/ /*coefficients[159]*/ /*adjustments[11]*/

    // Constraint expression for pedersen/hash3/copy_point/y: column14_row256 - column14_row255.
    /*column14_row256*/ /*column14_row255*/

    // Numerator: point^(trace_length / 512) - trace_generator^(trace_length / 2).
    // val *= numerators[5].
    // Denominator: point^(trace_length / 256) - 1.
    // val *= denominator_invs[12].

    // res += val * (coefficients[160] + coefficients[161] * adjustments[11]).
    /*coefficients[160]*/ /*coefficients[161]*/ /*adjustments[11]*/

    // Constraint expression for pedersen/hash3/init/x: column13_row0 - pedersen/shift_point.x.
    /*column13_row0*/ /*pedersen/shift_point.x*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[162] + coefficients[163] * adjustments[12]).
    /*coefficients[162]*/ /*coefficients[163]*/ /*adjustments[12]*/

    // Constraint expression for pedersen/hash3/init/y: column14_row0 - pedersen/shift_point.y.
    /*column14_row0*/ /*pedersen/shift_point.y*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[164] + coefficients[165] * adjustments[12]).
    /*coefficients[164]*/ /*coefficients[165]*/ /*adjustments[12]*/

    // Constraint expression for pedersen/input0_value0: column17_row7 - column4_row0.
    /*column17_row7*/ /*column4_row0*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[166] + coefficients[167] * adjustments[12]).
    /*coefficients[166]*/ /*coefficients[167]*/ /*adjustments[12]*/

    // Constraint expression for pedersen/input0_value1: column17_row135 - column8_row0.
    /*column17_row135*/ /*column8_row0*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[168] + coefficients[169] * adjustments[12]).
    /*coefficients[168]*/ /*coefficients[169]*/ /*adjustments[12]*/

    // Constraint expression for pedersen/input0_value2: column17_row263 - column12_row0.
    /*column17_row263*/ /*column12_row0*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[170] + coefficients[171] * adjustments[12]).
    /*coefficients[170]*/ /*coefficients[171]*/ /*adjustments[12]*/

    // Constraint expression for pedersen/input0_value3: column17_row391 - column16_row0.
    /*column17_row391*/ /*column16_row0*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[172] + coefficients[173] * adjustments[12]).
    /*coefficients[172]*/ /*coefficients[173]*/ /*adjustments[12]*/

    // Constraint expression for pedersen/input0_addr: column17_row134 - (column17_row38 + 1).
    /*column17_row134*/ /*column17_row38*/

    // Numerator: point - trace_generator^(128 * (trace_length / 128 - 1)).
    // val *= numerators[6].
    // Denominator: point^(trace_length / 128) - 1.
    // val *= denominator_invs[14].

    // res += val * (coefficients[174] + coefficients[175] * adjustments[13]).
    /*coefficients[174]*/ /*coefficients[175]*/ /*adjustments[13]*/

    // Constraint expression for pedersen/init_addr: column17_row6 - initial_pedersen_addr.
    /*column17_row6*/ /*initial_pedersen_addr*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point - 1.
    // val *= denominator_invs[3].

    // res += val * (coefficients[176] + coefficients[177] * adjustments[4]).
    /*coefficients[176]*/ /*coefficients[177]*/ /*adjustments[4]*/

    // Constraint expression for pedersen/input1_value0: column17_row71 - column4_row256.
    /*column17_row71*/ /*column4_row256*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[178] + coefficients[179] * adjustments[12]).
    /*coefficients[178]*/ /*coefficients[179]*/ /*adjustments[12]*/

    // Constraint expression for pedersen/input1_value1: column17_row199 - column8_row256.
    /*column17_row199*/ /*column8_row256*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[180] + coefficients[181] * adjustments[12]).
    /*coefficients[180]*/ /*coefficients[181]*/ /*adjustments[12]*/

    // Constraint expression for pedersen/input1_value2: column17_row327 - column12_row256.
    /*column17_row327*/ /*column12_row256*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[182] + coefficients[183] * adjustments[12]).
    /*coefficients[182]*/ /*coefficients[183]*/ /*adjustments[12]*/

    // Constraint expression for pedersen/input1_value3: column17_row455 - column16_row256.
    /*column17_row455*/ /*column16_row256*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[184] + coefficients[185] * adjustments[12]).
    /*coefficients[184]*/ /*coefficients[185]*/ /*adjustments[12]*/

    // Constraint expression for pedersen/input1_addr: column17_row70 - (column17_row6 + 1).
    /*column17_row70*/ /*column17_row6*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 128) - 1.
    // val *= denominator_invs[14].

    // res += val * (coefficients[186] + coefficients[187] * adjustments[14]).
    /*coefficients[186]*/ /*coefficients[187]*/ /*adjustments[14]*/

    // Constraint expression for pedersen/output_value0: column17_row39 - column1_row511.
    /*column17_row39*/ /*column1_row511*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[188] + coefficients[189] * adjustments[12]).
    /*coefficients[188]*/ /*coefficients[189]*/ /*adjustments[12]*/

    // Constraint expression for pedersen/output_value1: column17_row167 - column5_row511.
    /*column17_row167*/ /*column5_row511*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[190] + coefficients[191] * adjustments[12]).
    /*coefficients[190]*/ /*coefficients[191]*/ /*adjustments[12]*/

    // Constraint expression for pedersen/output_value2: column17_row295 - column9_row511.
    /*column17_row295*/ /*column9_row511*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[192] + coefficients[193] * adjustments[12]).
    /*coefficients[192]*/ /*coefficients[193]*/ /*adjustments[12]*/

    // Constraint expression for pedersen/output_value3: column17_row423 - column13_row511.
    /*column17_row423*/ /*column13_row511*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 512) - 1.
    // val *= denominator_invs[13].

    // res += val * (coefficients[194] + coefficients[195] * adjustments[12]).
    /*coefficients[194]*/ /*coefficients[195]*/ /*adjustments[12]*/

    // Constraint expression for pedersen/output_addr: column17_row38 - (column17_row70 + 1).
    /*column17_row38*/ /*column17_row70*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 128) - 1.
    // val *= denominator_invs[14].

    // res += val * (coefficients[196] + coefficients[197] * adjustments[14]).
    /*coefficients[196]*/ /*coefficients[197]*/ /*adjustments[14]*/

    // Constraint expression for rc_builtin/value: rc_builtin__value7_0 - column17_row103.
    /*intermediate_value/rc_builtin/value7_0*/ /*column17_row103*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 128) - 1.
    // val *= denominator_invs[14].

    // res += val * (coefficients[198] + coefficients[199] * adjustments[14]).
    /*coefficients[198]*/ /*coefficients[199]*/ /*adjustments[14]*/

    // Constraint expression for rc_builtin/addr_step: column17_row230 - (column17_row102 + 1).
    /*column17_row230*/ /*column17_row102*/

    // Numerator: point - trace_generator^(128 * (trace_length / 128 - 1)).
    // val *= numerators[6].
    // Denominator: point^(trace_length / 128) - 1.
    // val *= denominator_invs[14].

    // res += val * (coefficients[200] + coefficients[201] * adjustments[13]).
    /*coefficients[200]*/ /*coefficients[201]*/ /*adjustments[13]*/

    // Constraint expression for rc_builtin/init_addr: column17_row102 - initial_rc_addr.
    /*column17_row102*/ /*initial_rc_addr*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point - 1.
    // val *= denominator_invs[3].

    // res += val * (coefficients[202] + coefficients[203] * adjustments[4]).
    /*coefficients[202]*/ /*coefficients[203]*/ /*adjustments[4]*/

    // Constraint expression for ecdsa/signature0/doubling_key/slope: ecdsa__signature0__doubling_key__x_squared + ecdsa__signature0__doubling_key__x_squared + ecdsa__signature0__doubling_key__x_squared + ecdsa/sig_config.alpha - (column19_row15 + column19_row15) * column20_row0.
    /*intermediate_value/ecdsa/signature0/doubling_key/x_squared*/ /*intermediate_value/ecdsa/signature0/doubling_key/x_squared*/ /*intermediate_value/ecdsa/signature0/doubling_key/x_squared*/ /*ecdsa/sig_config.alpha*/ /*column19_row15*/ /*column19_row15*/ /*column20_row0*/

    // Numerator: point^(trace_length / 4096) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[7].
    // Denominator: point^(trace_length / 16) - 1.
    // val *= denominator_invs[2].

    // res += val * (coefficients[204] + coefficients[205] * adjustments[15]).
    /*coefficients[204]*/ /*coefficients[205]*/ /*adjustments[15]*/

    // Constraint expression for ecdsa/signature0/doubling_key/x: column20_row0 * column20_row0 - (column19_row7 + column19_row7 + column19_row23).
    /*column20_row0*/ /*column20_row0*/ /*column19_row7*/ /*column19_row7*/ /*column19_row23*/

    // Numerator: point^(trace_length / 4096) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[7].
    // Denominator: point^(trace_length / 16) - 1.
    // val *= denominator_invs[2].

    // res += val * (coefficients[206] + coefficients[207] * adjustments[15]).
    /*coefficients[206]*/ /*coefficients[207]*/ /*adjustments[15]*/

    // Constraint expression for ecdsa/signature0/doubling_key/y: column19_row15 + column19_row31 - column20_row0 * (column19_row7 - column19_row23).
    /*column19_row15*/ /*column19_row31*/ /*column20_row0*/ /*column19_row7*/ /*column19_row23*/

    // Numerator: point^(trace_length / 4096) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[7].
    // Denominator: point^(trace_length / 16) - 1.
    // val *= denominator_invs[2].

    // res += val * (coefficients[208] + coefficients[209] * adjustments[15]).
    /*coefficients[208]*/ /*coefficients[209]*/ /*adjustments[15]*/

    // Constraint expression for ecdsa/signature0/exponentiate_generator/booleanity_test: ecdsa__signature0__exponentiate_generator__bit_0 * (ecdsa__signature0__exponentiate_generator__bit_0 - 1).
    /*intermediate_value/ecdsa/signature0/exponentiate_generator/bit_0*/ /*intermediate_value/ecdsa/signature0/exponentiate_generator/bit_0*/

    // Numerator: point^(trace_length / 8192) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[8].
    // Denominator: point^(trace_length / 32) - 1.
    // val *= denominator_invs[15].

    // res += val * (coefficients[210] + coefficients[211] * adjustments[16]).
    /*coefficients[210]*/ /*coefficients[211]*/ /*adjustments[16]*/

    // Constraint expression for ecdsa/signature0/exponentiate_generator/bit_extraction_end: column20_row30.
    /*column20_row30*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 8192) - trace_generator^(251 * trace_length / 256).
    // val *= denominator_invs[16].

    // res += val * (coefficients[212] + coefficients[213] * adjustments[17]).
    /*coefficients[212]*/ /*coefficients[213]*/ /*adjustments[17]*/

    // Constraint expression for ecdsa/signature0/exponentiate_generator/zeros_tail: column20_row30.
    /*column20_row30*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 8192) - trace_generator^(255 * trace_length / 256).
    // val *= denominator_invs[17].

    // res += val * (coefficients[214] + coefficients[215] * adjustments[17]).
    /*coefficients[214]*/ /*coefficients[215]*/ /*adjustments[17]*/

    // Constraint expression for ecdsa/signature0/exponentiate_generator/add_points/slope: ecdsa__signature0__exponentiate_generator__bit_0 * (column20_row22 - ecdsa__generator_points__y) - column20_row14 * (column20_row6 - ecdsa__generator_points__x).
    /*intermediate_value/ecdsa/signature0/exponentiate_generator/bit_0*/ /*column20_row22*/ /*periodic_column/ecdsa/generator_points/y*/ /*column20_row14*/ /*column20_row6*/ /*periodic_column/ecdsa/generator_points/x*/

    // Numerator: point^(trace_length / 8192) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[8].
    // Denominator: point^(trace_length / 32) - 1.
    // val *= denominator_invs[15].

    // res += val * (coefficients[216] + coefficients[217] * adjustments[16]).
    /*coefficients[216]*/ /*coefficients[217]*/ /*adjustments[16]*/

    // Constraint expression for ecdsa/signature0/exponentiate_generator/add_points/x: column20_row14 * column20_row14 - ecdsa__signature0__exponentiate_generator__bit_0 * (column20_row6 + ecdsa__generator_points__x + column20_row38).
    /*column20_row14*/ /*column20_row14*/ /*intermediate_value/ecdsa/signature0/exponentiate_generator/bit_0*/ /*column20_row6*/ /*periodic_column/ecdsa/generator_points/x*/ /*column20_row38*/

    // Numerator: point^(trace_length / 8192) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[8].
    // Denominator: point^(trace_length / 32) - 1.
    // val *= denominator_invs[15].

    // res += val * (coefficients[218] + coefficients[219] * adjustments[16]).
    /*coefficients[218]*/ /*coefficients[219]*/ /*adjustments[16]*/

    // Constraint expression for ecdsa/signature0/exponentiate_generator/add_points/y: ecdsa__signature0__exponentiate_generator__bit_0 * (column20_row22 + column20_row54) - column20_row14 * (column20_row6 - column20_row38).
    /*intermediate_value/ecdsa/signature0/exponentiate_generator/bit_0*/ /*column20_row22*/ /*column20_row54*/ /*column20_row14*/ /*column20_row6*/ /*column20_row38*/

    // Numerator: point^(trace_length / 8192) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[8].
    // Denominator: point^(trace_length / 32) - 1.
    // val *= denominator_invs[15].

    // res += val * (coefficients[220] + coefficients[221] * adjustments[16]).
    /*coefficients[220]*/ /*coefficients[221]*/ /*adjustments[16]*/

    // Constraint expression for ecdsa/signature0/exponentiate_generator/add_points/x_diff_inv: column20_row1 * (column20_row6 - ecdsa__generator_points__x) - 1.
    /*column20_row1*/ /*column20_row6*/ /*periodic_column/ecdsa/generator_points/x*/

    // Numerator: point^(trace_length / 8192) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[8].
    // Denominator: point^(trace_length / 32) - 1.
    // val *= denominator_invs[15].

    // res += val * (coefficients[222] + coefficients[223] * adjustments[16]).
    /*coefficients[222]*/ /*coefficients[223]*/ /*adjustments[16]*/

    // Constraint expression for ecdsa/signature0/exponentiate_generator/copy_point/x: ecdsa__signature0__exponentiate_generator__bit_neg_0 * (column20_row38 - column20_row6).
    /*intermediate_value/ecdsa/signature0/exponentiate_generator/bit_neg_0*/ /*column20_row38*/ /*column20_row6*/

    // Numerator: point^(trace_length / 8192) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[8].
    // Denominator: point^(trace_length / 32) - 1.
    // val *= denominator_invs[15].

    // res += val * (coefficients[224] + coefficients[225] * adjustments[16]).
    /*coefficients[224]*/ /*coefficients[225]*/ /*adjustments[16]*/

    // Constraint expression for ecdsa/signature0/exponentiate_generator/copy_point/y: ecdsa__signature0__exponentiate_generator__bit_neg_0 * (column20_row54 - column20_row22).
    /*intermediate_value/ecdsa/signature0/exponentiate_generator/bit_neg_0*/ /*column20_row54*/ /*column20_row22*/

    // Numerator: point^(trace_length / 8192) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[8].
    // Denominator: point^(trace_length / 32) - 1.
    // val *= denominator_invs[15].

    // res += val * (coefficients[226] + coefficients[227] * adjustments[16]).
    /*coefficients[226]*/ /*coefficients[227]*/ /*adjustments[16]*/

    // Constraint expression for ecdsa/signature0/exponentiate_key/booleanity_test: ecdsa__signature0__exponentiate_key__bit_0 * (ecdsa__signature0__exponentiate_key__bit_0 - 1).
    /*intermediate_value/ecdsa/signature0/exponentiate_key/bit_0*/ /*intermediate_value/ecdsa/signature0/exponentiate_key/bit_0*/

    // Numerator: point^(trace_length / 4096) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[7].
    // Denominator: point^(trace_length / 16) - 1.
    // val *= denominator_invs[2].

    // res += val * (coefficients[228] + coefficients[229] * adjustments[15]).
    /*coefficients[228]*/ /*coefficients[229]*/ /*adjustments[15]*/

    // Constraint expression for ecdsa/signature0/exponentiate_key/bit_extraction_end: column20_row2.
    /*column20_row2*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 4096) - trace_generator^(251 * trace_length / 256).
    // val *= denominator_invs[18].

    // res += val * (coefficients[230] + coefficients[231] * adjustments[18]).
    /*coefficients[230]*/ /*coefficients[231]*/ /*adjustments[18]*/

    // Constraint expression for ecdsa/signature0/exponentiate_key/zeros_tail: column20_row2.
    /*column20_row2*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 4096) - trace_generator^(255 * trace_length / 256).
    // val *= denominator_invs[19].

    // res += val * (coefficients[232] + coefficients[233] * adjustments[18]).
    /*coefficients[232]*/ /*coefficients[233]*/ /*adjustments[18]*/

    // Constraint expression for ecdsa/signature0/exponentiate_key/add_points/slope: ecdsa__signature0__exponentiate_key__bit_0 * (column20_row4 - column19_row15) - column20_row12 * (column20_row8 - column19_row7).
    /*intermediate_value/ecdsa/signature0/exponentiate_key/bit_0*/ /*column20_row4*/ /*column19_row15*/ /*column20_row12*/ /*column20_row8*/ /*column19_row7*/

    // Numerator: point^(trace_length / 4096) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[7].
    // Denominator: point^(trace_length / 16) - 1.
    // val *= denominator_invs[2].

    // res += val * (coefficients[234] + coefficients[235] * adjustments[15]).
    /*coefficients[234]*/ /*coefficients[235]*/ /*adjustments[15]*/

    // Constraint expression for ecdsa/signature0/exponentiate_key/add_points/x: column20_row12 * column20_row12 - ecdsa__signature0__exponentiate_key__bit_0 * (column20_row8 + column19_row7 + column20_row24).
    /*column20_row12*/ /*column20_row12*/ /*intermediate_value/ecdsa/signature0/exponentiate_key/bit_0*/ /*column20_row8*/ /*column19_row7*/ /*column20_row24*/

    // Numerator: point^(trace_length / 4096) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[7].
    // Denominator: point^(trace_length / 16) - 1.
    // val *= denominator_invs[2].

    // res += val * (coefficients[236] + coefficients[237] * adjustments[15]).
    /*coefficients[236]*/ /*coefficients[237]*/ /*adjustments[15]*/

    // Constraint expression for ecdsa/signature0/exponentiate_key/add_points/y: ecdsa__signature0__exponentiate_key__bit_0 * (column20_row4 + column20_row20) - column20_row12 * (column20_row8 - column20_row24).
    /*intermediate_value/ecdsa/signature0/exponentiate_key/bit_0*/ /*column20_row4*/ /*column20_row20*/ /*column20_row12*/ /*column20_row8*/ /*column20_row24*/

    // Numerator: point^(trace_length / 4096) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[7].
    // Denominator: point^(trace_length / 16) - 1.
    // val *= denominator_invs[2].

    // res += val * (coefficients[238] + coefficients[239] * adjustments[15]).
    /*coefficients[238]*/ /*coefficients[239]*/ /*adjustments[15]*/

    // Constraint expression for ecdsa/signature0/exponentiate_key/add_points/x_diff_inv: column20_row10 * (column20_row8 - column19_row7) - 1.
    /*column20_row10*/ /*column20_row8*/ /*column19_row7*/

    // Numerator: point^(trace_length / 4096) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[7].
    // Denominator: point^(trace_length / 16) - 1.
    // val *= denominator_invs[2].

    // res += val * (coefficients[240] + coefficients[241] * adjustments[15]).
    /*coefficients[240]*/ /*coefficients[241]*/ /*adjustments[15]*/

    // Constraint expression for ecdsa/signature0/exponentiate_key/copy_point/x: ecdsa__signature0__exponentiate_key__bit_neg_0 * (column20_row24 - column20_row8).
    /*intermediate_value/ecdsa/signature0/exponentiate_key/bit_neg_0*/ /*column20_row24*/ /*column20_row8*/

    // Numerator: point^(trace_length / 4096) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[7].
    // Denominator: point^(trace_length / 16) - 1.
    // val *= denominator_invs[2].

    // res += val * (coefficients[242] + coefficients[243] * adjustments[15]).
    /*coefficients[242]*/ /*coefficients[243]*/ /*adjustments[15]*/

    // Constraint expression for ecdsa/signature0/exponentiate_key/copy_point/y: ecdsa__signature0__exponentiate_key__bit_neg_0 * (column20_row20 - column20_row4).
    /*intermediate_value/ecdsa/signature0/exponentiate_key/bit_neg_0*/ /*column20_row20*/ /*column20_row4*/

    // Numerator: point^(trace_length / 4096) - trace_generator^(255 * trace_length / 256).
    // val *= numerators[7].
    // Denominator: point^(trace_length / 16) - 1.
    // val *= denominator_invs[2].

    // res += val * (coefficients[244] + coefficients[245] * adjustments[15]).
    /*coefficients[244]*/ /*coefficients[245]*/ /*adjustments[15]*/

    // Constraint expression for ecdsa/signature0/init_gen/x: column20_row6 - ecdsa/sig_config.shift_point.x.
    /*column20_row6*/ /*ecdsa/sig_config.shift_point.x*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 8192) - 1.
    // val *= denominator_invs[20].

    // res += val * (coefficients[246] + coefficients[247] * adjustments[17]).
    /*coefficients[246]*/ /*coefficients[247]*/ /*adjustments[17]*/

    // Constraint expression for ecdsa/signature0/init_gen/y: column20_row22 + ecdsa/sig_config.shift_point.y.
    /*column20_row22*/ /*ecdsa/sig_config.shift_point.y*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 8192) - 1.
    // val *= denominator_invs[20].

    // res += val * (coefficients[248] + coefficients[249] * adjustments[17]).
    /*coefficients[248]*/ /*coefficients[249]*/ /*adjustments[17]*/

    // Constraint expression for ecdsa/signature0/init_key/x: column20_row8 - ecdsa/sig_config.shift_point.x.
    /*column20_row8*/ /*ecdsa/sig_config.shift_point.x*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 4096) - 1.
    // val *= denominator_invs[21].

    // res += val * (coefficients[250] + coefficients[251] * adjustments[18]).
    /*coefficients[250]*/ /*coefficients[251]*/ /*adjustments[18]*/

    // Constraint expression for ecdsa/signature0/init_key/y: column20_row4 - ecdsa/sig_config.shift_point.y.
    /*column20_row4*/ /*ecdsa/sig_config.shift_point.y*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 4096) - 1.
    // val *= denominator_invs[21].

    // res += val * (coefficients[252] + coefficients[253] * adjustments[18]).
    /*coefficients[252]*/ /*coefficients[253]*/ /*adjustments[18]*/

    // Constraint expression for ecdsa/signature0/add_results/slope: column20_row8182 - (column20_row4084 + column20_row8161 * (column20_row8166 - column20_row4088)).
    /*column20_row8182*/ /*column20_row4084*/ /*column20_row8161*/ /*column20_row8166*/ /*column20_row4088*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 8192) - 1.
    // val *= denominator_invs[20].

    // res += val * (coefficients[254] + coefficients[255] * adjustments[19]).
    /*coefficients[254]*/ /*coefficients[255]*/ /*adjustments[19]*/

    // Constraint expression for ecdsa/signature0/add_results/x: column20_row8161 * column20_row8161 - (column20_row8166 + column20_row4088 + column19_row4103).
    /*column20_row8161*/ /*column20_row8161*/ /*column20_row8166*/ /*column20_row4088*/ /*column19_row4103*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 8192) - 1.
    // val *= denominator_invs[20].

    // res += val * (coefficients[256] + coefficients[257] * adjustments[19]).
    /*coefficients[256]*/ /*coefficients[257]*/ /*adjustments[19]*/

    // Constraint expression for ecdsa/signature0/add_results/y: column20_row8182 + column19_row4111 - column20_row8161 * (column20_row8166 - column19_row4103).
    /*column20_row8182*/ /*column19_row4111*/ /*column20_row8161*/ /*column20_row8166*/ /*column19_row4103*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 8192) - 1.
    // val *= denominator_invs[20].

    // res += val * (coefficients[258] + coefficients[259] * adjustments[19]).
    /*coefficients[258]*/ /*coefficients[259]*/ /*adjustments[19]*/

    // Constraint expression for ecdsa/signature0/add_results/x_diff_inv: column20_row8174 * (column20_row8166 - column20_row4088) - 1.
    /*column20_row8174*/ /*column20_row8166*/ /*column20_row4088*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 8192) - 1.
    // val *= denominator_invs[20].

    // res += val * (coefficients[260] + coefficients[261] * adjustments[19]).
    /*coefficients[260]*/ /*coefficients[261]*/ /*adjustments[19]*/

    // Constraint expression for ecdsa/signature0/extract_r/slope: column20_row8180 + ecdsa/sig_config.shift_point.y - column20_row4092 * (column20_row8184 - ecdsa/sig_config.shift_point.x).
    /*column20_row8180*/ /*ecdsa/sig_config.shift_point.y*/ /*column20_row4092*/ /*column20_row8184*/ /*ecdsa/sig_config.shift_point.x*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 8192) - 1.
    // val *= denominator_invs[20].

    // res += val * (coefficients[262] + coefficients[263] * adjustments[19]).
    /*coefficients[262]*/ /*coefficients[263]*/ /*adjustments[19]*/

    // Constraint expression for ecdsa/signature0/extract_r/x: column20_row4092 * column20_row4092 - (column20_row8184 + ecdsa/sig_config.shift_point.x + column20_row2).
    /*column20_row4092*/ /*column20_row4092*/ /*column20_row8184*/ /*ecdsa/sig_config.shift_point.x*/ /*column20_row2*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 8192) - 1.
    // val *= denominator_invs[20].

    // res += val * (coefficients[264] + coefficients[265] * adjustments[19]).
    /*coefficients[264]*/ /*coefficients[265]*/ /*adjustments[19]*/

    // Constraint expression for ecdsa/signature0/extract_r/x_diff_inv: column20_row8188 * (column20_row8184 - ecdsa/sig_config.shift_point.x) - 1.
    /*column20_row8188*/ /*column20_row8184*/ /*ecdsa/sig_config.shift_point.x*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 8192) - 1.
    // val *= denominator_invs[20].

    // res += val * (coefficients[266] + coefficients[267] * adjustments[19]).
    /*coefficients[266]*/ /*coefficients[267]*/ /*adjustments[19]*/

    // Constraint expression for ecdsa/signature0/z_nonzero: column20_row30 * column20_row4080 - 1.
    /*column20_row30*/ /*column20_row4080*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 8192) - 1.
    // val *= denominator_invs[20].

    // res += val * (coefficients[268] + coefficients[269] * adjustments[19]).
    /*coefficients[268]*/ /*coefficients[269]*/ /*adjustments[19]*/

    // Constraint expression for ecdsa/signature0/r_and_w_nonzero: column20_row2 * column20_row4090 - 1.
    /*column20_row2*/ /*column20_row4090*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 4096) - 1.
    // val *= denominator_invs[21].

    // res += val * (coefficients[270] + coefficients[271] * adjustments[20]).
    /*coefficients[270]*/ /*coefficients[271]*/ /*adjustments[20]*/

    // Constraint expression for ecdsa/signature0/q_on_curve/x_squared: column20_row8176 - column19_row7 * column19_row7.
    /*column20_row8176*/ /*column19_row7*/ /*column19_row7*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 8192) - 1.
    // val *= denominator_invs[20].

    // res += val * (coefficients[272] + coefficients[273] * adjustments[19]).
    /*coefficients[272]*/ /*coefficients[273]*/ /*adjustments[19]*/

    // Constraint expression for ecdsa/signature0/q_on_curve/on_curve: column19_row15 * column19_row15 - (column19_row7 * column20_row8176 + ecdsa/sig_config.alpha * column19_row7 + ecdsa/sig_config.beta).
    /*column19_row15*/ /*column19_row15*/ /*column19_row7*/ /*column20_row8176*/ /*ecdsa/sig_config.alpha*/ /*column19_row7*/ /*ecdsa/sig_config.beta*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 8192) - 1.
    // val *= denominator_invs[20].

    // res += val * (coefficients[274] + coefficients[275] * adjustments[19]).
    /*coefficients[274]*/ /*coefficients[275]*/ /*adjustments[19]*/

    // Constraint expression for ecdsa/init_addr: column17_row22 - initial_ecdsa_addr.
    /*column17_row22*/ /*initial_ecdsa_addr*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point - 1.
    // val *= denominator_invs[3].

    // res += val * (coefficients[276] + coefficients[277] * adjustments[4]).
    /*coefficients[276]*/ /*coefficients[277]*/ /*adjustments[4]*/

    // Constraint expression for ecdsa/message_addr: column17_row4118 - (column17_row22 + 1).
    /*column17_row4118*/ /*column17_row22*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 8192) - 1.
    // val *= denominator_invs[20].

    // res += val * (coefficients[278] + coefficients[279] * adjustments[17]).
    /*coefficients[278]*/ /*coefficients[279]*/ /*adjustments[17]*/

    // Constraint expression for ecdsa/pubkey_addr: column17_row8214 - (column17_row4118 + 1).
    /*column17_row8214*/ /*column17_row4118*/

    // Numerator: point - trace_generator^(8192 * (trace_length / 8192 - 1)).
    // val *= numerators[9].
    // Denominator: point^(trace_length / 8192) - 1.
    // val *= denominator_invs[20].

    // res += val * (coefficients[280] + coefficients[281] * adjustments[21]).
    /*coefficients[280]*/ /*coefficients[281]*/ /*adjustments[21]*/

    // Constraint expression for ecdsa/message_value0: column17_row4119 - column20_row30.
    /*column17_row4119*/ /*column20_row30*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 8192) - 1.
    // val *= denominator_invs[20].

    // res += val * (coefficients[282] + coefficients[283] * adjustments[17]).
    /*coefficients[282]*/ /*coefficients[283]*/ /*adjustments[17]*/

    // Constraint expression for ecdsa/pubkey_value0: column17_row23 - column19_row7.
    /*column17_row23*/ /*column19_row7*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 8192) - 1.
    // val *= denominator_invs[20].

    // res += val * (coefficients[284] + coefficients[285] * adjustments[17]).
    /*coefficients[284]*/ /*coefficients[285]*/ /*adjustments[17]*/

    // Constraint expression for checkpoints/req_pc_init_addr: column17_row150 - initial_checkpoints_addr.
    /*column17_row150*/ /*initial_checkpoints_addr*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point - 1.
    // val *= denominator_invs[3].

    // res += val * (coefficients[286] + coefficients[287] * adjustments[4]).
    /*coefficients[286]*/ /*coefficients[287]*/ /*adjustments[4]*/

    // Constraint expression for checkpoints/req_pc_final_addr: column17_row150 - final_checkpoints_addr.
    /*column17_row150*/ /*final_checkpoints_addr*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point - trace_generator^(256 * (trace_length / 256 - 1)).
    // val *= denominator_invs[22].

    // res += val * (coefficients[288] + coefficients[289] * adjustments[4]).
    /*coefficients[288]*/ /*coefficients[289]*/ /*adjustments[4]*/

    // Constraint expression for checkpoints/required_fp_addr: column17_row86 - (column17_row150 + 1).
    /*column17_row86*/ /*column17_row150*/

    // Numerator: 1.
    // val *= 1.
    // val := mulmod(val, 1, PRIME).
    // Denominator: point^(trace_length / 256) - 1.
    // val *= denominator_invs[12].

    // res += val * (coefficients[290] + coefficients[291] * adjustments[10]).
    /*coefficients[290]*/ /*coefficients[291]*/ /*adjustments[10]*/

    // Constraint expression for checkpoints/required_pc_next_addr: (column17_row406 - column17_row150) * (column17_row406 - (column17_row150 + 2)).
    /*column17_row406*/ /*column17_row150*/ /*column17_row406*/ /*column17_row150*/

    // Numerator: point - trace_generator^(256 * (trace_length / 256 - 1)).
    // val *= numerators[10].
    // Denominator: point^(trace_length / 256) - 1.
    // val *= denominator_invs[12].

    // res += val * (coefficients[292] + coefficients[293] * adjustments[22]).
    /*coefficients[292]*/ /*coefficients[293]*/ /*adjustments[22]*/

    // Constraint expression for checkpoints/req_pc: (column17_row406 - column17_row150) * (column17_row151 - column17_row0).
    /*column17_row406*/ /*column17_row150*/ /*column17_row151*/ /*column17_row0*/

    // Numerator: point - trace_generator^(256 * (trace_length / 256 - 1)).
    // val *= numerators[10].
    // Denominator: point^(trace_length / 256) - 1.
    // val *= denominator_invs[12].

    // res += val * (coefficients[294] + coefficients[295] * adjustments[22]).
    /*coefficients[294]*/ /*coefficients[295]*/ /*adjustments[22]*/

    // Constraint expression for checkpoints/req_fp: (column17_row406 - column17_row150) * (column17_row87 - column19_row9).
    /*column17_row406*/ /*column17_row150*/ /*column17_row87*/ /*column19_row9*/

    // Numerator: point - trace_generator^(256 * (trace_length / 256 - 1)).
    // val *= numerators[10].
    // Denominator: point^(trace_length / 256) - 1.
    // val *= denominator_invs[12].

    // res += val * (coefficients[296] + coefficients[297] * adjustments[22]).
    /*coefficients[296]*/ /*coefficients[297]*/ /*adjustments[22]*/

}
// ---------- End of auto-generated code. ----------
