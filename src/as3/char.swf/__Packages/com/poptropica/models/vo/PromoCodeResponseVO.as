class com.poptropica.models.vo.PromoCodeResponseVO
{
   function PromoCodeResponseVO(pActivated, pErrorCode, pErrorMessage, pCredits, pItems, pItemCategories) /*: 8 2 6 5 3 4 7 */
   {
      this._activated = pActivated;
      this._errorCode = pErrorCode;
      this._errorMessage = pErrorMessage;
      this._credits = pCredits;
      this._items = pItems;
      this._itemCategories = pItemCategories;
   }
   function get activated()
   {
      return this._activated;
   }
   function get errorCode()
   {
      return this._errorCode;
   }
   function get errorMessage()
   {
      return this._errorMessage;
   }
   function get credits()
   {
      return this._credits;
   }
   function get items()
   {
      return this._items;
   }
   function get itemCategories()
   {
      return this._itemCategories;
   }
}
