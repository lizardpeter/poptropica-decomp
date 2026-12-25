function startup()
{
   trace("Starting");
   Stage.scaleMode = "noScale";
   Stage.align = "TL";
   fscommand("allowscale","false");
}
function initPreLoad()
{
   var _loc3_;
   if(_root != this)
   {
      stop();
      _loc3_ = new MovieClipLoader();
      _loc3_.loadClip("char.swf",char);
      onEnterFrame = function()
      {
         if(char.loadingFinished && this._framesloaded >= this._totalframes)
         {
            delete onEnterFrame;
            initChar();
         }
      };
   }
}
function initChar()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   trace("holeTarget:" + holeTarget);
   char.clickClipTarget(holeTarget);
   speakTarget.targetFunction = function()
   {
   };
   play();
}
function initInstructions()
{
   trace("initInstructions");
   info_mc.onPress = function()
   {
      trace("info_mc.onpress");
      play();
   };
   _root.useArrow();
}
function initGame()
{
   _global.gGame = new KappaGame(_root,this);
   _global.gGame.initGame();
}
function initWinScreen()
{
   win_mc.close_btn.onRelease = _root.popupClose.btnClose.onRelease;
   _root.camera.scene.kappaCaught();
}
startUp();
initPreLoad();
