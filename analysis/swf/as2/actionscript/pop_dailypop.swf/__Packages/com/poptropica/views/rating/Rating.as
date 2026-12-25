class com.poptropica.views.rating.Rating
{
   var _arrayOfStars;
   var _buttonMC;
   var _contentMC;
   var _holderMC;
   var _intervalID;
   var _isComponentInited;
   var _swfLoader;
   var referenceToRating;
   static var STAR_SWF_URL = "framework/assets/rating/rating_star.swf";
   static var BUTTON_LINKAGE = "mcSaveGameToRate";
   var DEFAULT_STARS_COUNT = 5;
   var STAR_MC_INSTANCE_NAME = "mcStar";
   var STAR_LABEL_BLUE = "label_blue";
   var STAR_LABEL_RED = "label_red";
   var STAR_LABEL_YELLOW = "label_yellow";
   var _isAggregate = false;
   var _currentRating = undefined;
   var _didUserRate = false;
   var _lastSendToServerRating = 0;
   var _isActive = true;
   function Rating(pHolderMC)
   {
      mx.events.EventDispatcher.initialize(this);
      this._holderMC = pHolderMC;
      this._contentMC = pHolderMC.createEmptyMovieClip("stars",pHolderMC.getNextHighestDepth());
      this.isComponentInited = false;
      this.load(STAR_SWF_URL,this._contentMC);
   }
   function dispatchEvent(pEvent)
   {
   }
   function addEventListener(pEventType, pHandler)
   {
   }
   function removeEventListener(pEventType, pHandler)
   {
   }
   function sendLastRating()
   {
      var _loc2_;
      if(this.lastSendToServerRating != this.currentRating && this.currentRating != undefined)
      {
         _loc2_ = new com.poptropica.events.RatingEvent(com.poptropica.events.RatingEvent.USER_RATE_ITEM);
         _loc2_.rating = this.currentRating;
         this.dispatchEvent(_loc2_);
      }
   }
   function destroy()
   {
      this.sendLastRating();
      this.turnOffRating();
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < this._arrayOfStars.length)
      {
         _loc3_ = MovieClip(this._arrayOfStars[_loc2_]);
         _loc3_.removeMovieClip();
         _loc2_ = _loc2_ + 1;
      }
      this._contentMC.removeMovieClip();
      delete this._swfLoader;
   }
   function load(pUrl, pTarget)
   {
      this._swfLoader = new com.poptropica.util.loaders.SwfLoader();
      this._swfLoader.addEventListener(com.poptropica.events.LoaderEvent.LOAD_INIT,com.poptropica.util.EventDelegate.create(this,this.onContentLoaded));
      this._swfLoader.load(pUrl,pTarget);
   }
   function onContentLoaded(pTarget, pHttpStatus)
   {
      this.createRating();
      this._holderMC.onEnterFrame = com.poptropica.util.EventDelegate.create(this,this.onComponentInited);
   }
   function onComponentInited()
   {
      this.isComponentInited = true;
      delete this._holderMC.onEnterFrame;
   }
   function createButton()
   {
      this._buttonMC = this._contentMC.attachMovie(BUTTON_LINKAGE,"saveToRateButton",this._contentMC.getNextHighestDepth());
      this._buttonMC._x = -30;
      com.poptropica.util.CursorViewChanger.getInstance().addElement(this._buttonMC,2);
      this._buttonMC.onRelease = com.poptropica.util.EventDelegate.create(this,this.onSaveGameToRatePress);
   }
   function onSaveGameToRatePress()
   {
      com.poptropica.controllers.PopController.getInstance().returnToGameAndSave();
   }
   function createRating()
   {
      this._arrayOfStars = new Array();
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < this.DEFAULT_STARS_COUNT)
      {
         _loc2_ = this._contentMC[this.STAR_MC_INSTANCE_NAME].duplicateMovieClip("star_mc_" + _loc3_,this._contentMC.getNextHighestDepth());
         _loc2_.stop();
         _loc2_.referenceToRating = this;
         _loc2_._x = _loc2_._width * _loc3_;
         this._arrayOfStars.push(_loc2_);
         _loc3_ = _loc3_ + 1;
      }
      this.turnOnRating();
   }
   function turnOnRating()
   {
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < this._arrayOfStars.length)
      {
         _loc2_ = MovieClip(this._arrayOfStars[_loc3_]);
         _loc2_.useHandCursor = false;
         _loc2_.onRollOver = function()
         {
            this.referenceToRating.onStarOver(this);
         };
         _loc2_.onDragOver = function()
         {
            this.referenceToRating.onStarOver(this);
         };
         _loc2_.onRollOut = function()
         {
            this.referenceToRating.onStarOut(this);
         };
         _loc2_.onDragOut = function()
         {
            this.referenceToRating.onStarOut(this);
         };
         _loc2_.onRelease = function()
         {
            this.referenceToRating.onStarPress(this);
         };
         _loc3_ = _loc3_ + 1;
      }
   }
   function turnOffRating()
   {
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < this._arrayOfStars.length)
      {
         _loc2_ = MovieClip(this._arrayOfStars[_loc3_]);
         delete _loc2_.onRollOver;
         delete _loc2_.onRollOut;
         delete _loc2_.onDragOver;
         delete _loc2_.onDragOut;
         delete _loc2_.onPress;
         _loc3_ = _loc3_ + 1;
      }
   }
   function deleteStars()
   {
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < this._arrayOfStars.length)
      {
         _loc3_ = MovieClip(this._arrayOfStars[_loc2_]);
         _loc3_.removeMovieClip();
         _loc2_ = _loc2_ + 1;
      }
   }
   function onStarPress($star)
   {
      if(this.isActive == false)
      {
         return undefined;
      }
      var _loc4_;
      var _loc3_;
      if(_root.avatar.FunBrain_so.data.Registred != true)
      {
         this._contentMC[this.STAR_MC_INSTANCE_NAME]._visible = false;
         this.deleteStars();
         this.createButton();
      }
      else
      {
         _loc4_ = this.getIndexByStarName($star._name);
         if(this.currentRating == _loc4_ && this.isAggregate != true)
         {
            return undefined;
         }
         this.currentRating = _loc4_;
         if(this.didUserRate == true)
         {
            return undefined;
         }
         this.didUserRate = true;
         _loc3_ = new com.poptropica.events.RatingEvent(com.poptropica.events.RatingEvent.USER_RATE_ITEM);
         _loc3_.rating = this.currentRating;
         this.dispatchEvent(_loc3_);
      }
   }
   function onStarOut($star)
   {
      if(this.isActive == false)
      {
         return undefined;
      }
      this.setStarState(this.currentRating,!this.isAggregate ? this.STAR_LABEL_YELLOW : this.STAR_LABEL_RED);
   }
   function onStarOver($star)
   {
      if(this.isActive == false)
      {
         return undefined;
      }
      var _loc2_ = this.getIndexByStarName($star._name);
      this.setStarState(_loc2_,this.STAR_LABEL_YELLOW);
   }
   function setStarState($count, $state)
   {
      var _loc2_ = 0;
      var _loc3_;
      var _loc4_;
      while(_loc2_ < this.DEFAULT_STARS_COUNT)
      {
         _loc3_ = _loc2_ >= $count ? this.STAR_LABEL_BLUE : $state;
         _loc4_ = MovieClip(this._arrayOfStars[_loc2_]);
         _loc4_.gotoAndStop(_loc3_);
         _loc2_ = _loc2_ + 1;
      }
   }
   function getIndexByStarName($starName)
   {
      return Number($starName.substring($starName.lastIndexOf("_") + 1,$starName.length)) + 1;
   }
   function get isAggregate()
   {
      return this._isAggregate;
   }
   function set isAggregate(value)
   {
      this._isAggregate = value;
   }
   function get currentRating()
   {
      return this._currentRating;
   }
   function set currentRating(value)
   {
      this._currentRating = value;
      var _loc3_;
      if(this.isComponentInited == true)
      {
         if(this.didUserRate == false)
         {
            this.lastSendToServerRating = value;
         }
         _loc3_ = !this.isAggregate ? this.STAR_LABEL_YELLOW : this.STAR_LABEL_RED;
         this.setStarState(value,_loc3_);
      }
      else
      {
         this._intervalID = setInterval(this,"checkInit",100);
      }
   }
   function checkInit()
   {
      if(this.isComponentInited == true)
      {
         clearInterval(this._intervalID);
         this.currentRating = this.currentRating;
      }
   }
   function get didUserRate()
   {
      return this._didUserRate;
   }
   function set didUserRate(value)
   {
      this._didUserRate = value;
   }
   function get lastSendToServerRating()
   {
      return this._lastSendToServerRating;
   }
   function set lastSendToServerRating(value)
   {
      this._lastSendToServerRating = value;
   }
   function get isComponentInited()
   {
      return this._isComponentInited;
   }
   function set isComponentInited(value)
   {
      this._isComponentInited = value;
   }
   function get isActive()
   {
      return this._isActive;
   }
   function set isActive(value)
   {
      this._isActive = value;
   }
}
