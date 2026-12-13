using {training.travel as my} from './schema';

annotate my.Trips with {
    tripNumber         @title: '{i18n>TripNumber}';
    status             @title: '{i18n>Status}';
    employee           @title: '{i18n>Employee}';
    purpose            @title: '{i18n>Purpose}';
    startDate          @title: '{i18n>StartDate}';
    endDate            @title: '{i18n>EndDate}';
    isAbroad           @title: '{i18n>IsAbroad}';
    settlementCurrency @title: '{i18n>SettlementCurrency}';
}

annotate my.Expenses with {
    expenseDate  @title: '{i18n>ExpenseDate}';
    expenseType  @title: '{i18n>ExpenseType}';
    description  @title: '{i18n>Description}';
    amount       @title: '{i18n>Amount}';
    currency     @title: '{i18n>Currency}';
    exchangeRate @title: '{i18n>ExchangeRate}';
    amountLocal  @title: '{i18n>AmountLocal}';
}
