import { LightningElement } from 'lwc';
export default class MeetingRooms extends LightningElement {
    meetingRoomInfo = [{roomName:'A-01', roomCapacity:'12'},
        {roomName:'A-02', roomCapacity:'11'},
        {roomName:'A-03', roomCapacity:'15'},
        {roomName:'A-04', roomCapacity:'10'},
        {roomName:'A-05', roomCapacity:'12'},
        {roomName:'A-06', roomCapacity:'13'},
        {roomName:'A-07', roomCapacity:'12'}
    ]
    selectedMeetingRoom;
    onTileSelectHandler(event){
        const meetingRoomInfo = event.detail;
        this.selectedMeetingRoom = meetingRoomInfo.roomName;
    }
    constructor(){
        super();
        this.template.addEventListener('tileclick', this.onTileSelectHandler.bind(this));
    }
}