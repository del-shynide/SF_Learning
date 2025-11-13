public class Employee extends person {
    public Employee()
    {
        Designation = '';
        Salary = 0;
    }
    public Employee(string n,integer a,string d,double s)
    {
        super(n,a); //super used to call send parameters to parent class
        Designation = d;
        Salary = s;
    }
    public string Designation{set;get;}
    public double Salary{get;set;}
    public override void  GetDetails() // overide used to override method having same name in parent class
    {
        System.debug(Name);
        System.debug(Age);
        System.debug(Designation);
        System.debug(Salary);
    }
}