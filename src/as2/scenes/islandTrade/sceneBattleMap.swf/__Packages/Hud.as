class Hud
{
   static var mDataDisplay = null;
   static var mCannonDisplay = null;
   static var mMiniMapDisplayed = true;
   static var mDark = false;
   static var CANNON_DISPLAY_INIT_X = 0;
   static var CANNON_DISPLAY_INIT_Y = 25;
   static var CANNON_DISPLAY_PADDING = 10;
   static var POPUP_DEFAULT = 0;
   static var POPUP_INTRO = 1;
   static var POPUP_GAMEOVER = 2;
   static var POPUP_WIN = 3;
   function Hud()
   {
   }
   static function init(baseScope, scope, clip, positionText) /*: 5 2 3 1 4 */
   {
      Hud.mBaseScope = baseScope;
      Hud.mScope = scope;
      Hud.mClip = clip;
      Hud.mPositionText = positionText;
      mx.events.EventDispatcher.initialize(Hud);
   }
   static function updatePosition(position)
   {
      Hud.mPositionText.text = position.x + ", " + position.y;
   }
   static function setWindDisplay(windArrow)
   {
      Hud.mWindArrow = windArrow;
   }
   static function setInfoButton(buttonClip)
   {
      buttonClip.onRelease = mx.utils.Delegate.create(Hud, Hud.infoButtonPressed);
   }
   static function setAnchorDisplay(clip)
   {
      Hud.mAnchorClip = clip;
   }
   static function setCannonDisplay(cannonNumber, cannonAsset)
   {
      if(cannonNumber == 0)
      {
         Hud.mClip.shots._visible = false;
      }
      Hud.mCannonAsset = cannonAsset;
      var _loc2_ = undefined;
      if(Hud.mCannonDisplay != null)
      {
         Hud.mCannonDisplay.removeMovieClip();
      }
      Hud.mCannonDisplay = Hud.mClip.createEmptyMovieClip("cannonDisplay", Hud.mClip.getNextHighestDepth());
      Hud.mCannonDisplayClips = new Array();
      for(var _loc1_ = 0; _loc1_ < cannonNumber; _loc1_++)
      {
         _loc2_ = Hud.mCannonDisplay.attachMovie(cannonAsset, "cannon" + _loc1_, Hud.mCannonDisplay.getNextHighestDepth());
         _loc2_._x = Hud.CANNON_DISPLAY_INIT_X + _loc2_._width * _loc1_ + Hud.CANNON_DISPLAY_PADDING;
         _loc2_._y = Hud.CANNON_DISPLAY_INIT_Y;
         Hud.mCannonDisplayClips.push(_loc2_);
      }
   }
   static function displayAnchor(display)
   {
      if(display == undefined)
      {
         display = true;
      }
      if(display && Hud.mAnchorClip._y == 25 || !display && Hud.mAnchorClip._y == -10)
      {
         return;
      }
      caurina.transitions.Tweener.removeTweens(Hud.mAnchorClip);
      var _loc5_ = "easeOutElastic";
      var _loc3_ = 0.75;
      var _loc2_ = 25;
      Hud.mAnchorClip._y = -10;
      if(!display)
      {
         Hud.mAnchorClip._y = 25;
         _loc5_ = "linear";
         _loc3_ = 0.5;
         _loc2_ = -10;
      }
      caurina.transitions.Tweener.addTween(Hud.mAnchorClip, {_y: _loc2_, time: _loc3_, transition: _loc5_});
   }
   static function cannonReload(cannonIndex, reloadTime) /*: 8 6 7 */
   {
      var _loc1_ = Hud.mCannonDisplayClips[cannonIndex].ball;
      _loc1_._xscale = _loc1_._yscale = 0;
      caurina.transitions.Tweener.addTween(_loc1_, {_xscale: 100, _yscale: 100, time: reloadTime / 1000, transition: "linear"});
   }
   static function clearPopup()
   {
      Hud.mPopupClip.removeMovieClip();
   }
   static function setWind(magnitude, direction) /*: 6 0 4 */
   {
      var _loc1_ = Math.abs(direction - Hud.mWindArrow._rotation) * 0.025;
      caurina.transitions.Tweener.addTween(Hud.mWindArrow, {_rotation: direction, time: _loc1_, transition: "easeOutElastic"});
   }
   static function setInterface(clip)
   {
      Hud.mInterfaceClip = clip;
   }
   static function doMessage(message, pauseGame, popupState)
   {
      if(popupState != undefined)
      {
         Hud.mPopupState = popupState;
      }
      else
      {
         Hud.mPopupState = Hud.POPUP_DEFAULT;
      }
      Hud.mInterfaceClip.doMsg(message, Hud);
      if(pauseGame)
      {
      }
      Hud.setPointer("click");
   }
   static function msgDone(ok)
   {
      switch(Hud.mPopupState)
      {
         case Hud.POPUP_WIN:
            break;
         case Hud.POPUP_INTRO:
            BattleMap.beginGame();
            break;
         case Hud.POPUP_GAMEOVER:
            BattleMap.respawnPlayer();
            break;
      }
   }
   static function initPointer(clip)
   {
      Hud.mPointer = clip;
   }
   static function setPointer(pointerType, label)
   {
      Hud.mBaseScope.takeClick._visible = false;
      switch(pointerType)
      {
         case "dock":
            Hud.mPointer.gotoAndStop("exit3D");
            Hud.mPointer.labelFld.text = "DOCK";
            break;
         case "elementName":
            Hud.mPointer.gotoAndStop("exit3D");
            Hud.mPointer.labelFld.text = label.toUpperCase();
            break;
         case "click":
            Hud.mPointer.gotoAndStop("click");
            break;
         case "target":
            Hud.mPointer.gotoAndStop("target");
            break;
         case "busy":
            Hud.mBaseScope.takeClick._visible = true;
            break;
         default:
            Hud.mPointer.gotoAndStop(pointerType);
      }
   }
   static function updatePlayerMapPosition(position)
   {
      Hud.mMiniMap.shipPixel._x = position.x * 2;
      Hud.mMiniMap.shipPixel._y = position.y * 2;
   }
   static function setMiniMapButton(clip)
   {
      var _loc1_ = function()
      {
         if(!caurina.transitions.Tweener.isTweening(Hud.mMiniMap))
         {
            Hud.showMiniMap(!Hud.mMiniMapDisplayed);
            if(Hud.mMiniMapDisplayed)
            {
               clip.gotoAndStop("on");
            }
            else
            {
               clip.gotoAndStop("off");
            }
         }
      };
      var _loc2_ = function()
      {
         Hud.setPointer("click");
      };
      clip.onRelease = mx.utils.Delegate.create(Hud, _loc1_);
      clip.onRollOver = mx.utils.Delegate.create(Hud, _loc2_);
   }
   static function setMiniMap(clip)
   {
      Hud.mMiniMap = clip;
   }
   static function showMiniMap(showNow) /*: 8 1 */
   {
      var _loc2_ = 20;
      var _loc3_ = 100;
      if(showNow == undefined)
      {
         showNow = true;
      }
      if(!showNow)
      {
         _loc2_ = -100;
         _loc3_ = 0;
      }
      caurina.transitions.Tweener.addTween(Hud.mMiniMap, {_alpha: _loc3_, _y: _loc2_, time: 0.25, transition: "linear"});
      Hud.mMiniMapDisplayed = showNow;
   }
   static function setMiniMapIslandPositions(islands)
   {
      var _loc4_ = undefined;
      var _loc3_ = undefined;
      var _loc5_ = undefined;
      var _loc2_ = undefined;
      for(var _loc1_ = 0; _loc1_ < islands.length; _loc1_++)
      {
         _loc4_ = islands[_loc1_];
         _loc3_ = _loc4_.getGridPosition();
         _loc5_ = _loc4_.getID();
         _loc2_ = Hud.mMiniMap["miniMap_" + _loc5_];
         trace("islandClip : " + _loc2_);
         _loc2_._x = _loc3_.x * 2;
         _loc2_._y = _loc3_.y * 2;
      }
   }
   static function setZone(name)
   {
      Hud.mClip.zoneName.text = name;
   }
   static function showData(elements)
   {
      BattleMap.pauseGame(true);
      Hud.setPointer("click");
      Hud.mDataDisplay = Hud.mScope.attachMovie("shipDataDisplayContainer", "dataDisplayContainer", Hud.mScope.getNextHighestDepth());
      Hud.mDataDisplay.infoButton.onRelease = mx.utils.Delegate.create(Hud, Hud.infoButtonPressed);
      for(var _loc1_ = 0; _loc1_ < elements.length; _loc1_++)
      {
         Hud.showDataElement(_loc1_, elements[_loc1_]);
      }
   }
   static function displayDebugInfo(infoTxt)
   {
      BattleMap.pauseGame(true);
      Hud.setPointer("click");
      Hud.mDataDisplay = Hud.mScope.attachMovie("shipDataDisplayContainer", "dataDisplayContainer", Hud.mScope.getNextHighestDepth());
      Hud.mDataDisplay.infoButton.onRelease = mx.utils.Delegate.create(Hud, Hud.infoButtonPressed);
      Hud.mDataDisplay.debugTxt.text = infoTxt;
   }
   static function hideData()
   {
      Hud.mDataDisplay.removeMovieClip();
      Hud.mDataDisplay = null;
      BattleMap.pauseGame(false);
   }
   static function infoButtonPressed()
   {
      if(Hud.mDataDisplay == null)
      {
         Hud.showData(BattleMap.getShips());
      }
      else
      {
         Hud.hideData();
      }
   }
   static function setDarknessOverlay(clip)
   {
      Hud.mDarknessOverlay = clip;
      Hud.mDarknessOverlay._alpha = 0;
   }
   static function isDark()
   {
      return Hud.mDark;
   }
   static function setDarkLevel(makeDark, noTween) /*: 7 5 6 */
   {
      var _loc1_ = 100;
      Hud.mDark = true;
      if(!makeDark)
      {
         _loc1_ = 0;
         Hud.mDark = false;
      }
      caurina.transitions.Tweener.removeTweens(Hud.mDarknessOverlay);
      if(noTween)
      {
         Hud.mDarknessOverlay._alpha = _loc1_;
      }
      else
      {
         caurina.transitions.Tweener.addTween(Hud.mDarknessOverlay, {_alpha: _loc1_, time: 10, transition: "linear"});
      }
   }
   static function showDataElement(index, element)
   {
      var _loc2_ = Hud.mDataDisplay.getNextHighestDepth();
      var clip = Hud.mDataDisplay.attachMovie("shipDataDisplay", "dataDisplay" + _loc2_, _loc2_);
      var _loc4_ = 0;
      clip._x += com.poptropica.models.PopModelConst.__get__gameplayWidth() - clip._width;
      clip._y = clip._height * index + _loc4_;
      var _loc1_ = element.getData();
      clip.maxVelocity.text = _loc1_.maxVelocity;
      clip.acceleration.text = _loc1_.acceleration;
      clip.reloadTime.text = _loc1_.reloadTime;
      clip.totalCannons.text = _loc1_.totalCannons;
      clip.cannonDamage.text = _loc1_.cannonDamage;
      clip.maxDamage.text = _loc1_.maxDamage;
      clip.autoHeal.text = _loc1_.autoHeal;
      clip.name.text = element.getName();
      clip.isHuman.text = "Human : " + element.isHuman();
      clip.velocityRotationFactor.text = _loc1_.velocityRotationFactor;
      var _loc5_ = function()
      {
         Hud.setElementData(element, clip);
      };
      var _loc3_ = function()
      {
         element.toggleDebug();
      };
      clip.setButton.onRelease = mx.utils.Delegate.create(Hud, _loc5_);
      clip.debugButton.onRelease = mx.utils.Delegate.create(Hud, _loc3_);
   }
   static function setElementData(element, clip)
   {
      var _loc1_ = new Object();
      _loc1_.maxVelocity = Number(clip.maxVelocity.text);
      _loc1_.acceleration = Number(clip.acceleration.text);
      _loc1_.reloadTime = Number(clip.reloadTime.text);
      _loc1_.totalCannons = Number(clip.totalCannons.text);
      _loc1_.cannonDamage = Number(clip.cannonDamage.text);
      _loc1_.maxDamage = Number(clip.maxDamage.text);
      _loc1_.velocityRotationFactor = Number(clip.velocityRotationFactor.text);
      if(clip.autoHeal.text == "true")
      {
         _loc1_.autoHeal = true;
      }
      else
      {
         _loc1_.autoHeal = false;
      }
      element.setDataDebug(_loc1_);
      if(element.isHuman())
      {
         Hud.setCannonDisplay(_loc1_.totalCannons, Hud.mCannonAsset);
      }
   }
}
