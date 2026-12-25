class SteamPipes
{
   static var mBaseScope;
   static var mFastFillButton;
   static var mGameContainer;
   static var mScope;
   static var mStages;
   static var mUIContainer;
   static var STAGE_WIDTH = 640;
   static var STAGE_HEIGHT = 480;
   static var mCurrentStage = 0;
   static var WIDTH = 400;
   static var HEIGHT = 400;
   static var GRID_WIDTH = 4;
   static var GRID_HEIGHT = 4;
   static var INIT_X = (STAGE_WIDTH - WIDTH) * 0.5 + 2;
   static var INIT_Y = (STAGE_HEIGHT - HEIGHT) * 0.5 + 2;
   function SteamPipes()
   {
   }
   static function init(scope, baseScope)
   {
      mScope = scope;
      mBaseScope = baseScope;
      mGameContainer = mScope.createEmptyMovieClip("gameContainer",mScope.getNextHighestDepth());
      mUIContainer = mScope.createEmptyMovieClip("uiContainer",mScope.getNextHighestDepth());
      mFastFillButton = mUIContainer.attachMovie("fastFillButton","fastFillButton",mUIContainer.getNextHighestDepth());
      mFastFillButton._x = STAGE_WIDTH - (mFastFillButton._width + 5);
      mFastFillButton._y = STAGE_HEIGHT - (mFastFillButton._height + 150);
      mFastFillButton.onRollOver = Delegate.create(SteamPipes,setHand);
      mFastFillButton.onRollOut = Delegate.create(SteamPipes,setArrow);
      mFastFillButton.onRelease = Delegate.create(SteamPipes,doFastFill);
      mGameContainer.attachMovie("background","background",mGameContainer.getNextHighestDepth());
      createStages();
      PipeManager.init(mGameContainer);
      var _loc1_ = mStages[mCurrentStage];
      PipeType.setBaseFillRate(_loc1_.fillRate);
      PipeManager.createGrid(new flash.geom.Point(INIT_X,INIT_Y),WIDTH,HEIGHT,_loc1_.gridWidth,_loc1_.gridHeight);
      PipeManager.addEventListener("gameWin",gameWinEvent);
      PipeManager.addEventListener("gameOver",gameOverEvent);
      var _loc2_ = PipeManager.getClip();
      _loc2_.onRollOver = Delegate.create(SteamPipes,setHand);
      _loc2_.onRollOut = Delegate.create(SteamPipes,setArrow);
      setArrow();
      start();
   }
   static function setHand()
   {
      mBaseScope.useArrow();
   }
   static function setArrow()
   {
      mBaseScope.pointer.gotoAndStop("arrow");
   }
   static function start()
   {
      PipeManager.start();
   }
   static function reStart()
   {
      mFastFillButton.gotoAndStop("ready");
      PipeManager.clearGrid();
      var _loc1_ = mStages[mCurrentStage];
      PipeType.setBaseFillRate(_loc1_.fillRate);
      PipeManager.createGrid(new flash.geom.Point(INIT_X,INIT_Y),WIDTH,HEIGHT,_loc1_.gridWidth,_loc1_.gridHeight);
      start();
   }
   static function showScreen(screen)
   {
      var _loc1_ = mUIContainer.attachMovie(screen,"uiScreen",mUIContainer.getNextHighestDepth());
      switch(screen)
      {
         case "start":
            _loc1_.start.onRelease = Delegate.create(SteamPipes,start);
            break;
         case "win":
            _loc1_.start.onRelease = Delegate.create(SteamPipes,reStart);
            break;
         case "lose":
            _loc1_.start.onRelease = Delegate.create(SteamPipes,reStart);
         default:
            return;
      }
   }
   static function removeScreen()
   {
      mUIContainer.uiScreen.removeMovieClip();
   }
   static function gameWinEvent(e)
   {
      mCurrentStage++;
      if(mCurrentStage == mStages.length)
      {
         mCurrentStage = 0;
         cleanUp();
         mBaseScope.camera.scene.winPipes();
      }
      else
      {
         reStart();
      }
   }
   static function gameOverEvent(e)
   {
      cleanUp();
      mBaseScope.camera.scene.losePipes();
   }
   static function cleanUp()
   {
      PipeManager.destroy();
   }
   static function createStages()
   {
      mStages = new Array();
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
      mStages[0] = _loc3_;
      mStages[1] = _loc2_;
      mStages[2] = _loc1_;
   }
   static function doFastFill()
   {
      PipeManager.setFillRate(0.25);
      mFastFillButton.play();
   }
}
