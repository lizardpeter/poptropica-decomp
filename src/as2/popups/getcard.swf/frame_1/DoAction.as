stop();
var loader = new MovieClipLoader();
this.onLoadInit = function()
{
   play();
};
if(_root.pickedItem == undefined)
{
   _root.unPauseGame();
   this.removeMovieClip();
}
loader.addListener(this);
loader.loadClip("items/item" + _root.pickedItem + ".swf", card);
bg.onRollOver = function()
{
};
bg.useHandCursor = false;
