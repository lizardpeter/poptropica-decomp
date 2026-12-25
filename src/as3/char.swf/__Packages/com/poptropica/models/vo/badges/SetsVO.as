class com.poptropica.models.vo.badges.SetsVO
{
   function SetsVO(id, name, jsonListBadge) /*: 5 4 2 3 */
   {
      this._id = id;
      this._name = name;
      this.initListBadge(jsonListBadge);
   }
   function initListBadge(jsonData)
   {
      this._listBadge = new Array();
      for(var _loc2_ = 0; _loc2_ < jsonData.length; _loc2_++)
      {
         this._listBadge.push(new com.poptropica.models.vo.badges.BadgeVO(jsonData[_loc2_].id, jsonData[_loc2_].completed));
      }
   }
   function get id()
   {
      return this._id;
   }
   function get name()
   {
      return this._name;
   }
   function get listBadge()
   {
      return this._listBadge;
   }
}
