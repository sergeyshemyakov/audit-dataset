pragma solidity >=0.5.0 <0.6.0;

import "../../../interfaces/JoinSplitInterface.sol";
import "./JoinSplitABIEncoder.sol";

/**
 * @title Library to validate AZTEC zero-knowledge proofs
 * @author Zachary Williamson, AZTEC
 * @dev Don't include this as an internal library. This contract uses a static memory table to cache
 * elliptic curve primitives and hashes.
 * Calling this internally from another function will lead to memory mutation and undefined behaviour.
 * The intended use case is to call this externally via `staticcall`.
 * External calls to OptimizedAZTEC can be treated as pure functions as this contract contains no
 * storage and makes no external calls (other than to precompiles)
 * Copyright Spilsbury Holdings Ltd 2019. All rights reserved.
 * We will be releasing AZTEC as an open-source protocol that provides efficient transaction privacy for Ethereum.
 * Our full vision of the protocol includes confidential cross-asset interactions via our
 * family of AZTEC zero-knowledge proofs
 * and the AZTEC token standard, stay tuned for updates!
 *
 */
contract JoinSplit is LibEIP712 {
    /**
     * @dev AZTEC will take any transaction sent to it and attempt to validate a zero knowledge proof.
     * If the proof is not valid, the transaction will throw.
     * @notice See AZTECInterface for how method calls should be constructed.
     * 'Cost' of raw elliptic curve primitives for a transaction:
     * 260,700 gas + (124,500 * number of input notes) + (167,600 * number of output notes).
     * For a basic 'joinSplit' with 2 inputs and 2 outputs = 844,900 gas.
     * AZTEC is written in YUL to enable manual memory management and for other efficiency savings.
     *
     */
    // solhint-disable payable-fallback
    function() external;
    // We don't check for function signatures,
    // there's only one function that ever gets called: validateJoinSplit()
    // We still assume calldata is offset by 4 bytes so that we can represent this contract
    // through a compatible ABI

    // if we get to here, the proof is valid. We now 'fall through' the assembly block
    // and into JoinSplitABI.validateJoinSplit()
    // reset the free memory pointer because we're touching Solidity code again

    /**
     * New calldata map
     * 0x04:0x24      = calldata location of proofData byte array
     * 0x24:0x44      = message sender
     * 0x44:0x64      = h_x
     * 0x64:0x84      = h_y
     * 0x84:0xa4      = t2_x0
     * 0xa4:0xc4      = t2_x1
     * 0xc4:0xe4      = t2_y0
     * 0xe4:0x104     = t2_y1
     * 0x104:0x124    = length of proofData byte array
     * 0x124:0x144    = m
     * 0x144:0x164    = challenge
     * 0x164:0x184    = publicOwner
     * 0x184:0x1a4    = offset in byte array to notes
     * 0x1a4:0x1c4    = offset in byte array to inputSignatures
     * 0x1c4:0x1e4    = offset in byte array to inputOwners
     * 0x1e4:0x204    = offset in byte array to outputOwners
     * 0x204:0x224    = offset in byte array to metadata
     */

    // validate m <= n

    // recover k_{public} and calculate k_{public}

    // add kn and m to final hash table
    // we actually want c*k_{public}

    // Iterate over every note and calculate the blinding factor B_i = \gamma_i^{kBar}h^{aBar}\sigma_i^{-c}.
    // We use the AZTEC protocol pairing optimization to reduce the number of pairing comparisons to 1,
    //  which adds some minor alterations

    // Iterate over every note and calculate the blinding factor B_i = \gamma_i^{kBar}h^{aBar}\sigma_i^{-c}.
    // We use the AZTEC protocol pairing optimization to reduce the number of pairing comparisons to 1,
    //  which adds some minor alterations

    // Get the calldata index of this note

    // Define variables k, a and c.
    // If i <= m then
    //   k = kBar_i
    //   a = aBar_i
    //   c = challenge
    // If i > m then we add a modification for the pairing optimization
    //   k = kBar_i * x_i
    //   a = aBar_i * x_i
    //   c = challenge * x_i
    // Set j = i - (m + 1).
    // x_0 = 1
    // x_1 = keccak256(input string)
    // all other x_{j} = keccak256(x_{j-1})
    // The reason for doing this is that the point  \sigma_i^{-cx_j} can be re-used in the pairing check
    // Instead of validating e(\gamma_i, t_2) == e(\sigma_i, g_2) for all i = [m+1,\ldots,n]
    // We validate e(\Pi_{i=m+1}^{n}\gamma_i^{-cx_j}, t_2) == e(\Pi_{i=m+1}^{n}\sigma_i^{cx_j}, g_2).
    // x_j is a pseudorandom variable whose entropy source is the input string, allowing for
    // a sum of commitment points to be evaluated in one pairing comparison

    // We don't transmit kBar_{n-1} in the proof to save space, instead we derive it from the
    // homomorphic sum condition: \sum_{i=0}^{m-1}\bar{k}_i = \sum_{i=m}^{n-1}\bar{k}_i + k_{public}c,
    // We can recover \bar{k}_{n-1}.
    // If m=n then \bar{k}_{n-1} = \sum_{i=0}^{n-1}\bar{k}_i + k_{public}
    // else \bar{k}_{n-1} = \sum_{i=0}^{m-1}\bar{k}_i - \sum_{i=m}^{n-1}\bar{k}_i - k_{public}


    // if all notes are input notes, invert k

    // Check this commitment is well formed...

    // If i > m then this is an output note.
    // Set k = kx_j, a = ax_j, c = cx_j, where j = i - (m+1)

    // before we update k, update kn = \sum_{i=0}^{m-1}k_i - \sum_{i=m}^{n-1}k_i

    // calculate x_{j+1}

    // nothing to do here except update kn = \sum_{i=0}^{m-1}k_i - \sum_{i=m}^{n-1}k_i

    // Calculate the G1 element \gamma_i^{k}h^{a}\sigma_i^{-c} = B_i
    // Memory map:
    // 0x20: \gamma_iX
    // 0x40: \gamma_iY
    // 0x60: k_i
    // 0x80: hX
    // 0xa0: hY
    // 0xc0: a_i
    // 0xe0: \sigma_iX
    // 0x100: \sigma_iY
    // 0x120: -c

    // Call bn128 scalar multiplication precompiles
    // Represent point + multiplication scalar in 3 consecutive blocks of memory
    // Store \sigma_i^{-c} at 0x1a0:0x200
    // Store \gamma_i^{k} at 0x120:0x160
    // Store h^{a} at 0x160:0x1a0

    // Call bn128 group addition precompiles
    // \gamma_i^{k} and h^{a} in memory block 0x120:0x1a0
    // Store result of addition at 0x160:0x1a0

    // \gamma_i^{k}h^{a} and \sigma^{-c} in memory block 0x160:0x1e0
    // Store resulting point B at memory index b

    // We have \sigma^{-c} at 0x1a0:0x200
    // And \sigma_{acc} at 0x1e0:0x200
    // If i = m + 1 (i.e. first output note)
    // then we set \gamma_{acc} and \sigma_{acc} to \gamma_i, -\sigma_i

    // If i > m + 1 (i.e. subsequent output notes)
    // then we add \sigma^{-c} and \sigma_{acc} and store result at \sigma_{acc} (0x1e0:0x200)
    // we then calculate \gamma^{cx} and add into \gamma_{acc}

    /* result := and(result, staticcall(gas, 7, 0x20, 0x60, 0x220, 0x40))

    // \gamma_i^{cx} now at 0x220:0x260, \gamma_{acc} is at 0x260:0x2a0
    result := and(result, staticcall(gas, 6, 0x220, 0x80, 0x260, 0x40))

    // add \sigma_i^{-cx} and \sigma_{acc} into \sigma_{acc} at 0x1e0
    result := and(result, staticcall(gas, 6, 0x1a0, 0x80, 0x1e0, 0x40)) */

    // throw transaction if any calls to precompiled contracts failed
    // increase B pointer by 2 words

    // If the AZTEC protocol is implemented correctly then any input notes were previously outputs of
    // a JoinSplit transaction. We can inductively assume that all input notes
    // are well-formed AZTEC commitments and do not need to validate the implicit range proof
    // This is not the case for any output commitments, so if (m < n) call validatePairing()

    // We now have the note commitments and the calculated blinding factors in a block of memory
    // starting at 0x2a0, of size (b - 0x2a0).
    // Hash this block to reconstruct the initial challenge and validate that they match

    // No! Bad! No soup for you!

    // Great! All done. This is a valid proof, so fall through out of the assembly block
    // so that we can call `ABIEncoder.encodeAndExit`

    /**
     * @dev evaluate if e(P1, t2) . e(P2, g2) == 0.
     * @notice we don't hard-code t2 so that contracts that call this library can use
     * different trusted setups.
     *
     */

    // check provided setup pubkey is not zero or g2

    // store coords in memory
    // indices are a bit off, scipr lab's libff limb ordering (c0, c1) is opposite
    // to what precompile expects
    // We can overwrite the memory we used previously as this function is called at the
    // end of the validation routine.
    // sigma accumulator x
    // sigma accumulator y
    // gamma accumulator x
    // gamma accumulator y



    /**
     * @dev check that this note's points are on the altbn128 curve(y^2 = x^3 + 3)
     * and that signatures 'k' and 'a' are modulo the order of the curve.
     * Transaction will throw if this is not the case.
     * @param note the calldata loation of the note
     *
     */
    // a is modulo generator order?
    // can't be 0 or 1 either!
    // k is modulo generator order?
    // and not 0 or 1
    // y^2 ?= x^3 + 3
    // y^2 ?= x^3 + 3

    /**
     * @dev Calculate the keccak256 hash of the commitments for both input notes and output notes.
     * This is used both as an input to validate the challenge `c` and also to
     * generate pseudorandom relationships
     * between commitments for different outputNotes, so that we can combine them
     * into a single multi-exponentiation for the purposes of validating the bilinear pairing relationships.
     * @param notes calldata location notes
     * @param n number of notes
     *
     */

    // if we've reached here, we've validated the join split transaction and haven't thrown an error.
    // Encode the output according to the ACE standard and exit.
}
