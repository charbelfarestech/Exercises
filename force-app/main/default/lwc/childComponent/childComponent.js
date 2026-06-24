import { LightningElement , api} from 'lwc';

export default class ChildComponent extends LightningElement {
    handleChildInput(event) {
        const inputValue = event.target.value;

        const messageEvent = new CustomEvent('valuechange', {
            detail: inputValue
        });

        this.dispatchEvent(messageEvent);
    }

}