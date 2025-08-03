// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
import "./shared_struct.sol";
contract Verify_ip is shared_struct
{
     shared_struct public shared;
     constructor(address sharedAddress) {
        shared = shared_struct(sharedAddress);
    }
    // List of exactly 5 authorized Verifiers
address[5] public verifier = [
        0x5B38Da6a701c568545dCfcB03FcB875f56beddC4,
        0xAb8483F64d9C6d1EcF9b849Ae677dD3315835cb2,
        0x4B20993Bc481177ec7E8f571ceCaE8A9e22C02db,
        0x4567890123456789012345678901234567890123,
        0x5678901234567890123456789012345678901234
    ];
// Modifier to restrict to only those 5 addresses
    modifier onlyOwner() {
        bool allowed = false;
        for (uint i = 0; i < verifier.length; i++) {
            if (msg.sender == verifier[i]) {
                allowed = true;
                break;
            }
        }
        require(allowed, "Not allowed: You are not an authorized verifer");
        _;
    } 
 //Function to verify the submitted IPs. Throws error if already verified.
    function Verify_ip_(string memory _id, bool _approved) public onlyOwner
    {
        shared_struct.Register_new_ip memory ip_details =shared.get_ip_details(_id);
        require (keccak256(abi.encodePacked(ip_details.id)) == keccak256(abi.encodePacked(_id)), "No IP/Copyright/Trademark found with this ID");
        require (ip_details.is_verified == shared_struct.Verify_Type.Submitted, "Already verified");
        if (_approved)
        shared.Central_verify_ip (_id, 1);
        else 
        shared.Central_verify_ip (_id, 2);
    }
    
}