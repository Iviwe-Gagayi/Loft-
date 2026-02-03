unit clsCalc_u;

interface

uses
  SysUtils, Dialogs, math;

type
  clsCalc = class
  private

  public
    FPrice: Double;
    FLoanTerm: Integer;
    FInterestRate: Double;
    FDeposit: Double;
    FNetMonthlyIncome: Double;
    FGrossMonthlyIncome: Double;
    FMonthlyExpenses: Double;

    constructor Create(Price: Double; LoanTerm: Integer; InterestRate: Double;
      Deposit: Double; NetMonthlyIncome: Double; GrossMonthlyIncome: Double;
      MonthlyExpenses: Double);
    function IsLoanAffordable: Boolean;
    procedure ShowRepayment;
    function CalculateRepayment: Double;
  end;

implementation

constructor clsCalc.Create(Price: Double; LoanTerm: Integer;
  InterestRate: Double; Deposit: Double; NetMonthlyIncome: Double;
  GrossMonthlyIncome: Double; MonthlyExpenses: Double);
begin
  FPrice := Price;
  FLoanTerm := LoanTerm;
  FInterestRate := InterestRate;
  FDeposit := Deposit;
  FNetMonthlyIncome := NetMonthlyIncome;
  FGrossMonthlyIncome := GrossMonthlyIncome;
  FMonthlyExpenses := MonthlyExpenses;
end;

function clsCalc.IsLoanAffordable: Boolean;
var
  MonthlyRepayment: Double;
  DisposableIncome: Double;
begin
  MonthlyRepayment := CalculateRepayment;
  DisposableIncome := FNetMonthlyIncome - FMonthlyExpenses;

  // Check if the repayment is less than or equal to 30% of gross monthly income
  // and if it is within disposable income
  Result := (MonthlyRepayment <= (FGrossMonthlyIncome * 0.30)) and
    (MonthlyRepayment <= DisposableIncome);
end;

function clsCalc.CalculateRepayment: Double;
var
  LoanAmount: Double;
  NumberOfPayments: Integer;
begin
  LoanAmount := FPrice - FDeposit;
  NumberOfPayments := FLoanTerm * 12;

  Result := (LoanAmount + (LoanAmount * (FInterestRate / 100))) /
    NumberOfPayments;
end;

procedure clsCalc.ShowRepayment;
var
  MonthlyRepayment: Double;
begin
  MonthlyRepayment := CalculateRepayment;
  ShowMessage(Format('The monthly repayment is: R%.2f', [MonthlyRepayment]));
end;

end.
