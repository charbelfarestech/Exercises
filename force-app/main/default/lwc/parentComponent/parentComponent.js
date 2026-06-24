import { LightningElement } from 'lwc';

export default class ParentComponent extends LightningElement {

valueFromChild='' ;


handleChildEvent(event){

    this.valueFromChild = event.detail;
}
}