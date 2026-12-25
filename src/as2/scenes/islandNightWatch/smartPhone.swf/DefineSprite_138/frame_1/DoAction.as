function dialog($event) /*: 9 8 */
{
   npc.coordinates.x = -5;
   npc.coordinates.y = 0;
   npc.localToGlobal(npc.coordinates);
   npc.talkHeight = 100;
   delete npc.onPress;
   delete npc.onRelease;
   delete npc.onReleaseOutside;
   _root.sayDepth = _root.popupDepth + 10;
   _root.camera.scene.pausedGame = false;
   if($event != -1 && !_root.camera.scene.char.avatar.checkEvent("nightwatch_usedPhone"))
   {
      _root.camera.scene.char.avatar.completeEvent("nightwatch_usedPhone");
      zoomButton._visible = true;
      next_button._visible = true;
      prev_button._visible = true;
   }
   switch($event)
   {
      case -1:
         tutorialMode = true;
         _root.manualSay(npc, "This here is a live\nfeed from the gadget store.");
         npc.sayFunction = function() /*: 8 */
         {
            delete npc.sayFunction;
            _root.manualSay(npc, "Tap on the screen\nto move the camera.");
            _parent.freezeControls = false;
            _root.takeClick._visible = false;
            _root.useArrow();
            sceneTarg.onPress = function() /*: 5 */
            {
               this.onEnterFrame = function() /*: 5 */
               {
                  com.greensock.TweenLite.to(focusPoint, 0.7, {x: this._xmouse, y: this._ymouse, onUpdate: focusOnPoint});
               };
            };
            sceneTarg.onRelease = function()
            {
               delete this.onEnterFrame;
            };
            sceneTarg.onReleaseOutside = function()
            {
               delete this.onEnterFrame;
            };
            timeOutID = _global.setTimeout(Delegate.create(this, seeGadget), 10000);
         };
         break;
      case 1:
         _parent.freezeControls = true;
         _root.takeClick._visible = true;
         _root.manualSay(npc, "Suspicious.");
         npc.sayFunction = function()
         {
            _root.manualSay(npc, "You should call\nthe shop owner!");
            npc.sayFunction = function()
            {
               _root.camera.scene.char.avatar.completeEvent("nightwatch_alert1_sp");
               _parent.freezeControls = false;
               _root.takeClick._visible = false;
               _root.useArrow();
               _global.setTimeout(Delegate.create(this, hideAlert), 600);
               delete npc.sayFunction;
            };
         };
         break;
      case 2:
         _parent.freezeControls = true;
         _root.takeClick._visible = true;
         _root.manualSay(npc, "Hmm, the light is on.\nThat's odd.");
         npc.sayFunction = function()
         {
            _root.manualSay(npc, "It could just be a\nglitch, but you'd\nbetter check to be sure.");
            npc.sayFunction = function()
            {
               _root.camera.scene.char.avatar.completeEvent("nightwatch_alert2_sp");
               _parent.freezeControls = false;
               _root.takeClick._visible = false;
               _root.useArrow();
               _global.setTimeout(Delegate.create(this, hideAlert), 600);
               delete npc.sayFunction;
            };
         };
         break;
      case 3:
         _parent.freezeControls = true;
         _root.takeClick._visible = true;
         _root.manualSay(npc, "Look, there's smoke\nfrom the tanning bed!");
         npc.sayFunction = function()
         {
            _root.manualSay(npc, "I think I know\nwhat's going on there.");
            npc.sayFunction = function()
            {
               _root.manualSay(npc, "You won't believe it\nunless you see it\nwith your own eyes.");
               npc.sayFunction = function()
               {
                  _root.camera.scene.char.avatar.completeEvent("nightwatch_alert3_sp");
                  _parent.freezeControls = false;
                  _root.takeClick._visible = false;
                  _root.useArrow();
                  _global.setTimeout(Delegate.create(this, hideAlert), 600);
                  delete npc.sayFunction;
               };
            };
         };
         break;
      case 4:
         _parent.freezeControls = true;
         _root.takeClick._visible = true;
         _root.manualSay(npc, "That's strange,\neverything looks normal\nso far...");
         npc.sayFunction = function()
         {
            _root.camera.scene.char.avatar.completeEvent("nightwatch_alert4_sp");
            disturbanceAlert._visible = false;
            signalStatus.gotoAndStop("lost");
            sceneTarg._visible = false;
            _root.manualSay(npc, "What the...");
            npc.sayFunction = function()
            {
               _root.manualSay(npc, "Somebody is inside the mall...\nand they don't want you\nto see what happened here!");
               npc.sayFunction = function()
               {
                  _root.manualSay(npc, "Go check it out!");
                  npc.sayFunction = function()
                  {
                     _parent.freezeControls = false;
                     _root.takeClick._visible = false;
                     _root.useArrow();
                     _global.setTimeout(Delegate.create(this, hideAlert), 600);
                     delete npc.sayFunction;
                  };
               };
            };
         };
         break;
      case 5:
         _parent.freezeControls = true;
         _root.takeClick._visible = true;
         _root.manualSay(npc, "Yikes! The coral\nsnake is loose!");
         npc.sayFunction = function()
         {
            _root.manualSay(npc, "You should call the pet\nstore owner immediately!");
            npc.sayFunction = function()
            {
               _root.camera.scene.char.avatar.completeEvent("nightwatch_alert5_sp");
               _parent.freezeControls = false;
               _root.takeClick._visible = false;
               _root.useArrow();
               _global.setTimeout(Delegate.create(this, hideAlert), 600);
               delete npc.sayFunction;
            };
         };
         break;
      case 6:
         _parent.freezeControls = true;
         _root.takeClick._visible = true;
         _root.manualSay(npc, "Hmm...");
         npc.sayFunction = function()
         {
            disturbanceAlert._visible = false;
            signalStatus.gotoAndStop("lost");
            sceneTarg._visible = false;
            _root.manualSay(npc, "Again?\nI don't like this\none bit.");
            _root.camera.scene.char.avatar.completeEvent("nightwatch_alert6_sp");
            npc.sayFunction = function()
            {
               _root.manualSay(npc, "We've lost two\nsecurity cameras\nin one night!");
               npc.sayFunction = function()
               {
                  _parent.freezeControls = false;
                  _root.takeClick._visible = false;
                  _root.useArrow();
                  _global.setTimeout(Delegate.create(this, hideAlert), 600);
                  delete npc.sayFunction;
               };
            };
         };
         break;
      case 7:
         _parent.freezeControls = true;
         _root.takeClick._visible = true;
         sceneTarg.npcAction();
         _root.manualSay(npc, "Look! He just\nphotocopied something!");
         npc.sayFunction = function()
         {
            _root.manualSay(npc, "I knew he was trying\nto keep you from\ninvestigating in there!");
            npc.sayFunction = function()
            {
               _root.manualSay(npc, "I smell a rat.");
               _root.camera.scene.char.avatar.completeEvent("nightwatch_alert7_sp");
               npc.sayFunction = function()
               {
                  _parent.freezeControls = false;
                  _root.takeClick._visible = false;
                  _root.useArrow();
                  _global.setTimeout(Delegate.create(this, hideAlert), 600);
                  delete npc.sayFunction;
               };
            };
         };
   }
}
function seeGadget() /*: 7 */
{
   if(tutorialMode == true)
   {
      _root.manualSay(npc, "Hey, the mystery gadget\neveryone's been waiting in\nline for is in here!");
      npc.sayFunction = function() /*: 7 */
      {
         _root.manualSay(npc, "I'm dying to know what\nit is! Aren't you?");
         npc.sayFunction = function() /*: 7 */
         {
            _root.manualSay(npc, "Look around and\ntry to find it.");
            npc.sayFunction = function() /*: 7 */
            {
               delete npc.sayFunction;
               zoomButton._visible = true;
               _root.takeClick._visible = false;
               _root.useArrow();
               zoomButton.onPress = zoomIn;
               scanTutorial = true;
               sceneTarg.onPress = function() /*: 6 */
               {
                  this.onEnterFrame = function() /*: 6 */
                  {
                     com.greensock.TweenLite.to(focusPoint, 0.7, {x: this._xmouse, y: this._ymouse, onUpdate: focusOnPoint, onComplete: checkScanTutorial});
                  };
               };
               sceneTarg.onRelease = checkScanTutorial;
               sceneTarg.onReleaseOutside = checkScanTutorial;
            };
         };
      };
   }
}
function foundGadget()
{
   if(foundGadgetCheck == false)
   {
      foundGadgetCheck == true;
      _root.hideSay(npc);
      zoomFocus.gotoAndStop(1);
      focusPoint.x = 1770;
      focusPoint.y = 422;
      focusOnPoint();
      _root.takeClick._visible = true;
      _root.manualSay(npc, "Wow, that looks\npretty useful!");
      scanTutorial = false;
      sceneTarg.onPress = focusOnPress;
      sceneTarg.onRelease = checkScan;
      sceneTarg.onReleaseOutside = checkScan;
      npc.sayFunction = function()
      {
         _root.manualSay(npc, "To view other rooms,\ntap the arrows on\nthe lower left.");
         npc.sayFunction = function()
         {
            delete npc.sayFunction;
            _root.manualSay(npc, "Try that now.");
            _root.takeClick._visible = false;
            _root.useArrow();
            next_button._visible = true;
            prev_button._visible = true;
            roomFocus.play();
            var nextFunction = next_button.onPress;
            var prevFunction = prev_button.onPress;
            next_button.onPress = function()
            {
               _root.camera.scene.char.avatar.completeEvent("nightwatch_usedPhone");
               roomFocus.gotoAndStop(1);
               if(roomIndex + 1 >= rooms.length)
               {
                  roomIndex = 0;
               }
               else
               {
                  roomIndex++;
               }
               loadScene();
               next_button.onPress = nextFunction;
               prev_button.onPress = prevFunction;
               _root.manualSay(npc, "Nice job!");
               npc.sayFunction = function()
               {
                  _root.manualSay(npc, "Okay, I'm signing off now.\nGood luck and let me know\nif you need any help.");
                  npc.sayFunction = function()
                  {
                     delete npc.sayFunction;
                     _parent.freezeControls = false;
                     _root.takeClick._visible = false;
                     _root.useArrow();
                     _global.setTimeout(Delegate.create(this, hideAlert), 600);
                  };
               };
            };
            prev_button.onPress = function()
            {
               _root.camera.scene.char.avatar.completeEvent("nightwatch_usedPhone");
               roomFocus.gotoAndStop(1);
               if(roomIndex <= 0)
               {
                  roomIndex = rooms.length - 1;
               }
               else
               {
                  roomIndex--;
               }
               loadScene();
               next_button.onPress = nextFunction;
               prev_button.onPress = prevFunction;
               _root.manualSay(npc, "Nice job!");
               npc.sayFunction = function()
               {
                  _root.manualSay(npc, "Okay, I'm signing off now.\nGood luck and let me know\nif you need any help.");
                  npc.sayFunction = function()
                  {
                     delete npc.sayFunction;
                     _parent.freezeControls = false;
                     _root.takeClick._visible = false;
                     _root.useArrow();
                     _global.setTimeout(Delegate.create(this, hideAlert), 600);
                  };
               };
            };
         };
      };
   }
}
function loadScene($fromAlert)
{
   if(roomIndex == 1 && _root.camera.scene.char.avatar.checkEvent("nightwatch_alert4_sp"))
   {
      sceneTarg._visible = false;
      signalStatus.gotoAndStop("lost");
   }
   else if(roomIndex == 10 && _root.camera.scene.char.avatar.checkEvent("nightwatch_alert6_sp"))
   {
      sceneTarg._visible = false;
      signalStatus.gotoAndStop("lost");
   }
   else
   {
      _loc6_ = new Object();
      signalStatus.gotoAndPlay(1);
      _loc6_.onLoadInit = function()
      {
         sceneTarg._visible = false;
         sceneTarg._xscale = 100;
         sceneTarg._yscale = 100;
         if(sceneTarg.bg._width < 2600)
         {
            _root.convertToBitmap(sceneTarg.bg, true);
         }
         if(inRoom())
         {
         }
         initCamera();
         if($fromAlert == true)
         {
            if(!_root.camera.scene.char.avatar.checkEvent("nightwatch_usedPhone"))
            {
               _root.camera.scene.char.avatar.completeEvent("nightwatch_usedPhone");
            }
            scanning = true;
            sceneTarg.scanBox._visible = true;
            disturbanceAlert._visible = true;
            if(_root.camera.scene.char.avatar.checkEvent("nightwatch_alert1") && roomIndex == 5)
            {
               sceneTarg.triggerAlert();
            }
            else if(_root.camera.scene.char.avatar.checkEvent("nightwatch_alert3") && roomIndex == 8)
            {
               sceneTarg.triggerAlert();
            }
            else if(_root.camera.scene.char.avatar.checkEvent("nightwatch_alert5") && roomIndex == 3)
            {
               sceneTarg.triggerAlert();
            }
            else if(_root.camera.scene.char.avatar.checkEvent("nightwatch_alert6") && roomIndex == 10)
            {
               sceneTarg.triggerAlert();
            }
            else if(_root.camera.scene.char.avatar.checkEvent("nightwatch_alert7") && roomIndex == 4 && _root.desc != "PrintShop")
            {
               sceneTarg.triggerAlert();
            }
            if(_root.camera.scene.char.avatar.checkEvent("nightwatch_alert4") && !_root.camera.scene.char.avatar.checkEvent("nightwatch_alert4_sp"))
            {
               _global.setTimeout(Delegate.create(this, pipAlert, 4), 3000);
            }
            if(_root.camera.scene.char.avatar.checkEvent("nightwatch_alert6") && !_root.camera.scene.char.avatar.checkEvent("nightwatch_alert6_sp"))
            {
               _global.setTimeout(Delegate.create(this, pipAlert, 6), 3000);
            }
         }
         else
         {
            if(_root.camera.scene.char.avatar.checkEvent("nightwatch_alert1") && roomIndex == 5)
            {
               sceneTarg.triggerAlert();
            }
            else if(_root.camera.scene.char.avatar.checkEvent("nightwatch_alert3") && roomIndex == 8)
            {
               sceneTarg.triggerAlert();
            }
            else if(_root.camera.scene.char.avatar.checkEvent("nightwatch_alert5") && roomIndex == 3)
            {
               sceneTarg.triggerAlert();
            }
            else if(_root.camera.scene.char.avatar.checkEvent("nightwatch_alert6") && roomIndex == 10)
            {
               sceneTarg.triggerAlert();
            }
            else if(_root.camera.scene.char.avatar.checkEvent("nightwatch_alert7") && roomIndex == 4 && _root.desc != "PrintShop")
            {
               sceneTarg.triggerAlert();
            }
            if(_root.camera.scene.char.avatar.checkEvent("nightwatch_alert1") && roomIndex == 5 && !_root.camera.scene.char.avatar.checkEvent("nightwatch_alert1_sp") && !_root.camera.scene.char.avatar.checkEvent("nightwatch_openedSafe"))
            {
               disturbanceAlert._visible = true;
               scanning = true;
               _parent.currentAlert = 1;
            }
            else if(_root.camera.scene.char.avatar.checkEvent("nightwatch_alert2") && roomIndex == 9 && !_root.camera.scene.char.avatar.checkEvent("nightwatch_alert2_sp") && !_root.camera.scene.char.avatar.checkItem(_root.camera.scene.toyRobotNum))
            {
               disturbanceAlert._visible = true;
               scanning = true;
               _parent.currentAlert = 2;
            }
            else if(_root.camera.scene.char.avatar.checkEvent("nightwatch_alert3") && roomIndex == 8 && !_root.camera.scene.char.avatar.checkEvent("nightwatch_alert3_sp") && !_root.camera.scene.char.avatar.checkEvent("nightwatch_sawTanningLady"))
            {
               disturbanceAlert._visible = true;
               scanning = true;
               _parent.currentAlert = 3;
            }
            else if(_root.camera.scene.char.avatar.checkEvent("nightwatch_alert4") && roomIndex == 1 && !_root.camera.scene.char.avatar.checkEvent("nightwatch_alert4_sp") && !_root.camera.scene.char.avatar.checkEvent("nightwatch_sawThiefInCamera"))
            {
               disturbanceAlert._visible = true;
               scanning = true;
               _parent.currentAlert = 4;
               _global.setTimeout(Delegate.create(this, pipAlert, 4), 3000);
            }
            else if(_root.camera.scene.char.avatar.checkEvent("nightwatch_alert5") && roomIndex == 3 && !_root.camera.scene.char.avatar.checkEvent("nightwatch_alert5_sp") && !_root.camera.scene.char.avatar.checkEvent("nightwatch_snakeIsMissing"))
            {
               disturbanceAlert._visible = true;
               scanning = true;
               _parent.currentAlert = 5;
            }
            else if(_root.camera.scene.char.avatar.checkEvent("nightwatch_alert6") && roomIndex == 10 && !_root.camera.scene.char.avatar.checkEvent("nightwatch_alert6_sp") && !_root.camera.scene.char.avatar.checkItem(_root.camera.scene.whoopzieNum))
            {
               disturbanceAlert._visible = true;
               scanning = true;
               _parent.currentAlert = 6;
               _global.setTimeout(Delegate.create(this, pipAlert, 6), 3000);
            }
            else if(_root.camera.scene.char.avatar.checkEvent("nightwatch_alert7") && roomIndex == 4 && !_root.camera.scene.char.avatar.checkEvent("nightwatch_alert7_sp") && !_root.camera.scene.char.avatar.checkEvent("nightwatch_canGetBlowtorch") && _root.desc != "PrintShop")
            {
               disturbanceAlert._visible = true;
               scanning = true;
               _parent.currentAlert = 7;
            }
            else
            {
               disturbanceAlert._visible = false;
               scanning = false;
            }
         }
      };
      _loc5_ = new MovieClipLoader();
      _loc5_.addListener(_loc6_);
      _loc5_.loadClip("scenes/islandNightWatch/assets/sec_scenes/" + rooms[roomIndex].name + ".swf", sceneTarg);
   }
   roomTXT.text = rooms[roomIndex].display;
   updateRoomNum();
}
function initCamera()
{
   sceneTarg._visible = true;
   var _loc2_ = 0;
   var _loc3_ = 0;
   if(sceneTarg.bg._height / 2 < SCREEN_HEIGHT)
   {
      _loc2_ = sceneTarg.bg._height / SCREEN_HEIGHT * 100;
   }
   if(sceneTarg.bg._width / 2 < SCREEN_WIDTH)
   {
      _loc3_ = sceneTarg.bg._width / SCREEN_WIDTH * 100;
   }
   if(_loc2_ > 0 || _loc3_ > 0)
   {
      if(_loc2_ > _loc3_)
      {
         maxZoomOut = _loc2_;
      }
      else
      {
         maxZoomOut = _loc3_;
      }
   }
   focusPoint.x = sceneTarg.bg._width / 2;
   focusPoint.y = sceneTarg.bg._height / 2;
   sceneTarg.onPress = focusOnPress;
   sceneTarg.onRelease = checkScan;
   sceneTarg.onReleaseOutside = checkScan;
   if(!_root.camera.scene.char.avatar.checkEvent("nightwatch_usedPhone"))
   {
      zoomButton._visible = false;
      next_button._visible = false;
      prev_button._visible = false;
   }
   else
   {
      zoomButton._visible = true;
      next_button._visible = true;
      prev_button._visible = true;
   }
   zoomOut();
}
function focusOnPress() /*: 6 */
{
   if(_parent.freezeControls == false)
   {
      this.onEnterFrame = function() /*: 5 */
      {
         com.greensock.TweenLite.to(focusPoint, 0.7, {x: this._xmouse, y: this._ymouse, onUpdate: focusOnPoint});
      };
   }
}
function checkScan()
{
   if(_parent.freezeControls == false)
   {
      delete this.onEnterFrame;
      if(sceneTarg.scanBox.onTarg == true && scanning == true)
      {
         _root.takeClick._visible = true;
         _parent.freezeControls = true;
         focusPoint.x = sceneTarg.scanHitBox._x;
         focusPoint.y = sceneTarg.scanHitBox._y;
         zoomIn();
         sceneTarg.scanBox.targetBox.gotoAndStop(1);
         sceneTarg.scanBox.crops.gotoAndStop(1);
         pipAlert(_parent.currentAlert);
         scanning = false;
      }
   }
}
function checkScanTutorial()
{
   delete this.onEnterFrame;
   if(sceneTarg.scanBox.onTarg == true)
   {
      _root.takeClick._visible = true;
      _parent.freezeControls = true;
      focusPoint.x = sceneTarg.scanHitBox._x;
      focusPoint.y = sceneTarg.scanHitBox._y;
      zoomIn();
      sceneTarg.scanBox.targetBox.gotoAndStop(1);
      sceneTarg.scanBox.crops.gotoAndStop(1);
      foundGadget();
   }
}
function zoomOut() /*: 5 */
{
   com.greensock.TweenLite.to(sceneTarg, 0.5, {_xscale: maxZoomOut * 100, _yscale: maxZoomOut * 100, onUpdate: focusOnPoint});
   BOUND_WIDTH = 35;
   BOUND_HEIGHT = 35;
   zoomButton.gotoAndStop(1);
   zoomButton.onPress = function()
   {
      if(_parent.freezeControls == false)
      {
         zoomIn();
      }
   };
}
function zoomIn() /*: 5 */
{
   com.greensock.TweenLite.to(sceneTarg, 0.5, {_xscale: 100, _yscale: 100, onUpdate: focusOnPoint});
   BOUND_WIDTH = 50;
   BOUND_HEIGHT = 50;
   zoomButton.gotoAndStop(2);
   zoomButton.onPress = function()
   {
      if(_parent.freezeControls == false)
      {
         zoomOut();
      }
   };
}
function focusOnPoint()
{
   sceneTarg._x = 0 - (focusPoint.x * (sceneTarg._xscale / 100) - SCREEN_WIDTH / 2);
   sceneTarg._y = 0 - (focusPoint.y * (sceneTarg._yscale / 100) - SCREEN_HEIGHT / 2);
   sceneTarg.scanBox._x = focusPoint.x;
   sceneTarg.scanBox._y = focusPoint.y;
   if(disturbanceAlert._visible == true || scanTutorial == true)
   {
      if(sceneTarg.scanBox.hitTest(sceneTarg.scanHitBox))
      {
         sceneTarg.scanBox.detect = true;
      }
      else
      {
         sceneTarg.scanBox.detect = false;
      }
      _loc1_ = Math.sqrt((sceneTarg.scanHitBox._x - sceneTarg.scanBox._x) * (sceneTarg.scanHitBox._x - sceneTarg.scanBox._x) + (sceneTarg.scanHitBox._y - sceneTarg.scanBox._y) * (sceneTarg.scanHitBox._y - sceneTarg.scanBox._y));
      if(_loc1_ < 100)
      {
         sceneTarg.scanBox.onTarg = true;
      }
      else
      {
         sceneTarg.scanBox.onTarg = false;
      }
   }
   if(sceneTarg._y + sceneTarg.bg._height * (sceneTarg._yscale / 100) < SCREEN_HEIGHT + BOUND_HEIGHT)
   {
      sceneTarg._y = -sceneTarg.bg._height * (sceneTarg._yscale / 100) + SCREEN_HEIGHT + BOUND_HEIGHT;
   }
   if(sceneTarg._x + sceneTarg.bg._width * (sceneTarg._xscale / 100) < SCREEN_WIDTH + BOUND_WIDTH)
   {
      sceneTarg._x = -sceneTarg.bg._width * (sceneTarg._xscale / 100) + SCREEN_WIDTH + BOUND_WIDTH;
   }
   if(sceneTarg._x > -BOUND_WIDTH)
   {
      sceneTarg._x = -BOUND_WIDTH;
   }
   if(sceneTarg._y > -BOUND_HEIGHT)
   {
      sceneTarg._y = -BOUND_HEIGHT;
   }
   cameras.displaceImage();
}
function updateRoomNum()
{
   roomNum.text = String(roomIndex + 1) + "/" + rooms.length;
}
function initPiP()
{
   var _loc3_ = new MovieClipLoader();
   _loc3_.loadClip("char.swf", npc);
   this.onEnterFrame = function()
   {
      if(npc.loadingFinished)
      {
         npc.createNPC(0, 0, 0, 0, "specific", 1, 1, 16703704, 10066329, "open", 17, "wwrough", "tyson", "realityteen", "securityguard1", "securityguard1", 1, 1, "securityguard1", "securityguard1");
         npc.avatar.nextFrame();
         npc.nextFrame();
         npc.coordinates.x = -5;
         npc.coordinates.y = 0;
         npc.localToGlobal(npc.coordinates);
         npc.talkHeight = 130;
         npc._visible = false;
         _root.sayDepth = _root.popupDepth + 10;
         _root.camera.scene.pausedGame = false;
         this.onEnterFrame = function()
         {
            cD++;
            if(cD >= 30)
            {
               delete this.onEnterFrame;
               npc.avatar.head.eyes.pupils.gotoAndStop(2);
               button_accept.onPress = function()
               {
                  updateName($npc);
                  delete button_accept.onPress;
               };
               button_accept._visible = true;
               button_cancel._visible = true;
            }
         };
      }
   };
}
function initAlert($event)
{
   switch($event)
   {
      case 0:
         roomIndex = 0;
         break;
      case 1:
         roomIndex = 5;
         break;
      case 2:
         roomIndex = 9;
         break;
      case 3:
         roomIndex = 8;
         break;
      case 4:
         roomIndex = 1;
         break;
      case 5:
         roomIndex = 3;
         break;
      case 6:
         roomIndex = 10;
         break;
      case 7:
         roomIndex = 4;
         break;
   }
   loadScene(true);
}
function pipAlert($event)
{
   _root.trc("pipAlert:" + $event);
   _root.trc("currentState:" + _parent.currentState);
   if(_parent.currentState == "securityCam")
   {
      if($event == 4 && roomIndex != 1)
      {
      }
      else if($event == 6 && roomIndex != 10)
      {
      }
      else
      {
         _root.trc("running pipAlert");
         npc._visible = true;
         pipBG._visible = true;
         cD = 0;
         _parent.onEnterFrame = function()
         {
            if(cD >= 10)
            {
               delete _parent.onEnterFrame;
               dialog($event);
            }
            else
            {
               cD++;
            }
         };
         _root.trc("incoming pip alert:" + $event);
      }
   }
}
function hideAlert()
{
   _root["say" + _root.sayDepth].removeMovieClip();
   delete _root.closePopupFunction;
   npc._visible = false;
   pipBG._visible = false;
}
function inRoom()
{
   switch(roomIndex)
   {
      case 0:
         if(_root.desc == "GadgetStore")
         {
            return true;
         }
         break;
      case 1:
         if(_root.desc == "Electronics")
         {
            return true;
         }
         break;
      case 2:
         if(_root.desc == "ClothingStore")
         {
            return true;
         }
         break;
      case 3:
         if(_root.desc == "PetStore")
         {
            return true;
         }
         break;
      case 4:
         if(_root.desc == "PrintShop")
         {
            return true;
         }
         break;
      case 5:
         if(_root.desc == "MemorabiliaStore")
         {
            return true;
         }
         break;
      case 6:
         if(_root.desc == "Mattress")
         {
            return true;
         }
         break;
      case 7:
         if(_root.desc == "GiftStore")
         {
            return true;
         }
         break;
      case 8:
         if(_root.desc == "TanningSalon")
         {
            return true;
         }
         break;
      case 9:
         if(_root.desc == "ToyStore")
         {
            return true;
         }
         break;
      case 10:
         if(_root.desc == "CostumeStore")
         {
            return true;
         }
         break;
      case 11:
         if(_root.desc == "SportsStore")
         {
            return true;
         }
         break;
   }
   return false;
}
function loadCharInScene()
{
   _root.trc("Load Character in SCENE!");
   var _loc5_ = new MovieClipLoader();
   _loc5_.loadClip("char.swf", sceneTarg.char);
   sceneTarg.char._xscale = _root.camera.scene.char._xscale;
   this.onEnterFrame = function() /*: 5 */
   {
      if(sceneTarg.char.loadingFinished)
      {
         this.onEnterFrame = function()
         {
            cD++;
            if(cD >= 30)
            {
               delete this.onEnterFrame;
               sceneTarg.char.avatar.head.eyes.pupils.gotoAndStop(2);
               sceneTarg.char.avatar.nextFrame();
               sceneTarg.char.nextFrame();
               _loc3_ = _root.camera.scene.char.avatar.getLook();
               _loc4_ = _loc3_.split(",");
               sceneTarg.char.avatar.setLook(_loc4_);
            }
         };
      }
   };
}
var BOUND_WIDTH = 35;
var BOUND_HEIGHT = 35;
var SCREEN_WIDTH = 425;
var SCREEN_HEIGHT = 245;
var cD = 0;
var vD = 0;
npc._visible = false;
pipBG._visible = false;
disturbanceAlert._visible = false;
scanning = false;
scanTutorial = false;
foundGadgetCheck = false;
var tutorialMode = false;
var timeOutID;
var scanBox;
var roomIndex = 0;
var rooms = [{name: "gadgetStore", display: "macguffin's gadget store"}, {name: "electronics", display: "good deals electronics shop"}, {name: "clothingStore", display: "in the now clothing store"}, {name: "petStore", display: "crawlmart pet shop"}, {name: "printShop", display: "printfax print shop"}, {name: "memorabilia", display: "slugger's athletic keepsakes"}, {name: "mattress", display: "slumbertown mattress store"}, {name: "giftStore", display: "jollygifts gift store"}, {name: "tanningSalon", display: "sizzle tanning salon"}, {name: "toyStore", display: "giuseppes toy store"}, {name: "costumeStore", display: "carnival costumes "}, {name: "sportsStore", display: "sports fitness store"}];
var currentScene = "clothingStore";
var sceneTarg = cameras.bg.image;
var maxZoomOut = 0.5;
var focusPoint = new flash.geom.Point(0, 0);
zoomButton._visible = false;
updateRoomNum();
next_button.onPress = function()
{
   if(_parent.freezeControls == false)
   {
      if(roomIndex + 1 >= rooms.length)
      {
         roomIndex = 0;
      }
      else
      {
         roomIndex++;
      }
      loadScene();
   }
};
prev_button.onPress = function()
{
   if(_parent.freezeControls == false)
   {
      if(roomIndex <= 0)
      {
         roomIndex = rooms.length - 1;
      }
      else
      {
         roomIndex--;
      }
      loadScene();
   }
};
initPiP();
loadScene();
