// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract PatientSmartContract {
    
    // Define a structure to hold patient details
    struct PatientDetails {
        string name;
        uint age;
        string gender;
        string[] documents; // Array of document IPFS hashes
    }
    
    // HashMap (mapping) to store patient details by their Ethereum address
    mapping(address => PatientDetails) private PatientsList;
    
    // Event to emit when patient details are set
    event PatientDetailsSet(address patientAddress, string name, uint age, string gender);
    
    // Event to emit when a document is added
    event DocumentAdded(address patientAddress, string ipfsHash);
    
    // Function to set patient details (called when creating a new profile)
    function setDetails(string memory _name, uint _age, string memory _gender) public {
        // Initialize an empty documents array
        string[] memory emptyDocumentsArray;
        
        // Store the patient's details
        PatientsList[msg.sender] = PatientDetails({
            name: _name,
            age: _age,
            gender: _gender,
            documents: emptyDocumentsArray  // Assign the empty array to documents
        });
        
        emit PatientDetailsSet(msg.sender, _name, _age, _gender);
    }

    // Function to add document (IPFS hash) to the patient's record
    function addDocument(string memory _ipfsHash) public {
        require(bytes(PatientsList[msg.sender].name).length > 0, "Patient does not exist.");
        
        PatientsList[msg.sender].documents.push(_ipfsHash);
        
        emit DocumentAdded(msg.sender, _ipfsHash);
    }
    
    // Function to get all document IPFS hashes for the patient
    function getDocuments() public view returns (string[] memory) {
        require(bytes(PatientsList[msg.sender].name).length > 0, "Patient does not exist.");
        return PatientsList[msg.sender].documents;
    }
    
    // Function to get patient details
    function getPatientDetails() public view returns (string memory, uint, string memory) {
        require(bytes(PatientsList[msg.sender].name).length > 0, "Patient does not exist.");
        PatientDetails memory patient = PatientsList[msg.sender];
        return (patient.name, patient.age, patient.gender);
    }
    
    // Function to check if the patient exists (like auto-login)
    function exists() public view returns (bool) {
        return bytes(PatientsList[msg.sender].name).length > 0;
    }
}