class Physics
{
   var mMinVelocityCounter = 0;
   var mPointMultiplier = 1;
   var mPaused = false;
   var mLock = false;
   var MIN_VELOCITY = 5;
   function Physics(container)
   {
      this.mContainer = container;
      this.mContainer.onMouseDown = Delegate.create(this, this.pressEvent);
      this.mMovers = new GroupManager();
      this.mModifiers = new GroupManager();
      this.mCollapsible = new Collapsible();
      this.mCollapsible.addEventListener("AddPoints", Delegate.create(this, this.updateScore));
      this.mCollapsible.addEventListener("CheckItem", Delegate.create(this, this.checkItem));
      mx.events.EventDispatcher.initialize(this);
   }
   function addMover(element)
   {
      this.mMovers.addElement(element);
   }
   function addCollapsible(element, group) /*: 4 3 2 */
   {
      this.mCollapsible.__set__player(this.mPlayer);
      this.mCollapsible.__set__pointMultiplier(this.mPointMultiplier);
      this.mCollapsible.addElement(element, group);
   }
   function addModifier(modifier, isLauncher)
   {
      if(isLauncher)
      {
         this.mLauncher = modifier;
      }
      modifier.addEventListener("AddPoints", Delegate.create(this, this.updateScore));
      modifier.addEventListener("MaxUses", Delegate.create(this, this.removeModifier));
      modifier.addEventListener("CheckItem", Delegate.create(this, this.checkItem));
      modifier.__set__pointMultiplier(this.mPointMultiplier);
      modifier.__set__player(this.mPlayer);
      modifier.__set__id(this.mModifiers.addElement(modifier));
   }
   function addExit(exit)
   {
      exit.addEventListener("Exit", Delegate.create(this, this.exitEvent));
      exit.__set__player(this.mPlayer);
      exit.__set__id(this.mModifiers.addElement(exit));
   }
   function addPlayer(element)
   {
      this.mPlayer = element;
      this.mMovers.addElement(element);
   }
   function update() /*: 3 */
   {
      if(this.mPaused)
      {
         return;
      }
      this.mModifiers.applyToAll("update");
      this.mMovers.applyToAll("update");
      this.mCollapsible.update();
      if(!this.mPlayer.__get__lock() && this.checkMinVelocity())
      {
         this.mMinVelocityCounter++;
         if(this.mMinVelocityCounter == 1)
         {
            this.mPlayer.__get__asset().avatar.head.eyes.gotoAndStop(1);
            this.mPlayer.__get__asset().avatar.head.mouth.gotoAndPlay("cry");
         }
         if(this.mMinVelocityCounter > 31)
         {
            this.dispatchEvent({type: "GameOver"});
         }
      }
      else
      {
         if(this.mMinVelocityCounter > 0)
         {
            this.mPlayer.__get__asset().avatar.head.eyes.gotoAndStop(1);
            this.mPlayer.__get__asset().avatar.head.eyelashes.gotoAndStop(1);
            this.mPlayer.__get__asset().avatar.head.mouth.gotoAndPlay(1);
         }
         this.mMinVelocityCounter = 0;
      }
   }
   function checkMinVelocity()
   {
      var _loc2_ = this.mPlayer.__get__velocity();
      return Math.abs(_loc2_.x) < this.MIN_VELOCITY && Math.abs(_loc2_.y) < this.MIN_VELOCITY;
   }
   function exitEvent(event) /*: 3 0 */
   {
      this.dispatchEvent({type: "ReachedExit"});
   }
   function checkItem(event) /*: 5 4 */
   {
      this.dispatchEvent({type: "CheckItem", item: event.item});
   }
   function updateScore(event) /*: 5 4 */
   {
      this.dispatchEvent({type: "AddPoints", points: event.points});
   }
   function removeModifier(event)
   {
      this.mModifiers.removeElement(event.id, 0);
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
      this.mCollapsible.__set__friction(friction);
   }
   function get friction()
   {
      return Number(this.mCollapsible.__get__friction());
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
      this.__set__lock(pauseNow);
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
