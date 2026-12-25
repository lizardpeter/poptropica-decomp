class com.poptropica.models.vo.dailyPopVO.challenges.QuizeTypeVO
{
   function QuizeTypeVO(pId, pName, pThumbnailPath, pEnginePath, pTotalCount) /*: 7 6 5 4 3 2 */
   {
      this._id = pId;
      this._name = pName;
      this._thumbnailPath = pThumbnailPath;
      this._enginePath = pEnginePath;
      this._totalCount = Number(pTotalCount);
   }
   function get id()
   {
      return this._id;
   }
   function get name()
   {
      return this._name;
   }
   function get thumbnailPath()
   {
      return this._thumbnailPath;
   }
   function get enginePath()
   {
      return this._enginePath;
   }
   function get totalCount()
   {
      return this._totalCount;
   }
}
