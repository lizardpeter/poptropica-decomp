function getUniqueQueryString()
{
   return "";
   var _loc2_ = getTimer();
   var _loc1_ = Math.random() * 77777 + _loc2_ % 99;
   return LOAD_PATH == "" ? "" : "?x=" + Math.round(_loc1_ % 111111);
}
stop();
var queryString = getUniqueQueryString();
var success;
var sPath = LOAD_PATH + "avatar_head.swf" + queryString;
success = loader.loadClip(sPath, avatar.head);
