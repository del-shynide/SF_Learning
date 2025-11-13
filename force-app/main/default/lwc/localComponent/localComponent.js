import { LightningElement } from 'lwc';

export default class LocalComponent extends LightningElement {
    greetings ="Greetings from JS";
    conditionalRendering = true;
    subjects=['english','hindi','maths','science'];
}