import { LightningElement , track } from 'lwc';

/*A counter initialized to 0.

A button labeled Increment Counter.

A button labeled Show/Hide Message.

A message (Hello LWC!) that can be shown or hidden.*/




export default class LifecycleDemo extends LightningElement {


     counterValue = 0; 
     isMessageVisible = false ; 


     constructor(){
        super();
     }

     connectedCallback(){
        console.log(' connectedCallback() step executed ');
       
    }

    renderedCallback() {
        console.log(' renderedCallback() step executed');
        console.log(`Current count: ${this.count}, Message visible: ${this.isMessageVisible}`);
    }

    handleIncrement() {
        this.counterValue += 1;
    }

    handleToggleMessage() {
        this.isMessageVisible = !this.isMessageVisible;
    }
     }

