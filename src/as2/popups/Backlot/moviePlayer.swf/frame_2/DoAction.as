var duration = 100;
var nc = new NetConnection();
nc.connect(null);
var ns = new NetStream(nc);
finalMovie.attachVideo(ns);
var currentMovie = 0;
var sawMovie = false;
if(_root.camera.scene.char.avatar.checkEvent("backlot_sawMovie"))
{
   sawMovie = true;
   currentMovie = 1;
}
else
{
   currentMovie = _root.camera.scene.gScene.currentMovie;
}
ns.play("scenes/islandBacklot/assets/finalMovie" + currentMovie + ".flv");
ns.onStatus = function(infoObject)
{
   for(var _loc3_ in infoObject)
   {
   }
   if(_loc3_ == "code" && infoObject[_loc3_] == "NetStream.Buffer.Empty")
   {
      if(Math.abs(duration - this.time) < 1)
      {
         if(!sawMovie)
         {
            _root.camera.scene.finishMovie();
         }
         else if(currentMovie < 4)
         {
            currentMovie++;
            ns.play("scenes/islandBacklot/assets/finalMovie" + currentMovie + ".flv");
         }
         else
         {
            _root.camera.scene.finishMovieAgain();
         }
      }
      else
      {
      }
   }
};
ns.onMetaData = function(infoObject)
{
   for(var _loc2_ in infoObject)
   {
      if(_loc2_ == "duration")
      {
         duration = infoObject[_loc2_];
      }
   }
};
bg.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("loading");
};
