function init()
{
   flicker._visible = false;
   flicker.stop();
   puzzle.tile3.noOrder = true;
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
         _root.camera.scene.winPuzzle3();
         _root.closePopup();
      }
   };
}
init();
