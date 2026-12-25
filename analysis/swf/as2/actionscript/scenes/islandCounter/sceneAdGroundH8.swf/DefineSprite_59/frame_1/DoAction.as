function init()
{
   if(!char.avatar.checkEvent("cf_turnedDay"))
   {
      if(char.avatar.checkEvent("cf_turnedNight"))
      {
         bgVector.nextFrame();
      }
   }
   _root.makeBackground();
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = char._y;
gravity = 1.5;
leftLimit = 0;
rightLimit = 776;
upLimit = 0;
downLimit = 480;
ad = true;
roomName = "Ad Ground Horizontal";
_root.loadSceneChars(0);
