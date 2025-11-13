trigger FillCity on Account (before insert) {
	if(trigger.IsBefore ==true && trigger.IsInsert==true)
    {
        EmptyCity.FillCity(trigger.new);
    }
}