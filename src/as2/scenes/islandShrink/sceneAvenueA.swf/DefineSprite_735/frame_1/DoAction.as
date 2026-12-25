function loadCar()
{
   if(car == undefined)
   {
      createEmptyMovieClip("car", getNextHighestDepth());
      if(fg)
      {
         car.swapDepths(fg);
      }
   }
   car.loadMovie("scenes/islandShrink/assets/car.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(300, 300, 0, 0, "specific", 1, "norm", 16639670, 4470824, "casual", "leo", 1, "realityTeen", "hades2", "patron1", "jefferson", 1, 1, 1, "SRdad");
   char1.avatar.nextFrame();
   char2.createNPC(200, 200, 0, 0, "specific", 0, "norm", 13806194, 4470824, "casual", "skullChinaMerch", "wwSaloonGirl", 1, "sponsorCityGirl", "barPatron2", "SRneighbor02", 1, 1, 1, 1);
   char2.avatar.nextFrame();
   char3.createNPC(80, 80, 0, 0, "specific", 1, null, 16750899, 16750899, "squint", "cat", 1, "cat", "cat", "bare", "bare", "cat", 1);
   char3.avatar.nextFrame();
   char3._xscale = char3._yscale = char3.charScale = 70;
   delete char3.onRollOver;
   delete char3.onPress;
   _root.nextFrame();
}
function init()
{
   if(char.avatar.checkItem(medalNum))
   {
      setEnd();
   }
   else if(char.avatar.checkEvent("shrink_gotAddress"))
   {
      setHaveAddress();
   }
   else
   {
      setStart();
   }
   if(char.avatar.FunBrain_so.data.ShrinkCatInBathroom)
   {
      char3._visible = false;
   }
}
function init2()
{
}
function setStart()
{
   apartmentExit._visible = false;
   char1.interaction = "phrase";
   char1.talkyText = "If you're trying to find\nthe science fair, it's\nover at the school.";
   char2.interaction = "phrase";
   char2.talkyText = "The science fair should\nbe awesome this year!";
}
function setHaveAddress()
{
   char1.interaction = "chat";
   char1.q3 = "Have you seen C.J.?";
   char1.a3 = "I've been out here all day.\nI saw C.J. leave, but never\nsaw her come back.";
   char2.interaction = "chat";
   char2.q3 = "Is C.J. in her apartment?";
   char2.a3 = "I thought I saw someone in\nC.J.'s apartment earlier,\nbut when I knocked on the\ndoor, no one answered!";
}
function setEnd()
{
   apartmentExit._visible = false;
   char1.interaction = "phrase";
   char1.talkyText = "I hear there's an amazing new\nproject at the science fair!";
   char2.interaction = "phrase";
   char2.talkyText = "Glad to hear that\nC.J. is ok!";
}
baseGround = 1145;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Avenue A";
roomNo = 470;
morseKeyNum = 320;
thumbDriveNum = 321;
diaryPageNum = 322;
blankPaperNum = 323;
screwdriverNum = 324;
remoteNum = 325;
diaryKeyNum = 326;
pencilNum = 327;
shoeBoxNum = 328;
batteryNum = 329;
medalNum = 1020;
_root.makeBackdrop();
_root.makeBackground();
char3.isCreature = true;
_root.loadSceneChars(3);
