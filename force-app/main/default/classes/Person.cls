public abstract class Person
{
    public Person()
    {
        Name = '';
        Age = 0;
    }
    public Person(string n,integer a)
    {
        Name =n;
        Age =a;
    }
    public string Name{set;get;}
    public integer Age{set;get;}
    public abstract void GetDetails(); //virtual used so that same name method in child class can override this method
    
}