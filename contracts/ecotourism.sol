// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title Blockchain Based Academic Transcript Validation
 * @dev This contract allows universities to issue and verify academic transcripts
 * on the blockchain for transparent and tamper-proof credential validation.
 */
contract Project {
    struct Transcript {
        uint id;
        string studentName;
        string course;
        string grade;
        address issuedBy;
        bool isValid;
    }

    mapping(uint => Transcript) public transcripts;
    uint public transcriptCount;
    address public admin;

    event TranscriptIssued(uint id, string studentName, string course, string grade, address issuedBy);
    event TranscriptVerified(uint id, bool isValid);

    constructor() {
        admin = msg.sender;
    }

    modifier onlyAdmin() {
        require(msg.sender == admin, "Only admin can perform this action");
        _;
    }

    /**
     * @dev Issue a new transcript (by the university/admin)
     * @param _studentName Name of the student
     * @param _course Name of the course
     * @param _grade Grade obtained
     */
    function issueTranscript(string memory _studentName, string memory _course, string memory _grade)
        public
        onlyAdmin
    {
        transcriptCount++;
        transcripts[transcriptCount] = Transcript(
            transcriptCount,
            _studentName,
            _course,
            _grade,
            msg.sender,
            true
        );
        emit TranscriptIssued(transcriptCount, _studentName, _course, _grade, msg.sender);
    }

    /**
     * @dev Verify if a transcript exists and is valid
     * @param _id ID of the transcript
     */
    function verifyTranscript(uint _id) public view returns (bool) {
        return transcripts[_id]_]()

