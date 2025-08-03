// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// Contract to define shared structures and mappings for ip
contract shared_struct {
  enum Register_Type {Patent, Copy_right, Trademark}
  enum Verify_Type {Submitted, approved, rejected}
  enum user_type {Author, Ownership_transfered}
  //Structure for storing IP info
 struct Register_new_ip
 {
   uint256 History_id;
    Register_Type Type;
    string id; 
    string Description;
    string name;
    string location;
    string date_of_register;  
    Verify_Type is_verified;
    user_type user_type;
    address owners_address;
 }
 //Structure for audit history info
 struct Audit_history
 {
   uint256 timestamp;
   address performedBy;
   uint256 History_id;
   Register_Type Type;
   string id;
   string date_of_register;   
   string name;
   string location; 
   Verify_Type is_verified;
   user_type user_type;
   address owners_address;
 }


 mapping(string=>Register_new_ip) public new_ip;
 mapping(string=>Audit_history[]) public history;


//Function to register new ip
 function Central_ip_registeration (uint256 History_id,string memory _id,Register_Type _type,string memory _Description, string memory _name,
       string memory _location, string memory _date_of_register, Verify_Type _verified, user_type _user_type,address  owners_address) external
    {
        new_ip[_id].History_id = History_id;
        new_ip[_id].id = _id;
        new_ip[_id].Type = _type;
        new_ip[_id].Description = _Description;
        new_ip[_id].name = _name;
        new_ip[_id].location = _location;
        new_ip[_id].date_of_register = _date_of_register;
        new_ip[_id].is_verified = _verified;
        new_ip[_id].user_type = _user_type;
        new_ip[_id].owners_address = owners_address;
    }

//Function to verify new ip
  function Central_verify_ip (string memory _id, uint256 _approved) external
    {
        new_ip[_id].is_verified = Verify_Type(_approved);
    }

//Function to get all the details of all ip
   function get_ip_details(string memory _id) external view returns (Register_new_ip memory){
        return new_ip[_id];
    } 

 //Function to store all the history of transfer made with thier full details
    function Central_Audit_history(uint256 History_id,string memory _id,Register_Type _type,string memory _date_of_register,string memory _name,string memory _location,Verify_Type _verified, user_type _user_type, address owners_address) external
    {
        history[_id].push(
            Audit_history({
                timestamp: block.timestamp,
                performedBy: msg.sender,
                History_id: History_id,
                Type: _type,
                id: _id,
                date_of_register: _date_of_register,
                name: _name,
                location: _location,
                is_verified: _verified,
                owners_address: owners_address,
                user_type: _user_type
            })
        ); 
    }

//Get function to display all the audit history
    function get_Audit_history_details(string memory _id) external view returns (Audit_history[] memory){
        return history[_id];
    } 

}



