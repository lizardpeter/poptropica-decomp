class Song
{
   var dispatchEvent;
   var mNoteDropper;
   var mPiano;
   var mSong;
   var mTimer;
   var mTotalNotes;
   var mCurrentNote = 0;
   var BASE_TIME = 3;
   var mTotalTime = 0;
   function Song(scope, piano, noteDropper)
   {
      this.mSong = new Array();
      this.mPiano = piano;
      this.mNoteDropper = noteDropper;
      this.mTimer = new FrameTimer();
      mx.events.EventDispatcher.initialize(this);
   }
   function destroy()
   {
      this.mPiano = null;
      this.mNoteDropper = null;
      this.mSong = new Array();
      this.mCurrentNote = 0;
      this.mTotalNotes = 0;
      this.mTotalTime = 0;
   }
   function addNote(note, time, audioOnly, noDropDelay)
   {
      var _loc2_ = new Object();
      _loc2_.note = note;
      _loc2_.audioOnly = audioOnly;
      _loc2_.noDropDelay = noDropDelay;
      this.addNoteToSong(_loc2_,this.mTotalTime);
      this.mTotalTime += time;
   }
   function addNoteToSong(songNote, timeIndex)
   {
      var _loc3_;
      var _loc2_ = 0;
      while(_loc2_ < this.mSong.length)
      {
         _loc3_ = this.mSong[_loc2_];
         if(_loc3_.timeIndex == timeIndex)
         {
            this.mSong[_loc2_].notes.push(songNote);
            return undefined;
         }
         _loc2_ = _loc2_ + 1;
      }
      var _loc6_ = new Object();
      _loc6_.timeIndex = timeIndex;
      _loc6_.notes = new Array();
      _loc6_.notes.push(songNote);
      this.mSong.push(_loc6_);
   }
   function traceNotes()
   {
      var _loc6_;
      var _loc3_;
      var _loc5_;
      var _loc4_ = 0;
      var _loc2_;
      while(_loc4_ < this.mSong.length)
      {
         _loc6_ = this.mSong[_loc4_];
         _loc3_ = _loc6_.notes;
         trace("\nTime Index : " + _loc6_.timeIndex + " ***********");
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length)
         {
            _loc5_ = _loc3_[_loc2_];
            trace("\n\t" + _loc5_.note);
            _loc2_ = _loc2_ + 1;
         }
         trace("\n***************************************");
         _loc4_ = _loc4_ + 1;
      }
   }
   function finishSong()
   {
      this.sortNotesByTimeIndex();
      this.traceNotes();
   }
   function setTimeCounter(time)
   {
      this.mTotalTime = time;
   }
   function resetTimeCounter()
   {
      trace("mTotalTime before reset : " + this.mTotalTime);
      this.mTotalTime = 0;
   }
   function playSong()
   {
      trace("mTotalTime : " + this.mTotalTime);
      this.mCurrentNote = 0;
      this.mTotalNotes = this.mSong.length;
      this.queueNotes();
   }
   function sortNotesByTimeIndex()
   {
      this.mSong.sortOn("timeIndex",Array.NUMERIC);
   }
   function queueNotes()
   {
      var _loc3_;
      var _loc2_ = 0;
      while(_loc2_ < this.mSong.length)
      {
         _loc3_ = this.mSong[_loc2_];
         this.mTimer.queue(this.BASE_TIME * _loc3_.timeIndex,Delegate.create(this,this.playNotes,_loc3_.notes));
         _loc2_ = _loc2_ + 1;
      }
      var _loc4_ = this.mNoteDropper.DROP_TIME + this.BASE_TIME * this.mTotalTime;
      this.mTimer.queue(_loc4_,Delegate.create(this,this.songComplete));
      this.mTimer.startQueuedEvents();
   }
   function playNote(songNote)
   {
      var _loc3_ = this.mPiano.getKey(songNote.note);
      var _loc4_;
      var _loc5_;
      if(songNote.audioOnly)
      {
         if(songNote.noDropDelay)
         {
            this.playKey(songNote.note);
         }
         else
         {
            this.mTimer.setTimer(this.mNoteDropper.DROP_TIME,Delegate.create(this,this.playKey,songNote.note));
         }
      }
      else
      {
         _loc4_ = _loc3_.getPosition();
         _loc5_ = this.mNoteDropper.create(songNote.note,_loc4_.x,_loc3_.getWidth());
      }
   }
   function playKey(note)
   {
      this.mPiano.playKey(note);
   }
   function playNotes(notes)
   {
      var _loc2_ = 0;
      while(_loc2_ < notes.length)
      {
         this.playNote(notes[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
   }
   function songComplete()
   {
      this.dispatchEvent({type:"SongComplete"});
   }
}
