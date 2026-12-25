class PianoGame
{
   static var STAGE_WIDTH = 640;
   static var STAGE_HEIGHT = 480;
   static var mSnoopyHappiness = 0;
   static var mSnoopyMood = 0;
   static var mAccuracy = 0;
   static var SCORE_DISPLAY_ASSET = "accuracyDisplay";
   static var SNOOPY_ASSET = "snoopy";
   static var BACKGROUND_ASSET = "background";
   static var MOOD_CHANGE = 5;
   static var MAX_MOOD = 3;
   static var SNOOPY_X = 30;
   static var SNOOPY_Y = 210;
   static var SNOOPY_SCALE = 20;
   function PianoGame()
   {
   }
   static function init(scope, baseScope) /*: 8 6 7 */
   {
      utils.Logger.setWarningLevel(utils.Logger.ERROR);
      utils.Logger.log("PianoGame :: init : " + scope, utils.Logger.ALL);
      PianoGame.mScope = scope;
      PianoGame.mBaseScope = baseScope;
      PianoGame.mBackgroundContainer = PianoGame.mScope.attachMovie(PianoGame.BACKGROUND_ASSET, PianoGame.BACKGROUND_ASSET, PianoGame.mScope.getNextHighestDepth());
      PianoGame.mUIContainer = PianoGame.mScope.createEmptyMovieClip("uiContainer", PianoGame.mScope.getNextHighestDepth());
      PianoGame.mSnoopyContainer = PianoGame.mScope.attachMovie(PianoGame.SNOOPY_ASSET, PianoGame.SNOOPY_ASSET, PianoGame.mScope.getNextHighestDepth(), {_xscale: PianoGame.SNOOPY_SCALE, _yscale: PianoGame.SNOOPY_SCALE, _x: PianoGame.SNOOPY_X, _y: PianoGame.SNOOPY_Y});
      PianoGame.createKeyboard();
      PianoGame.createNoteDropper();
      PianoGame.createSong();
      PianoGame.setArrow();
      PianoGame.showScoreDisplay();
      _global.setTimeout(Delegate.create(PianoGame, PianoGame.start), 1000);
   }
   static function destroy()
   {
      PianoGame.mPiano.removeEventListener("KeyPressed", PianoGame.pianoKeyPressed);
      PianoGame.mPiano.destroy();
      PianoGame.mPiano = null;
      PianoGame.mNoteDropper.removeEventListener("UpdateScore", PianoGame.updateScoreEvent);
      PianoGame.mNoteDropper.destroy();
      PianoGame.mNoteDropper = null;
      PianoGame.mSong.destroy();
      PianoGame.mSong = null;
      PianoGame.mSnoopyContainer = null;
      PianoGame.mUIContainer = null;
      PianoGame.mBackgroundContainer = null;
      PianoGame.mScoreDisplay = null;
      PianoGame.mSnoopyHappiness = 0;
      PianoGame.mSnoopyMood = 0;
      PianoGame.mAccuracy = 0;
   }
   static function showScoreDisplay()
   {
      PianoGame.mScoreDisplay = PianoGame.mUIContainer.attachMovie(PianoGame.SCORE_DISPLAY_ASSET, PianoGame.SCORE_DISPLAY_ASSET, PianoGame.mUIContainer.getNextHighestDepth());
      PianoGame.mScoreDisplay._y = PianoGame.STAGE_HEIGHT - (PianoGame.mScoreDisplay._height + 20);
      PianoGame.mScoreDisplay._x = 10;
   }
   static function setHand()
   {
      PianoGame.mBaseScope.useArrow();
   }
   static function setArrow()
   {
      PianoGame.mBaseScope.pointer.gotoAndStop("arrow");
   }
   static function setSnoopyPose(level)
   {
      var _loc1_ = "neutral";
      if(level > 0)
      {
         _loc1_ = "happy" + level;
      }
      else if(level < 0)
      {
         _loc1_ = "sad" + -level;
      }
      PianoGame.mSnoopyContainer.gotoAndStop(_loc1_);
   }
   static function updateSnoopyPose(hit)
   {
      if(PianoGame.mAccuracy < 75 && PianoGame.mSnoopyMood > 0)
      {
         PianoGame.mSnoopyHappiness = 0;
         if(PianoGame.mSnoopyMood != 0)
         {
            PianoGame.mSnoopyMood = 0;
            PianoGame.setSnoopyPose(PianoGame.mSnoopyMood);
         }
         return;
      }
      if(hit)
      {
         PianoGame.mSnoopyHappiness++;
      }
      else
      {
         PianoGame.mSnoopyHappiness--;
      }
      trace(PianoGame.mSnoopyHappiness);
      if(PianoGame.mSnoopyHappiness >= PianoGame.MOOD_CHANGE && (PianoGame.mAccuracy > 75 || PianoGame.mSnoopyMood < 0))
      {
         PianoGame.mSnoopyHappiness = 0;
         if(PianoGame.mSnoopyMood < PianoGame.MAX_MOOD)
         {
            PianoGame.mSnoopyMood++;
            PianoGame.setSnoopyPose(PianoGame.mSnoopyMood);
         }
      }
      else if(PianoGame.mSnoopyHappiness <= -PianoGame.MOOD_CHANGE)
      {
         PianoGame.mSnoopyHappiness = 0;
         if(PianoGame.mSnoopyMood > -PianoGame.MAX_MOOD)
         {
            PianoGame.mSnoopyMood--;
            PianoGame.setSnoopyPose(PianoGame.mSnoopyMood);
         }
      }
   }
   static function createKeyboard()
   {
      PianoGame.mPiano = new Piano(PianoGame.mScope);
      PianoGame.mPiano.create(new flash.geom.Point(200, 375));
      PianoGame.mPiano.addEventListener("KeyPressed", Delegate.create(PianoGame, PianoGame.pianoKeyPressed));
   }
   static function createNoteDropper()
   {
      var _loc1_ = PianoGame.mPiano.getPosition();
      PianoGame.mNoteDropper = new NoteDropper(PianoGame.mScope, PianoGame.mPiano, new flash.geom.Point(_loc1_.x, _loc1_.y - 50), PianoGame.mPiano.getWidth(), 40);
      PianoGame.mNoteDropper.setNoteTarget(PianoGame.mBackgroundContainer.noteTarget);
      PianoGame.mNoteDropper.addEventListener("UpdateScore", Delegate.create(PianoGame, PianoGame.updateScoreEvent));
   }
   static function start()
   {
      PianoGame.beginSong();
   }
   static function beginSong()
   {
      PianoGame.setSnoopyPose(0);
      PianoGame.mNoteDropper.reset();
      PianoGame.mSong.playSong();
   }
   static function reStart()
   {
      PianoGame.removeScreen();
      PianoGame.start();
   }
   static function showScreen(screen)
   {
      var _loc1_ = PianoGame.mUIContainer.attachMovie(screen, "uiScreen", PianoGame.mUIContainer.getNextHighestDepth());
      switch(screen)
      {
         case "start":
            _loc1_.start.onRelease = Delegate.create(PianoGame, PianoGame.start);
            break;
         case "win":
            _loc1_.start.onRelease = Delegate.create(PianoGame, PianoGame.reStart);
            break;
         case "lose":
            _loc1_.start.onRelease = Delegate.create(PianoGame, PianoGame.reStart);
            break;
      }
   }
   static function removeScreen()
   {
      PianoGame.mUIContainer.uiScreen.removeMovieClip();
   }
   static function songCompleteEvent(event)
   {
      utils.Logger.log("SONG COMPLETE.  Accuracy : " + PianoGame.mAccuracy, utils.Logger.VERBOSE);
      if(PianoGame.mAccuracy > 75)
      {
         PianoGame.gameWinEvent();
      }
      else
      {
         PianoGame.gameOverEvent();
      }
   }
   static function pianoKeyPressed(event)
   {
      PianoGame.mNoteDropper.checkNote(event.note);
   }
   static function gameWinEvent(e)
   {
      trace("GAME WIN!");
      _global.setTimeout(Delegate.create(PianoGame, PianoGame.endGame, true), 1500);
   }
   static function gameOverEvent(e)
   {
      trace("GAME OVER!");
      _global.setTimeout(Delegate.create(PianoGame, PianoGame.endGame, false), 1500);
   }
   static function updateScoreEvent(event)
   {
      PianoGame.updateSnoopyPose(event.isHit);
      PianoGame.mAccuracy = event.accuracy;
      PianoGame.mScoreDisplay.total._xscale = PianoGame.mAccuracy;
   }
   static function endGame(win)
   {
      PianoGame.destroy();
      if(win)
      {
         PianoGame.mBaseScope.camera.scene.winPianoGame();
      }
      else
      {
         PianoGame.mBaseScope.camera.scene.losePianoGame();
      }
      PianoGame.mScope = null;
      PianoGame.mBaseScope = null;
   }
   static function createSong()
   {
      PianoGame.mSong = new Song(PianoGame.mScope, PianoGame.mPiano, PianoGame.mNoteDropper);
      PianoGame.mSong.addNote(new Note("C", 1), 0.25, true, true);
      PianoGame.mSong.addNote(new Note("E", 1), 0.25, true, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0, true, true);
      PianoGame.mSong.addNote(new Note("E", 1), 0.25, true, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0, true, true);
      PianoGame.mSong.addNote(new Note("G", 0), 0.25, true, true);
      PianoGame.mSong.addNote(new Note("C", 1), 0.25, true, true);
      PianoGame.mSong.addNote(new Note("E", 1), 0.25, true, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0, true, true);
      PianoGame.mSong.addNote(new Note("E", 1), 0.25, true, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0, true, true);
      PianoGame.mSong.addNote(new Note("G", 0), 0.25, true, true);
      PianoGame.mSong.setTimeCounter(0.75);
      PianoGame.mSong.addNote(new Note("E", 2), 0.125);
      PianoGame.mSong.addNote(new Note("F", 2), 0.125);
      PianoGame.mSong.addNote(new Note("G", 2), 0.25);
      PianoGame.mSong.addNote(new Note("G", 2), 0.5);
      PianoGame.mSong.addNote(new Note("A", 2), 0.125);
      PianoGame.mSong.addNote(new Note("B", 2), 0.125);
      PianoGame.mSong.addNote(new Note("C", 3), 0.25);
      PianoGame.mSong.addNote(new Note("E", 3), 0.5);
      PianoGame.mSong.addNote(new Note("E", 3), 0.125);
      PianoGame.mSong.addNote(new Note("D", 3), 0.125);
      PianoGame.mSong.addNote(new Note("C", 3), 0.25);
      PianoGame.mSong.addNote(new Note("A", 2), 0.5);
      PianoGame.mSong.addNote(new Note("C", 3), 0.25);
      PianoGame.mSong.addNote(new Note("G", 2), 0.75);
      PianoGame.mSong.addNote(new Note("E", 2), 0.125);
      PianoGame.mSong.addNote(new Note("F", 2), 0.125);
      PianoGame.mSong.addNote(new Note("G", 2), 0.25);
      PianoGame.mSong.addNote(new Note("G", 2), 0.5);
      PianoGame.mSong.addNote(new Note("A", 2), 0.125);
      PianoGame.mSong.addNote(new Note("B", 2), 0.125);
      PianoGame.mSong.addNote(new Note("C", 3), 0.25);
      PianoGame.mSong.addNote(new Note("E", 3), 0.5);
      PianoGame.mSong.addNote(new Note("B", 2), 0.125);
      PianoGame.mSong.addNote(new Note("C", 3), 0.125);
      PianoGame.mSong.addNote(new Note("D", 3), 0.25);
      PianoGame.mSong.addNote(new Note("A", 2), 0.25);
      PianoGame.mSong.addNote(new Note("B", 2), 0.25);
      PianoGame.mSong.addNote(new Note("C", 3), 0.25);
      PianoGame.mSong.addNote(new Note("D", 3), 0.75);
      PianoGame.mSong.addNote(new Note("G", 2), 0.25);
      PianoGame.mSong.addNote(new Note("G", 2), 0.5);
      PianoGame.mSong.addNote(new Note("A", 2), 0.125);
      PianoGame.mSong.addNote(new Note("B", 2), 0.125);
      PianoGame.mSong.addNote(new Note("C", 3), 0.25);
      PianoGame.mSong.addNote(new Note("E", 3), 0.75);
      PianoGame.mSong.addNote(new Note("F", 3), 0.25);
      PianoGame.mSong.addNote(new Note("C", 3), 0.25);
      PianoGame.mSong.addNote(new Note("C", 3), 0.25);
      PianoGame.mSong.addNote(new Note("D", 3), 0.25);
      PianoGame.mSong.addNote(new Note("E", 3), 0.75);
      PianoGame.mSong.addNote(new Note("C", 3), 0.125);
      PianoGame.mSong.addNote(new Note("D", 3), 0.125);
      PianoGame.mSong.addNote(new Note("E", 3), 0.25);
      PianoGame.mSong.addNote(new Note("E", 3), 0.25);
      PianoGame.mSong.addNote(new Note("E", 3), 0.125);
      PianoGame.mSong.addNote(new Note("C", 3), 0.125);
      PianoGame.mSong.addNote(new Note("D", 3), 0.125);
      PianoGame.mSong.addNote(new Note("C", 3), 0.125);
      PianoGame.mSong.addNote(new Note("A", 2), 0.5);
      PianoGame.mSong.addNote(new Note("G", 2), 0.25);
      PianoGame.mSong.addNote(new Note("C", 3), 0.25);
      PianoGame.mSong.addNote(new Note("E", 3), 0.25);
      PianoGame.mSong.addNote(new Note("C", 3), 0.5);
      PianoGame.mSong.addNote(new Note("D", 3), 0.25);
      PianoGame.mSong.addNote(new Note("C", 3), 1.25);
      PianoGame.mSong.setTimeCounter(0.75);
      PianoGame.mSong.addNote(new Note("C", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("E", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0, true);
      PianoGame.mSong.addNote(new Note("E", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0, true);
      PianoGame.mSong.addNote(new Note("G", 0), 0.25, true);
      PianoGame.mSong.addNote(new Note("C", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("E", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0, true);
      PianoGame.mSong.addNote(new Note("E", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0, true);
      PianoGame.mSong.addNote(new Note("G", 0), 0.25, true);
      PianoGame.mSong.addNote(new Note("E", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("F", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0, true);
      PianoGame.mSong.addNote(new Note("F", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0, true);
      PianoGame.mSong.addNote(new Note("A", 0), 0.25, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("F", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("E", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("D", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("C", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("E", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0, true);
      PianoGame.mSong.addNote(new Note("E", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0, true);
      PianoGame.mSong.addNote(new Note("G", 0), 0.25, true);
      PianoGame.mSong.addNote(new Note("C", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("E", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0, true);
      PianoGame.mSong.addNote(new Note("E", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0, true);
      PianoGame.mSong.addNote(new Note("G", 0), 0.25, true);
      PianoGame.mSong.addNote(new Note("E", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("F", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0, true);
      PianoGame.mSong.addNote(new Note("F", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0, true);
      PianoGame.mSong.addNote(new Note("A", 0), 0.25, true);
      PianoGame.mSong.addNote(new Note("A", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("F", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("E", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("C", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("E", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0, true);
      PianoGame.mSong.addNote(new Note("E", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0, true);
      PianoGame.mSong.addNote(new Note("A", 0), 0.25, true);
      PianoGame.mSong.addNote(new Note("C", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("E", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0, true);
      PianoGame.mSong.addNote(new Note("E", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0, true);
      PianoGame.mSong.addNote(new Note("G", 0), 0.25, true);
      PianoGame.mSong.addNote(new Note("D", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("F", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0, true);
      PianoGame.mSong.addNote(new Note("F", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0, true);
      PianoGame.mSong.addNote(new Note("G", 0), 0.25, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("F", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("E", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("D", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("C", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("E", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0, true);
      PianoGame.mSong.addNote(new Note("F", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0, true);
      PianoGame.mSong.addNote(new Note("A", 0), 0.25, true);
      PianoGame.mSong.addNote(new Note("C", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("F", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0, true);
      PianoGame.mSong.addNote(new Note("E", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0, true);
      PianoGame.mSong.addNote(new Note("G", 0), 0.25, true);
      PianoGame.mSong.addNote(new Note("E", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("F", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0, true);
      PianoGame.mSong.addNote(new Note("F", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0, true);
      PianoGame.mSong.addNote(new Note("G", 0), 0.25, true);
      PianoGame.mSong.addNote(new Note("C", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("F", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0, true);
      PianoGame.mSong.addNote(new Note("E", 1), 0.25, true);
      PianoGame.mSong.addNote(new Note("G", 1), 0, true);
      PianoGame.mSong.addNote(new Note("G", 0), 0.25, true);
      PianoGame.mSong.addNote(new Note("C", 0), 0.25, true);
      PianoGame.mSong.finishSong();
      PianoGame.mSong.addEventListener("SongComplete", Delegate.create(PianoGame, PianoGame.songCompleteEvent));
   }
}
