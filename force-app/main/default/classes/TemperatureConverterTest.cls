@isTest
public class TemperatureConverterTest 
{
@isTest static void testWarmTemperature()
{
   decimal cs= TemperatureConverter.FahrenheitToCelcius(70);
    system.assertEquals(21.11, cs);
    
}   
    @isTest static void testBoilingTemperature()
    {
      decimal cs= TemperatureConverter.FahrenheitToCelcius(212);
      system.assertEquals(100, cs);
    }
    
 @isTest static void testFreezingTemperature()
    {
      decimal cs= TemperatureConverter.FahrenheitToCelcius(32);
      system.assertEquals(0, cs);
    }    
    
    @isTest static void testNegativeTemperature()
    {
      decimal cs= TemperatureConverter.FahrenheitToCelcius(-90);
      system.assertEquals(-67.78, cs);
    }    
    
    
}