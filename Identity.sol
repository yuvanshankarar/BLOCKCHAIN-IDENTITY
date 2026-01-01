// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract Identity {

    struct UserIdentity {
        string documentHash;
        string ipfsHash;
        bool exists;
    }

    mapping(address => UserIdentity) public identities;
    mapping(address => mapping(address => bool)) public access;

    event IdentityRegistered(address user);
    event AccessGranted(address user, address verifier);
    event AccessRevoked(address user, address verifier);

    function registerIdentity(
        string memory _documentHash,
        string memory _ipfsHash
    ) public {
        identities[msg.sender] = UserIdentity(
            _documentHash,
            _ipfsHash,
            true
        );

        emit IdentityRegistered(msg.sender);
    }

    function grantAccess(address _verifier) public {
        require(identities[msg.sender].exists, "Identity not found");
        access[msg.sender][_verifier] = true;
        emit AccessGranted(msg.sender, _verifier);
    }

    function revokeAccess(address _verifier) public {
        access[msg.sender][_verifier] = false;
        emit AccessRevoked(msg.sender, _verifier);
    }

    function verifyIdentity(address _user)
        public
        view
        returns (string memory, string memory)
    {
        require(access[_user][msg.sender], "Access denied");
        return (
            identities[_user].documentHash,
            identities[_user].ipfsHash
        );
    }
}
