stop();
bg.onRollOver = _root.useArrow;
this.onEnterFrame = function()
{
   if(this._framesloaded > 0)
   {
      if(_root.navBar._visible && _root.navBar.btnSave._visible || _root.desc == "GlobalAS3Embassy" || _root.globalScene)
      {
         nextFrame();
      }
      else
      {
         gotoAndStop("cantSave");
      }
   }
};
btnClose.onRelease = function()
{
   var _loc2_ = SharedObject.getLocal("TransitToken", "/");
   _loc2_.data.didRegister = false;
   _loc2_.flush();
   _root.closePopup2();
};
var model = com.poptropica.models.PopModel.getInstance();
var membervar = model.isActiveMember() ? "Y" : "N";
var login = model.poptropica_user.login;
EventToTrack = "SaveGameClicked";
loadVariablesNum("/brain/track.php?cluster=" + _root.ClusterName + "&scene=" + _root.SceneName + "&event=" + EventToTrack + "&grade=" + _root.CharacterGrade + "&gender=" + _root.CharacterGender + "&lang=" + _root.CharacterLanguage + "&brain=Poptropica&randomNumber=" + random(10000) + "&member=" + membervar + "&login=" + login, 0);
