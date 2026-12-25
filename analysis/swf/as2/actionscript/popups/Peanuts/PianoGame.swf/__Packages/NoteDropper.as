class NoteDropper
{
   var NOTE_COLORS;
   var dispatchEvent;
   var mContainer;
   var mGroup;
   var mNoteTarget;
   var mPiano;
   var mScope;
   var mAutoPlay = false;
   var ASSET = "noteTarget";
   var DROP_TIME = 4;
   var FADE_TIME = 0.25;
   var INIT_DROPPER_Y = -100;
   var MIN_SUCCESS_DISTANCE = 20;
   var MIN_CHECK_DISTANCE = 40;
   var mHit = 0;
   var mMiss = 0;
   function NoteDropper(scope, piano, position, width, height)
   {
      utils.Logger.log("NoteDropper :: init : " + arguments,utils.Logger.ALL);
      this.mScope = scope;
      this.mPiano = piano;
      this.mContainer = this.mScope.createEmptyMovieClip("noteContainer",this.mScope.getNextHighestDepth());
      this.mGroup = new GroupManager();
      this.mGroup.allowElementOverwrite(true);
      mx.events.EventDispatcher.initialize(this);
      this.NOTE_COLORS = new Object();
      this.NOTE_COLORS.C = 4827373;
      this.NOTE_COLORS.D = 4910316;
      this.NOTE_COLORS.E = 8080618;
      this.NOTE_COLORS.F = 14175466;
      this.NOTE_COLORS.G = 15513674;
      this.NOTE_COLORS.A = 15622472;
      this.NOTE_COLORS.B = 15411497;
      this.NOTE_COLORS.Db = 13547761;
      this.NOTE_COLORS.Eb = 7898613;
      this.NOTE_COLORS.Gb = 14977463;
      this.NOTE_COLORS.Ab = 15976809;
      this.NOTE_COLORS.Bb = 6658303;
   }
   function destroy()
   {
      this.mGroup.applyToAll("destroy");
      this.mPiano = null;
      this.mContainer.removeMovieClip();
      delete this.mContainer;
      this.mGroup.deleteAllElements();
      this.mContainer = null;
      this.mScope = null;
      this.mGroup = null;
      this.mNoteTarget = null;
      this.mAutoPlay = false;
   }
   function setNoteTarget(clip)
   {
      this.mNoteTarget = clip;
   }
   function setAutoPlay(autoPlay)
   {
      if(autoPlay == undefined)
      {
         autoPlay = true;
      }
      this.mAutoPlay = autoPlay;
   }
   function reset()
   {
      this.mHit = 0;
      this.mMiss = 0;
   }
   function create(note, xPosition, size)
   {
      var _loc3_ = this.getNoteColor(note.getName());
      var _loc2_ = new Dropper(this.mScope,note,new flash.geom.Point(xPosition,this.INIT_DROPPER_Y),new flash.geom.Point(xPosition,this.mNoteTarget._y),size,this.DROP_TIME,_loc3_);
      _loc2_.addEventListener("ReachedTarget",Delegate.create(this,this.reachedTargetEvent));
      _loc2_.addEventListener("FadeComplete",Delegate.create(this,this.fadeCompleteEvent));
      _loc2_.setID(this.mGroup.addElement(_loc2_));
      return _loc2_;
   }
   function checkNote(note)
   {
      var _loc2_;
      var _loc5_;
      var _loc4_;
      var _loc3_ = 0;
      while(_loc3_ < this.mGroup.getTotalGroupElements(0))
      {
         _loc2_ = this.mGroup.getElementByIndex(_loc3_);
         if(_loc2_.getHits() < 1)
         {
            if(Note.equal(note,_loc2_.getNote()))
            {
               _loc5_ = _loc2_.getPosition();
               _loc4_ = Math.abs(_loc5_.y - this.mNoteTarget._y);
               if(_loc4_ <= this.MIN_CHECK_DISTANCE)
               {
                  if(_loc4_ <= this.MIN_SUCCESS_DISTANCE)
                  {
                     this.hit(_loc2_);
                  }
                  else
                  {
                     this.miss(_loc2_);
                  }
               }
            }
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function hit(dropper)
   {
      if(dropper.getHits() < 1)
      {
         this.mHit++;
         dropper.hit();
         this.dispatchEvent({type:"UpdateScore",accuracy:this.getAccuracy(),hit:this.mHit,miss:this.mMiss,isHit:true});
      }
   }
   function miss(dropper)
   {
      if(dropper.getMisses() < 1)
      {
         this.mMiss++;
         dropper.miss();
         this.dispatchEvent({type:"UpdateScore",accuracy:this.getAccuracy(),hit:this.mHit,miss:this.mMiss,isHit:false});
      }
   }
   function getAccuracy()
   {
      return this.mHit / (this.mHit + this.mMiss) * 100;
   }
   function reachedTargetEvent(event)
   {
      var _loc2_ = this.mGroup.getElementByID(event.id);
      if(this.mAutoPlay)
      {
         this.hit(_loc2_);
         this.mPiano.playKey(_loc2_.getNote());
      }
      _loc2_.fade(this.FADE_TIME);
   }
   function fadeCompleteEvent(event)
   {
      var _loc2_ = this.mGroup.getElementByID(event.id);
      this.mGroup.removeElement(event.id);
      if(_loc2_.getHits() < 1)
      {
         this.miss(_loc2_);
      }
      _loc2_.destroy();
   }
   function getNoteColor(noteName)
   {
      return this.NOTE_COLORS[noteName];
   }
}
