function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandNightWatch/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   gScene = new GiftStore(_root.camera, _root);
}
trace("sGS: Loading SC");
loadSharedContent();
var gScene;
