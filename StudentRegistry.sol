// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract StudentRegistry {
    struct Student {
        uint256 id;
        string name;
        uint256 age;
        string department;
    }

    mapping(uint256 => Student) private students;
    mapping(uint256 => bool) private studentExists;

    event StudentAdded(uint256 indexed id, string name, uint256 age, string department);
    event StudentUpdated(uint256 indexed id, string name, uint256 age, string department);

    modifier onlyExistingStudent(uint256 _id) {
        require(studentExists[_id], "Student does not exist");
        _;
    }

    function addStudent(
        uint256 _id,
        string calldata _name,
        uint256 _age,
        string calldata _department
    ) external {
        require(!studentExists[_id], "Student already exists");
        require(bytes(_name).length > 0, "Name is required");
        require(bytes(_department).length > 0, "Department is required");

        students[_id] = Student({
            id: _id,
            name: _name,
            age: _age,
            department: _department
        });
        studentExists[_id] = true;

        emit StudentAdded(_id, _name, _age, _department);
    }

    function updateStudent(
        uint256 _id,
        string calldata _name,
        uint256 _age,
        string calldata _department
    ) external onlyExistingStudent(_id) {
        require(bytes(_name).length > 0, "Name is required");
        require(bytes(_department).length > 0, "Department is required");

        Student storage s = students[_id];
        s.name = _name;
        s.age = _age;
        s.department = _department;

        emit StudentUpdated(_id, _name, _age, _department);
    }

    function getStudent(uint256 _id)
        external
        view
        onlyExistingStudent(_id)
        returns (uint256 id, string memory name, uint256 age, string memory department)
    {
        Student storage s = students[_id];
        return (s.id, s.name, s.age, s.department);
    }
}
