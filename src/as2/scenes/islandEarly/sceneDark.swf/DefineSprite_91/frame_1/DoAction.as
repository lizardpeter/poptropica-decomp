function init()
{
   char.avatar.hideObtainedItems();
   if(char.avatar.checkItem(4))
   {
      lighted = true;
   }
   if(lighted)
   {
      black._visible = false;
      ground1.id = null;
      char.avatar.itemFrame = 2;
      char.avatar.setParts();
   }
   else
   {
      black._visible = true;
      ground1.id = "hit";
      light._visible = false;
      fg._visible = false;
      rope1.id = null;
      rope2.id = null;
      rope3.id = null;
      char.avatar.skinColor = "0x000000";
      char.avatar.lineColor = "0x000000";
      char.avatar.head.mouth._visible = false;
      char.avatar.setParts();
      setBlack = new Color(char.avatar.hair);
      setBlack.setRGB(0);
      setBlack = new Color(char.avatar.body.shirt);
      setBlack.setRGB(0);
      setBlack = new Color(char.avatar.body.pants);
      setBlack.setRGB(0);
      setBlack = new Color(char.avatar.pack);
      setBlack.setRGB(0);
      setBlack = new Color(char.avatar.item);
      setBlack.setRGB(0);
      setBlack = new Color(char.avatar.head.marks);
      setBlack.setRGB(0);
      setBlack = new Color(char.avatar.head.mouth);
      setBlack.setRGB(0);
      setBlack = new Color(char.avatar.head.facial);
      setBlack.setRGB(0);
      setBlack = new Color(char.avatar.body.overshirt);
      setBlack.setRGB(0);
      setBlack = new Color(char.avatar.body.overpants);
      setBlack.setRGB(0);
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 2156;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2400;
upLimit = 0;
downLimit = 2200;
roomName = "Dark Room";
roomNo = 6;
hasItems = false;
light.swapDepths(1000);
_root.makeBackground();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
this.createEmptyMovieClip("loadCheck", 1);
loadCheck.onEnterFrame = function()
{
   if(char.loadingFinished)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
};
