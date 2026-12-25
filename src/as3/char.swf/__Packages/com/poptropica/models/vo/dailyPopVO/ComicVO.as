class com.poptropica.models.vo.dailyPopVO.ComicVO
{
   function ComicVO(pId, pTitle, pThumbPath) /*: 5 4 3 2 */
   {
      this._id = pId;
      this._title = pTitle;
      this._thumbPath = pThumbPath;
   }
   function get id()
   {
      return this._id;
   }
   function get title()
   {
      return this._title;
   }
   function get thumbPath()
   {
      return this._thumbPath;
   }
}
