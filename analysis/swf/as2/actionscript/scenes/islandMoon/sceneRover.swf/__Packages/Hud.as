class Hud
{
   var SPEECH_BUBBLE_INIT_X;
   var SPEECH_BUBBLE_INIT_Y;
   var _detector;
   var _tinyMapHeightRatio;
   var _tinyMapWidthRatio;
   var dispatchEvent;
   var mBaseScope;
   var mClip;
   var mInterfaceClip;
   var mMap;
   var mMiniMap;
   var mPointer;
   var mPopupClip;
   var mPopupState;
   var mPositionText;
   var mScope;
   var mTimer;
   var mTimerClip;
   var mTimerText;
   var player;
   var mDataDisplay = null;
   var mMiniMapDisplayed = true;
   var mDark = false;
   var POPUP_DEFAULT = 0;
   var POPUP_INTRO = 1;
   var POPUP_GAMEOVER = 2;
   var POPUP_WIN = 3;
   var POPUP_EXITMAP = 4;
   var MAX_DISTANCE = 2500;
   function Hud(baseScope, scope, clip, map)
   {
      this.mBaseScope = baseScope;
      this.mScope = scope;
      this.mClip = clip;
      this.mMap = map;
      this.mClip.say._visible = false;
      this.SPEECH_BUBBLE_INIT_X = this.mClip.say._x;
      this.SPEECH_BUBBLE_INIT_Y = this.mClip.say._y;
      this.mClip.mapButton.onRelease = Delegate.create(this,this.showPopupMap);
      this.mClip.mapButton.onRollOver = Delegate.create(this,this.setPointer,"click");
      this.mClip.mapButton.onEnterFrame = Delegate.create(this,this.updateTinyMap);
      this._tinyMapWidthRatio = 59 / this.mMap.width;
      this._tinyMapHeightRatio = 56 / this.mMap.height;
      mx.events.EventDispatcher.initialize(this);
   }
   function updatePosition(position)
   {
      this.mPositionText.text = position.x + ", " + position.y;
   }
   function fadeIn()
   {
      caurina.transitions.Tweener.addTween(this.mClip.dark,{_alpha:0,time:0.5,transition:"linear"});
   }
   function fadeOut()
   {
      caurina.transitions.Tweener.addTween(this.mClip.dark,{_alpha:100,time:0.5,transition:"linear"});
   }
   function getClip()
   {
      return this.mClip;
   }
   function clearPopup()
   {
      this.mPopupClip.removeMovieClip();
      this.mPopupClip = null;
      this.dispatchEvent({type:"PopupClosed"});
   }
   function startTimer(totalTime)
   {
      this.mTimer = new GameTimer(this.mScope,this.mTimerClip,this.mTimerText,1000,totalTime,0,true);
      this.mTimer.addEventListener("TimesUp",Delegate.create(this,this.timesUpEvent));
      this.mTimer.startTimer();
   }
   function stopTimer(hide)
   {
      this.mTimer.stopTimer();
      if(hide)
      {
         this.mTimerClip._visible = false;
         this.mTimerText._visible = false;
      }
   }
   function setTimerAssets(clip, text)
   {
      this.mTimerClip = clip;
      this.mTimerText = text;
   }
   function setInterface(clip)
   {
      this.mInterfaceClip = clip;
   }
   function showSpeechBubble(speech, completeFunction, offset)
   {
      if(offset == undefined)
      {
         offset = new flash.geom.Point(0,0);
      }
      this.mClip.say.upperLine._visible = false;
      this.mClip.say._visible = true;
      this.mClip.say.label.autoSize = "center";
      this.mClip.say.label.text = speech;
      this.mClip.say.bubble._width = this.mClip.say.label.textWidth + 20;
      if(offset.x > this.mClip.say.bubble._width * 0.5)
      {
         offset.x = this.mClip.say.bubble._width * 0.5;
      }
      if(offset.y < this.mClip.say.bubble._height * 0.5)
      {
         offset.y = this.mClip.say.bubble._height * 0.5;
      }
      this.mClip.say._x = this.SPEECH_BUBBLE_INIT_X - offset.x;
      this.mClip.say._y = this.SPEECH_BUBBLE_INIT_Y - offset.y;
      this.mClip.say._xscale = this.mClip.say._yscale = 0;
      caurina.transitions.Tweener.addTween(this.mClip.say,{_xscale:100,_yscale:100,time:0.35});
      var _loc3_ = 0.1 * speech.length;
      if(completeFunction)
      {
         caurina.transitions.Tweener.addTween(this.mClip.say,{delay:_loc3_,_xscale:0,_yscale:0,time:0.25,onComplete:completeFunction});
      }
      else
      {
         caurina.transitions.Tweener.addTween(this.mClip.say,{delay:_loc3_,_xscale:0,_yscale:0,time:0.25});
      }
   }
   function doMessage(message, pauseGame, popupState)
   {
      if(popupState != undefined)
      {
         this.mPopupState = popupState;
      }
      else
      {
         this.mPopupState = this.POPUP_DEFAULT;
      }
      this.showMessageBox(message);
      if(pauseGame)
      {
         this.mMap.pauseGame(true);
      }
      this.setPointer("click");
   }
   function showMessageBox(label)
   {
      this.setPointer("click");
      this.mPopupClip = this.mScope.attachMovie("popupClip","popupClip",this.mScope.getNextHighestDepth(),{_x:Stage.width * 0.5,_y:Stage.height * 0.5});
      this.mPopupClip._alpha = 0;
      caurina.transitions.Tweener.addTween(this.mPopupClip,{_alpha:100,time:0.25,transition:"linear"});
      this.mPopupClip.label.text = "label";
      this.mPopupState = this.POPUP_EXITMAP;
      this.mPopupClip.okButton.onRelease = Delegate.create(this,this.msgDone);
      this.mPopupClip.button1._visible = false;
      this.mPopupClip.button2._visible = false;
      this.mPopupClip.labelTxt1._visible = false;
      this.mPopupClip.labelTxt2._visible = false;
   }
   function msgDone()
   {
      this.clearPopup();
      switch(this.mPopupState)
      {
         case this.POPUP_WIN:
         case this.POPUP_INTRO:
         case this.POPUP_GAMEOVER:
         case this.POPUP_EXITMAP:
         default:
            return;
      }
   }
   function initPointer(clip)
   {
      this.mPointer = clip;
   }
   function showPopupMap()
   {
      var _loc3_;
      var _loc2_;
      if(this.mPopupClip == null)
      {
         _loc3_ = new MovieClipLoader();
         _loc2_ = new Object();
         this.mPopupClip = this.mClip.createEmptyMovieClip("mapPopup",this.mClip.getNextHighestDepth());
         _loc2_.onLoadInit = Delegate.create(this,this.popupMapLoaded);
         _loc3_.addListener(_loc2_);
         _loc3_.loadClip("popups/Moon/locatorDevice.swf",this.mPopupClip);
         this.dispatchEvent({type:"PopupOpened"});
      }
      else
      {
         this.clearPopup();
      }
   }
   function popupMapLoaded()
   {
      var _loc3_;
      var _loc4_;
      if(this.mPopupClip.mapReady)
      {
         _loc3_ = this.mPopupClip.map._width / this.mMap.width;
         _loc4_ = this.mPopupClip.map._height / this.mMap.height;
         this.mPopupClip.setLocation(this.player.x * _loc3_,this.player.y * _loc4_);
      }
      else
      {
         _global.setTimeout(Delegate.create(this,this.popupMapLoaded),100);
      }
   }
   function updateTinyMap()
   {
      this.mClip.mapButton.player._x = this.player.x * this._tinyMapWidthRatio;
      this.mClip.mapButton.player._y = this.player.y * this._tinyMapHeightRatio;
   }
   function setPointer(pointerType, label)
   {
      this.mBaseScope.takeClick._visible = false;
      switch(pointerType)
      {
         case "entrance":
            this.mPointer.gotoAndStop("exit3D");
            this.mPointer.labelFld.text = "ENTER";
            return;
         case "examine":
            this.mPointer.gotoAndStop("exit3D");
            this.mPointer.labelFld.text = "EXAMINE";
            return;
         case "exit":
            this.mPointer.gotoAndStop("exit3D");
            this.mPointer.labelFld.text = "EXIT";
            return;
         case "elementName":
            this.mPointer.gotoAndStop("exit3D");
            this.mPointer.labelFld.text = label.toUpperCase();
            return;
         case "click":
            this.mPointer.gotoAndStop("click");
            return;
         case "target":
            this.mPointer.gotoAndStop("target");
            return;
         case "busy":
            this.mBaseScope.takeClick._visible = true;
            return;
         default:
            this.mPointer.gotoAndStop(pointerType);
            return;
      }
   }
   function updatePlayerMapPosition(position, sceneWidth, sceneHeight)
   {
      this.mMiniMap.player._x = position.x * (this.mMiniMap.map._width / sceneWidth);
      this.mMiniMap.player._y = position.y * (this.mMiniMap.map._height / sceneHeight);
   }
   function setMiniMapButton(clip)
   {
      this.showMiniMap(!this.mMiniMapDisplayed);
      clip.gotoAndStop("off");
      var _loc2_ = function()
      {
         if(!caurina.transitions.Tweener.isTweening(this.mMiniMap))
         {
            this.showMiniMap(!this.mMiniMapDisplayed);
            if(this.mMiniMapDisplayed)
            {
               clip.gotoAndStop("on");
            }
            else
            {
               clip.gotoAndStop("off");
            }
         }
      };
      var _loc3_ = function()
      {
         this.setPointer("click");
      };
      clip.onRelease = Delegate.create(this,_loc2_);
      clip.onRollOver = Delegate.create(this,_loc3_);
   }
   function setMiniMap(clip)
   {
      this.mMiniMap = clip;
   }
   function showMiniMap(showNow)
   {
      var _loc3_;
      var _loc4_;
      if(this.mMiniMapDisplayed != showNow)
      {
         _loc3_ = 20;
         _loc4_ = 100;
         if(showNow == undefined)
         {
            showNow = true;
         }
         if(!showNow)
         {
            _loc3_ = -100;
            _loc4_ = 0;
         }
         caurina.transitions.Tweener.addTween(this.mMiniMap,{_alpha:_loc4_,_y:_loc3_,time:0.25,transition:"linear"});
         this.mMiniMapDisplayed = showNow;
      }
   }
   function timesUpEvent(event)
   {
      this.dispatchEvent({type:"TimesUp"});
   }
   function hideDetector()
   {
      this._detector.hide();
   }
   function loadDetector()
   {
      this._detector = new Detector(this.mClip,"externalAssets/ghostMeter.swf");
      this._detector.x = 70;
      this._detector.y = 415;
      this._detector.show();
   }
   function activateDetector(activate)
   {
      this._detector.activate(activate);
   }
   function updateMeter(distance)
   {
      if(distance < this.MAX_DISTANCE)
      {
         this._detector.total = 1 - distance / this.MAX_DISTANCE;
         if(distance < 400)
         {
            this.activateDetector(true);
         }
         else
         {
            this.activateDetector(false);
         }
      }
      else
      {
         this._detector.total = 0;
      }
   }
   function updateMeterRange(objects)
   {
      var _loc4_ = 100000;
      var _loc3_;
      var _loc5_;
      var _loc2_ = 0;
      while(_loc2_ < objects.length)
      {
         _loc5_ = objects[_loc2_];
         _loc3_ = utils.SceneUtils.getDistanceBetweenClips(this.player.clip,_loc5_);
         if(_loc3_ < _loc4_)
         {
            _loc4_ = _loc3_;
         }
         _loc2_ = _loc2_ + 1;
      }
      this.updateMeter(_loc4_);
   }
}
