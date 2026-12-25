class com.poptropica.models.vo.dailyPopVO.challenges.QuizeVO
{
   function QuizeVO(pId, pTypeId, pXmlPath) /*: 5 3 2 4 */
   {
      this._id = pId;
      this._typeID = pTypeId;
      this._xmlPath = pXmlPath;
   }
   function get id()
   {
      return this._id;
   }
   function get typeID()
   {
      return this._typeID;
   }
   function get xmlPath()
   {
      return this._xmlPath;
   }
}
