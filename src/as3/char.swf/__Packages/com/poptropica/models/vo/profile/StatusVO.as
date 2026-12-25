class com.poptropica.models.vo.profile.StatusVO extends com.poptropica.models.vo.supportClasses.VOBase
{
   function StatusVO(jsonData)
   {
      super(jsonData);
   }
   function get currentId()
   {
      return this._currentId;
   }
   function get listItem()
   {
      return this._listItem;
   }
   function parseData()
   {
      this._currentId = this._jsonObject.now;
      this._listItem = new Array();
      var _loc3_ = this._jsonObject.list;
      for(var _loc2_ = 0; _loc2_ < _loc3_.length; _loc2_++)
      {
         this._listItem.push(new com.poptropica.models.vo.profile.StatusItemVO(_loc3_[_loc2_].id, _loc3_[_loc2_].msg));
      }
   }
}
