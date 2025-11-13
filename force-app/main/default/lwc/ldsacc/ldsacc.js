import { LightningElement, wire } from 'lwc';
import {createRecord,getRecord} from "lightning/uiRecordApi";
const fieldArray=['Account.Name','Account.Phone','Account.Website'];
export default class Ldsacc extends LightningElement {
    @wire(getRecord,{recordId:'$recordId',fields:fieldArray})
    accountRecord;
    recordId;
    accName;
    accPhone;
    accWebsite;
        accValueHandler(event){
          this.accName=event.target.value;
        }
        phoneValueHandler(event){
            this.accPhone=event.target.value;
        }
        websiteValueHandler(event){
            this.accWebsite=event.target.value;
        }
        createAccount(){
            const fields={'Name':this.accName,'Phone':this.accPhone,'Website':this.accWebsite};
            const recordInput={apiName: 'Account',fields };
            createRecord(recordInput).then(Response=>{
                console.log('record created');
                this.recordId=Response.id;
            }).catch(error=>{
                console.error(error.body.message);
            });
        }
        get retAccountName(){
            if(this.accountRecord.data){
               return this.accountRecord.data.fields.Name.value;
            }
       }
       get retAccountPhone(){
           if(this.accountRecord.data){
               return this.accountRecord.data.fields.Phone.value;
            }
       }
       get retAccountWebsite(){
           if(this.accountRecord.data){
               return this.accountRecord.data.fields.Website.value;
            }
       }
   }