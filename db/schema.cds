using {cuid, managed} from '@sap/cds/common';
using {Amount, Rate} from './type';

namespace training.travel;

entity Trips : cuid, managed {
    key ID                 : UUID;
        tripNumber         : Integer;
        status             : String;
        starteDate         : Date;
        endDate            : Date;
        purpose            : String(200);
        employee           : Association to Employees;
        isAbroad           : Boolean default false;
        settlementCurrency : String(3) default 'PLN';
        expenses           : Composition of many Expenses
                                 on expenses.trip = $self;
}

entity Expenses : cuid, managed {
    expenseDate  : Date;
    expenseType  : String(20);
    description  : String(120);
    amount       : Amount;
    currency     : String(3);
    exchangeRate : Rate;
    amountLocal  : Amount;
    trip         : Association to Trips;
}

entity Employees : cuid, managed {
    employeeNumber : String(10);
    name           : String(80);
    email          : String(120);
    trips          : Association to many Trips
                         on trips.employee = $self;
}

