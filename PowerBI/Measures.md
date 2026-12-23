# Measures

## Latest Hires

```dax
Latest Hires = VAR LastKey = MAX('Public'[Period]) RETURN CALCULATE(MAX('Public'[Hires]), 'Public'[Period]=LastKey)
```

## Latest Separations

```dax
Latest Separations = VAR LastKey = MAX('Public'[Period]) RETURN CALCULATE(MAX('Public'[Separations]), 'Public'[Period]=LastKey)
```

## Latest Quits

```dax
Latest Quits = VAR LastKey = MAX('Public'[Period]) RETURN CALCULATE(MAX('Public'[Quits]), 'Public'[Period]=LastKey)
```

## Latest Layoffs

```dax
Latest Layoffs = VAR LastKey = MAX('Public'[Period]) RETURN CALCULATE(MAX('Public'[Layoffs]), 'Public'[Period]=LastKey)
```

## Net flow

```dax
Net flow = [Latest Hires]-[Latest Separations]
```

## Periods

```dax
Periods = DISTINCTCOUNT('Public'[Period])
```

## Case Opening

```dax
Case Opening = VAR Cutoff = MIN('Company'[Month]) RETURN CALCULATE(SUM('Company'[Opening]),'Company'[Month]=Cutoff)
```

## Case Hires

```dax
Case Hires = SUM('Company'[Hires])
```

## Case Exits

```dax
Case Exits = SUM('Company'[Exits])
```

## Case Closing

```dax
Case Closing = VAR Cutoff = MAX('Company'[Month]) RETURN CALCULATE(SUM('Company'[Closing]),'Company'[Month]=Cutoff)
```

## Case Payroll INR

```dax
Case Payroll INR = SUM('Company'[Payroll INR])
```

## Turnover

```dax
Turnover = DIVIDE([Case Exits],([Case Opening]+[Case Closing])/2)
```

