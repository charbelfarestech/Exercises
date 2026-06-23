import { LightningElement } from 'lwc';

export default class CalculatorExercise extends LightningElement {
    
    // Global variables to store our math steps
    storedNumber = '';
    currentOperator = '';
    isWaitingForSecondNumber = false;

    // --- NUMBER BUTTON HANDLERS ---
    // A bit manual, but super easy to read and trace!
    handle0() { this.appendNumber('0'); }
    handle1() { this.appendNumber('1'); }
    handle2() { this.appendNumber('2'); }
    handle3() { this.appendNumber('3'); }
    handle4() { this.appendNumber('4'); }
    handle5() { this.appendNumber('5'); }
    handle6() { this.appendNumber('6'); }
    handle7() { this.appendNumber('7'); }
    handle8() { this.appendNumber('8'); }
    handle9() { this.appendNumber('9'); }

    // Helper logic to add numbers together on the screen text string
    appendNumber(numberStr) {
        if (this.displayValue === '0' || this.isWaitingForSecondNumber) {
            this.displayValue = numberStr;
            this.isWaitingForSecondNumber = false; // Reset tracking flag
        } else {
            this.displayValue = this.displayValue + numberStr;
        }
    }

    // --- OPERATOR BUTTON HANDLERS ---
    handleAdd() { this.selectOperator('+'); }
    handleSubtract() { this.selectOperator('-'); }
    handleMultiply() { this.selectOperator('*'); }
    handleDivide() { this.selectOperator('/'); }

    selectOperator(operatorSymbol) {
        // Save what's on screen so we can do math with it later
        this.storedNumber = this.displayValue;
        this.currentOperator = operatorSymbol;
        this.isWaitingForSecondNumber = true; // Tells the next number click to clear the screen
    }

    // --- CLEAR BUTTON ---
    handleClear() {
        this.displayValue = '0';
        this.storedNumber = '';
        this.currentOperator = '';
        this.isWaitingForSecondNumber = false;
    }

    // --- EQUALS BUTTON (The Math Machine) ---
    handleEquals() {
        if (!this.currentOperator || !this.storedNumber) {
            return; // Nothing to calculate yet
        }

        // Convert string text to actual numbers we can compute
        let firstNumber = parseFloat(this.storedNumber);
        let secondNumber = parseFloat(this.displayValue);
        let finalResult = 0;

        // Run the math based on what operator they clicked
        switch (this.currentOperator) {
            case '+':
                finalResult = firstNumber + secondNumber;
                break;
            case '-':
                finalResult = firstNumber - secondNumber;
                break;
            case '*':
                finalResult = firstNumber * secondNumber;
                break;
            case '/':
                if (secondNumber === 0) {
                    this.displayValue = 'Error'; // Can't divide by zero!
                    return;
                }
                finalResult = firstNumber / secondNumber;
                break;
            default:
                return;
        }

        // Output answer back to screen and reset state values
        this.displayValue = String(finalResult);
        this.storedNumber = '';
        this.currentOperator = '';
    }
}