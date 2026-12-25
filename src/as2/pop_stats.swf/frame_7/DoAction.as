function track(choice)
{
   var _loc1_ = SharedObject.getLocal("Char", "/");
   CharacterAge = _loc1_.data.age;
   CharacterGrade = CharacterAge - 5;
   if(_loc1_.data.gender == 0)
   {
      CharacterGender = "F";
   }
   else if(_loc1_.data.gender == 1)
   {
      CharacterGender = "M";
   }
   else
   {
      CharacterGender = "";
   }
   CharacterLanguage = "en_us";
   var _loc4_ = com.poptropica.models.PopModel.getInstance();
   var _loc3_ = _loc4_.isActiveMember() ? "Y" : "N";
   var _loc2_ = _loc4_.poptropica_user.login;
   loadVariablesNum("/brain/track.php?cluster=&scene=&event=MerchandiseClicked&choice=" + choice + "&grade=" + CharacterGrade + "&gender=" + CharacterGender + "&lang=" + CharacterLanguage + "&brain=Poptropica&randomNumber=" + random(10000) + "&member=" + _loc3_ + "&login=" + _loc2_, 0);
}
stop();
closeBtn._visible = true;
setNavBtns(true, true, false);
bg.onRollOver = arrowPointer;
shirts_bt.onRollOver = stickers_bt.onRollOver = skins_bt.onRollOver = arrowPointer;
shirts_bt.onRelease = function()
{
   PopModelConst.gameplayMC.trackCampaign("", "StoreEvent", "TeeShirtsClicked");
   getURL("http://www.zazzle.com/poptropica", "_blank");
};
stickers_bt.onRelease = function()
{
   PopModelConst.gameplayMC.trackCampaign("", "StoreEvent", "WallPrintsClicked");
   getURL("http://www.ltlprints.com/poptropica", "_blank");
};
skins_bt.onRelease = function()
{
   PopModelConst.gameplayMC.trackCampaign("", "StoreEvent", "SkinsClicked");
   getURL("http://www.skinit.com/poptropica", "_blank");
};
