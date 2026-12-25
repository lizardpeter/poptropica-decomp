Name.text = userName;
Key.removeListener(listnr);
_root.navBar.btnSave.saved = true;
_root.navBar.btnSave._visible = false;
okBtn.onRelease = function()
{
   var _loc3_ = _root.avatar.loadLogin();
   if(_loc3_ != "")
   {
      _root.navBar.btnSave.saved = true;
      _root.navBar.btnSave.saveText.nextFrame();
   }
   var _loc2_ = SharedObject.getLocal("TransitToken", "/");
   _loc2_.data.didRegister = true;
   _loc2_.data.deleteLogin = oldLogin;
   _loc2_.flush();
   _root.camera.scene.char.avatar.sendFinishedIslands();
   trace("reloading scene : attempt : " + _root.desc + " : " + _root.island);
   if(_root.camera.scene.red5 && _root.desc != undefined && _root.island != undefined)
   {
      trace("reloading scene");
      _root.char.loadScene(_root.desc, Number(_root.camera.scene.char.avatar.FunBrain_so.data[_root.desc + "xPos"]), _root.camera.scene.char.avatar.FunBrain_so.data[_root.desc + "yPos"], _root.island);
   }
   _root.closePopup2();
};
_root.popupBack.btnClose._visible = false;
var model = com.poptropica.models.PopModel.getInstance();
var membervar = model.isActiveMember() ? "Y" : "N";
var login = model.poptropica_user.login;
EventToTrack = "RegistrationCompleted";
loadVariablesNum("/brain/track.php?cluster=" + _root.ClusterName + "&scene=" + _root.SceneName + "&event=" + EventToTrack + "&grade=" + _root.CharacterGrade + "&gender=" + _root.CharacterGender + "&lang=" + _root.CharacterLanguage + "&brain=Poptropica&randomNumber=" + random(10000) + "&member=" + membervar + "&login=" + login, 0);
flash.external.ExternalInterface.call("completedRegistration", login);
