function fire()
{
   cameraFlash._alpha = 100;
   onEnterFrame = doFlash;
}
function doFlash()
{
   cameraFlash._alpha += -10;
   if(cameraFlash._alpha <= 0)
   {
      cameraFlash._alpha = 0;
   }
}
stop();
cameraFlash._alpha = 0;
