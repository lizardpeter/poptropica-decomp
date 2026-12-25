stop();
loadNum = "items/item" + _parent.Inventory[_parent.cardNum - 1] + ".swf";
_parent.cardNum--;
loader = new MovieClipLoader();
loader.onLoadInit = function()
{
   nextFrame();
};
loader.loadClip(loadNum, container);
