import { LightningElement } from 'lwc';
import findContact from '@salesforce/apex/searchContact.searchContact';
export default class ContactSearch extends LightningElement {
    contacts;
    name;
 
    nameHandler(event){
        this.name=event.target.value;
    }
 
    getCon(){
        findContact({n:this.name}).then(response=>{
            this.contacts=response;
        })
    }
 
    get contactsFound(){
        if(this.contacts){
            return true;
        }else{
            return false;
        }
    }
}