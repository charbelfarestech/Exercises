import { LightningElement, api, track } from 'lwc';

export default class ParentComp extends LightningElement {
    childOneSelected = false;
    childTwoSelected = false;

    get child1Status() {
        return this.childOneSelected ? 'Selected' : 'Deselected';
    }

    get child2Status() {
        return this.childTwoSelected ? 'Selected' : 'Deselected';
    }

    @api
    resetAllChildren() {
        this.childOneSelected = false;
        this.childTwoSelected = false;

        
        const children = this.template.querySelectorAll('c-child-comp');
        children.forEach(child => {
            child.resetSelection();
        });
    }

 
}
