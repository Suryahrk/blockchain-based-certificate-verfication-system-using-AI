// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract CertificateStorage {

    struct Certificate {
        string certificateId;
        string userId;
        string certificateHash;
        string emailHash;
        string phoneHash;
        uint256 timestamp;
    }

    mapping(string => Certificate) public certificates;

    function storeCertificate(
        string memory _certId,
        string memory _userId,
        string memory _certificateHash,
        string memory _emailHash,
        string memory _phoneHash
    ) public {

        certificates[_certId] = Certificate(
            _certId,
            _userId,
            _certificateHash,
            _emailHash,
            _phoneHash,
            block.timestamp
        );
    }

    function getCertificate(string memory _certId)
        public
        view
        returns (
            string memory,
            string memory,
            string memory,
            string memory,
            string memory,
            uint256
        )
    {
        Certificate memory cert = certificates[_certId];

        return (
            cert.certificateId,
            cert.userId,
            cert.certificateHash,
            cert.emailHash,
            cert.phoneHash,
            cert.timestamp
        );
    }
}