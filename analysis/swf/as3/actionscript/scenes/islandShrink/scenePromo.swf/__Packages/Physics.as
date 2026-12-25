class Physics
{
   var dispatchEvent;
   var mCollapsible;
   var mContainer;
   var mLauncher;
   var mModifiers;
   var mMovers;
   var mPlayer;
   var mMinVelocityCounter = 0;
   var mPointMultiplier = 1;
   var mPaused = false;
   var mLock = false;
   var MIN_VELOCITY = 5;
   function Physics(container)
   {
      this.mContainer = container;
      this.mContainer.onMouseDown = Delegate.create(this,this.pressEvent);
      this.mMovers = new GroupManager();
      this.mModifiers = new GroupManager();
      this.mCollapsible = new Collapsible();
      this.mCollapsible.addEventListener("AddPoints",Delegate.create(this,this.updateScore));
      this.mCollapsible.addEventListener("CheckItem",Delegate.create(this,this.checkItem));
      mx.events.EventDispatcher.initialize(this);
   }
   function addMover(element)
   {
      this.mMovers.addElement(element);
   }
   function addCollapsible(element, group)
   {
      this.mCollapsible.player = this.mPlayer;
      this.mCollapsible.pointMultiplier = this.mPointMultiplier;
      this.mCollapsible.addElement(element,group);
   }
   function addModifier(modifier, isLauncher)
   {
      if(isLauncher)
      {
         this.mLauncher = modifier;
      }
      modifier.addEventListener("AddPoints",Delegate.create(this,this.updateScore));
      modifier.addEventListener("MaxUses",Delegate.create(this,this.removeModifier));
      modifier.addEventListener("CheckItem",Delegate.create(this,this.checkItem));
      modifier.pointMultiplier = this.mPointMultiplier;
      modifier.player = this.mPlayer;
      modifier.id = this.mModifiers.addElement(modifier);
   }
   function addExit(exit)
   {
      exit.addEventListener("Exit",Delegate.create(this,this.exitEvent));
      exit.player = this.mPlayer;
      exit.id = this.mModifiers.addElement(exit);
   }
   function addPlayer(element)
   {
      this.mPlayer = element;
      this.mMovers.addElement(element);
   }
   function update()
   {
      if(this.mPaused)
      {
         return undefined;
      }
      this.mModifiers.applyToAll("update");
      this.mMovers.applyToAll("update");
      this.mCollapsible.update();
      if(!this.mPlayer.lock && this.checkMinVelocity())
      {
         this.mMinVelocityCounter = this.mMinVelocityCounter + 1;
         if(this.mMinVelocityCounter == 1)
         {
            this.mPlayer.asset.avatar.head.eyes.gotoAndStop(1);
            this.mPlayer.asset.avatar.head.mouth.gotoAndPlay("cry");
         }
         if(this.mMinVelocityCounter > 31)
         {
            this.dispatchEvent({type:"GameOver"});
         }
      }
      else
      {
         if(this.mMinVelocityCounter > 0)
         {
            this.mPlayer.asset.avatar.head.eyes.gotoAndStop(1);
            this.mPlayer.asset.avatar.head.eyelashes.gotoAndStop(1);
            this.mPlayer.asset.avatar.head.mouth.gotoAndPlay(1);
         }
         this.mMinVelocityCounter = 0;
      }
   }
   function checkMinVelocity()
   {
      var _loc2_ = this.mPlayer.velocity;
      return Math.abs(_loc2_.x) < this.MIN_VELOCITY && Math.abs(_loc2_.y) < this.MIN_VELOCITY;
   }
   function exitEvent(event)
   {
      this.dispatchEvent({type:"ReachedExit"});
   }
   function checkItem(event)
   {
      this.dispatchEvent({type:"CheckItem",item:event.item});
   }
   function updateScore(event)
   {
      this.dispatchEvent({type:"AddPoints",points:event.points});
   }
   function removeModifier(event)
   {
      this.mModifiers.removeElement(event.id,0);
   }
   function pressEvent()
   {
      if(!this.mPaused && !this.mLock)
      {
         this.mLauncher.fire();
      }
   }
   function set friction(friction)
   {
      this.mCollapsible.friction = friction;
   }
   function get friction()
   {
      return Number(this.mCollapsible.friction);
   }
   function set pointMultiplier(multiplier)
   {
      this.mPointMultiplier = multiplier;
   }
   function get pause()
   {
      return this.mPaused;
   }
   function set pause(pauseNow)
   {
      this.mPaused = pauseNow;
      this.lock = pauseNow;
   }
   function set lock(doLock)
   {
      this.mLock = doLock;
   }
   function get lock()
   {
      return this.mLock;
   }
}
