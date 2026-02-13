// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

contract Student {
    
    struct Studentt {
        string name;
        uint256 age;
        bool present;
    }
 
    Studentt[] public students;

 
    event StudentAdded(uint256 indexed studId, string name, uint256 age);
    event AttendanceUpdated(uint256 indexed studId, bool present);


    function addStudent(string calldata _name, uint256 _age) external {
        students.push(Studentt({name: _name, age: _age, present: false}));

        uint256 studId = students.length - 1;

        emit StudentAdded(studId, _name, _age);
    }

 
    function updateAttendance(uint256 _studentId, bool _present) external {
        require(_studentId < students.length, "Student does not exist");

        students[_studentId].present = _present;

        emit AttendanceUpdated(_studentId, _present);
    }

    function getTotalStudents() external view returns (uint256) {
        return students.length;
    }
}
