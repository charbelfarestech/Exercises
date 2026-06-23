import { LightningElement, track } from 'lwc';

export default class SimpleCalculator extends LightningElement {
    @track displayValue = '0'; 
    
    storedNumber = '';
    currentOperator = '';
    isWaitingForSecondNumber = false;

    // --- BUTTON MAPPINGS ---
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

    appendNumber(numberStr) {
        // If screen says '0' or we just clicked an operator (+,-,*,/), overwrite the screen
        if (this.displayValue === '0' || this.isWaitingForSecondNumber === true) {
            this.displayValue = numberStr;
            this.isWaitingForSecondNumber = false; 
        } else {
            // Otherwise, combine strings side-by-side (ex: '7' + '5' becomes '75')
            this.displayValue = this.displayValue + numberStr;
        }
    }

    // --- OPERATORS ---
    handleAdd() { this.selectOperator('+'); }
    handleSubtract() { this.selectOperator('-'); }
    handleMultiply() { this.selectOperator('*'); }
    handleDivide() { this.selectOperator('/'); }

    selectOperator(operatorSymbol) {
        this.storedNumber = this.displayValue;
        this.currentOperator = operatorSymbol;
        this.isWaitingForSecondNumber = true; 
    }

    handleClear() {
        this.displayValue = '0';
        this.storedNumber = '';
        this.currentOperator = '';
        this.isWaitingForSecondNumber = false;
    }

    handleEquals() {
        if (!this.currentOperator || !this.storedNumber) {
            return; 
        }

        let firstNumber = parseFloat(this.storedNumber);
        let secondNumber = parseFloat(this.displayValue);
        let finalResult = 0;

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
                    this.displayValue = 'Error';
                    return;
                }
                finalResult = firstNumber / secondNumber;
                break;
            default:
                return;
        }

        this.displayValue = String(finalResult);
        this.storedNumber = '';
        this.currentOperator = '';
    }
}