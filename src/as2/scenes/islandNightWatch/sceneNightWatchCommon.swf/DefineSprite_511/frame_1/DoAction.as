function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandNightWatch/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   var _loc2_ = new NightWatchCommon(_root.camera, _root);
}
roomName = "NightWatch Common";
loadSharedContent();
