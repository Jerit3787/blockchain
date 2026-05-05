// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title StructDemo
 * @dev Smart contract for Melaka Zakat Center to store Asnaf (recipient) records on-chain.
 */
contract StructDemo {

    // -------------------------------------------------------------------------
    // 1. Data Structure Design — The Blueprint
    // -------------------------------------------------------------------------

    /**
     * @dev Asnaf struct holds the basic information of a zakat recipient.
     * @param name          The recipient's full name (text).
     * @param totalReceived Total amount received (positive whole number).
     * @param isRegistered  Registration status (true/false).
     */
    struct Asnaf {
        string  name;
        uint256 totalReceived;
        bool    isRegistered;
    }

    // -------------------------------------------------------------------------
    // 2. Persistent Storage — The Filing Cabinet
    // -------------------------------------------------------------------------

    /// @dev Publicly accessible variable that stores the current Asnaf record.
    Asnaf public currentAsnaf;

    // -------------------------------------------------------------------------
    // 3. The Registration Process — Input
    // -------------------------------------------------------------------------

    /**
     * @dev Registers an Asnaf recipient by filling in the currentAsnaf storage.
     *      Automatically sets isRegistered to true upon successful registration.
     * @param name   The recipient's full name.
     * @param amount The total amount received.
     */
    function registerAsnaf(string memory name, uint256 amount) public {
        currentAsnaf.name          = name;
        currentAsnaf.totalReceived = amount;
        currentAsnaf.isRegistered  = true;
    }

    // -------------------------------------------------------------------------
    // 4. Data Extraction — Specific Output
    // -------------------------------------------------------------------------

    /**
     * @dev Returns only the name and total amount from the currentAsnaf variable.
     *      Uses the dot (.) operator to access individual struct fields.
     * @return name          The recipient's name.
     * @return totalReceived The total amount received.
     */
    function getAsnafDetails()
        public
        view
        returns (string memory name, uint256 totalReceived)
    {
        return (currentAsnaf.name, currentAsnaf.totalReceived);
    }

    // -------------------------------------------------------------------------
    // 5. The Report Generator — Formatted Output
    // -------------------------------------------------------------------------

    /**
     * @dev Generates a short human-readable report for the stored recipient.
     *      Joins the label "Recipient: " with the stored name using abi.encodePacked.
     * @return A single string in the format "Recipient: <name>".
     */
    function getShortReport() public view returns (string memory) {
        return string(abi.encodePacked("Recipient: ", currentAsnaf.name));
    }
}
