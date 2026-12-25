function loadHorses(char_cnt)
{
   var numHorses = char_cnt;
   var Horses = new Array();
   var _loc4_ = new MovieClipLoader();
   var _loc3_ = undefined;
   for(var _loc2_ = 1; _loc2_ <= numHorses; _loc2_++)
   {
      _loc3_ = banditHolder["hHolder" + _loc2_].horse;
      Horses.push(_loc3_);
      _loc4_.loadClip("scenes/islandWest/assets/horse.swf", _loc3_);
   }
   this.createEmptyMovieClip("horseLoadCheck", getNextHighestDepth());
   horseLoadCheck.onEnterFrame = function()
   {
      for(var _loc2_ = 0; _loc2_ < Horses.length; _loc2_++)
      {
         if(Horses[_loc2_].loadingFinished)
         {
            Horses[_loc2_].createNPC(0, 0, 0, 0);
            Horses[_loc2_].avatar.nextFrame();
            Horses[_loc2_].nextFrame();
            horseArray.push(Horses[_loc2_]);
            Horses[_loc2_] = null;
            numHorses--;
         }
      }
      if(numHorses == 0)
      {
         delete this.onEnterFrame;
         initHorses();
         nextFrame();
      }
   };
}
function loadHorse()
{
   char.isChar = true;
   delete char.onPress;
   delete char.onRollOver;
   var _loc2_ = new MovieClipLoader();
   _loc2_.loadClip("scenes/islandWest/assets/horse.swf", horse);
   horseLoadCheck.onEnterFrame = function()
   {
      if(horse.loadingFinished)
      {
         delete this.onEnterFrame;
         initHorse();
      }
   };
}
function initHorse()
{
   initHorses();
   horse.createBackPlayer();
   horse.avatar.nextFrame();
   horse.char._visible = true;
   delete horse.onRollOver;
   delete horse.onPress;
   nextFrame();
}
function initChars()
{
}
function initHorses()
{
   horseArray[0].char.avatar.createSpecificParts(0, "undefined", 16703704, 0, "squint", "wwBanditGirl", "snootyLady", "wwBanditGirl", 1, "wwBanditGirl", "wwBanditGirl", 1, "wwFrontGun", "wwBanditGirl", "wwBanditGirl");
   horseArray[0].char.avatar.setParts();
   horseArray[0].setHorseLook(0, 0, 4);
   horseArray[0].action("run");
   horseArray[1].char.avatar.createSpecificParts(1, "undefined", 13806194, 4210493, "casual", "wwGSEvil", "wwGSEvil", "wwGSEvil", "wwMarshal", "wwGSEvil", "wwGSEvil", 1, "wwFrontGun", "wwGSEvil", "wwGSEvil");
   horseArray[1].char.avatar.setParts();
   horseArray[1].setHorseLook(0, 0, 6);
   horseArray[1].action("run");
   horseArray[2].char.avatar.createSpecificParts(1, "undefined", 16703704, 15162414, "squint", "prisoner4", "MaintenanceMan", 1, "wwPrisoner", "wwCattledriver", "wwPonyExpress", 1, "wwFrontGun", "wwPrisoner", 1);
   horseArray[2].char.avatar.setParts();
   horseArray[2].setHorseLook(0, 0, 4);
   horseArray[2].action("run");
   horseArray[3].char.avatar.createSpecificParts(1, "undefined", 16432566, 9837596, "squint", "yogosBucks", "shadowScar", "wwMustachioB", "wwMustachioB", "wwMustachioB", "wwMustachioB", 1, "wwFrontGun", "wwMustachioB", "wwMustachioB");
   horseArray[3].char.avatar.setParts();
   horseArray[3].setHorseLook(0, 0, 3);
   horseArray[3].action("run");
   horseArray[4].char.avatar.createSpecificParts(1, "norm", 13806194, 4470824, "squint", "shark", "goatScar", 1, "wwMexBandiit", "wwPonyExpress", "wwPonyExpress", 1, "wwFrontGun", "wwMexBandit", "wwDeputy");
   horseArray[4].char.avatar.setParts();
   horseArray[4].setHorseLook(0, 0, 5);
   horseArray[4].action("run");
}
stop();
_root.useArrow();
_root.pointer.gotoAndStop("arrow");
var char = player;
var horseArray = new Array();
_root.makeBitmap(train.art.bgVector, null, train.art.bg, train.art.bgVector._width - 2, train.art.bgVector._height, true, 0, 1);
_root.makeBitmap(bg1.bgVector, null, bg1.bg, 2960, 480, true, 0, 1);
_root.makeBitmap(bg2.bgVector, null, bg2.bg, 2960, 480, true, 0, 1);
train._visible = false;
bg1._visible = false;
bg2._visible = false;
this.attachMovie("TitleCard", "titleCard", 2000);
titleCard._y = -500;
titleCard._visible = false;
titleCard.start_btn._alpha = 100;
this.attachMovie("winSign", "winSign", 2001);
winSign._y = -500;
this.attachMovie("lostSign", "lostSign", 2002);
lostSign._y = -500;
this.attachMovie("gameBlock", "gameBlock", 1900);
gameBlock._alpha = 0;
onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      delete this.onEnterFrame;
      initChars();
      loadHorses(5);
   }
};
