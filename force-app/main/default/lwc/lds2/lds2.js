import { LightningElement } from 'lwc';

export default class Lds2 extends LightningElement 
{
    recordId;
    successHandler(event){
        this.recordId = event.detail.id;
}
}