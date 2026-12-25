class SteamPipes
{
   static var STAGE_WIDTH = 640;
   static var STAGE_HEIGHT = 480;
   static var mCurrentStage = 0;
   static var WIDTH = 400;
   static var HEIGHT = 400;
   static var GRID_WIDTH = 4;
   static var GRID_HEIGHT = 4;
   static var INIT_X = (SteamPipes.STAGE_WIDTH - SteamPipes.WIDTH) * 0.5 + 2;
   static var INIT_Y = (SteamPipes.STAGE_HEIGHT - SteamPipes.HEIGHT) * 0.5 + 2;
   function SteamPipes()
   {
   }
   static function init(scope, baseScope) /*: 5 4 3 */
   {
      SteamPipes.mScope = scope;
      SteamPipes.mBaseScope = baseScope;
      SteamPipes.mGameContainer = SteamPipes.mScope.createEmptyMovieClip("gameContainer", SteamPipes.mScope.getNextHighestDepth());
      SteamPipes.mUIContainer = SteamPipes.mScope.createEmptyMovieClip("uiContainer", SteamPipes.mScope.getNextHighestDepth());
      SteamPipes.mFastFillButton = SteamPipes.mUIContainer.attachMovie("fastFillButton", "fastFillButton", SteamPipes.mUIContainer.getNextHighestDepth());
      SteamPipes.mFastFillButton._x = SteamPipes.STAGE_WIDTH - (SteamPipes.mFastFillButton._width + 5);
      SteamPipes.mFastFillButton._y = SteamPipes.STAGE_HEIGHT - (SteamPipes.mFastFillButton._height + 150);
      SteamPipes.mFastFillButton.onRollOver = Delegate.create(SteamPipes, SteamPipes.setHand);
      SteamPipes.mFastFillButton.onRollOut = Delegate.create(SteamPipes, SteamPipes.setArrow);
      SteamPipes.mFastFillButton.onRelease = Delegate.create(SteamPipes, SteamPipes.doFastFill);
      SteamPipes.mGameContainer.attachMovie("background", "background", SteamPipes.mGameContainer.getNextHighestDepth());
      SteamPipes.createStages();
      PipeManager.init(SteamPipes.mGameContainer);
      var _loc1_ = SteamPipes.mStages[SteamPipes.mCurrentStage];
      PipeType.setBaseFillRate(_loc1_.fillRate);
      PipeManager.createGrid(new flash.geom.Point(SteamPipes.INIT_X, SteamPipes.INIT_Y), SteamPipes.WIDTH, SteamPipes.HEIGHT, _loc1_.gridWidth, _loc1_.gridHeight);
      PipeManager.addEventListener("gameWin", SteamPipes.gameWinEvent);
      PipeManager.addEventListener("gameOver", SteamPipes.gameOverEvent);
      var _loc2_ = PipeManager.getClip();
      _loc2_.onRollOver = Delegate.create(SteamPipes, SteamPipes.setHand);
      _loc2_.onRollOut = Delegate.create(SteamPipes, SteamPipes.setArrow);
      SteamPipes.setArrow();
      SteamPipes.start();
   }
   static function setHand()
   {
      SteamPipes.mBaseScope.useArrow();
   }
   static function setArrow()
   {
      SteamPipes.mBaseScope.pointer.gotoAndStop("arrow");
   }
   static function start()
   {
      PipeManager.start();
   }
   static function reStart()
   {
      SteamPipes.mFastFillButton.gotoAndStop("ready");
      PipeManager.clearGrid();
      var _loc1_ = SteamPipes.mStages[SteamPipes.mCurrentStage];
      PipeType.setBaseFillRate(_loc1_.fillRate);
      PipeManager.createGrid(new flash.geom.Point(SteamPipes.INIT_X, SteamPipes.INIT_Y), SteamPipes.WIDTH, SteamPipes.HEIGHT, _loc1_.gridWidth, _loc1_.gridHeight);
      SteamPipes.start();
   }
   static function showScreen(screen)
   {
      var _loc1_ = SteamPipes.mUIContainer.attachMovie(screen, "uiScreen", SteamPipes.mUIContainer.getNextHighestDepth());
      switch(screen)
      {
         case "start":
            _loc1_.start.onRelease = Delegate.create(SteamPipes, SteamPipes.start);
            break;
         case "win":
            _loc1_.start.onRelease = Delegate.create(SteamPipes, SteamPipes.reStart);
            break;
         case "lose":
            _loc1_.start.onRelease = Delegate.create(SteamPipes, SteamPipes.reStart);
            break;
      }
   }
   static function removeScreen()
   {
      SteamPipes.mUIContainer.uiScreen.removeMovieClip();
   }
   static function gameWinEvent(e)
   {
      SteamPipes.mCurrentStage++;
      if(SteamPipes.mCurrentStage == SteamPipes.mStages.length)
      {
         SteamPipes.mCurrentStage = 0;
         SteamPipes.cleanUp();
         SteamPipes.mBaseScope.camera.scene.winPipes();
      }
      else
      {
         SteamPipes.reStart();
      }
   }
   static function gameOverEvent(e)
   {
      SteamPipes.cleanUp();
      SteamPipes.mBaseScope.camera.scene.losePipes();
   }
   static function cleanUp()
   {
      PipeManager.destroy();
   }
   static function createStages()
   {
      SteamPipes.mStages = new Array();
      var _loc3_ = new Object();
      var _loc2_ = new Object();
      var _loc1_ = new Object();
      _loc3_.gridWidth = 4;
      _loc3_.gridHeight = 4;
      _loc3_.fillRate = 8;
      _loc2_.gridWidth = 6;
      _loc2_.gridHeight = 6;
      _loc2_.fillRate = 6;
      _loc1_.gridWidth = 8;
      _loc1_.gridHeight = 8;
      _loc1_.fillRate = 4;
      SteamPipes.mStages[0] = _loc3_;
      SteamPipes.mStages[1] = _loc2_;
      SteamPipes.mStages[2] = _loc1_;
   }
   static function doFastFill()
   {
      PipeManager.setFillRate(0.25);
      SteamPipes.mFastFillButton.play();
   }
}
