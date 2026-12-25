class Hud
{
   static var mAnchorClip;
   static var mBaseScope;
   static var mCannonAsset;
   static var mCannonDisplayClips;
   static var mClip;
   static var mDarknessOverlay;
   static var mInterfaceClip;
   static var mMiniMap;
   static var mPointer;
   static var mPopupClip;
   static var mPopupState;
   static var mPositionText;
   static var mScope;
   static var mWindArrow;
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
   static function init(baseScope, scope, clip, positionText)
   {
      mBaseScope = baseScope;
      mScope = scope;
      mClip = clip;
      mPositionText = positionText;
      mx.events.EventDispatcher.initialize(Hud);
   }
   static function updatePosition(position)
   {
      mPositionText.text = position.x + ", " + position.y;
   }
   static function setWindDisplay(windArrow)
   {
      mWindArrow = windArrow;
   }
   static function setInfoButton(buttonClip)
   {
      buttonClip.onRelease = mx.utils.Delegate.create(Hud,infoButtonPressed);
   }
   static function setAnchorDisplay(clip)
   {
      mAnchorClip = clip;
   }
   static function setCannonDisplay(cannonNumber, cannonAsset)
   {
      if(cannonNumber == 0)
      {
         mClip.shots._visible = false;
      }
      mCannonAsset = cannonAsset;
      var _loc2_;
      if(mCannonDisplay != null)
      {
         mCannonDisplay.removeMovieClip();
      }
      mCannonDisplay = mClip.createEmptyMovieClip("cannonDisplay",mClip.getNextHighestDepth());
      mCannonDisplayClips = new Array();
      var _loc1_ = 0;
      while(_loc1_ < cannonNumber)
      {
         _loc2_ = mCannonDisplay.attachMovie(cannonAsset,"cannon" + _loc1_,mCannonDisplay.getNextHighestDepth());
         _loc2_._x = CANNON_DISPLAY_INIT_X + _loc2_._width * _loc1_ + CANNON_DISPLAY_PADDING;
         _loc2_._y = CANNON_DISPLAY_INIT_Y;
         mCannonDisplayClips.push(_loc2_);
         _loc1_ = _loc1_ + 1;
      }
   }
   static function displayAnchor(display)
   {
      if(display == undefined)
      {
         display = true;
      }
      if(display && mAnchorClip._y == 25 || !display && mAnchorClip._y == -10)
      {
         return undefined;
      }
      caurina.transitions.Tweener.removeTweens(mAnchorClip);
      var _loc5_ = "easeOutElastic";
      var _loc3_ = 0.75;
      var _loc2_ = 25;
      mAnchorClip._y = -10;
      if(!display)
      {
         mAnchorClip._y = 25;
         _loc5_ = "linear";
         _loc3_ = 0.5;
         _loc2_ = -10;
      }
      caurina.transitions.Tweener.addTween(mAnchorClip,{_y:_loc2_,time:_loc3_,transition:_loc5_});
   }
   static function cannonReload(cannonIndex, reloadTime)
   {
      var _loc1_ = mCannonDisplayClips[cannonIndex].ball;
      _loc1_._xscale = _loc1_._yscale = 0;
      caurina.transitions.Tweener.addTween(_loc1_,{_xscale:100,_yscale:100,time:reloadTime / 1000,transition:"linear"});
   }
   static function clearPopup()
   {
      mPopupClip.removeMovieClip();
   }
   static function setWind(magnitude, direction)
   {
      var _loc1_ = Math.abs(direction - mWindArrow._rotation) * 0.025;
      caurina.transitions.Tweener.addTween(mWindArrow,{_rotation:direction,time:_loc1_,transition:"easeOutElastic"});
   }
   static function setInterface(clip)
   {
      mInterfaceClip = clip;
   }
   static function doMessage(message, pauseGame, popupState)
   {
      if(popupState != undefined)
      {
         mPopupState = popupState;
      }
      else
      {
         mPopupState = POPUP_DEFAULT;
      }
      mInterfaceClip.doMsg(message,Hud);
      if(!pauseGame)
      {
      }
      setPointer("click");
   }
   static function msgDone(ok)
   {
      switch(mPopupState)
      {
         case POPUP_WIN:
         case POPUP_INTRO:
            BattleMap.beginGame();
            break;
         case POPUP_GAMEOVER:
            BattleMap.respawnPlayer();
         default:
            return;
      }
   }
   static function initPointer(clip)
   {
      mPointer = clip;
   }
   static function setPointer(pointerType, label)
   {
      mBaseScope.takeClick._visible = false;
      switch(pointerType)
      {
         case "dock":
            mPointer.gotoAndStop("exit3D");
            mPointer.labelFld.text = "DOCK";
            return;
         case "elementName":
            mPointer.gotoAndStop("exit3D");
            mPointer.labelFld.text = label.toUpperCase();
            return;
         case "click":
            mPointer.gotoAndStop("click");
            return;
         case "target":
            mPointer.gotoAndStop("target");
            return;
         case "busy":
            mBaseScope.takeClick._visible = true;
            return;
         default:
            mPointer.gotoAndStop(pointerType);
            return;
      }
   }
   static function updatePlayerMapPosition(position)
   {
      mMiniMap.shipPixel._x = position.x * 2;
      mMiniMap.shipPixel._y = position.y * 2;
   }
   static function setMiniMapButton(clip)
   {
      var _loc1_ = function()
      {
         if(!caurina.transitions.Tweener.isTweening(mMiniMap))
         {
            showMiniMap(!mMiniMapDisplayed);
            if(mMiniMapDisplayed)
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
         setPointer("click");
      };
      clip.onRelease = mx.utils.Delegate.create(Hud,_loc1_);
      clip.onRollOver = mx.utils.Delegate.create(Hud,_loc2_);
   }
   static function setMiniMap(clip)
   {
      mMiniMap = clip;
   }
   static function showMiniMap(showNow)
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
      caurina.transitions.Tweener.addTween(mMiniMap,{_alpha:_loc3_,_y:_loc2_,time:0.25,transition:"linear"});
      mMiniMapDisplayed = showNow;
   }
   static function setMiniMapIslandPositions(islands)
   {
      var _loc4_;
      var _loc3_;
      var _loc5_;
      var _loc2_;
      var _loc1_ = 0;
      while(_loc1_ < islands.length)
      {
         _loc4_ = islands[_loc1_];
         _loc3_ = _loc4_.getGridPosition();
         _loc5_ = _loc4_.getID();
         _loc2_ = mMiniMap["miniMap_" + _loc5_];
         trace("islandClip : " + _loc2_);
         _loc2_._x = _loc3_.x * 2;
         _loc2_._y = _loc3_.y * 2;
         _loc1_ = _loc1_ + 1;
      }
   }
   static function setZone(name)
   {
      mClip.zoneName.text = name;
   }
   static function showData(elements)
   {
      BattleMap.pauseGame(true);
      setPointer("click");
      mDataDisplay = mScope.attachMovie("shipDataDisplayContainer","dataDisplayContainer",mScope.getNextHighestDepth());
      mDataDisplay.infoButton.onRelease = mx.utils.Delegate.create(Hud,infoButtonPressed);
      var _loc1_ = 0;
      while(_loc1_ < elements.length)
      {
         showDataElement(_loc1_,elements[_loc1_]);
         _loc1_ = _loc1_ + 1;
      }
   }
   static function displayDebugInfo(infoTxt)
   {
      BattleMap.pauseGame(true);
      setPointer("click");
      mDataDisplay = mScope.attachMovie("shipDataDisplayContainer","dataDisplayContainer",mScope.getNextHighestDepth());
      mDataDisplay.infoButton.onRelease = mx.utils.Delegate.create(Hud,infoButtonPressed);
      mDataDisplay.debugTxt.text = infoTxt;
   }
   static function hideData()
   {
      mDataDisplay.removeMovieClip();
      mDataDisplay = null;
      BattleMap.pauseGame(false);
   }
   static function infoButtonPressed()
   {
      if(mDataDisplay == null)
      {
         showData(BattleMap.getShips());
      }
      else
      {
         hideData();
      }
   }
   static function setDarknessOverlay(clip)
   {
      mDarknessOverlay = clip;
      mDarknessOverlay._alpha = 0;
   }
   static function isDark()
   {
      return mDark;
   }
   static function setDarkLevel(makeDark, noTween)
   {
      var _loc1_ = 100;
      mDark = true;
      if(!makeDark)
      {
         _loc1_ = 0;
         mDark = false;
      }
      caurina.transitions.Tweener.removeTweens(mDarknessOverlay);
      if(noTween)
      {
         mDarknessOverlay._alpha = _loc1_;
      }
      else
      {
         caurina.transitions.Tweener.addTween(mDarknessOverlay,{_alpha:_loc1_,time:10,transition:"linear"});
      }
   }
   static function showDataElement(index, element)
   {
      var _loc2_ = mDataDisplay.getNextHighestDepth();
      var clip = mDataDisplay.attachMovie("shipDataDisplay","dataDisplay" + _loc2_,_loc2_);
      var _loc4_ = 0;
      clip._x += com.poptropica.models.PopModelConst.gameplayWidth - clip._width;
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
         setElementData(element,clip);
      };
      var _loc3_ = function()
      {
         element.toggleDebug();
      };
      clip.setButton.onRelease = mx.utils.Delegate.create(Hud,_loc5_);
      clip.debugButton.onRelease = mx.utils.Delegate.create(Hud,_loc3_);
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
         setCannonDisplay(_loc1_.totalCannons,mCannonAsset);
      }
   }
}
