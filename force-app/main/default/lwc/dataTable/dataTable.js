import { LightningElement, wire } from 'lwc';
import getAccounts from '@salesforce/apex/accDataManager.getAccount'
export default class DataTable extends LightningElement 
{
    accounts; // Holds the account data
     columns = [
        { label: 'Name', fieldName: 'Name', sortable: true },
        { label: 'Industry', fieldName: 'Industry', sortable: true },
        { label: 'Annual Revenue', fieldName: 'AnnualRevenue', type: 'currency', sortable: true },
    ];
   
    @wire(getAccounts)
    wiredAccounts({ error, data }) {
        if (data) {
            this.accounts = data;
        } else if (error) {
            console.error('Error fetching accounts:', error);
        }
    }
}