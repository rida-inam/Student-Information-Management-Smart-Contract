\# Student Information Management Smart Contract



A Solidity smart contract (`StudentRegistry.sol`) that manages student records on the Ethereum blockchain, developed and tested using Remix IDE.



\## Features



\- \*\*`Student` Struct:\*\* Stores `id` (`uint256`), `name` (`string`), `age` (`uint256`), and `department` (`string`).

\- \*\*Add Student (`addStudent`):\*\* Registers a new student and prevents duplicate IDs.

\- \*\*Update Student (`updateStudent`):\*\* Updates an existing student's details only if the student already exists.

\- \*\*Get Student (`getStudent`):\*\* Retrieves student details only if the record exists.

\- \*\*Validation \& Events:\*\* Uses an `onlyExistingStudent` modifier and emits `StudentAdded` and `StudentUpdated` events.



\## Folder Structure



```text

Student Management Smart Contract/

├── Screenshots/          # Remix IDE testing screenshots

├── StudentRegistry.sol   # Solidity smart contract

└── README.md             # Project documentation

