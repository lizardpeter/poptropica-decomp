function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandNightWatch/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   mScene = new MattressStore(_root.camera, _root);
}
loadSharedContent();
var mScene;
