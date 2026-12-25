function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, 1, 16703704, 16106581, "open", "wkolmale", 1, 1, "wkolmale", "wkolmale", 1, 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 0, 1, 16441545, 5320220, "casual", 333, "beautymark", 1, "wkmsteavee", "wkmsteavee", "hero3", 1, 1, "wkmsteavee", 1);
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 1, 1, 16703704, 2104328, "open", "wwGSEvil", "mthscaredsumo", 1, "wkteavee01", "wkteavee01", "gasdude", "wkteavee01", 1, "wkteavee01", "wkteavee01");
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 1, 1, 16703704, 2104328, "open", "wwGSEvil", "mthscaredsumo", 1, "wkteavee01", "wkteavee01", "gasdude", "wkteavee01", 1, "wkteavee01", "wkteavee01");
   char4.avatar.nextFrame();
   char5.createNPC(0, 0, 0, 0, "specific", 0, 1, 16703704, 16113531, "open", "steamSully", 1, 1, "wkolfemale", "wkolfemale", 1, 1, 1, 1, 1);
   char5.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   char1._xscale = char1._yscale = char1.charScale = 50;
   char4._xscale = char4._yscale = char4.charScale = 50;
   char5._xscale = char5._yscale = char5.charScale = 50;
   char2._xscale = -100;
   char3._xscale = 100;
   char3._yscale = 120;
   if(char.avatar.checkEvent("charlie_rescuedMike"))
   {
      setupMikeRescued();
   }
   else if(char.avatar.checkEvent("charlie_mikeTakenAway"))
   {
      setupMikeHanging();
   }
   else
   {
      setupMikeNotHereYet();
   }
}
function init2()
{
}
function setupMikeRescued()
{
   char1.interaction = "phrase";
   char1.talkyText = "Well done!";
   char5.interaction = "phrase";
   char5.talkyText = "Good work!";
   char2._visible = char3._visible = char4._visible = false;
   delete char2.onRollOver;
   delete char2.onPress;
   delete char3.onRollOver;
   delete char3.onPress;
   delete char4.onRollOver;
   delete char4.onPress;
}
function setupMikeHanging()
{
   char3._visible = false;
   savedOnEnterFrame = char3.onEnterFrame;
   savedOnRollOver = char3.onRollOver;
   savedOnPress = char3.onPress;
   delete char3.onEnterFrame;
   delete char3.onRollOver;
   delete char3.onPress;
   char2.interaction = "phrase";
   char2.talkyText = "Someone get mike\nout of there!";
   char4.onPress = function()
   {
      _root.manualSay(char4, "What are they doing to me?");
   };
   char4.interaction = "phrase";
   char4.talkyText = "What are they doing to me?";
   char5.interaction = "phrase";
   char5.talkyText = "I think he looks\nbetter small...";
   char1.interaction = "chat";
   char1.q1 = "How did he get up there?";
   char1.a1 = "We hung him up\nby his belts.";
   char1.q2 = "Why did you put\nhim up there?";
   char1.a2 = "We think with luck,\nwe can stretch him back\nout to normal size.";
   char1.q3 = "Is there anything\nI can do?";
   char1.a3 = "Step up to the monitor\nand give it a try.\nWhat can it hurt?";
   char1.askFunction3 = setupMonitor;
}
function setupMonitor()
{
   monitor.onRollOver = _root.useArrow;
   monitor.onPress = function()
   {
      char.clickClipTarget(charTarg);
      charTarg.targetFunction = function()
      {
         _root.popup("Charlie/bubblegumMachine.swf", true, true);
      };
   };
}
function winSaveMike()
{
   var wait = 0;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 30)
      {
         _root.takeClick._visible = true;
         char4._visible = false;
         delete char4.onPress;
         delete char4.onRollOver;
         char3._visible = true;
         char3.onEnterFrame = savedOnEnterFrame;
         char3.onRollOver = savedOnRollOver;
         char3.onPress = savedOnPress;
         delete monitor.onRollOver;
         delete monitor.onPress;
         _root.closePopup();
         runMikeSaved();
         delete this.onEnterFrame;
      }
   };
}
function runMikeSaved()
{
   char.avatar.completeEvent("charlie_rescuedMike");
   char2.clickClipTarget(momTarg);
   char2.reachedTargetFunction = function()
   {
      _root.manualSay(char2, "Mike, are you all\nright? You look a\nlittle funny...");
      char2.sayFunction = function()
      {
         _root.manualSay(char3, "I think so. Let's\nget out of here.");
         char3.sayFunction = function()
         {
            momTarg._x = 1300;
            char2.reachedTargetFunction = function()
            {
               setupMikeRescued();
               _root.takeClick._visible = false;
            };
            char2.clickClipTarget(momTarg);
            char3.clickClipTarget(momTarg);
            delete this.sayFunction;
         };
         delete this.sayFunction;
      };
      delete this.reachedTargetFunction;
   };
}
function setupMikeNotHereYet()
{
   char1.interaction = "phrase";
   char1.talkyText = "Bubblegum... mmm...";
   char2._visible = char3._visible = char4._visible = char5._visible = false;
   delete char2.onRollOver;
   delete char2.onPress;
   delete char3.onRollOver;
   delete char3.onPress;
   delete char4.onRollOver;
   delete char4.onPress;
   delete char5.onRollOver;
   delete char5.onPress;
}
baseGround = 604;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Bubblegum Room";
roomNo = 729;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
var savedOnEnterFrame;
var savedOnRollOver;
var savedOnPress;
_root.loadSceneChars(5);
