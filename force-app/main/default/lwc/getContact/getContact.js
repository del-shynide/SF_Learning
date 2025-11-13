import { LightningElement,wire } from 'lwc';
import getAllContacts from '@salesforce/apex/contactManager.conMethod'
export default class GetContact extends LightningElement {
    @wire(getAllContacts)
    contacts;
    get responseReceived(){
        if(this.contacts){
            return true;
        }
        return false;
    }
}