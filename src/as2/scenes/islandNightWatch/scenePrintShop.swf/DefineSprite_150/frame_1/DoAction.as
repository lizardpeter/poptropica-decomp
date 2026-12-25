function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandNightWatch/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   var _loc2_ = new PrintShop(_root.camera, _root);
}
loadSharedContent();
