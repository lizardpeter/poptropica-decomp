function loadItems(usr, msg)
{
   var so = com.poptropica.models.PopModelConst.avatar.FunBrain_so;
   if(so.data.costumeInfo != null)
   {
      msg.call(usr,so.data.costumeInfo,so.data.cardInfo);
      return undefined;
   }
   var _loc5_ = new LoadVars();
   _loc5_.onLoad = function(success)
   {
      var _loc3_;
      var _loc2_;
      if(success)
      {
         _loc3_ = new asLib.JSON();
         _loc2_ = _loc3_.parse(this.items_info);
         so.data.cardInfo = _loc2_["2001"];
         so.data.costumeInfo = _loc2_["2002"];
         msg.call(usr,so.data.costumeInfo,so.data.cardInfo);
      }
   };
   var _loc2_ = new LoadVars();
   _loc2_.cats = "2001|2002";
   _loc2_.v = "2";
   _loc2_.gender = so.data.gender != 1 ? "F" : "M";
   var _loc6_ = "active-renew" == so.data.mem_status || "active-norenew" == so.data.mem_status;
   _loc2_.member = !_loc6_ ? "N" : "Y";
   var _loc3_ = com.poptropica.models.PopModelConst.prefix;
   debug.text = _loc3_;
   _loc2_.sendAndLoad(_loc3_ + "/list_redeemable_items.php",_loc5_,"POST");
}
stop();
closeBtn._visible = false;
bg.onRollOver = arrowPointer;
var myStore = new PopStore(this);
loadItems(myStore,myStore.itemsLoaded);
setNavBtns(true,false,true);
