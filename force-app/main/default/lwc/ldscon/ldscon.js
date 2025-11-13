import { LightningElement } from 'lwc';
import {createRecord} from "lightning/uiRecordApi";
export default class Ldscon extends LightningElement 
{
    conName;
    conGender;
    conPhone;
    conEmail;
    nameHandler(event)
    {
        this.conName=event.target.value;
    }
    genderHandler(event)
    {
        this.conGender=event.target.value;
    }
    phoneHandler(event)
    {
        this.conPhone=event.target.value;
    }
    emailHandler(event)
    {
        this.conEmail=event.target.value;
    }
    createContact()
    {
        const fields={'Name':this.conName,'Gender':this.conGender,'Phone':this.conPhone,'Email':this.conEmail};
        const recordInput={apiName: 'Contact',fields };
        createRecord(recordInput).then(Response=>{
            console.log('record created');
        }).catch(error=>{
            console.error(error.body.message);
        });
    }
}