var mclListener = new Object();
mclListener.onLoadInit = function()
{
   nextFrame();
};
var loader = new MovieClipLoader();
loader.addListener(mclListener);
loader.loadClip("popups/astro_ship.swf", rocketHolder);
