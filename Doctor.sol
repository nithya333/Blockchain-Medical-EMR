// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract DoctorSmartContract {

    // Define a structure to hold doctor details
    struct DoctorDetails {
        string name;
        uint age;
        string specialty;
        string[] documentAccess; // List of document IPFS hashes this doctor has access to
    }
    
    // HashMap to store doctor details by their Ethereum address
    mapping(address => DoctorDetails) private DoctorsList;

    // HashMap to store patient -> doctor -> document IPFS hashes
    mapping(address => mapping(address => string[])) private patientDoctorAccess;
    
    // Event to emit when doctor details are set
    event DoctorDetailsSet(address doctorAddress, string name, uint age, string specialty);
    
    // Event to emit when document access is granted
    event DocumentAccessGranted(address patientAddress, address doctorAddress, string ipfsHash);
    
    // Function to store doctor details when a new profile is created
    function setDetailsDoctor(string memory _name, uint _age, string memory _specialty) public {
        DoctorsList[msg.sender] = DoctorDetails({
            name: _name,
            age: _age,
            specialty: _specialty,
            documentAccess: new string[](0)        });
        
        emit DoctorDetailsSet(msg.sender, _name, _age, _specialty);
    }

    // Function to get the doctor's details
    function getDoctorDetails(address _doctorAddress) public view returns (string memory, uint, string memory) {
        require(bytes(DoctorsList[_doctorAddress].name).length > 0, "Doctor does not exist.");
        DoctorDetails memory doctor = DoctorsList[_doctorAddress];
        return (doctor.name, doctor.age, doctor.specialty);
    }
    
    // Function to check if the doctor exists (like auto-login)
    function exists() public view returns (bool) {
        return bytes(DoctorsList[msg.sender].name).length > 0;
    }

    // Function for the patient to grant a doctor access to their documents
    function grantDocumentAccess(address _doctor, string memory _ipfsHash) public {
        require(bytes(DoctorsList[_doctor].name).length > 0, "Doctor does not exist.");
        
        // Add the document IPFS hash to the doctor's access list for this patient
        patientDoctorAccess[msg.sender][_doctor].push(_ipfsHash);
        
        emit DocumentAccessGranted(msg.sender, _doctor, _ipfsHash);
    }

    // Function to get the list of documents a specific doctor has access to
    function getDoctorDocumentAccess(address _patient) public view returns (string[] memory) {
        return patientDoctorAccess[_patient][msg.sender];
    }

  
}