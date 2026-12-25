stop();
var loader = new MovieClipLoader();
var listener = new Object();
listener.onLoadInit = function()
{
   nextFrame();
   listener.onLoadInit = null;
};
loader.addListener(listener);
createEmptyMovieClip("preloadTile", getNextHighestDepth());
loader.loadClip("scenes/islandWimpy/assets/PaperTile.jpg", preloadTile);
