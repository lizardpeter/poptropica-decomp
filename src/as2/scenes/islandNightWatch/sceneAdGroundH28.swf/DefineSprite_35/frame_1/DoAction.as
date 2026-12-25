function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandNightWatch/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   var _loc2_ = new AdGroundH28(_root.camera, _root);
}
ad = true;
loadSharedContent();
