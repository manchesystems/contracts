// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;
import {EvidenceRegistry} from "../src/EvidenceRegistry.sol";
contract Publisher {
    function publish(EvidenceRegistry r) external returns (bytes32) {
        return r.commit(1, 100, bytes32(uint256(1)), bytes32(uint256(2)));
    }
    function authorize(EvidenceRegistry r, address p) external { r.setPublisher(p, true); }
}
contract EvidenceRegistryTest {
    function testCommitAndRead() public {
        EvidenceRegistry r = new EvidenceRegistry();
        bytes32 id = r.commit(1, 100, bytes32(uint256(1)), bytes32(uint256(2)));
        EvidenceRegistry.Evidence memory e = r.getEvidence(id);
        require(e.publisher == address(this) && e.sourceBlockNumber == 100 && e.reportHash == bytes32(uint256(2)), "wrong record");
    }
    function testUnauthorizedPublisher() public {
        EvidenceRegistry r = new EvidenceRegistry();
        Publisher p = new Publisher();
        try p.publish(r) { revert("unexpected success"); } catch {}
    }
    function testAuthorizeAndRevoke() public {
        EvidenceRegistry r = new EvidenceRegistry();
        Publisher p = new Publisher();
        r.setPublisher(address(p), true);
        bytes32 id = p.publish(r);
        require(r.getEvidence(id).publisher == address(p), "wrong publisher");
        r.setPublisher(address(p), false);
        try p.publish(r) { revert("unexpected success"); } catch {}
    }
    function testDuplicateRejected() public {
        EvidenceRegistry r = new EvidenceRegistry();
        r.commit(1, 100, bytes32(uint256(1)), bytes32(uint256(2)));
        try r.commit(1, 100, bytes32(uint256(1)), bytes32(uint256(2))) { revert("unexpected success"); } catch {}
    }
    function testNonOwnerCannotAuthorize() public {
        EvidenceRegistry r = new EvidenceRegistry();
        Publisher p = new Publisher();
        try p.authorize(r, address(p)) { revert("unexpected success"); } catch {}
    }
}
