import { LightningElement } from 'lwc';
import findContact from '@salesforce/apex/nameContSearch.consearch'
export default class ContactNameSearch extends LightningElement {
    names;
    contact;
    stringchangeHandler(event)
    {
        this.names = event.target.value;
    }
    getcontacts()
    {
        findContact({names:this.names}).then(response=>{
            this.contacts = response;
        })
    }
    
    get responseRecieved()
    {
        if(this.contacts)
        {
            return true;
        }
        return false;
        
    }
}