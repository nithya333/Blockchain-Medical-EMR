# Decentralized Healthcare Record Management System

Team Members: M Nithyashree, Manvitha H

## Project Overview

This project is a Blockchain-based Electronic Health Record (EHR) system. It addresses the critical issues of data privacy and interoperability in healthcare by putting the patient in control of their own medical history.

By using Ethereum smart contracts and IPFS (Interplanetary File System), the system ensures that medical documents are stored immutably and are only accessible to authorized medical professionals.

---

## System Components

### 1. Smart Contracts (`Doctor.sol` & `Patient.sol`)

The backbone of the system, written in **Solidity**.

* **PatientSmartContract:** Manages patient profiles and their personal library of document hashes.
* **DoctorSmartContract:** Manages doctor registrations and the permissions matrix (who has access to what).

### 2. IPFS (Interplanetary File System)

Instead of storing heavy PDF or image files directly on the blockchain (which is prohibitively expensive), files are stored on **IPFS**. The blockchain only stores the **IPFS Hash** (a unique cryptographic fingerprint), which acts as a pointer to the actual file.

### 3. Ethereum Blockchain

Serves as the decentralized ledger for:

* Identity verification (via Wallet Addresses).
* Access control lists (ACL).
* Audit trails of who granted access and when.

---

## Design & Architecture

The system is designed with a **User-Centric Privacy** model. There is a clear separation of concerns between the two main actors:

| Feature | Patient Role | Doctor Role |
| --- | --- | --- |
| **Profile** | Manages age, gender, and name. | Manages specialty and professional info. |
| **Data Ownership** | Owns the original list of IPFS hashes. | Has no data of their own; views shared data. |
| **Access Control** | Must explicitly grant access to a doctor. | Can only view documents specifically shared with them. |

---

## Implementation Logic

### Patient Workflow

1. **Registration:** The patient calls `setDetails()` to initialize their profile.
2. **Document Upload:** When a patient gets a new report, the IPFS hash is generated (off-chain) and saved to the blockchain via `addDocument()`.
3. **Permission Management:** The patient uses `grantDocumentAccess()` in the Doctor contract to whitelist a specific doctor’s Ethereum address for specific files.

### Doctor Workflow

1. **Onboarding:** The doctor registers their specialty via `setDetailsDoctor()`.
2. **Accessing Records:** The doctor calls `getDoctorDocumentAccess()`. The contract checks the `patientDoctorAccess` mapping to ensure the doctor is authorized.
3. **Security:** If a doctor is not on the whitelist for a patient, the mapping returns an empty array, preventing unauthorized data exposure.

---

## System Environment & Prerequisites

To deploy and run this project, the following environment is recommended:

* **Language:** Solidity `^0.8.0`
* **Web3 Provider:** [MetaMask](https://metamask.io/) (to interact with the contracts).
* **Local Blockchain:** [Ganache](https://trufflesuite.com/ganache/) or Hardhat Network.
* **Storage:** IPFS (via [Pinata](https://www.pinata.cloud/) or a local node) for hosting the actual medical documents.
* **Compiler:** `solc` (Solidity Compiler).

---

## Smart Contract Details

### Key Data Structures

* **Mappings:** Used as "HashMaps" for  lookup complexity, ensuring that looking up a patient's record doesn't get more expensive as the database grows.
* **Structs:** Used to group related data (Name, Age, Specialty) to keep the state organized.
* **Events:** `DoctorDetailsSet` and `DocumentAdded` allow frontend applications to listen for changes and update the UI in real-time.

---

## Future Enhancements

* **Emergency Access:** A "break-glass" feature for emergency room doctors.
* **Encryption:** Encrypting IPFS hashes with the doctor's public key so only they can decrypt the link.
* **Multi-Sig:** Requiring approval from both a hospital and a patient before sensitive surgery records are modified.
