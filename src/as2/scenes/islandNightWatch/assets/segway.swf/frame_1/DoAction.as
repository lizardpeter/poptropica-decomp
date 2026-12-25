function initChar()
{
   segwayBody.charClip.avatar.loadPartsFromSO();
   segwayBody.charClip.avatar.nextFrame();
   nextFrame();
}
stop();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", segwayBody.charClip);
onEnterFrame = function()
{
   if(segwayBody.charClip.loadingFinished)
   {
      delete onEnterFrame;
      initChar();
   }
};
