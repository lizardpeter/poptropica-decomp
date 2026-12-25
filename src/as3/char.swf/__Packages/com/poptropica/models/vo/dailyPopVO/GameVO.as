class com.poptropica.models.vo.dailyPopVO.GameVO
{
   function GameVO(pId, pName, pImgPath, pSwfPath, pGameCode, pPartner, pWidth, pHeight) /*: 10 9 8 2 3 5 7 4 6 */
   {
      this._id = pId;
      this._name = pName;
      this._thumbPath = pImgPath;
      this._swfPath = pSwfPath;
      this._gameCode = pGameCode;
      this._partner = pPartner;
      this._width = pWidth;
      this._height = pHeight;
   }
   function get id()
   {
      return this._id;
   }
   function get name()
   {
      return this._name;
   }
   function get swfPath()
   {
      return this._swfPath;
   }
   function get thumbPath()
   {
      return this._thumbPath;
   }
   function get gameCode()
   {
      return this._gameCode;
   }
   function get partner()
   {
      return this._partner;
   }
   function get width()
   {
      return this._width;
   }
   function get height()
   {
      return this._height;
   }
}
