public class EmptyCity {
	public static void FillCity(List<Account> accList)
    {
        for(Account a:accList){
            if(a.ShippingCity==null && a.shippingCountry==null)
            {
                a.ShippingCity=a.BillingCity;
                a.shippingCountry=a.BillingCountry;
            }
        }
    }
}