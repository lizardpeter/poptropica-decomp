function playMusic()
{
   var music = new Sound();
   music.onSoundComplete = playMusic;
   music.loadSound("externalAssets/audio/haunted_house.mp3", false);
   music.onLoad = function(success)
   {
      if(success)
      {
         music.start();
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   playMusic();
}
function init2()
{
}
baseGround = char._y;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = 1000;
upLimit = sizeGuide._y;
downLimit = 830;
sizeGuide._visible = false;
roomName = "Ad Ground Dead End";
ad = true;
_root.makeBackground();
if(bdVector)
{
   _root.makeBackdrop();
}
if(fgVector)
{
   _root.makeForeground();
}
_root.loadSceneChars(0);
