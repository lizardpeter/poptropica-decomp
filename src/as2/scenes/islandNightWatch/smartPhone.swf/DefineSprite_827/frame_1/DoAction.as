function expand()
{
   if(_root.takeClick._visible == false)
   {
      expanded = true;
      delete this.onRollOver;
      delete this.onPress;
      _parent.gotoAndPlay("open");
      _root.useArrow();
      _root.pauseGame();
      savedOEF = _root.camera.scene.char.onEnterFrame;
      _root.camera.scene.char.Static = true;
      delete _root.camera.scene.char.onEnterFrame;
   }
}
function collapse()
{
   homeScreen.hideHelp();
   expanded = false;
   this.onRollOver = _root.useArrow;
   this.onPress = expand;
   _parent.gotoAndPlay("close");
   _root.unPauseGame();
   _root.camera.scene.char.onEnterFrame = savedOEF;
}
function powerOff()
{
   gotoState("home");
   collapse();
}
function ring($who, $event)
{
   if($event == "foundPhone")
   {
      _root.trc("show smart phone!");
      _parent._visible = true;
   }
   if(expanded == false)
   {
      expand();
   }
   faceTime.receiveCall($who, $event);
}
function alert($event)
{
   if(!_root.camera.scene.char.avatar.checkEvent("nightwatch_usedPhone"))
   {
      _root.camera.scene.char.avatar.completeEvent("nightwatch_usedPhone");
   }
   _parent.gotoAndPlay("ring");
   currentAlert = $event;
   switch($event)
   {
      case 0:
         alertMC.locationTXT.text = "MacGuffin's";
         _root.camera.scene.char.avatar.completeEvent("nightwatch_alert0");
         break;
      case 1:
         alertMC.locationTXT.text = "Slugger's Athletic Keepsakes";
         _root.camera.scene.char.avatar.completeEvent("nightwatch_alert1");
         break;
      case 2:
         alertMC.locationTXT.text = "Giuseppe's Toys";
         _root.camera.scene.char.avatar.completeEvent("nightwatch_alert2");
         _root.camera.scene.char.avatar.completeEvent("nightwatch_alert1_sp");
         break;
      case 3:
         alertMC.locationTXT.text = "Sizzle Tanning Salon";
         _root.camera.scene.char.avatar.completeEvent("nightwatch_alert3");
         _root.camera.scene.char.avatar.completeEvent("nightwatch_alert2_sp");
         break;
      case 4:
         alertMC.locationTXT.text = "Good Deals Electronics";
         _root.camera.scene.char.avatar.completeEvent("nightwatch_alert4");
         _root.camera.scene.char.avatar.completeEvent("nightwatch_alert3_sp");
         break;
      case 5:
         alertMC.locationTXT.text = "Crawl Mart";
         _root.camera.scene.char.avatar.completeEvent("nightwatch_alert5");
         _root.camera.scene.char.avatar.completeEvent("nightwatch_alert4_sp");
         break;
      case 6:
         alertMC.locationTXT.text = "Carnival Costumes";
         _root.camera.scene.char.avatar.completeEvent("nightwatch_alert6");
         _root.camera.scene.char.avatar.completeEvent("nightwatch_alert5_sp");
         break;
      case 7:
         alertMC.locationTXT.text = "Printfax";
         _root.camera.scene.char.avatar.completeEvent("nightwatch_alert7");
         _root.camera.scene.char.avatar.completeEvent("nightwatch_alert6_sp");
         break;
   }
   gotoState("alert");
}
function showAlert()
{
   gotoState("securityCam");
   securityCam.initAlert(currentAlert);
}
function gotoState($state, $force)
{
   if(freezeControls == false || $force == true)
   {
      _root.trc("phone: changing state from: " + lastState + " to: " + $state);
      switch(currentState)
      {
         case "home":
            homeScreen.hideHelp();
            break;
         case "alert":
            alertMC._visible = false;
            break;
         case "securityCam":
            securityCam.tutorialMode = false;
            _global.clearTimeout(securityCam.timeOutID);
            securityCam.hideAlert();
            securityCam._visible = false;
            break;
         case "contacts":
            contacts._visible = false;
            break;
         case "faceTime":
            faceTime.reset();
            faceTime._visible = false;
            break;
         case "notePad":
            notePad._visible = false;
            break;
         case "planetSlug":
            break;
      }
      lastState = currentState;
      switch($state)
      {
         case "home":
            gotoAndStop("home");
            homeScreen._visible = true;
            break;
         case "alert":
            gotoAndStop("home");
            alertMC._visible = true;
            homeScreen._visible = false;
            break;
         case "securityCam":
            gotoAndStop("securityCam");
            securityCam._visible = true;
            securityCam.loadScene();
            homeScreen._visible = false;
            if(!_root.camera.scene.char.avatar.checkEvent("nightwatch_usedPhone"))
            {
               currentState = $state;
               securityCam.tutorialMode = true;
               _root.trc("initting tutorial for sec cam");
               securityCam.pipAlert(-1);
            }
            break;
         case "contacts":
            gotoAndStop("home");
            contacts._visible = true;
            homeScreen._visible = false;
            contacts.init();
            break;
         case "faceTime":
            gotoAndStop("home");
            faceTime._visible = true;
            homeScreen._visible = false;
            break;
         case "notePad":
            gotoAndStop("home");
            notePad._visible = true;
            homeScreen._visible = false;
            break;
         case "planetSlug":
            gotoAndStop("game");
            homeScreen._visible = false;
            break;
      }
      currentState = $state;
   }
}
function alertStatus()
{
   _root.trc("checking alertStatus");
   var _loc2_ = 0;
   for(i = 0; i <= 7; i++)
   {
      curEvent = "nightwatch_alert" + i;
      if(_root.camera.scene.char.avatar.checkEvent(curEvent))
      {
         _loc2_ = i;
      }
   }
   _root.trc("...../current alert stage:" + _loc2_);
   switch(_loc2_)
   {
      case 0:
         return _loc2_;
         break;
      case 1:
         if(!_root.camera.scene.char.avatar.checkEvent("nightwatch_openedSafe"))
         {
            return _loc2_;
         }
         break;
      case 2:
         if(!_root.camera.scene.char.avatar.checkItem(726))
         {
            return _loc2_;
         }
         break;
      case 3:
         if(!_root.camera.scene.char.avatar.checkEvent("nightwatch_sawTanningLady"))
         {
            return _loc2_;
         }
         break;
      case 4:
         if(!_root.camera.scene.char.avatar.checkEvent("nightwatch_sawThiefInCamera"))
         {
            return _loc2_;
         }
         break;
      case 5:
         if(!_root.camera.scene.char.avatar.checkEvent("nightwatch_fedSnake"))
         {
            return _loc2_;
         }
         break;
      case 6:
         if(!_root.camera.scene.char.avatar.checkItem(_root.camera.scene.whoopzieNum))
         {
            return _loc2_;
         }
         break;
      case 7:
         if(!_root.camera.scene.char.avatar.checkEvent("nightwatch_canGetBlowtorch"))
         {
            return _loc2_;
         }
         break;
   }
   _root.trc("...../current stage completed, holding.");
   return 0;
}
var mallManager_callNum = 0;
var mallManager_callMAX = 2;
var printShopOwner_callNum = 0;
var printShopOwner_callMAX = 2;
var sportsShopOwner_callNum = 0;
var sportsShopOwner_callMAX = 3;
var petShopOwner_callNum = 0;
var petShopOwner_callMAX = 3;
var securityGuard_callNum = 0;
var securityGuard_callMAX = 3;
var currentState = "home";
var lastState;
var expanded = false;
var freezeControls = false;
var currentAlert;
var savedOEF;
alertMC._visible = false;
faceTime._visible = false;
notePad._visible = false;
contacts._visible = false;
securityCam._visible = false;
stop();
this.onRollOver = _root.useArrow;
this.onPress = expand;
