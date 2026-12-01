// ---------- The following code was auto-generated. PLEASE DO NOT EDIT. ----------
pragma solidity ^0.5.2;

import "./MemoryMap.sol";
import "./StarkParameters.sol";

contract CpuOods is MemoryMap, StarkParameters {
    // For each query point we want to invert (2 + N_ROWS_IN_MASK) items:
    //  The query point itself (x).
    //  The denominator for the constraint polynomial (x-z^constraintDegree)
    //  [(x-(g^rowNumber)z) for rowNumber in mask].
    uint256 internal constant BATCH_INVERSE_CHUNK = (2 + N_ROWS_IN_MASK);
    uint256 internal constant BATCH_INVERSE_SIZE = MAX_N_QUERIES * BATCH_INVERSE_CHUNK;

    /*
      Builds and sums boundary constraints that check that the prover provided the proper evaluations
      out of domain evaluations for the trace and composition columns.

      The inputs to this function are:
          The verifier context.

      The boundary constraints for the trace enforce claims of the form f(g^k*z) = c by
      requiring the quotient (f(x) - c)/(x-g^k*z) to be a low degree polynomial.

      The boundary constraints for the composition enforce claims of the form h(z^d) = c by
      requiring the quotient (h(x) - c)/(x-z^d) to be a low degree polynomial.
      Where:
            f is a trace column.
            h is a composition column.
            z is the out of domain sampling point.
            g is the trace generator
            k is the offset in the mask.
            d is the degree of the composition polynomial.
            c is the evaluation sent by the prover.
    */
    function() external;
    // This funciton assumes that the calldata contains the context as defined in MemoryMap.sol.
    // Note that ctx is a variable size array so the first uint256 cell contrains it's length.



    /*friQueue*/ /*n_unique_queries*/ /*traceQueryQesponses*/ 

    /*composition_query_responses*/

    // Set denominatorsPtr to point to the batchInverseOut array.
    // The content of batchInverseOut is described in oodsPrepareInverses.

    // res accumulates numbers modulo PRIME. Since 31*PRIME < 2**256, we may add up to
    // 31 numbers without fear of overflow, and use addmod modulo PRIME only every
    // 31 iterations, and once more at the very end.

    // Trace constraints.

    // Mask items for column #0.
    // Read the next element.

    // res += c_0*(f_0(x) - f_0(z)) / (x - z).
    /*(x - z)^(-1)*/ /*oods_coefficients[0]*/ /*oods_values[0]*/

    // res += c_1*(f_0(x) - f_0(g * z)) / (x - g * z).
    /*(x - g * z)^(-1)*/ /*oods_coefficients[1]*/ /*oods_values[1]*/

    // res += c_2*(f_0(x) - f_0(g^4 * z)) / (x - g^4 * z).
    /*(x - g^4 * z)^(-1)*/ /*oods_coefficients[2]*/ /*oods_values[2]*/

    // res += c_3*(f_0(x) - f_0(g^8 * z)) / (x - g^8 * z).
    /*(x - g^8 * z)^(-1)*/ /*oods_coefficients[3]*/ /*oods_values[3]*/

    // res += c_4*(f_0(x) - f_0(g^12 * z)) / (x - g^12 * z).
    /*(x - g^12 * z)^(-1)*/ /*oods_coefficients[4]*/ /*oods_values[4]*/

    // res += c_5*(f_0(x) - f_0(g^28 * z)) / (x - g^28 * z).
    /*(x - g^28 * z)^(-1)*/ /*oods_coefficients[5]*/ /*oods_values[5]*/

    // res += c_6*(f_0(x) - f_0(g^44 * z)) / (x - g^44 * z).
    /*(x - g^44 * z)^(-1)*/ /*oods_coefficients[6]*/ /*oods_values[6]*/

    // res += c_7*(f_0(x) - f_0(g^60 * z)) / (x - g^60 * z).
    /*(x - g^60 * z)^(-1)*/ /*oods_coefficients[7]*/ /*oods_values[7]*/

    // res += c_8*(f_0(x) - f_0(g^76 * z)) / (x - g^76 * z).
    /*(x - g^76 * z)^(-1)*/ /*oods_coefficients[8]*/ /*oods_values[8]*/

    // res += c_9*(f_0(x) - f_0(g^92 * z)) / (x - g^92 * z).
    /*(x - g^92 * z)^(-1)*/ /*oods_coefficients[9]*/ /*oods_values[9]*/

    // res += c_10*(f_0(x) - f_0(g^108 * z)) / (x - g^108 * z).
    /*(x - g^108 * z)^(-1)*/ /*oods_coefficients[10]*/ /*oods_values[10]*/

    // res += c_11*(f_0(x) - f_0(g^124 * z)) / (x - g^124 * z).
    /*(x - g^124 * z)^(-1)*/ /*oods_coefficients[11]*/ /*oods_values[11]*/

    // Mask items for column #1.
    // Read the next element.

    // res += c_12*(f_1(x) - f_1(z)) / (x - z).
    /*(x - z)^(-1)*/ /*oods_coefficients[12]*/ /*oods_values[12]*/

    // res += c_13*(f_1(x) - f_1(g * z)) / (x - g * z).
    /*(x - g * z)^(-1)*/ /*oods_coefficients[13]*/ /*oods_values[13]*/

    // res += c_14*(f_1(x) - f_1(g^2 * z)) / (x - g^2 * z).
    /*(x - g^2 * z)^(-1)*/ /*oods_coefficients[14]*/ /*oods_values[14]*/

    // res += c_15*(f_1(x) - f_1(g^3 * z)) / (x - g^3 * z).
    /*(x - g^3 * z)^(-1)*/ /*oods_coefficients[15]*/ /*oods_values[15]*/

    // res += c_16*(f_1(x) - f_1(g^4 * z)) / (x - g^4 * z).
    /*(x - g^4 * z)^(-1)*/ /*oods_coefficients[16]*/ /*oods_values[16]*/

    // res += c_17*(f_1(x) - f_1(g^5 * z)) / (x - g^5 * z).
    /*(x - g^5 * z)^(-1)*/ /*oods_coefficients[17]*/ /*oods_values[17]*/

    // res += c_18*(f_1(x) - f_1(g^6 * z)) / (x - g^6 * z).
    /*(x - g^6 * z)^(-1)*/ /*oods_coefficients[18]*/ /*oods_values[18]*/

    // res += c_19*(f_1(x) - f_1(g^7 * z)) / (x - g^7 * z).
    /*(x - g^7 * z)^(-1)*/ /*oods_coefficients[19]*/ /*oods_values[19]*/

    // res += c_20*(f_1(x) - f_1(g^8 * z)) / (x - g^8 * z).
    /*(x - g^8 * z)^(-1)*/ /*oods_coefficients[20]*/ /*oods_values[20]*/

    // res += c_21*(f_1(x) - f_1(g^9 * z)) / (x - g^9 * z).
    /*(x - g^9 * z)^(-1)*/ /*oods_coefficients[21]*/ /*oods_values[21]*/

    // res += c_22*(f_1(x) - f_1(g^10 * z)) / (x - g^10 * z).
    /*(x - g^10 * z)^(-1)*/ /*oods_coefficients[22]*/ /*oods_values[22]*/

    // res += c_23*(f_1(x) - f_1(g^11 * z)) / (x - g^11 * z).
    /*(x - g^11 * z)^(-1)*/ /*oods_coefficients[23]*/ /*oods_values[23]*/

    // res += c_24*(f_1(x) - f_1(g^12 * z)) / (x - g^12 * z).
    /*(x - g^12 * z)^(-1)*/ /*oods_coefficients[24]*/ /*oods_values[24]*/

    // res += c_25*(f_1(x) - f_1(g^13 * z)) / (x - g^13 * z).
    /*(x - g^13 * z)^(-1)*/ /*oods_coefficients[25]*/ /*oods_values[25]*/

    // res += c_26*(f_1(x) - f_1(g^14 * z)) / (x - g^14 * z).
    /*(x - g^14 * z)^(-1)*/ /*oods_coefficients[26]*/ /*oods_values[26]*/

    // res += c_27*(f_1(x) - f_1(g^15 * z)) / (x - g^15 * z).
    /*(x - g^15 * z)^(-1)*/ /*oods_coefficients[27]*/ /*oods_values[27]*/

    // Mask items for column #2.
    // Read the next element.

    // res += c_28*(f_2(x) - f_2(z)) / (x - z).
    /*(x - z)^(-1)*/ /*oods_coefficients[28]*/ /*oods_values[28]*/

    // res += c_29*(f_2(x) - f_2(g * z)) / (x - g * z).
    /*(x - g * z)^(-1)*/ /*oods_coefficients[29]*/ /*oods_values[29]*/

    // Mask items for column #3.
    // Read the next element.

    // res += c_30*(f_3(x) - f_3(z)) / (x - z).
    /*(x - z)^(-1)*/ /*oods_coefficients[30]*/ /*oods_values[30]*/

    // res += c_31*(f_3(x) - f_3(g * z)) / (x - g * z).
    /*(x - g * z)^(-1)*/ /*oods_coefficients[31]*/ /*oods_values[31]*/

    // res += c_32*(f_3(x) - f_3(g^255 * z)) / (x - g^255 * z).
    /*(x - g^255 * z)^(-1)*/ /*oods_coefficients[32]*/ /*oods_values[32]*/

    // res += c_33*(f_3(x) - f_3(g^256 * z)) / (x - g^256 * z).
    /*(x - g^256 * z)^(-1)*/ /*oods_coefficients[33]*/ /*oods_values[33]*/

    // res += c_34*(f_3(x) - f_3(g^511 * z)) / (x - g^511 * z).
    /*(x - g^511 * z)^(-1)*/ /*oods_coefficients[34]*/ /*oods_values[34]*/

    // Mask items for column #4.
    // Read the next element.

    // res += c_35*(f_4(x) - f_4(z)) / (x - z).
    /*(x - z)^(-1)*/ /*oods_coefficients[35]*/ /*oods_values[35]*/

    // res += c_36*(f_4(x) - f_4(g * z)) / (x - g * z).
    /*(x - g * z)^(-1)*/ /*oods_coefficients[36]*/ /*oods_values[36]*/

    // res += c_37*(f_4(x) - f_4(g^255 * z)) / (x - g^255 * z).
    /*(x - g^255 * z)^(-1)*/ /*oods_coefficients[37]*/ /*oods_values[37]*/

    // res += c_38*(f_4(x) - f_4(g^256 * z)) / (x - g^256 * z).
    /*(x - g^256 * z)^(-1)*/ /*oods_coefficients[38]*/ /*oods_values[38]*/

    // Mask items for column #5.
    // Read the next element.

    // res += c_39*(f_5(x) - f_5(z)) / (x - z).
    /*(x - z)^(-1)*/ /*oods_coefficients[39]*/ /*oods_values[39]*/

    // Mask items for column #6.
    // Read the next element.

    // res += c_40*(f_6(x) - f_6(z)) / (x - z).
    /*(x - z)^(-1)*/ /*oods_coefficients[40]*/ /*oods_values[40]*/

    // res += c_41*(f_6(x) - f_6(g * z)) / (x - g * z).
    /*(x - g * z)^(-1)*/ /*oods_coefficients[41]*/ /*oods_values[41]*/

    // res += c_42*(f_6(x) - f_6(g^256 * z)) / (x - g^256 * z).
    /*(x - g^256 * z)^(-1)*/ /*oods_coefficients[42]*/ /*oods_values[42]*/

    // Mask items for column #7.
    // Read the next element.

    // res += c_43*(f_7(x) - f_7(z)) / (x - z).
    /*(x - z)^(-1)*/ /*oods_coefficients[43]*/ /*oods_values[43]*/

    // res += c_44*(f_7(x) - f_7(g * z)) / (x - g * z).
    /*(x - g * z)^(-1)*/ /*oods_coefficients[44]*/ /*oods_values[44]*/

    // res += c_45*(f_7(x) - f_7(g^255 * z)) / (x - g^255 * z).
    /*(x - g^255 * z)^(-1)*/ /*oods_coefficients[45]*/ /*oods_values[45]*/

    // res += c_46*(f_7(x) - f_7(g^256 * z)) / (x - g^256 * z).
    /*(x - g^256 * z)^(-1)*/ /*oods_coefficients[46]*/ /*oods_values[46]*/

    // res += c_47*(f_7(x) - f_7(g^511 * z)) / (x - g^511 * z).
    /*(x - g^511 * z)^(-1)*/ /*oods_coefficients[47]*/ /*oods_values[47]*/

    // Mask items for column #8.
    // Read the next element.

    // res += c_48*(f_8(x) - f_8(z)) / (x - z).
    /*(x - z)^(-1)*/ /*oods_coefficients[48]*/ /*oods_values[48]*/

    // res += c_49*(f_8(x) - f_8(g * z)) / (x - g * z).
    /*(x - g * z)^(-1)*/ /*oods_coefficients[49]*/ /*oods_values[49]*/

    // res += c_50*(f_8(x) - f_8(g^255 * z)) / (x - g^255 * z).
    /*(x - g^255 * z)^(-1)*/ /*oods_coefficients[50]*/ /*oods_values[50]*/

    // res += c_51*(f_8(x) - f_8(g^256 * z)) / (x - g^256 * z).
    /*(x - g^256 * z)^(-1)*/ /*oods_coefficients[51]*/ /*oods_values[51]*/

    // Mask items for column #9.
    // Read the next element.

    // res += c_52*(f_9(x) - f_9(z)) / (x - z).
    /*(x - z)^(-1)*/ /*oods_coefficients[52]*/ /*oods_values[52]*/

    // Mask items for column #10.
    // Read the next element.

    // res += c_53*(f_10(x) - f_10(z)) / (x - z).
    /*(x - z)^(-1)*/ /*oods_coefficients[53]*/ /*oods_values[53]*/

    // res += c_54*(f_10(x) - f_10(g * z)) / (x - g * z).
    /*(x - g * z)^(-1)*/ /*oods_coefficients[54]*/ /*oods_values[54]*/

    // res += c_55*(f_10(x) - f_10(g^256 * z)) / (x - g^256 * z).
    /*(x - g^256 * z)^(-1)*/ /*oods_coefficients[55]*/ /*oods_values[55]*/

    // Mask items for column #11.
    // Read the next element.

    // res += c_56*(f_11(x) - f_11(z)) / (x - z).
    /*(x - z)^(-1)*/ /*oods_coefficients[56]*/ /*oods_values[56]*/

    // res += c_57*(f_11(x) - f_11(g * z)) / (x - g * z).
    /*(x - g * z)^(-1)*/ /*oods_coefficients[57]*/ /*oods_values[57]*/

    // res += c_58*(f_11(x) - f_11(g^255 * z)) / (x - g^255 * z).
    /*(x - g^255 * z)^(-1)*/ /*oods_coefficients[58]*/ /*oods_values[58]*/

    // res += c_59*(f_11(x) - f_11(g^256 * z)) / (x - g^256 * z).
    /*(x - g^256 * z)^(-1)*/ /*oods_coefficients[59]*/ /*oods_values[59]*/

    // res += c_60*(f_11(x) - f_11(g^511 * z)) / (x - g^511 * z).
    /*(x - g^511 * z)^(-1)*/ /*oods_coefficients[60]*/ /*oods_values[60]*/

    // Mask items for column #12.
    // Read the next element.

    // res += c_61*(f_12(x) - f_12(z)) / (x - z).
    /*(x - z)^(-1)*/ /*oods_coefficients[61]*/ /*oods_values[61]*/

    // res += c_62*(f_12(x) - f_12(g * z)) / (x - g * z).
    /*(x - g * z)^(-1)*/ /*oods_coefficients[62]*/ /*oods_values[62]*/

    // res += c_63*(f_12(x) - f_12(g^255 * z)) / (x - g^255 * z).
    /*(x - g^255 * z)^(-1)*/ /*oods_coefficients[63]*/ /*oods_values[63]*/

    // res += c_64*(f_12(x) - f_12(g^256 * z)) / (x - g^256 * z).
    /*(x - g^256 * z)^(-1)*/ /*oods_coefficients[64]*/ /*oods_values[64]*/

    // Mask items for column #13.
    // Read the next element.

    // res += c_65*(f_13(x) - f_13(z)) / (x - z).
    /*(x - z)^(-1)*/ /*oods_coefficients[65]*/ /*oods_values[65]*/

    // Mask items for column #14.
    // Read the next element.

    // res += c_66*(f_14(x) - f_14(z)) / (x - z).
    /*(x - z)^(-1)*/ /*oods_coefficients[66]*/ /*oods_values[66]*/

    // res += c_67*(f_14(x) - f_14(g * z)) / (x - g * z).
    /*(x - g * z)^(-1)*/ /*oods_coefficients[67]*/ /*oods_values[67]*/

    // res += c_68*(f_14(x) - f_14(g^256 * z)) / (x - g^256 * z).
    /*(x - g^256 * z)^(-1)*/ /*oods_coefficients[68]*/ /*oods_values[68]*/

    // Mask items for column #15.
    // Read the next element.

    // res += c_69*(f_15(x) - f_15(z)) / (x - z).
    /*(x - z)^(-1)*/ /*oods_coefficients[69]*/ /*oods_values[69]*/

    // res += c_70*(f_15(x) - f_15(g * z)) / (x - g * z).
    /*(x - g * z)^(-1)*/ /*oods_coefficients[70]*/ /*oods_values[70]*/

    // res += c_71*(f_15(x) - f_15(g^255 * z)) / (x - g^255 * z).
    /*(x - g^255 * z)^(-1)*/ /*oods_coefficients[71]*/ /*oods_values[71]*/

    // res += c_72*(f_15(x) - f_15(g^256 * z)) / (x - g^256 * z).
    /*(x - g^256 * z)^(-1)*/ /*oods_coefficients[72]*/ /*oods_values[72]*/

    // res += c_73*(f_15(x) - f_15(g^511 * z)) / (x - g^511 * z).
    /*(x - g^511 * z)^(-1)*/ /*oods_coefficients[73]*/ /*oods_values[73]*/

    // Mask items for column #16.
    // Read the next element.

    // res += c_74*(f_16(x) - f_16(z)) / (x - z).
    /*(x - z)^(-1)*/ /*oods_coefficients[74]*/ /*oods_values[74]*/

    // res += c_75*(f_16(x) - f_16(g * z)) / (x - g * z).
    /*(x - g * z)^(-1)*/ /*oods_coefficients[75]*/ /*oods_values[75]*/

    // res += c_76*(f_16(x) - f_16(g^255 * z)) / (x - g^255 * z).
    /*(x - g^255 * z)^(-1)*/ /*oods_coefficients[76]*/ /*oods_values[76]*/

    // res += c_77*(f_16(x) - f_16(g^256 * z)) / (x - g^256 * z).
    /*(x - g^256 * z)^(-1)*/ /*oods_coefficients[77]*/ /*oods_values[77]*/

    // Mask items for column #17.
    // Read the next element.

    // res += c_78*(f_17(x) - f_17(z)) / (x - z).
    /*(x - z)^(-1)*/ /*oods_coefficients[78]*/ /*oods_values[78]*/

    // Mask items for column #18.
    // Read the next element.

    // res += c_79*(f_18(x) - f_18(z)) / (x - z).
    /*(x - z)^(-1)*/ /*oods_coefficients[79]*/ /*oods_values[79]*/

    // res += c_80*(f_18(x) - f_18(g * z)) / (x - g * z).
    /*(x - g * z)^(-1)*/ /*oods_coefficients[80]*/ /*oods_values[80]*/

    // res += c_81*(f_18(x) - f_18(g^256 * z)) / (x - g^256 * z).
    /*(x - g^256 * z)^(-1)*/ /*oods_coefficients[81]*/ /*oods_values[81]*/

    // Mask items for column #19.
    // Read the next element.

    // res += c_82*(f_19(x) - f_19(z)) / (x - z).
    /*(x - z)^(-1)*/ /*oods_coefficients[82]*/ /*oods_values[82]*/

    // res += c_83*(f_19(x) - f_19(g * z)) / (x - g * z).
    /*(x - g * z)^(-1)*/ /*oods_coefficients[83]*/ /*oods_values[83]*/

    // res += c_84*(f_19(x) - f_19(g^2 * z)) / (x - g^2 * z).
    /*(x - g^2 * z)^(-1)*/ /*oods_coefficients[84]*/ /*oods_values[84]*/

    // res += c_85*(f_19(x) - f_19(g^3 * z)) / (x - g^3 * z).
    /*(x - g^3 * z)^(-1)*/ /*oods_coefficients[85]*/ /*oods_values[85]*/

    // res += c_86*(f_19(x) - f_19(g^4 * z)) / (x - g^4 * z).
    /*(x - g^4 * z)^(-1)*/ /*oods_coefficients[86]*/ /*oods_values[86]*/

    // res += c_87*(f_19(x) - f_19(g^5 * z)) / (x - g^5 * z).
    /*(x - g^5 * z)^(-1)*/ /*oods_coefficients[87]*/ /*oods_values[87]*/

    // res += c_88*(f_19(x) - f_19(g^6 * z)) / (x - g^6 * z).
    /*(x - g^6 * z)^(-1)*/ /*oods_coefficients[88]*/ /*oods_values[88]*/

    // res += c_89*(f_19(x) - f_19(g^7 * z)) / (x - g^7 * z).
    /*(x - g^7 * z)^(-1)*/ /*oods_coefficients[89]*/ /*oods_values[89]*/

    // res += c_90*(f_19(x) - f_19(g^8 * z)) / (x - g^8 * z).
    /*(x - g^8 * z)^(-1)*/ /*oods_coefficients[90]*/ /*oods_values[90]*/

    // res += c_91*(f_19(x) - f_19(g^9 * z)) / (x - g^9 * z).
    /*(x - g^9 * z)^(-1)*/ /*oods_coefficients[91]*/ /*oods_values[91]*/

    // res += c_92*(f_19(x) - f_19(g^12 * z)) / (x - g^12 * z).
    /*(x - g^12 * z)^(-1)*/ /*oods_coefficients[92]*/ /*oods_values[92]*/

    // res += c_93*(f_19(x) - f_19(g^13 * z)) / (x - g^13 * z).
    /*(x - g^13 * z)^(-1)*/ /*oods_coefficients[93]*/ /*oods_values[93]*/

    // res += c_94*(f_19(x) - f_19(g^16 * z)) / (x - g^16 * z).
    /*(x - g^16 * z)^(-1)*/ /*oods_coefficients[94]*/ /*oods_values[94]*/

    // res += c_95*(f_19(x) - f_19(g^22 * z)) / (x - g^22 * z).
    /*(x - g^22 * z)^(-1)*/ /*oods_coefficients[95]*/ /*oods_values[95]*/

    // res += c_96*(f_19(x) - f_19(g^23 * z)) / (x - g^23 * z).
    /*(x - g^23 * z)^(-1)*/ /*oods_coefficients[96]*/ /*oods_values[96]*/

    // res += c_97*(f_19(x) - f_19(g^38 * z)) / (x - g^38 * z).
    /*(x - g^38 * z)^(-1)*/ /*oods_coefficients[97]*/ /*oods_values[97]*/

    // res += c_98*(f_19(x) - f_19(g^39 * z)) / (x - g^39 * z).
    /*(x - g^39 * z)^(-1)*/ /*oods_coefficients[98]*/ /*oods_values[98]*/

    // res += c_99*(f_19(x) - f_19(g^70 * z)) / (x - g^70 * z).
    /*(x - g^70 * z)^(-1)*/ /*oods_coefficients[99]*/ /*oods_values[99]*/

    // res += c_100*(f_19(x) - f_19(g^71 * z)) / (x - g^71 * z).
    /*(x - g^71 * z)^(-1)*/ /*oods_coefficients[100]*/ /*oods_values[100]*/

    // res += c_101*(f_19(x) - f_19(g^86 * z)) / (x - g^86 * z).
    /*(x - g^86 * z)^(-1)*/ /*oods_coefficients[101]*/ /*oods_values[101]*/

    // res += c_102*(f_19(x) - f_19(g^87 * z)) / (x - g^87 * z).
    /*(x - g^87 * z)^(-1)*/ /*oods_coefficients[102]*/ /*oods_values[102]*/

    // res += c_103*(f_19(x) - f_19(g^102 * z)) / (x - g^102 * z).
    /*(x - g^102 * z)^(-1)*/ /*oods_coefficients[103]*/ /*oods_values[103]*/

    // res += c_104*(f_19(x) - f_19(g^103 * z)) / (x - g^103 * z).
    /*(x - g^103 * z)^(-1)*/ /*oods_coefficients[104]*/ /*oods_values[104]*/

    // res += c_105*(f_19(x) - f_19(g^134 * z)) / (x - g^134 * z).
    /*(x - g^134 * z)^(-1)*/ /*oods_coefficients[105]*/ /*oods_values[105]*/

    // res += c_106*(f_19(x) - f_19(g^135 * z)) / (x - g^135 * z).
    /*(x - g^135 * z)^(-1)*/ /*oods_coefficients[106]*/ /*oods_values[106]*/

    // res += c_107*(f_19(x) - f_19(g^150 * z)) / (x - g^150 * z).
    /*(x - g^150 * z)^(-1)*/ /*oods_coefficients[107]*/ /*oods_values[107]*/

    // res += c_108*(f_19(x) - f_19(g^151 * z)) / (x - g^151 * z).
    /*(x - g^151 * z)^(-1)*/ /*oods_coefficients[108]*/ /*oods_values[108]*/

    // res += c_109*(f_19(x) - f_19(g^167 * z)) / (x - g^167 * z).
    /*(x - g^167 * z)^(-1)*/ /*oods_coefficients[109]*/ /*oods_values[109]*/

    // res += c_110*(f_19(x) - f_19(g^199 * z)) / (x - g^199 * z).
    /*(x - g^199 * z)^(-1)*/ /*oods_coefficients[110]*/ /*oods_values[110]*/

    // res += c_111*(f_19(x) - f_19(g^230 * z)) / (x - g^230 * z).
    /*(x - g^230 * z)^(-1)*/ /*oods_coefficients[111]*/ /*oods_values[111]*/

    // res += c_112*(f_19(x) - f_19(g^263 * z)) / (x - g^263 * z).
    /*(x - g^263 * z)^(-1)*/ /*oods_coefficients[112]*/ /*oods_values[112]*/

    // res += c_113*(f_19(x) - f_19(g^295 * z)) / (x - g^295 * z).
    /*(x - g^295 * z)^(-1)*/ /*oods_coefficients[113]*/ /*oods_values[113]*/

    // res += c_114*(f_19(x) - f_19(g^327 * z)) / (x - g^327 * z).
    /*(x - g^327 * z)^(-1)*/ /*oods_coefficients[114]*/ /*oods_values[114]*/

    // res += c_115*(f_19(x) - f_19(g^391 * z)) / (x - g^391 * z).
    /*(x - g^391 * z)^(-1)*/ /*oods_coefficients[115]*/ /*oods_values[115]*/

    // res += c_116*(f_19(x) - f_19(g^406 * z)) / (x - g^406 * z).
    /*(x - g^406 * z)^(-1)*/ /*oods_coefficients[116]*/ /*oods_values[116]*/

    // res += c_117*(f_19(x) - f_19(g^423 * z)) / (x - g^423 * z).
    /*(x - g^423 * z)^(-1)*/ /*oods_coefficients[117]*/ /*oods_values[117]*/

    // res += c_118*(f_19(x) - f_19(g^455 * z)) / (x - g^455 * z).
    /*(x - g^455 * z)^(-1)*/ /*oods_coefficients[118]*/ /*oods_values[118]*/

    // res += c_119*(f_19(x) - f_19(g^4118 * z)) / (x - g^4118 * z).
    /*(x - g^4118 * z)^(-1)*/ /*oods_coefficients[119]*/ /*oods_values[119]*/

    // res += c_120*(f_19(x) - f_19(g^4119 * z)) / (x - g^4119 * z).
    /*(x - g^4119 * z)^(-1)*/ /*oods_coefficients[120]*/ /*oods_values[120]*/

    // res += c_121*(f_19(x) - f_19(g^8214 * z)) / (x - g^8214 * z).
    /*(x - g^8214 * z)^(-1)*/ /*oods_coefficients[121]*/ /*oods_values[121]*/

    // Mask items for column #20.
    // Read the next element.

    // res += c_122*(f_20(x) - f_20(z)) / (x - z).
    /*(x - z)^(-1)*/ /*oods_coefficients[122]*/ /*oods_values[122]*/

    // res += c_123*(f_20(x) - f_20(g * z)) / (x - g * z).
    /*(x - g * z)^(-1)*/ /*oods_coefficients[123]*/ /*oods_values[123]*/

    // res += c_124*(f_20(x) - f_20(g^2 * z)) / (x - g^2 * z).
    /*(x - g^2 * z)^(-1)*/ /*oods_coefficients[124]*/ /*oods_values[124]*/

    // res += c_125*(f_20(x) - f_20(g^3 * z)) / (x - g^3 * z).
    /*(x - g^3 * z)^(-1)*/ /*oods_coefficients[125]*/ /*oods_values[125]*/

    // Mask items for column #21.
    // Read the next element.

    // res += c_126*(f_21(x) - f_21(z)) / (x - z).
    /*(x - z)^(-1)*/ /*oods_coefficients[126]*/ /*oods_values[126]*/

    // res += c_127*(f_21(x) - f_21(g * z)) / (x - g * z).
    /*(x - g * z)^(-1)*/ /*oods_coefficients[127]*/ /*oods_values[127]*/

    // res += c_128*(f_21(x) - f_21(g^2 * z)) / (x - g^2 * z).
    /*(x - g^2 * z)^(-1)*/ /*oods_coefficients[128]*/ /*oods_values[128]*/

    // res += c_129*(f_21(x) - f_21(g^3 * z)) / (x - g^3 * z).
    /*(x - g^3 * z)^(-1)*/ /*oods_coefficients[129]*/ /*oods_values[129]*/

    // res += c_130*(f_21(x) - f_21(g^4 * z)) / (x - g^4 * z).
    /*(x - g^4 * z)^(-1)*/ /*oods_coefficients[130]*/ /*oods_values[130]*/

    // res += c_131*(f_21(x) - f_21(g^5 * z)) / (x - g^5 * z).
    /*(x - g^5 * z)^(-1)*/ /*oods_coefficients[131]*/ /*oods_values[131]*/

    // res += c_132*(f_21(x) - f_21(g^6 * z)) / (x - g^6 * z).
    /*(x - g^6 * z)^(-1)*/ /*oods_coefficients[132]*/ /*oods_values[132]*/

    // res += c_133*(f_21(x) - f_21(g^7 * z)) / (x - g^7 * z).
    /*(x - g^7 * z)^(-1)*/ /*oods_coefficients[133]*/ /*oods_values[133]*/

    // res += c_134*(f_21(x) - f_21(g^8 * z)) / (x - g^8 * z).
    /*(x - g^8 * z)^(-1)*/ /*oods_coefficients[134]*/ /*oods_values[134]*/

    // res += c_135*(f_21(x) - f_21(g^9 * z)) / (x - g^9 * z).
    /*(x - g^9 * z)^(-1)*/ /*oods_coefficients[135]*/ /*oods_values[135]*/

    // res += c_136*(f_21(x) - f_21(g^10 * z)) / (x - g^10 * z).
    /*(x - g^10 * z)^(-1)*/ /*oods_coefficients[136]*/ /*oods_values[136]*/

    // res += c_137*(f_21(x) - f_21(g^11 * z)) / (x - g^11 * z).
    /*(x - g^11 * z)^(-1)*/ /*oods_coefficients[137]*/ /*oods_values[137]*/

    // res += c_138*(f_21(x) - f_21(g^12 * z)) / (x - g^12 * z).
    /*(x - g^12 * z)^(-1)*/ /*oods_coefficients[138]*/ /*oods_values[138]*/

    // res += c_139*(f_21(x) - f_21(g^13 * z)) / (x - g^13 * z).
    /*(x - g^13 * z)^(-1)*/ /*oods_coefficients[139]*/ /*oods_values[139]*/

    // res += c_140*(f_21(x) - f_21(g^14 * z)) / (x - g^14 * z).
    /*(x - g^14 * z)^(-1)*/ /*oods_coefficients[140]*/ /*oods_values[140]*/

    // res += c_141*(f_21(x) - f_21(g^15 * z)) / (x - g^15 * z).
    /*(x - g^15 * z)^(-1)*/ /*oods_coefficients[141]*/ /*oods_values[141]*/

    // res += c_142*(f_21(x) - f_21(g^16 * z)) / (x - g^16 * z).
    /*(x - g^16 * z)^(-1)*/ /*oods_coefficients[142]*/ /*oods_values[142]*/

    // res += c_143*(f_21(x) - f_21(g^19 * z)) / (x - g^19 * z).
    /*(x - g^19 * z)^(-1)*/ /*oods_coefficients[143]*/ /*oods_values[143]*/

    // res += c_144*(f_21(x) - f_21(g^21 * z)) / (x - g^21 * z).
    /*(x - g^21 * z)^(-1)*/ /*oods_coefficients[144]*/ /*oods_values[144]*/

    // res += c_145*(f_21(x) - f_21(g^22 * z)) / (x - g^22 * z).
    /*(x - g^22 * z)^(-1)*/ /*oods_coefficients[145]*/ /*oods_values[145]*/

    // res += c_146*(f_21(x) - f_21(g^23 * z)) / (x - g^23 * z).
    /*(x - g^23 * z)^(-1)*/ /*oods_coefficients[146]*/ /*oods_values[146]*/

    // res += c_147*(f_21(x) - f_21(g^24 * z)) / (x - g^24 * z).
    /*(x - g^24 * z)^(-1)*/ /*oods_coefficients[147]*/ /*oods_values[147]*/

    // res += c_148*(f_21(x) - f_21(g^25 * z)) / (x - g^25 * z).
    /*(x - g^25 * z)^(-1)*/ /*oods_coefficients[148]*/ /*oods_values[148]*/

    // res += c_149*(f_21(x) - f_21(g^30 * z)) / (x - g^30 * z).
    /*(x - g^30 * z)^(-1)*/ /*oods_coefficients[149]*/ /*oods_values[149]*/

    // res += c_150*(f_21(x) - f_21(g^31 * z)) / (x - g^31 * z).
    /*(x - g^31 * z)^(-1)*/ /*oods_coefficients[150]*/ /*oods_values[150]*/

    // res += c_151*(f_21(x) - f_21(g^39 * z)) / (x - g^39 * z).
    /*(x - g^39 * z)^(-1)*/ /*oods_coefficients[151]*/ /*oods_values[151]*/

    // res += c_152*(f_21(x) - f_21(g^55 * z)) / (x - g^55 * z).
    /*(x - g^55 * z)^(-1)*/ /*oods_coefficients[152]*/ /*oods_values[152]*/

    // res += c_153*(f_21(x) - f_21(g^63 * z)) / (x - g^63 * z).
    /*(x - g^63 * z)^(-1)*/ /*oods_coefficients[153]*/ /*oods_values[153]*/

    // res += c_154*(f_21(x) - f_21(g^4081 * z)) / (x - g^4081 * z).
    /*(x - g^4081 * z)^(-1)*/ /*oods_coefficients[154]*/ /*oods_values[154]*/

    // res += c_155*(f_21(x) - f_21(g^4085 * z)) / (x - g^4085 * z).
    /*(x - g^4085 * z)^(-1)*/ /*oods_coefficients[155]*/ /*oods_values[155]*/

    // res += c_156*(f_21(x) - f_21(g^4089 * z)) / (x - g^4089 * z).
    /*(x - g^4089 * z)^(-1)*/ /*oods_coefficients[156]*/ /*oods_values[156]*/

    // res += c_157*(f_21(x) - f_21(g^4091 * z)) / (x - g^4091 * z).
    /*(x - g^4091 * z)^(-1)*/ /*oods_coefficients[157]*/ /*oods_values[157]*/

    // res += c_158*(f_21(x) - f_21(g^4093 * z)) / (x - g^4093 * z).
    /*(x - g^4093 * z)^(-1)*/ /*oods_coefficients[158]*/ /*oods_values[158]*/

    // res += c_159*(f_21(x) - f_21(g^4102 * z)) / (x - g^4102 * z).
    /*(x - g^4102 * z)^(-1)*/ /*oods_coefficients[159]*/ /*oods_values[159]*/

    // res += c_160*(f_21(x) - f_21(g^4110 * z)) / (x - g^4110 * z).
    /*(x - g^4110 * z)^(-1)*/ /*oods_coefficients[160]*/ /*oods_values[160]*/

    // res += c_161*(f_21(x) - f_21(g^8167 * z)) / (x - g^8167 * z).
    /*(x - g^8167 * z)^(-1)*/ /*oods_coefficients[161]*/ /*oods_values[161]*/

    // res += c_162*(f_21(x) - f_21(g^8175 * z)) / (x - g^8175 * z).
    /*(x - g^8175 * z)^(-1)*/ /*oods_coefficients[162]*/ /*oods_values[162]*/

    // res += c_163*(f_21(x) - f_21(g^8177 * z)) / (x - g^8177 * z).
    /*(x - g^8177 * z)^(-1)*/ /*oods_coefficients[163]*/ /*oods_values[163]*/

    // res += c_164*(f_21(x) - f_21(g^8181 * z)) / (x - g^8181 * z).
    /*(x - g^8181 * z)^(-1)*/ /*oods_coefficients[164]*/ /*oods_values[164]*/

    // res += c_165*(f_21(x) - f_21(g^8183 * z)) / (x - g^8183 * z).
    /*(x - g^8183 * z)^(-1)*/ /*oods_coefficients[165]*/ /*oods_values[165]*/

    // res += c_166*(f_21(x) - f_21(g^8185 * z)) / (x - g^8185 * z).
    /*(x - g^8185 * z)^(-1)*/ /*oods_coefficients[166]*/ /*oods_values[166]*/

    // res += c_167*(f_21(x) - f_21(g^8189 * z)) / (x - g^8189 * z).
    /*(x - g^8189 * z)^(-1)*/ /*oods_coefficients[167]*/ /*oods_values[167]*/

    // Mask items for column #22.
    // Read the next element.

    // res += c_168*(f_22(x) - f_22(z)) / (x - z).
    /*(x - z)^(-1)*/ /*oods_coefficients[168]*/ /*oods_values[168]*/

    // res += c_169*(f_22(x) - f_22(g^8160 * z)) / (x - g^8160 * z).
    /*(x - g^8160 * z)^(-1)*/ /*oods_coefficients[169]*/ /*oods_values[169]*/

    // Mask items for column #23.
    // Read the next element.

    // res += c_170*(f_23(x) - f_23(z)) / (x - z).
    /*(x - z)^(-1)*/ /*oods_coefficients[170]*/ /*oods_values[170]*/

    // res += c_171*(f_23(x) - f_23(g * z)) / (x - g * z).
    /*(x - g * z)^(-1)*/ /*oods_coefficients[171]*/ /*oods_values[171]*/

    // Mask items for column #24.
    // Read the next element.

    // res += c_172*(f_24(x) - f_24(z)) / (x - z).
    /*(x - z)^(-1)*/ /*oods_coefficients[172]*/ /*oods_values[172]*/

    // res += c_173*(f_24(x) - f_24(g^2 * z)) / (x - g^2 * z).
    /*(x - g^2 * z)^(-1)*/ /*oods_coefficients[173]*/ /*oods_values[173]*/

    // Advance traceQueryResponses by amount read (0x20 * nTraceColumns).

    // Composition constraints.

    // Read the next element.
    // res += c_174*(h_0(x) - C_0(z^2)) / (x - z^2).
    /*(x - z^2)^(-1)*/ /*oods_coefficients[174]*/ /*composition_oods_values[0]*/

    // Read the next element.
    // res += c_175*(h_1(x) - C_1(z^2)) / (x - z^2).
    /*(x - z^2)^(-1)*/ /*oods_coefficients[175]*/ /*composition_oods_values[1]*/

    // Advance compositionQueryResponses by amount read (0x20 * constraintDegree).

    // Append the friValue, which is the sum of the out-of-domain-sampling boundary
    // constraints for the trace and composition polynomials, to the friQueue array.

    // Append the friInvPoint of the current query to the friQueue array.
    /*friInvPoint*/

    // Advance denominatorsPtr by chunk size (0x20 * (2+N_ROWS_IN_MASK)).
    /*friQueue*/


    /*
      Computes and performs batch inverse on all the denominators required for the out of domain
      sampling boundary constraints.

      Since the friEvalPoints are calculated during the computation of the denominators
      this function also adds those to the batch inverse in prepartion for the fri that follows.

      After this function returns, the batch_inverse_out array holds #queries
      chunks of size (2 + N_ROWS_IN_MASK) with the following structure:
      0..(N_ROWS_IN_MASK-1):   [(x - g^i * z)^(-1) for i in rowsInMask]
      N_ROWS_IN_MASK:          (x - z^constraintDegree)^-1
      N_ROWS_IN_MASK+1:        friEvalPointInv.
    */
    function oodsPrepareInverses(uint256[] memory context, uint256[] memory batchInverseArray) internal view {
        uint256 evalCosetOffset_ = PrimeFieldElement0.GENERATOR_VAL;
        // The array expmodsAndPoints stores subexpressions that are needed
        // for the denominators computation.
        // The array is segmented as follows:
        //    expmodsAndPoints[0:19] (.expmods) expmods used during calculations of the points below.
        //    expmodsAndPoints[19:96] (.points) points used during the denominators calculation.
        uint256[96] memory expmodsAndPoints;
        assembly {
            function expmod(base, exponent, modulus) -> res {
                let p := mload(0x40)
                mstore(p, 0x20) // Length of Base.
                mstore(add(p, 0x20), 0x20) // Length of Exponent.
                mstore(add(p, 0x40), 0x20) // Length of Modulus.
                mstore(add(p, 0x60), base) // Base.
                mstore(add(p, 0x80), exponent) // Exponent.
                mstore(add(p, 0xa0), modulus) // Modulus.
                // Call modexp precompile.
                if iszero(staticcall(not(0), 0x05, p, 0xc0, p, 0x20)) {
                    revert(0, 0)
                }
                res := mload(p)
            }

            let traceGenerator := /*trace_generator*/ mload(add(context, 0x2b60))
            let PRIME := 0x800000000000011000000000000000000000000000000000000000000000001

            // Prepare expmods for computations of trace generator powers.

            // expmodsAndPoints.expmods[0] = traceGenerator^2.
            mstore(
                expmodsAndPoints,
                mulmod(
                    traceGenerator, // traceGenerator^1
                    traceGenerator, // traceGenerator^1
                    PRIME
                )
            )

            // expmodsAndPoints.expmods[1] = traceGenerator^3.
            mstore(
                add(expmodsAndPoints, 0x20),
                mulmod(
                    mload(expmodsAndPoints), // traceGenerator^2
                    traceGenerator, // traceGenerator^1
                    PRIME
                )
            )

            // expmodsAndPoints.expmods[2] = traceGenerator^4.
            mstore(
                add(expmodsAndPoints, 0x40),
                mulmod(
                    mload(add(expmodsAndPoints, 0x20)), // traceGenerator^3
                    traceGenerator, // traceGenerator^1
                    PRIME
                )
            )

            // expmodsAndPoints.expmods[3] = traceGenerator^5.
            mstore(
                add(expmodsAndPoints, 0x60),
                mulmod(
                    mload(add(expmodsAndPoints, 0x40)), // traceGenerator^4
                    traceGenerator, // traceGenerator^1
                    PRIME
                )
            )

            // expmodsAndPoints.expmods[4] = traceGenerator^7.
            mstore(
                add(expmodsAndPoints, 0x80),
                mulmod(
                    mload(add(expmodsAndPoints, 0x60)), // traceGenerator^5
                    mload(expmodsAndPoints), // traceGenerator^2
                    PRIME
                )
            )

            // expmodsAndPoints.expmods[5] = traceGenerator^8.
            mstore(
                add(expmodsAndPoints, 0xa0),
                mulmod(
                    mload(add(expmodsAndPoints, 0x80)), // traceGenerator^7
                    traceGenerator, // traceGenerator^1
                    PRIME
                )
            )

            // expmodsAndPoints.expmods[6] = traceGenerator^9.
            mstore(
                add(expmodsAndPoints, 0xc0),
                mulmod(
                    mload(add(expmodsAndPoints, 0xa0)), // traceGenerator^8
                    traceGenerator, // traceGenerator^1
                    PRIME
                )
            )

            // expmodsAndPoints.expmods[7] = traceGenerator^10.
            mstore(
                add(expmodsAndPoints, 0xe0),
                mulmod(
                    mload(add(expmodsAndPoints, 0xc0)), // traceGenerator^9
                    traceGenerator, // traceGenerator^1
                    PRIME
                )
            )

            // expmodsAndPoints.expmods[8] = traceGenerator^11.
            mstore(
                add(expmodsAndPoints, 0x100),
                mulmod(
                    mload(add(expmodsAndPoints, 0xe0)), // traceGenerator^10
                    traceGenerator, // traceGenerator^1
                    PRIME
                )
            )

            // expmodsAndPoints.expmods[9] = traceGenerator^15.
            mstore(
                add(expmodsAndPoints, 0x120),
                mulmod(
                    mload(add(expmodsAndPoints, 0x100)), // traceGenerator^11
                    mload(add(expmodsAndPoints, 0x40)), // traceGenerator^4
                    PRIME
                )
            )

            // expmodsAndPoints.expmods[10] = traceGenerator^16.
            mstore(
                add(expmodsAndPoints, 0x140),
                mulmod(
                    mload(add(expmodsAndPoints, 0x120)), // traceGenerator^15
                    traceGenerator, // traceGenerator^1
                    PRIME
                )
            )

            // expmodsAndPoints.expmods[11] = traceGenerator^17.
            mstore(
                add(expmodsAndPoints, 0x160),
                mulmod(
                    mload(add(expmodsAndPoints, 0x140)), // traceGenerator^16
                    traceGenerator, // traceGenerator^1
                    PRIME
                )
            )

            // expmodsAndPoints.expmods[12] = traceGenerator^25.
            mstore(
                add(expmodsAndPoints, 0x180),
                mulmod(
                    mload(add(expmodsAndPoints, 0x160)), // traceGenerator^17
                    mload(add(expmodsAndPoints, 0xa0)), // traceGenerator^8
                    PRIME
                )
            )

            // expmodsAndPoints.expmods[13] = traceGenerator^31.
            mstore(
                add(expmodsAndPoints, 0x1a0),
                mulmod(
                    mload(add(expmodsAndPoints, 0x140)), // traceGenerator^16
                    mload(add(expmodsAndPoints, 0x120)), // traceGenerator^15
                    PRIME
                )
            )

            // expmodsAndPoints.expmods[14] = traceGenerator^32.
            mstore(
                add(expmodsAndPoints, 0x1c0),
                mulmod(
                    mload(add(expmodsAndPoints, 0x1a0)), // traceGenerator^31
                    traceGenerator, // traceGenerator^1
                    PRIME
                )
            )

            // expmodsAndPoints.expmods[15] = traceGenerator^56.
            mstore(
                add(expmodsAndPoints, 0x1e0),
                mulmod(
                    mload(add(expmodsAndPoints, 0x1a0)), // traceGenerator^31
                    mload(add(expmodsAndPoints, 0x180)), // traceGenerator^25
                    PRIME
                )
            )

            // expmodsAndPoints.expmods[16] = traceGenerator^64.
            mstore(
                add(expmodsAndPoints, 0x200),
                mulmod(
                    mload(add(expmodsAndPoints, 0x1e0)), // traceGenerator^56
                    mload(add(expmodsAndPoints, 0xa0)), // traceGenerator^8
                    PRIME
                )
            )

            // expmodsAndPoints.expmods[17] = traceGenerator^3570.
            mstore(add(expmodsAndPoints, 0x220), expmod(traceGenerator, 3570, PRIME))

            // expmodsAndPoints.expmods[18] = traceGenerator^4041.
            mstore(add(expmodsAndPoints, 0x240), expmod(traceGenerator, 4041, PRIME))

            let oodsPoint := /*oods_point*/ mload(add(context, 0x2b80))
            {
                // point = -z.
                let point := sub(PRIME, oodsPoint)
                // Compute denominators for rows with nonconst mask expression.
                // We compute those first because for the const rows we modify the point variable.

                // Compute denominators for rows with const mask expression.

                // expmods_and_points.points[0] = -z.
                mstore(add(expmodsAndPoints, 0x260), point)

                // point *= g.
                point := mulmod(point, traceGenerator, PRIME)
                // expmods_and_points.points[1] = -(g * z).
                mstore(add(expmodsAndPoints, 0x280), point)

                // point *= g.
                point := mulmod(point, traceGenerator, PRIME)
                // expmods_and_points.points[2] = -(g^2 * z).
                mstore(add(expmodsAndPoints, 0x2a0), point)

                // point *= g.
                point := mulmod(point, traceGenerator, PRIME)
                // expmods_and_points.points[3] = -(g^3 * z).
                mstore(add(expmodsAndPoints, 0x2c0), point)

                // point *= g.
                point := mulmod(point, traceGenerator, PRIME)
                // expmods_and_points.points[4] = -(g^4 * z).
                mstore(add(expmodsAndPoints, 0x2e0), point)

                // point *= g.
                point := mulmod(point, traceGenerator, PRIME)
                // expmods_and_points.points[5] = -(g^5 * z).
                mstore(add(expmodsAndPoints, 0x300), point)

                // point *= g.
                point := mulmod(point, traceGenerator, PRIME)
                // expmods_and_points.points[6] = -(g^6 * z).
                mstore(add(expmodsAndPoints, 0x320), point)

                // point *= g.
                point := mulmod(point, traceGenerator, PRIME)
                // expmods_and_points.points[7] = -(g^7 * z).
                mstore(add(expmodsAndPoints, 0x340), point)

                // point *= g.
                point := mulmod(point, traceGenerator, PRIME)
                // expmods_and_points.points[8] = -(g^8 * z).
                mstore(add(expmodsAndPoints, 0x360), point)

                // point *= g.
                point := mulmod(point, traceGenerator, PRIME)
                // expmods_and_points.points[9] = -(g^9 * z).
                mstore(add(expmodsAndPoints, 0x380), point)

                // point *= g.
                point := mulmod(point, traceGenerator, PRIME)
                // expmods_and_points.points[10] = -(g^10 * z).
                mstore(add(expmodsAndPoints, 0x3a0), point)

                // point *= g.
                point := mulmod(point, traceGenerator, PRIME)
                // expmods_and_points.points[11] = -(g^11 * z).
                mstore(add(expmodsAndPoints, 0x3c0), point)

                // point *= g.
                point := mulmod(point, traceGenerator, PRIME)
                // expmods_and_points.points[12] = -(g^12 * z).
                mstore(add(expmodsAndPoints, 0x3e0), point)

                // point *= g.
                point := mulmod(point, traceGenerator, PRIME)
                // expmods_and_points.points[13] = -(g^13 * z).
                mstore(add(expmodsAndPoints, 0x400), point)

                // point *= g.
                point := mulmod(point, traceGenerator, PRIME)
                // expmods_and_points.points[14] = -(g^14 * z).
                mstore(add(expmodsAndPoints, 0x420), point)

                // point *= g.
                point := mulmod(point, traceGenerator, PRIME)
                // expmods_and_points.points[15] = -(g^15 * z).
                mstore(add(expmodsAndPoints, 0x440), point)

                // point *= g.
                point := mulmod(point, traceGenerator, PRIME)
                // expmods_and_points.points[16] = -(g^16 * z).
                mstore(add(expmodsAndPoints, 0x460), point)

                // point *= g^3.
                point := mulmod(point, /*traceGenerator^3*/ mload(add(expmodsAndPoints, 0x20)), PRIME)
                // expmods_and_points.points[17] = -(g^19 * z).
                mstore(add(expmodsAndPoints, 0x480), point)

                // point *= g^2.
                point := mulmod(point, /*traceGenerator^2*/ mload(expmodsAndPoints), PRIME)
                // expmods_and_points.points[18] = -(g^21 * z).
                mstore(add(expmodsAndPoints, 0x4a0), point)

                // point *= g.
                point := mulmod(point, traceGenerator, PRIME)
                // expmods_and_points.points[19] = -(g^22 * z).
                mstore(add(expmodsAndPoints, 0x4c0), point)

                // point *= g.
                point := mulmod(point, traceGenerator, PRIME)
                // expmods_and_points.points[20] = -(g^23 * z).
                mstore(add(expmodsAndPoints, 0x4e0), point)

                // point *= g.
                point := mulmod(point, traceGenerator, PRIME)
                // expmods_and_points.points[21] = -(g^24 * z).
                mstore(add(expmodsAndPoints, 0x500), point)

                // point *= g.
                point := mulmod(point, traceGenerator, PRIME)
                // expmods_and_points.points[22] = -(g^25 * z).
                mstore(add(expmodsAndPoints, 0x520), point)

                // point *= g^3.
                point := mulmod(point, /*traceGenerator^3*/ mload(add(expmodsAndPoints, 0x20)), PRIME)
                // expmods_and_points.points[23] = -(g^28 * z).
                mstore(add(expmodsAndPoints, 0x540), point)

                // point *= g^2.
                point := mulmod(point, /*traceGenerator^2*/ mload(expmodsAndPoints), PRIME)
                // expmods_and_points.points[24] = -(g^30 * z).
                mstore(add(expmodsAndPoints, 0x560), point)

                // point *= g.
                point := mulmod(point, traceGenerator, PRIME)
                // expmods_and_points.points[25] = -(g^31 * z).
                mstore(add(expmodsAndPoints, 0x580), point)

                // point *= g^7.
                point := mulmod(point, /*traceGenerator^7*/ mload(add(expmodsAndPoints, 0x80)), PRIME)
                // expmods_and_points.points[26] = -(g^38 * z).
                mstore(add(expmodsAndPoints, 0x5a0), point)

                // point *= g.
                point := mulmod(point, traceGenerator, PRIME)
                // expmods_and_points.points[27] = -(g^39 * z).
                mstore(add(expmodsAndPoints, 0x5c0), point)

                // point *= g^5.
                point := mulmod(point, /*traceGenerator^5*/ mload(add(expmodsAndPoints, 0x60)), PRIME)
                // expmods_and_points.points[28] = -(g^44 * z).
                mstore(add(expmodsAndPoints, 0x5e0), point)

                // point *= g^11.
                point := mulmod(point, /*traceGenerator^11*/ mload(add(expmodsAndPoints, 0x100)), PRIME)
                // expmods_and_points.points[29] = -(g^55 * z).
                mstore(add(expmodsAndPoints, 0x600), point)

                // point *= g^5.
                point := mulmod(point, /*traceGenerator^5*/ mload(add(expmodsAndPoints, 0x60)), PRIME)
                // expmods_and_points.points[30] = -(g^60 * z).
                mstore(add(expmodsAndPoints, 0x620), point)

                // point *= g^3.
                point := mulmod(point, /*traceGenerator^3*/ mload(add(expmodsAndPoints, 0x20)), PRIME)
                // expmods_and_points.points[31] = -(g^63 * z).
                mstore(add(expmodsAndPoints, 0x640), point)

                // point *= g^7.
                point := mulmod(point, /*traceGenerator^7*/ mload(add(expmodsAndPoints, 0x80)), PRIME)
                // expmods_and_points.points[32] = -(g^70 * z).
                mstore(add(expmodsAndPoints, 0x660), point)

                // point *= g.
                point := mulmod(point, traceGenerator, PRIME)
                // expmods_and_points.points[33] = -(g^71 * z).
                mstore(add(expmodsAndPoints, 0x680), point)

                // point *= g^5.
                point := mulmod(point, /*traceGenerator^5*/ mload(add(expmodsAndPoints, 0x60)), PRIME)
                // expmods_and_points.points[34] = -(g^76 * z).
                mstore(add(expmodsAndPoints, 0x6a0), point)

                // point *= g^10.
                point := mulmod(point, /*traceGenerator^10*/ mload(add(expmodsAndPoints, 0xe0)), PRIME)
                // expmods_and_points.points[35] = -(g^86 * z).
                mstore(add(expmodsAndPoints, 0x6c0), point)

                // point *= g.
                point := mulmod(point, traceGenerator, PRIME)
                // expmods_and_points.points[36] = -(g^87 * z).
                mstore(add(expmodsAndPoints, 0x6e0), point)

                // point *= g^5.
                point := mulmod(point, /*traceGenerator^5*/ mload(add(expmodsAndPoints, 0x60)), PRIME)
                // expmods_and_points.points[37] = -(g^92 * z).
                mstore(add(expmodsAndPoints, 0x700), point)

                // point *= g^10.
                point := mulmod(point, /*traceGenerator^10*/ mload(add(expmodsAndPoints, 0xe0)), PRIME)
                // expmods_and_points.points[38] = -(g^102 * z).
                mstore(add(expmodsAndPoints, 0x720), point)

                // point *= g.
                point := mulmod(point, traceGenerator, PRIME)
                // expmods_and_points.points[39] = -(g^103 * z).
                mstore(add(expmodsAndPoints, 0x740), point)

                // point *= g^5.
                point := mulmod(point, /*traceGenerator^5*/ mload(add(expmodsAndPoints, 0x60)), PRIME)
                // expmods_and_points.points[40] = -(g^108 * z).
                mstore(add(expmodsAndPoints, 0x760), point)

                // point *= g^16.
                point := mulmod(point, /*traceGenerator^16*/ mload(add(expmodsAndPoints, 0x140)), PRIME)
                // expmods_and_points.points[41] = -(g^124 * z).
                mstore(add(expmodsAndPoints, 0x780), point)

                // point *= g^10.
                point := mulmod(point, /*traceGenerator^10*/ mload(add(expmodsAndPoints, 0xe0)), PRIME)
                // expmods_and_points.points[42] = -(g^134 * z).
                mstore(add(expmodsAndPoints, 0x7a0), point)

                // point *= g.
                point := mulmod(point, traceGenerator, PRIME)
                // expmods_and_points.points[43] = -(g^135 * z).
                mstore(add(expmodsAndPoints, 0x7c0), point)

                // point *= g^15.
                point := mulmod(point, /*traceGenerator^15*/ mload(add(expmodsAndPoints, 0x120)), PRIME)
                // expmods_and_points.points[44] = -(g^150 * z).
                mstore(add(expmodsAndPoints, 0x7e0), point)

                // point *= g.
                point := mulmod(point, traceGenerator, PRIME)
                // expmods_and_points.points[45] = -(g^151 * z).
                mstore(add(expmodsAndPoints, 0x800), point)

                // point *= g^16.
                point := mulmod(point, /*traceGenerator^16*/ mload(add(expmodsAndPoints, 0x140)), PRIME)
                // expmods_and_points.points[46] = -(g^167 * z).
                mstore(add(expmodsAndPoints, 0x820), point)

                // point *= g^32.
                point := mulmod(point, /*traceGenerator^32*/ mload(add(expmodsAndPoints, 0x1c0)), PRIME)
                // expmods_and_points.points[47] = -(g^199 * z).
                mstore(add(expmodsAndPoints, 0x840), point)

                // point *= g^31.
                point := mulmod(point, /*traceGenerator^31*/ mload(add(expmodsAndPoints, 0x1a0)), PRIME)
                // expmods_and_points.points[48] = -(g^230 * z).
                mstore(add(expmodsAndPoints, 0x860), point)

                // point *= g^25.
                point := mulmod(point, /*traceGenerator^25*/ mload(add(expmodsAndPoints, 0x180)), PRIME)
                // expmods_and_points.points[49] = -(g^255 * z).
                mstore(add(expmodsAndPoints, 0x880), point)

                // point *= g.
                point := mulmod(point, traceGenerator, PRIME)
                // expmods_and_points.points[50] = -(g^256 * z).
                mstore(add(expmodsAndPoints, 0x8a0), point)

                // point *= g^7.
                point := mulmod(point, /*traceGenerator^7*/ mload(add(expmodsAndPoints, 0x80)), PRIME)
                // expmods_and_points.points[51] = -(g^263 * z).
                mstore(add(expmodsAndPoints, 0x8c0), point)

                // point *= g^32.
                point := mulmod(point, /*traceGenerator^32*/ mload(add(expmodsAndPoints, 0x1c0)), PRIME)
                // expmods_and_points.points[52] = -(g^295 * z).
                mstore(add(expmodsAndPoints, 0x8e0), point)

                // point *= g^32.
                point := mulmod(point, /*traceGenerator^32*/ mload(add(expmodsAndPoints, 0x1c0)), PRIME)
                // expmods_and_points.points[53] = -(g^327 * z).
                mstore(add(expmodsAndPoints, 0x900), point)

                // point *= g^64.
                point := mulmod(point, /*traceGenerator^64*/ mload(add(expmodsAndPoints, 0x200)), PRIME)
                // expmods_and_points.points[54] = -(g^391 * z).
                mstore(add(expmodsAndPoints, 0x920), point)

                // point *= g^15.
                point := mulmod(point, /*traceGenerator^15*/ mload(add(expmodsAndPoints, 0x120)), PRIME)
                // expmods_and_points.points[55] = -(g^406 * z).
                mstore(add(expmodsAndPoints, 0x940), point)

                // point *= g^17.
                point := mulmod(point, /*traceGenerator^17*/ mload(add(expmodsAndPoints, 0x160)), PRIME)
                // expmods_and_points.points[56] = -(g^423 * z).
                mstore(add(expmodsAndPoints, 0x960), point)

                // point *= g^32.
                point := mulmod(point, /*traceGenerator^32*/ mload(add(expmodsAndPoints, 0x1c0)), PRIME)
                // expmods_and_points.points[57] = -(g^455 * z).
                mstore(add(expmodsAndPoints, 0x980), point)

                // point *= g^56.
                point := mulmod(point, /*traceGenerator^56*/ mload(add(expmodsAndPoints, 0x1e0)), PRIME)
                // expmods_and_points.points[58] = -(g^511 * z).
                mstore(add(expmodsAndPoints, 0x9a0), point)

                // point *= g^3570.
                point := mulmod(point, /*traceGenerator^3570*/ mload(add(expmodsAndPoints, 0x220)), PRIME)
                // expmods_and_points.points[59] = -(g^4081 * z).
                mstore(add(expmodsAndPoints, 0x9c0), point)

                // point *= g^4.
                point := mulmod(point, /*traceGenerator^4*/ mload(add(expmodsAndPoints, 0x40)), PRIME)
                // expmods_and_points.points[60] = -(g^4085 * z).
                mstore(add(expmodsAndPoints, 0x9e0), point)

                // point *= g^4.
                point := mulmod(point, /*traceGenerator^4*/ mload(add(expmodsAndPoints, 0x40)), PRIME)
                // expmods_and_points.points[61] = -(g^4089 * z).
                mstore(add(expmodsAndPoints, 0xa00), point)

                // point *= g^2.
                point := mulmod(point, /*traceGenerator^2*/ mload(expmodsAndPoints), PRIME)
                // expmods_and_points.points[62] = -(g^4091 * z).
                mstore(add(expmodsAndPoints, 0xa20), point)

                // point *= g^2.
                point := mulmod(point, /*traceGenerator^2*/ mload(expmodsAndPoints), PRIME)
                // expmods_and_points.points[63] = -(g^4093 * z).
                mstore(add(expmodsAndPoints, 0xa40), point)

                // point *= g^9.
                point := mulmod(point, /*traceGenerator^9*/ mload(add(expmodsAndPoints, 0xc0)), PRIME)
                // expmods_and_points.points[64] = -(g^4102 * z).
                mstore(add(expmodsAndPoints, 0xa60), point)

                // point *= g^8.
                point := mulmod(point, /*traceGenerator^8*/ mload(add(expmodsAndPoints, 0xa0)), PRIME)
                // expmods_and_points.points[65] = -(g^4110 * z).
                mstore(add(expmodsAndPoints, 0xa80), point)

                // point *= g^8.
                point := mulmod(point, /*traceGenerator^8*/ mload(add(expmodsAndPoints, 0xa0)), PRIME)
                // expmods_and_points.points[66] = -(g^4118 * z).
                mstore(add(expmodsAndPoints, 0xaa0), point)

                // point *= g.
                point := mulmod(point, traceGenerator, PRIME)
                // expmods_and_points.points[67] = -(g^4119 * z).
                mstore(add(expmodsAndPoints, 0xac0), point)

                // point *= g^4041.
                point := mulmod(point, /*traceGenerator^4041*/ mload(add(expmodsAndPoints, 0x240)), PRIME)
                // expmods_and_points.points[68] = -(g^8160 * z).
                mstore(add(expmodsAndPoints, 0xae0), point)

                // point *= g^7.
                point := mulmod(point, /*traceGenerator^7*/ mload(add(expmodsAndPoints, 0x80)), PRIME)
                // expmods_and_points.points[69] = -(g^8167 * z).
                mstore(add(expmodsAndPoints, 0xb00), point)

                // point *= g^8.
                point := mulmod(point, /*traceGenerator^8*/ mload(add(expmodsAndPoints, 0xa0)), PRIME)
                // expmods_and_points.points[70] = -(g^8175 * z).
                mstore(add(expmodsAndPoints, 0xb20), point)

                // point *= g^2.
                point := mulmod(point, /*traceGenerator^2*/ mload(expmodsAndPoints), PRIME)
                // expmods_and_points.points[71] = -(g^8177 * z).
                mstore(add(expmodsAndPoints, 0xb40), point)

                // point *= g^4.
                point := mulmod(point, /*traceGenerator^4*/ mload(add(expmodsAndPoints, 0x40)), PRIME)
                // expmods_and_points.points[72] = -(g^8181 * z).
                mstore(add(expmodsAndPoints, 0xb60), point)

                // point *= g^2.
                point := mulmod(point, /*traceGenerator^2*/ mload(expmodsAndPoints), PRIME)
                // expmods_and_points.points[73] = -(g^8183 * z).
                mstore(add(expmodsAndPoints, 0xb80), point)

                // point *= g^2.
                point := mulmod(point, /*traceGenerator^2*/ mload(expmodsAndPoints), PRIME)
                // expmods_and_points.points[74] = -(g^8185 * z).
                mstore(add(expmodsAndPoints, 0xba0), point)

                // point *= g^4.
                point := mulmod(point, /*traceGenerator^4*/ mload(add(expmodsAndPoints, 0x40)), PRIME)
                // expmods_and_points.points[75] = -(g^8189 * z).
                mstore(add(expmodsAndPoints, 0xbc0), point)

                // point *= g^25.
                point := mulmod(point, /*traceGenerator^25*/ mload(add(expmodsAndPoints, 0x180)), PRIME)
                // expmods_and_points.points[76] = -(g^8214 * z).
                mstore(add(expmodsAndPoints, 0xbe0), point)
            }

            let evalPointsPtr := /*oodsEvalPoints*/ add(context, 0x6740)
            let evalPointsEndPtr := add(evalPointsPtr, mul( /*n_unique_queries*/ mload(add(context, 0x140)), 0x20))
            let productsPtr := add(batchInverseArray, 0x20)
            let valuesPtr := add(add(batchInverseArray, 0x20), 0x1da00)
            let partialProduct := 1
            let minusPointPow := sub(PRIME, mulmod(oodsPoint, oodsPoint, PRIME))
            for {} lt(evalPointsPtr, evalPointsEndPtr) { evalPointsPtr := add(evalPointsPtr, 0x20) } {
                let evalPoint := mload(evalPointsPtr)

                // Shift evalPoint to evaluation domain coset.
                let shiftedEvalPoint := mulmod(evalPoint, evalCosetOffset_, PRIME)

                {
                    // Calculate denominator for row 0: x - z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x260)))
                    mstore(productsPtr, partialProduct)
                    mstore(valuesPtr, denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 1: x - g * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x280)))
                    mstore(add(productsPtr, 0x20), partialProduct)
                    mstore(add(valuesPtr, 0x20), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 2: x - g^2 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x2a0)))
                    mstore(add(productsPtr, 0x40), partialProduct)
                    mstore(add(valuesPtr, 0x40), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 3: x - g^3 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x2c0)))
                    mstore(add(productsPtr, 0x60), partialProduct)
                    mstore(add(valuesPtr, 0x60), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 4: x - g^4 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x2e0)))
                    mstore(add(productsPtr, 0x80), partialProduct)
                    mstore(add(valuesPtr, 0x80), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 5: x - g^5 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x300)))
                    mstore(add(productsPtr, 0xa0), partialProduct)
                    mstore(add(valuesPtr, 0xa0), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 6: x - g^6 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x320)))
                    mstore(add(productsPtr, 0xc0), partialProduct)
                    mstore(add(valuesPtr, 0xc0), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 7: x - g^7 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x340)))
                    mstore(add(productsPtr, 0xe0), partialProduct)
                    mstore(add(valuesPtr, 0xe0), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 8: x - g^8 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x360)))
                    mstore(add(productsPtr, 0x100), partialProduct)
                    mstore(add(valuesPtr, 0x100), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 9: x - g^9 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x380)))
                    mstore(add(productsPtr, 0x120), partialProduct)
                    mstore(add(valuesPtr, 0x120), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 10: x - g^10 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x3a0)))
                    mstore(add(productsPtr, 0x140), partialProduct)
                    mstore(add(valuesPtr, 0x140), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 11: x - g^11 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x3c0)))
                    mstore(add(productsPtr, 0x160), partialProduct)
                    mstore(add(valuesPtr, 0x160), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 12: x - g^12 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x3e0)))
                    mstore(add(productsPtr, 0x180), partialProduct)
                    mstore(add(valuesPtr, 0x180), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 13: x - g^13 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x400)))
                    mstore(add(productsPtr, 0x1a0), partialProduct)
                    mstore(add(valuesPtr, 0x1a0), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 14: x - g^14 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x420)))
                    mstore(add(productsPtr, 0x1c0), partialProduct)
                    mstore(add(valuesPtr, 0x1c0), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 15: x - g^15 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x440)))
                    mstore(add(productsPtr, 0x1e0), partialProduct)
                    mstore(add(valuesPtr, 0x1e0), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 16: x - g^16 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x460)))
                    mstore(add(productsPtr, 0x200), partialProduct)
                    mstore(add(valuesPtr, 0x200), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 19: x - g^19 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x480)))
                    mstore(add(productsPtr, 0x220), partialProduct)
                    mstore(add(valuesPtr, 0x220), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 21: x - g^21 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x4a0)))
                    mstore(add(productsPtr, 0x240), partialProduct)
                    mstore(add(valuesPtr, 0x240), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 22: x - g^22 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x4c0)))
                    mstore(add(productsPtr, 0x260), partialProduct)
                    mstore(add(valuesPtr, 0x260), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 23: x - g^23 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x4e0)))
                    mstore(add(productsPtr, 0x280), partialProduct)
                    mstore(add(valuesPtr, 0x280), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 24: x - g^24 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x500)))
                    mstore(add(productsPtr, 0x2a0), partialProduct)
                    mstore(add(valuesPtr, 0x2a0), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 25: x - g^25 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x520)))
                    mstore(add(productsPtr, 0x2c0), partialProduct)
                    mstore(add(valuesPtr, 0x2c0), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 28: x - g^28 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x540)))
                    mstore(add(productsPtr, 0x2e0), partialProduct)
                    mstore(add(valuesPtr, 0x2e0), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 30: x - g^30 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x560)))
                    mstore(add(productsPtr, 0x300), partialProduct)
                    mstore(add(valuesPtr, 0x300), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 31: x - g^31 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x580)))
                    mstore(add(productsPtr, 0x320), partialProduct)
                    mstore(add(valuesPtr, 0x320), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 38: x - g^38 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x5a0)))
                    mstore(add(productsPtr, 0x340), partialProduct)
                    mstore(add(valuesPtr, 0x340), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 39: x - g^39 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x5c0)))
                    mstore(add(productsPtr, 0x360), partialProduct)
                    mstore(add(valuesPtr, 0x360), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 44: x - g^44 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x5e0)))
                    mstore(add(productsPtr, 0x380), partialProduct)
                    mstore(add(valuesPtr, 0x380), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 55: x - g^55 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x600)))
                    mstore(add(productsPtr, 0x3a0), partialProduct)
                    mstore(add(valuesPtr, 0x3a0), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 60: x - g^60 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x620)))
                    mstore(add(productsPtr, 0x3c0), partialProduct)
                    mstore(add(valuesPtr, 0x3c0), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 63: x - g^63 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x640)))
                    mstore(add(productsPtr, 0x3e0), partialProduct)
                    mstore(add(valuesPtr, 0x3e0), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 70: x - g^70 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x660)))
                    mstore(add(productsPtr, 0x400), partialProduct)
                    mstore(add(valuesPtr, 0x400), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 71: x - g^71 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x680)))
                    mstore(add(productsPtr, 0x420), partialProduct)
                    mstore(add(valuesPtr, 0x420), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 76: x - g^76 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x6a0)))
                    mstore(add(productsPtr, 0x440), partialProduct)
                    mstore(add(valuesPtr, 0x440), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 86: x - g^86 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x6c0)))
                    mstore(add(productsPtr, 0x460), partialProduct)
                    mstore(add(valuesPtr, 0x460), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 87: x - g^87 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x6e0)))
                    mstore(add(productsPtr, 0x480), partialProduct)
                    mstore(add(valuesPtr, 0x480), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 92: x - g^92 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x700)))
                    mstore(add(productsPtr, 0x4a0), partialProduct)
                    mstore(add(valuesPtr, 0x4a0), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 102: x - g^102 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x720)))
                    mstore(add(productsPtr, 0x4c0), partialProduct)
                    mstore(add(valuesPtr, 0x4c0), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 103: x - g^103 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x740)))
                    mstore(add(productsPtr, 0x4e0), partialProduct)
                    mstore(add(valuesPtr, 0x4e0), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 108: x - g^108 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x760)))
                    mstore(add(productsPtr, 0x500), partialProduct)
                    mstore(add(valuesPtr, 0x500), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 124: x - g^124 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x780)))
                    mstore(add(productsPtr, 0x520), partialProduct)
                    mstore(add(valuesPtr, 0x520), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 134: x - g^134 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x7a0)))
                    mstore(add(productsPtr, 0x540), partialProduct)
                    mstore(add(valuesPtr, 0x540), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 135: x - g^135 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x7c0)))
                    mstore(add(productsPtr, 0x560), partialProduct)
                    mstore(add(valuesPtr, 0x560), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 150: x - g^150 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x7e0)))
                    mstore(add(productsPtr, 0x580), partialProduct)
                    mstore(add(valuesPtr, 0x580), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 151: x - g^151 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x800)))
                    mstore(add(productsPtr, 0x5a0), partialProduct)
                    mstore(add(valuesPtr, 0x5a0), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 167: x - g^167 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x820)))
                    mstore(add(productsPtr, 0x5c0), partialProduct)
                    mstore(add(valuesPtr, 0x5c0), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 199: x - g^199 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x840)))
                    mstore(add(productsPtr, 0x5e0), partialProduct)
                    mstore(add(valuesPtr, 0x5e0), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 230: x - g^230 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x860)))
                    mstore(add(productsPtr, 0x600), partialProduct)
                    mstore(add(valuesPtr, 0x600), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 255: x - g^255 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x880)))
                    mstore(add(productsPtr, 0x620), partialProduct)
                    mstore(add(valuesPtr, 0x620), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 256: x - g^256 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x8a0)))
                    mstore(add(productsPtr, 0x640), partialProduct)
                    mstore(add(valuesPtr, 0x640), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 263: x - g^263 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x8c0)))
                    mstore(add(productsPtr, 0x660), partialProduct)
                    mstore(add(valuesPtr, 0x660), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 295: x - g^295 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x8e0)))
                    mstore(add(productsPtr, 0x680), partialProduct)
                    mstore(add(valuesPtr, 0x680), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 327: x - g^327 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x900)))
                    mstore(add(productsPtr, 0x6a0), partialProduct)
                    mstore(add(valuesPtr, 0x6a0), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 391: x - g^391 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x920)))
                    mstore(add(productsPtr, 0x6c0), partialProduct)
                    mstore(add(valuesPtr, 0x6c0), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 406: x - g^406 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x940)))
                    mstore(add(productsPtr, 0x6e0), partialProduct)
                    mstore(add(valuesPtr, 0x6e0), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 423: x - g^423 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x960)))
                    mstore(add(productsPtr, 0x700), partialProduct)
                    mstore(add(valuesPtr, 0x700), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 455: x - g^455 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x980)))
                    mstore(add(productsPtr, 0x720), partialProduct)
                    mstore(add(valuesPtr, 0x720), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 511: x - g^511 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x9a0)))
                    mstore(add(productsPtr, 0x740), partialProduct)
                    mstore(add(valuesPtr, 0x740), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 4081: x - g^4081 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x9c0)))
                    mstore(add(productsPtr, 0x760), partialProduct)
                    mstore(add(valuesPtr, 0x760), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 4085: x - g^4085 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0x9e0)))
                    mstore(add(productsPtr, 0x780), partialProduct)
                    mstore(add(valuesPtr, 0x780), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 4089: x - g^4089 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0xa00)))
                    mstore(add(productsPtr, 0x7a0), partialProduct)
                    mstore(add(valuesPtr, 0x7a0), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 4091: x - g^4091 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0xa20)))
                    mstore(add(productsPtr, 0x7c0), partialProduct)
                    mstore(add(valuesPtr, 0x7c0), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 4093: x - g^4093 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0xa40)))
                    mstore(add(productsPtr, 0x7e0), partialProduct)
                    mstore(add(valuesPtr, 0x7e0), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 4102: x - g^4102 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0xa60)))
                    mstore(add(productsPtr, 0x800), partialProduct)
                    mstore(add(valuesPtr, 0x800), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 4110: x - g^4110 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0xa80)))
                    mstore(add(productsPtr, 0x820), partialProduct)
                    mstore(add(valuesPtr, 0x820), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 4118: x - g^4118 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0xaa0)))
                    mstore(add(productsPtr, 0x840), partialProduct)
                    mstore(add(valuesPtr, 0x840), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 4119: x - g^4119 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0xac0)))
                    mstore(add(productsPtr, 0x860), partialProduct)
                    mstore(add(valuesPtr, 0x860), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 8160: x - g^8160 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0xae0)))
                    mstore(add(productsPtr, 0x880), partialProduct)
                    mstore(add(valuesPtr, 0x880), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 8167: x - g^8167 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0xb00)))
                    mstore(add(productsPtr, 0x8a0), partialProduct)
                    mstore(add(valuesPtr, 0x8a0), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 8175: x - g^8175 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0xb20)))
                    mstore(add(productsPtr, 0x8c0), partialProduct)
                    mstore(add(valuesPtr, 0x8c0), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 8177: x - g^8177 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0xb40)))
                    mstore(add(productsPtr, 0x8e0), partialProduct)
                    mstore(add(valuesPtr, 0x8e0), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 8181: x - g^8181 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0xb60)))
                    mstore(add(productsPtr, 0x900), partialProduct)
                    mstore(add(valuesPtr, 0x900), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 8183: x - g^8183 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0xb80)))
                    mstore(add(productsPtr, 0x920), partialProduct)
                    mstore(add(valuesPtr, 0x920), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 8185: x - g^8185 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0xba0)))
                    mstore(add(productsPtr, 0x940), partialProduct)
                    mstore(add(valuesPtr, 0x940), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 8189: x - g^8189 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0xbc0)))
                    mstore(add(productsPtr, 0x960), partialProduct)
                    mstore(add(valuesPtr, 0x960), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate denominator for row 8214: x - g^8214 * z.
                    let denominator := add(shiftedEvalPoint, mload(add(expmodsAndPoints, 0xbe0)))
                    mstore(add(productsPtr, 0x980), partialProduct)
                    mstore(add(valuesPtr, 0x980), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                {
                    // Calculate the denominator for the composition polynomial columns: x - z^2.
                    let denominator := add(shiftedEvalPoint, minusPointPow)
                    mstore(add(productsPtr, 0x9a0), partialProduct)
                    mstore(add(valuesPtr, 0x9a0), denominator)
                    partialProduct := mulmod(partialProduct, denominator, PRIME)
                }

                // Add evalPoint to batch inverse inputs.
                // inverse(evalPoint) is going to be used by FRI.
                mstore(add(productsPtr, 0x9c0), partialProduct)
                mstore(add(valuesPtr, 0x9c0), evalPoint)
                partialProduct := mulmod(partialProduct, evalPoint, PRIME)

                // Advance pointers.
                productsPtr := add(productsPtr, 0x9e0)
                valuesPtr := add(valuesPtr, 0x9e0)
            }

            let productsToValuesOffset := 0x1da00
            let firstPartialProductPtr := add(batchInverseArray, 0x20)
            // Compute the inverse of the product.
            let prodInv := expmod(partialProduct, sub(PRIME, 2), PRIME)

            if eq(prodInv, 0) {
                // Solidity generates reverts with reason that look as follows:
                // 1. 4 bytes with the constant 0x08c379a0 (== Keccak256(b'Error(string)')[:4]).
                // 2. 32 bytes offset bytes (always 0x20 as far as i can tell).
                // 3. 32 bytes with the length of the revert reason.
                // 4. Revert reason string.

                mstore(0, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                mstore(0x4, 0x20)
                mstore(0x24, 0x1e)
                mstore(0x44, "Batch inverse product is zero.")
                revert(0, 0x62)
            }

            // Compute the inverses.
            // Loop over denominator_invs in reverse order.
            // currentPartialProductPtr is initialized to one past the end.
            let currentPartialProductPtr := productsPtr
            // Loop in blocks of size 8 as much as possible: we can loop over a full block as long as
            // currentPartialProductPtr >= firstPartialProductPtr + 8*0x20, or equivalently,
            // currentPartialProductPtr > firstPartialProductPtr + 7*0x20.
            // We use the latter comparison since there is no >= evm opcode.
            let midPartialProductPtr := add(firstPartialProductPtr, 0xe0)
            for {} gt(currentPartialProductPtr, midPartialProductPtr) {} {
                currentPartialProductPtr := sub(currentPartialProductPtr, 0x20)
                // Store 1/d_{i} = (d_0 * ... * d_{i-1}) * 1/(d_0 * ... * d_{i}).
                mstore(currentPartialProductPtr, mulmod(mload(currentPartialProductPtr), prodInv, PRIME))
                // Update prodInv to be 1/(d_0 * ... * d_{i-1}) by multiplying by d_i.
                prodInv := mulmod(prodInv, mload(add(currentPartialProductPtr, productsToValuesOffset)), PRIME)

                currentPartialProductPtr := sub(currentPartialProductPtr, 0x20)
                // Store 1/d_{i} = (d_0 * ... * d_{i-1}) * 1/(d_0 * ... * d_{i}).
                mstore(currentPartialProductPtr, mulmod(mload(currentPartialProductPtr), prodInv, PRIME))
                // Update prodInv to be 1/(d_0 * ... * d_{i-1}) by multiplying by d_i.
                prodInv := mulmod(prodInv, mload(add(currentPartialProductPtr, productsToValuesOffset)), PRIME)

                currentPartialProductPtr := sub(currentPartialProductPtr, 0x20)
                // Store 1/d_{i} = (d_0 * ... * d_{i-1}) * 1/(d_0 * ... * d_{i}).
                mstore(currentPartialProductPtr, mulmod(mload(currentPartialProductPtr), prodInv, PRIME))
                // Update prodInv to be 1/(d_0 * ... * d_{i-1}) by multiplying by d_i.
                prodInv := mulmod(prodInv, mload(add(currentPartialProductPtr, productsToValuesOffset)), PRIME)

                currentPartialProductPtr := sub(currentPartialProductPtr, 0x20)
                // Store 1/d_{i} = (d_0 * ... * d_{i-1}) * 1/(d_0 * ... * d_{i}).
                mstore(currentPartialProductPtr, mulmod(mload(currentPartialProductPtr), prodInv, PRIME))
                // Update prodInv to be 1/(d_0 * ... * d_{i-1}) by multiplying by d_i.
                prodInv := mulmod(prodInv, mload(add(currentPartialProductPtr, productsToValuesOffset)), PRIME)

                currentPartialProductPtr := sub(currentPartialProductPtr, 0x20)
                // Store 1/d_{i} = (d_0 * ... * d_{i-1}) * 1/(d_0 * ... * d_{i}).
                mstore(currentPartialProductPtr, mulmod(mload(currentPartialProductPtr), prodInv, PRIME))
                // Update prodInv to be 1/(d_0 * ... * d_{i-1}) by multiplying by d_i.
                prodInv := mulmod(prodInv, mload(add(currentPartialProductPtr, productsToValuesOffset)), PRIME)

                currentPartialProductPtr := sub(currentPartialProductPtr, 0x20)
                // Store 1/d_{i} = (d_0 * ... * d_{i-1}) * 1/(d_0 * ... * d_{i}).
                mstore(currentPartialProductPtr, mulmod(mload(currentPartialProductPtr), prodInv, PRIME))
                // Update prodInv to be 1/(d_0 * ... * d_{i-1}) by multiplying by d_i.
                prodInv := mulmod(prodInv, mload(add(currentPartialProductPtr, productsToValuesOffset)), PRIME)

                currentPartialProductPtr := sub(currentPartialProductPtr, 0x20)
                // Store 1/d_{i} = (d_0 * ... * d_{i-1}) * 1/(d_0 * ... * d_{i}).
                mstore(currentPartialProductPtr, mulmod(mload(currentPartialProductPtr), prodInv, PRIME))
                // Update prodInv to be 1/(d_0 * ... * d_{i-1}) by multiplying by d_i.
                prodInv := mulmod(prodInv, mload(add(currentPartialProductPtr, productsToValuesOffset)), PRIME)

                currentPartialProductPtr := sub(currentPartialProductPtr, 0x20)
                // Store 1/d_{i} = (d_0 * ... * d_{i-1}) * 1/(d_0 * ... * d_{i}).
                mstore(currentPartialProductPtr, mulmod(mload(currentPartialProductPtr), prodInv, PRIME))
                // Update prodInv to be 1/(d_0 * ... * d_{i-1}) by multiplying by d_i.
                prodInv := mulmod(prodInv, mload(add(currentPartialProductPtr, productsToValuesOffset)), PRIME)
            }

            // Loop over the remainder.
            for {} gt(currentPartialProductPtr, firstPartialProductPtr) {} {
                currentPartialProductPtr := sub(currentPartialProductPtr, 0x20)
                // Store 1/d_{i} = (d_0 * ... * d_{i-1}) * 1/(d_0 * ... * d_{i}).
                mstore(currentPartialProductPtr, mulmod(mload(currentPartialProductPtr), prodInv, PRIME))
                // Update prodInv to be 1/(d_0 * ... * d_{i-1}) by multiplying by d_i.
                prodInv := mulmod(prodInv, mload(add(currentPartialProductPtr, productsToValuesOffset)), PRIME)
            }
        }
    }
}
// ---------- End of auto-generated code. ----------
