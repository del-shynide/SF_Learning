public class TemperatureConverter 
{
 	@TestVisible
	private static decimal FahrenheitToCelcius(decimal fh)
		{
   			decimal cs=(fh-32)*5/9;
   		 	return cs.setScale(2);
		}
}