import { LightningElement } from 'lwc';

export default class BMICalculator extends LightningElement 
{
    weight;
    height;
    result;

    weightValueHandler(event)
        {
             this.weightValue=event.target.value;
        }
    heightValueHandler(event)
        {
            this.heightValue=event.target.value;
         }
    bmiHandler()
        {
            this.result=(parseFloat(this.weightValue)/(parseFloat(this.heightValue)*parseFloat(this.heightValue)));
        }
    
}