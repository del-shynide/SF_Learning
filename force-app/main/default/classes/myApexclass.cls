public class myApexclass {

    public String message { get; set; }
    public decimal num2Input { get; set; }

    public decimal num1Input { get; set; }

    public PageReference Div() {
        message='Output = '+(num1Input/num2Input);
        return null;
    }


    public PageReference Mul() {
        message='Output = '+(num1Input*num2Input);
        return null;
    }


    public PageReference Sub() {
        message='Output = '+(num1Input-num2Input);
        return null;
    }


    public PageReference Add() {
        message='Output = '+(num1Input+num2Input);
        return null;
    }


    
}