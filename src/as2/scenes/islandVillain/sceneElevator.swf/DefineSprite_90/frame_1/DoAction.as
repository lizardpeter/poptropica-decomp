function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandVillain/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, norm, 16769649, 16747718, "squint", "prisoner5", "bangs1", 1, "prisoner5", "prisoner1", 4, 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char8.createNPC(0, 90, 0, 0, "specific", 0, "undefined", 16506827, 13792656, "casual", "gretchen", "gretchen", "gretchen", "Gretchen", "gretchen", 1, 1, 1, 1, 1);
   char8.avatar.nextFrame();
   char2.createNPC(0, 100, 0, 0, "specific", 1, norm, 16046256, 8280105, "squint", "prisoner4", "handlebar", 1, "prisoner4", "prisoner1", 1, 1, 1, 1, 1);
   char2.avatar.nextFrame();
   char6.createNPC(100, 0, 0, 0, "specific", 1, "undefined", 16432566, 9837596, "squint", "yogosBucks", "shadowScar", "wwMustachioB", "wwMustachioB", "wwMustachioB", "wwMustachioB", 1, 1, "wwMustachioB", "wwMustachioB");
   char6.avatar.nextFrame();
   char3.createNPC(100, 100, 0, 0, "specific", 1, norm, 14851698, 15383296, "squint", "prisoner3", "shadowScar", 1, "prisoner3", "prisoner1", 1, 1, 1, 1, 1);
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 1, norm, 16769649, 13469445, "mean", "prisoner1", "goatScar", "prisoner1", "prisoner1", "prisoner1", 1, 1, 1, 1, 1);
   char4.avatar.nextFrame();
   char7.createNPC(20, 70, 0, 0, "specific", 1, "undefined", 13806194, 4470824, "open", 14, 1, "SRsilva", "SRsilva", "SRsilva", "frenchman", 1, 1, 1, 1);
   char7.avatar.nextFrame();
   char5.createNPC(100, 100, 0, 0, "specific", 0, norm, 15395562, 0, "squint", "prisoner2", "beautymark", 1, "prisoner2", "prisoner1", 4, 1, 1, 1, 1);
   char5.avatar.nextFrame();
   char9.createNPC(100, 100, 0, 0, "specific", 1, 1, 16441545, 10066329, "squint", 131, "mustache2", 1, "mtcleveland", "securityguard1", "securityguard1", 1, 1, "securityguard1", "securityguard1");
   char9.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   if(char.avatar.checkEvent("villain_day2Complete"))
   {
      char1._visible = false;
      delete char1.onRollOver;
      delete char1.onPress;
      char2._visible = false;
      delete char2.onRollOver;
      delete char2.onPress;
      char3._visible = false;
      delete char3.onRollOver;
      delete char3.onPress;
      char4._visible = false;
      delete char4.onRollOver;
      delete char4.onPress;
      char5._visible = false;
      delete char5.onRollOver;
      delete char5.onPress;
      char6._visible = false;
      delete char6.onRollOver;
      delete char6.onPress;
      char7._visible = false;
      delete char7.onRollOver;
      delete char7.onPress;
      char8._visible = false;
      delete char8.onRollOver;
      delete char8.onPress;
      char9._visible = false;
      delete char9.onRollOver;
      delete char9.onPress;
   }
   else if(char.avatar.checkEvent("villain_day2Start"))
   {
      char9.interaction = "phrase";
      char9.onPress = sayPhrase;
      char9.talkyText = "Get me out of here!";
      char1._visible = false;
      delete char1.onRollOver;
      delete char1.onPress;
      char2._visible = false;
      delete char2.onRollOver;
      delete char2.onPress;
      char3._visible = false;
      delete char3.onRollOver;
      delete char3.onPress;
      char4._visible = false;
      delete char4.onRollOver;
      delete char4.onPress;
      char5._visible = false;
      delete char5.onRollOver;
      delete char5.onPress;
      char6._visible = false;
      delete char6.onRollOver;
      delete char6.onPress;
      char7._visible = false;
      delete char7.onRollOver;
      delete char7.onPress;
      char8._visible = false;
      delete char8.onRollOver;
      delete char8.onPress;
   }
   else
   {
      char9._visible = false;
      delete char9.onRollOver;
      delete char9.onPress;
      char7._xscale = char7._yscale = char7.charScale = 30;
      char7.avatar.hit._xscale *= 2;
      char7.avatar.hit._yscale *= 2;
      char7.talkHeight = 40;
      char1.action("sit");
      char4.action("sit");
      char1._rotation -= 8;
      char4._rotation += 5;
      char1._xscale = -100;
      char1.interaction = char2.interaction = char3.interaction = char4.interaction = char5.interaction = char6.interaction = char7.interaction = char8.interaction = "phrase";
      char1.onPress = char2.onPress = char3.onPress = char4.onPress = char5.onPress = char6.onPress = char7.onPress = char8.onPress = sayPhrase;
      char1.talkyText = "At least I got a view...";
      char2.talkyText = "There's got to\nbe a way out!";
      char3.talkyText = "Row, Row, Row your boat...";
      char4.talkyText = "Every day the same slop...";
      char5.talkyText = "What I would give for\na decent wardrobe...";
      char6.talkyText = "When I get my hands\non that warden...";
      char7.talkyText = "When I was young,\nI wanted to be a fireman...";
      char8.talkyText = "This place is filled\nwith wierdos.";
   }
   char.setMask(elevatorMask);
   if(char._y < 1000)
   {
      goingUp = false;
      elevator._y = 147;
      cHit._y = elevator._y - 121;
      wHit1._y = wHit2._y = elevator._y;
      floorPlat._y = elevator._y + 80;
      elevatorMask._y = elevator._y;
   }
   if(goingUp)
   {
      this.onEnterFrame = moveElevatorUp;
   }
   else
   {
      this.onEnterFrame = moveElevatorDown;
   }
}
function init2()
{
}
function moveElevatorUp()
{
   elevator._y -= 3;
   cHit._y = elevator._y - 121;
   wHit1._y = wHit2._y = elevator._y;
   floorPlat._y = elevator._y + 80;
   elevatorMask._y = elevator._y;
   if(elevator._y < 178)
   {
      if(char.avatar.checkItem(medallionNum))
      {
         char.loadScene("PrisonLabDamaged", 295, 535, "Villain");
      }
      else
      {
         char.loadScene("PrisonLab", 295, 535, "Villain");
      }
      delete this.onEnterFrame;
   }
}
function moveElevatorDown()
{
   elevator._y += 3;
   cHit._y = elevator._y - 121;
   wHit1._y = wHit2._y = elevator._y;
   floorPlat._y = elevator._y + 80;
   elevatorMask._y = elevator._y;
   if(elevator._y > 1597)
   {
      char.loadScene("PrisonGuardRoom", 1005, 460, "Villain");
      delete this.onEnterFrame;
   }
}
function sayPhrase()
{
   _root.manualSay(this, this.talkyText);
   if(this == char1 || this == char4)
   {
      this.action("sitstart");
   }
}
baseGround = 1727;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Elevator";
roomNo = 692;
medallionNum = 1030;
tridentNum = 480;
turpentineNum = 481;
emptySprayerNum = 482;
fullSprayerNum = 483;
shrinkingPotionNum = 484;
crystalKeyNum = 485;
walkieTalkieNum = 486;
diamondDrillNum = 487;
stopWatchNum = 488;
astrolabeNum = 489;
modelShipNum = 490;
paintBrushNum = 491;
goldenCarrotNum = 492;
overrideCodesNum = 493;
var goingUp = true;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(9);
