function init()
{
   if(char.avatar.checkItem(6))
   {
      havePig = true;
   }
   if(char.avatar.checkItem(1))
   {
      haveBucket = true;
   }
   if(char.avatar.checkItem(3))
   {
      haveFlag = true;
   }
   pig._visible = false;
   bucket._visible = false;
   flag._visible = false;
   ship._visible = false;
   settler6._visible = false;
   i = 1;
   while(i <= 3)
   {
      this["shipHit" + i].id = null;
      i++;
   }
   if(char.avatar.checkEvent("returnPig"))
   {
      settler3.completed = true;
      pig._visible = true;
      pig.play();
   }
   if(char.avatar.checkEvent("returnBucket"))
   {
      settler4.completed = true;
      bucket._visible = true;
   }
   if(char.avatar.checkEvent("returnFlag"))
   {
      settler5.completed = true;
      flag._visible = true;
      checkShip();
   }
   if(char.avatar.checkItem(1001))
   {
      settler6.talkyText = "Thanks for your help!";
   }
   else
   {
      settler6.sayFunction = function()
      {
         item = 1001;
         char.avatar.getItem(item);
         _root.pickedItem = item;
         char.avatar.completeEvent("gotItem_medal_early");
         _root.popup("congrats.swf");
         settler6.sayFunction = null;
         settler6.talkyText = "Thanks for your help!";
      };
   }
}
function checkShip()
{
   if(settler3.completed && settler4.completed && settler5.completed)
   {
      settler2.completed = true;
      flag._visible = true;
      flag.play();
      ship._visible = true;
      settler6._visible = true;
      i = 1;
      while(i <= 3)
      {
         this["shipHit" + i].id = "hit";
         i++;
      }
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1100;
gravity = 1.5;
leftLimit = 0;
rightLimit = 4000;
upLimit = 0;
downLimit = 850;
roomName = "Early Poptropica";
roomNo = 5;
hasItems = false;
_root.makeBackground();
_root.makeBackdrop();
var loader = new MovieClipLoader();
loader.loadClip("char.swf",char);
this.createEmptyMovieClip("loadCheck",1);
loadCheck.onEnterFrame = function()
{
   if(char.loadingFinished)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
};
