class PianoKey
{
   var dispatchEvent;
   var mClip;
   var mNote;
   var mPosition;
   var mScope;
   var mSound;
   var mSoundFile;
   var mType;
   var mVolume;
   var mLocked = false;
   var DEFAULT_VOLUME = 100;
   function PianoKey(scope, note, type, sound, position)
   {
      utils.Logger.log("PianoKey :: Creating Key : " + arguments,utils.Logger.ALL);
      this.mNote = note;
      this.mScope = scope;
      this.mType = type;
      this.mSoundFile = sound;
      this.mPosition = position;
      mx.events.EventDispatcher.initialize(this);
      caurina.transitions.properties.ColorShortcuts.init();
   }
   function destroy()
   {
      delete this.mPosition;
      delete this.mScope;
      caurina.transitions.Tweener.removeTweens(this.mClip);
      this.remove();
   }
   function toString()
   {
      return "Key";
   }
   function update()
   {
   }
   function getPosition()
   {
      return new flash.geom.Point(this.mClip._x,this.mClip._y);
   }
   function setPosition(x, y)
   {
      this.mClip._x = x;
      this.mClip._y = y;
   }
   function restoreClipPosition()
   {
      this.mClip._x = this.mPosition.x;
      this.mClip._y = this.mPosition.y;
   }
   function getClip()
   {
      return this.mClip;
   }
   function getWidth()
   {
      return this.mClip._width;
   }
   function lock()
   {
      this.mLocked = true;
   }
   function unlock()
   {
      this.mLocked = false;
   }
   function isLocked()
   {
      return this.mLocked;
   }
   function display(scope, audioOnly)
   {
      var _loc3_ = scope.getNextHighestDepth();
      var _loc2_;
      if(!audioOnly)
      {
         _loc2_ = scope.attachMovie(this.mType,this.mType + _loc3_,_loc3_);
         _loc2_._x = this.mPosition.x;
         _loc2_._y = this.mPosition.y;
      }
      else
      {
         _loc2_ = scope.createEmptyMovieClip(this.mType + _loc3_,_loc3_);
      }
      return _loc2_;
   }
   function create(audioOnly)
   {
      this.mClip = this.display(this.mScope,audioOnly);
      if(!audioOnly)
      {
         this.mClip.onRollOver = Delegate.create(this,this.rollOverEvent);
         this.mClip.onRollOut = Delegate.create(this,this.rollOutEvent);
         this.mClip.onDragOut = Delegate.create(this,this.rollOutEvent);
         this.mClip.onPress = Delegate.create(this,this.pressEvent);
         this.mClip.onRelease = Delegate.create(this,this.releaseEvent);
      }
      this.mSound = new Sound(this.mClip);
      this.mSound.attachSound(this.mSoundFile);
      this.setVolume(this.DEFAULT_VOLUME);
   }
   function remove()
   {
      this.mClip.removeMovieClip();
   }
   function setVolume(volume)
   {
      this.mVolume = volume;
      this.mSound.setVolume(this.mVolume);
   }
   function getNote()
   {
      return this.mNote;
   }
   function autoPlay()
   {
      if(this.mClip.key)
      {
         if(this.mType == Piano.WHITE_KEY)
         {
            caurina.transitions.Tweener.addTween(this.mClip.key,{_color:utils.ColorUtils.COLOR_LTGREY,time:0.5});
         }
         else if(this.mType == Piano.BLACK_KEY)
         {
            caurina.transitions.Tweener.addTween(this.mClip.key,{_color:utils.ColorUtils.COLOR_BLACK,time:0.5});
         }
         caurina.transitions.Tweener.addTween(this.mClip.key,{delay:0.5,_color:null,time:0.5});
      }
      this.playSound();
   }
   function playSound()
   {
      this.mSound.start();
   }
   function rollOverEvent()
   {
      PianoGame.setHand();
      if(this.mType == Piano.WHITE_KEY)
      {
         caurina.transitions.Tweener.addTween(this.mClip.key,{_color:utils.ColorUtils.COLOR_LTGREY,time:0.5});
      }
      else if(this.mType == Piano.BLACK_KEY)
      {
         caurina.transitions.Tweener.addTween(this.mClip.key,{_color:utils.ColorUtils.COLOR_BLACK,time:0.5});
      }
   }
   function rollOutEvent()
   {
      PianoGame.setArrow();
      caurina.transitions.Tweener.addTween(this.mClip.key,{_color:null,time:0.5});
      this.releaseEvent();
   }
   function pressEvent()
   {
      this.playSound();
      this.dispatchEvent({type:"KeyPressed",note:this.mNote});
      if(this.mType == Piano.WHITE_KEY)
      {
         caurina.transitions.Tweener.addTween(this.mClip.key,{_color:utils.ColorUtils.COLOR_LTGREY,time:0.5});
      }
      else if(this.mType == Piano.BLACK_KEY)
      {
         caurina.transitions.Tweener.addTween(this.mClip.key,{_color:utils.ColorUtils.COLOR_BLACK,time:0.5});
      }
   }
   function releaseEvent()
   {
      caurina.transitions.Tweener.addTween(this.mClip.key,{_color:null,time:0.5});
   }
}
