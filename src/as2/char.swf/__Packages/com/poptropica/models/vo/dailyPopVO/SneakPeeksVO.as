class com.poptropica.models.vo.dailyPopVO.SneakPeeksVO
{
   function SneakPeeksVO(pId, pCreatorId, pCreatorClipTypeId, pXmlPath) /*: 6 4 2 3 5 */
   {
      this._id = pId;
      this._creatorId = pCreatorId;
      this._creatorClipTypeId = pCreatorClipTypeId;
      this._xmlPath = pXmlPath;
   }
   function get id()
   {
      return this._id;
   }
   function get xmlPath()
   {
      return this._xmlPath;
   }
   function get creatorId()
   {
      return this._creatorId;
   }
   function get creatorClipTypeId()
   {
      return this._creatorClipTypeId;
   }
}
