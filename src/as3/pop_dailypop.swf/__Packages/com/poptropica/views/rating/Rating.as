class com.poptropica.views.rating.Rating
{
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
      this._contentMC = pHolderMC.createEmptyMovieClip("stars", pHolderMC.getNextHighestDepth());
      this.__set__isComponentInited(false);
      this.load(com.poptropica.views.rating.Rating.STAR_SWF_URL, this._contentMC);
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
      if(this.__get__lastSendToServerRating() != this.__get__currentRating() && this.__get__currentRating() != undefined)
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
      for(var _loc2_ = 0; _loc2_ < this._arrayOfStars.length; _loc2_++)
      {
         _loc3_ = <MovieClip>(this._arrayOfStars[_loc2_]);
         _loc3_.removeMovieClip();
      }
      this._contentMC.removeMovieClip();
      delete this._swfLoader;
   }
   function load(pUrl, pTarget)
   {
      this._swfLoader = new com.poptropica.util.loaders.SwfLoader();
      this._swfLoader.addEventListener(com.poptropica.events.LoaderEvent.LOAD_INIT, com.poptropica.util.EventDelegate.create(this, this.onContentLoaded));
      this._swfLoader.load(pUrl, pTarget);
   }
   function onContentLoaded(pTarget, pHttpStatus)
   {
      this.createRating();
      this._holderMC.onEnterFrame = com.poptropica.util.EventDelegate.create(this, this.onComponentInited);
   }
   function onComponentInited()
   {
      this.__set__isComponentInited(true);
      delete this._holderMC.onEnterFrame;
   }
   function createButton()
   {
      this._buttonMC = this._contentMC.attachMovie(com.poptropica.views.rating.Rating.BUTTON_LINKAGE, "saveToRateButton", this._contentMC.getNextHighestDepth());
      this._buttonMC._x = -30;
      com.poptropica.util.CursorViewChanger.getInstance().addElement(this._buttonMC, 2);
      this._buttonMC.onRelease = com.poptropica.util.EventDelegate.create(this, this.onSaveGameToRatePress);
   }
   function onSaveGameToRatePress()
   {
      com.poptropica.controllers.PopController.getInstance().returnToGameAndSave();
   }
   function createRating()
   {
      this._arrayOfStars = new Array();
      for(var _loc3_ = 0; _loc3_ < this.DEFAULT_STARS_COUNT; _loc3_++)
      {
         _loc2_ = this._contentMC[this.STAR_MC_INSTANCE_NAME].duplicateMovieClip("star_mc_" + _loc3_, this._contentMC.getNextHighestDepth());
         _loc2_.stop();
         _loc2_.referenceToRating = this;
         _loc2_._x = _loc2_._width * _loc3_;
         this._arrayOfStars.push(_loc2_);
      }
      this.turnOnRating();
   }
   function turnOnRating()
   {
      for(var _loc3_ = 0; _loc3_ < this._arrayOfStars.length; _loc3_++)
      {
         _loc2_ = <MovieClip>(this._arrayOfStars[_loc3_]);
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
      }
   }
   function turnOffRating()
   {
      for(var _loc3_ = 0; _loc3_ < this._arrayOfStars.length; _loc3_++)
      {
         _loc2_ = <MovieClip>(this._arrayOfStars[_loc3_]);
         delete _loc2_.onRollOver;
         delete _loc2_.onRollOut;
         delete _loc2_.onDragOver;
         delete _loc2_.onDragOut;
         delete _loc2_.onPress;
      }
   }
   function deleteStars()
   {
      for(var _loc2_ = 0; _loc2_ < this._arrayOfStars.length; _loc2_++)
      {
         _loc3_ = <MovieClip>(this._arrayOfStars[_loc2_]);
         _loc3_.removeMovieClip();
      }
   }
   function onStarPress($star)
   {
      if(this.__get__isActive() == false)
      {
         return;
      }
      if(_root.avatar.FunBrain_so.data.Registred != true)
      {
         this._contentMC[this.STAR_MC_INSTANCE_NAME]._visible = false;
         this.deleteStars();
         this.createButton();
      }
      else
      {
         _loc4_ = this.getIndexByStarName($star._name);
         if(this.__get__currentRating() == _loc4_ && this.__get__isAggregate() != true)
         {
            return;
         }
         this.__set__currentRating(_loc4_);
         if(this.__get__didUserRate() == true)
         {
            return;
         }
         this.__set__didUserRate(true);
         _loc3_ = new com.poptropica.events.RatingEvent(com.poptropica.events.RatingEvent.USER_RATE_ITEM);
         _loc3_.rating = this.currentRating;
         this.dispatchEvent(_loc3_);
      }
   }
   function onStarOut($star)
   {
      if(this.__get__isActive() == false)
      {
         return;
      }
      this.setStarState(this.__get__currentRating(), this.__get__isAggregate() ? this.STAR_LABEL_RED : this.STAR_LABEL_YELLOW);
   }
   function onStarOver($star)
   {
      if(this.__get__isActive() == false)
      {
         return;
      }
      var _loc2_ = this.getIndexByStarName($star._name);
      this.setStarState(_loc2_, this.STAR_LABEL_YELLOW);
   }
   function setStarState($count, $state)
   {
      for(var _loc2_ = 0; _loc2_ < this.DEFAULT_STARS_COUNT; _loc2_++)
      {
         _loc3_ = _loc2_ < $count ? $state : this.STAR_LABEL_BLUE;
         _loc4_ = <MovieClip>(this._arrayOfStars[_loc2_]);
         _loc4_.gotoAndStop(_loc3_);
      }
   }
   function getIndexByStarName($starName)
   {
      return Number($starName.substring($starName.lastIndexOf("_") + 1, $starName.length)) + 1;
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
      if(this.__get__isComponentInited() == true)
      {
         if(this.__get__didUserRate() == false)
         {
            this.__set__lastSendToServerRating(value);
         }
         _loc3_ = this.__get__isAggregate() ? this.STAR_LABEL_RED : this.STAR_LABEL_YELLOW;
         this.setStarState(value, _loc3_);
      }
      else
      {
         this._intervalID = setInterval(this, "checkInit", 100);
      }
   }
   function checkInit()
   {
      if(this.__get__isComponentInited() == true)
      {
         clearInterval(this._intervalID);
         this.__set__currentRating(this.currentRating);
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
