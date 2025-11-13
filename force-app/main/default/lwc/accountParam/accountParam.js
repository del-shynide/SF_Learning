import { LightningElement } from 'lwc';
import getAccounts from '@salesforce/apex/getAccwithParam.getAccounts'

export default class AccountParam extends LightningElement {
    numberofRecords;
    accounts;
    numberchangeHandler(event){
        this.numberofRecords=event.target.value;
    }
    getaccounts(){
        getAccounts({numberofRecords:this.numberofRecords}).then(response=>{
            this.accounts=response;
        }).catch(error=>{
            console.error('error!');
        })
    }
    get responseReceived(){
        if(this.accounts){
            return true;
        }
        return false;
    }
}