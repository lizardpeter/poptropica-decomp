function init()
{
   flicker._visible = false;
   flicker.stop();
   puzzle.tile0.noOrder = true;
   puzzle.tile1.noOrder = true;
   puzzle.tile8.noOrder = true;
   puzzle.tile9.noOrder = true;
   puzzle.init(this);
   puzzle.doStart();
}
function doWin()
{
   flicker._visible = true;
   flicker.play();
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 30)
      {
         delete onEnterFrame;
         _root.camera.scene.winPuzzle1();
         _root.closePopup();
      }
   };
}
init();
