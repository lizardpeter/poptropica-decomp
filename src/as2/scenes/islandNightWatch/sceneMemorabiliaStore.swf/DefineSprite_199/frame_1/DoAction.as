function loadSharedContent()
{
   this.createEmptyMovieClip("sharedContent", this.getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandNightWatch/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   var _loc2_ = new MemorabiliaStore(_root.camera, _root);
}
loadSharedContent();
