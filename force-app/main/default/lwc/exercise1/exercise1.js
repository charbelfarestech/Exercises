import { LightningElement, track } from 'lwc';

export default class EmployeeManager extends LightningElement {
    // Variables to hold what the user is currently typing in the boxes
    @track inputName = '';
    @track inputAge = '';
    @track inputEmail = '';

    // Our main list array that holds all the added employee objects
    @track employeeList = [];

    // Helper variable to generate unique IDs for our loop tracking
    idCounter = 0;

    // --- CAPTURE INPUT HANDLERS ---
    handleNameChange(event) {
        this.inputName = event.target.value;
    }

    handleAgeChange(event) {
        this.inputAge = event.target.value;
    }

    handleEmailChange(event) {
        this.inputEmail = event.target.value;
    }


    handleAddEmployee() {
        // Simple college validation check: Don't allow blank names or emails
        if (this.inputName === '' || this.inputEmail === '') {
            alert('Please fill out Name and Email fields before submitting.');
            return;
        }

        // Increase our loop key tracker counter
        this.idCounter++;

        // 1. Create a clean student object with the form data
        let newEmployee = {
            id: this.idCounter,
            name: this.inputName,
            age: this.inputAge,
            email: this.inputEmail
        };

        // 2. Add the object to our array list using JavaScript Spread syntax
        this.employeeList = [...this.employeeList, newEmployee];

        // 3. Clear out the form input fields so they look empty again
        this.inputName = '';
        this.inputAge = '';
        this.inputEmail = '';
    }

    // Getter function to check if there are records inside our array
    get hasEmployees() {
        return this.employeeList.length > 0;
    }
}