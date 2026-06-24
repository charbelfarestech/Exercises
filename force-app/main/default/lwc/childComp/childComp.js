import { LightningElement, api } from 'lwc';

export default class ChildComp extends LightningElement {
    @api childName = '';
    @api isSelected = false;

    get buttonLabel() {
        return this.isSelected ? 'Deselect' : 'Select';
    }

    get buttonVariant() {
        return this.isSelected ? 'destructive' : 'success';
    }


    @api
    resetSelection() {
        this.isSelected = false;
    }

    handleToggle() {
        
        this.isSelected = !this.isSelected;

    
        const toggleEvent = new CustomEvent('childtoggle', {
            detail: { 
                name: this.childName, 
                status: this.isSelected 
            },
            bubbles: true,   // Allows event to bubble up so going up the the dom tree
            composed: true   // Allows event to cross the shadow boundary
        });

        this.dispatchEvent(toggleEvent);
    }
}
