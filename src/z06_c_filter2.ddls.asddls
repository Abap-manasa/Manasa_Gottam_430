@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Filter2'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z06_C_FILTER2 as select from I_Currency
{
    key Currency,
    Decimals,
    CurrencyISOCode,
//    AlternativeCurrencyKey,
//    IsPrimaryCurrencyForISOCrcy,
    /* Associations */
   //_Text.CurrencyName as CurrencyName
//    _Text[ Language = 'E'].CurrencyName as CurrencyNameEN,
//      _Text[ 1: Language = 'D'].CurrencyName as CurrencyNameDE
 _Text[ 1: Language = 'E' ].CurrencyShortName as CurrencNameEN, 
          _Text[ 1: Language = 'D' ].CurrencyShortName as CurrencyNameDE
}
 
