function CharIntoBat()
{
   _root.navBar.btnInventory._visible = false;
   _root.navBar.btnWardrobe._visible = false;
   char._visible = false;
   char.Static = true;
   charOEF = char.onEnterFrame;
   delete char.onEnterFrame;
   charBat = attachMovie("PlayerBat", "pBat", this.getNextHighestDepth());
   charBat.Init(char);
   savedOR = scene.bg.onRollOver;
   savedOP = scene.bg.onPress;
   savedOL = scene.bg.onRelease;
   scene.bg.onRollOver = function()
   {
      _root.pointer.gotoAndStop("target");
   };
   scene.bg.onRelease = function()
   {
      charBat.mouseDown = false;
   };
   scene.bg.onPress = function()
   {
      if(charBat.exiting == true)
      {
         charBat.RegainControl();
         charBat.exiting = false;
      }
      charBat.mouseDown = true;
   };
   InitItems();
}
function BatIntoChar()
{
   char._x = charBat._x;
   char._y = charBat._y;
   _root.navBar.btnInventory._visible = true;
   _root.navBar.btnWardrobe._visible = true;
   char._visible = true;
   charBat._visible = false;
   char.Static = false;
   char.onEnterFrame = charOEF;
   scene.bg.onRollOver = savedOR;
   scene.bg.onPress = savedOP;
   scene.bg.onRelease = savedOL;
}
function ExitBat($target)
{
   charBat.LoseControl();
   charBat.FlyToExit($target);
}
function InitItems()
{
   function movieLoaded(mc)
   {
      _root.trc("mc: " + mc);
      day2items = mc;
      loader.removeListener(listener);
      delete loader;
      delete this.onLoadInit;
      if(scene.char.avatar.checkEvent("vampire_day2GotWolfsbane"))
      {
         day2items.wolfsbane._visible = true;
         neededItems++;
      }
      if(scene.char.avatar.checkEvent("vampire_day2GotGarlic"))
      {
         day2items.garlic._visible = true;
         neededItems++;
      }
      if(scene.char.avatar.checkEvent("vampire_day2GotMandrake"))
      {
         day2items.mandrake._visible = true;
         neededItems++;
      }
      _root.trc("NEEDED ITEMS: " + neededItems);
      if(neededItems >= 3)
      {
         CheckIfLaboratory();
      }
   }
   itemsHolder = _root.createEmptyMovieClip("itemsHolder", _root.popupBackDepth - 5);
   _root.trc("itemsHolder: " + itemsHolder);
   var loader = new MovieClipLoader();
   var listener = new Object();
   loader.addListener(listener);
   listener.onLoadInit = movieLoaded;
   loader.loadClip("scenes/islandVampire/assets/day2items.swf", itemsHolder);
}
function GetItem($item)
{
   day2items[$item]._visible = true;
}
function CheckIfLaboratory()
{
   if(scene.roomName == "Laboratory")
   {
      _root.trc("GOT ITEMS IN LABORATORY!");
      LaboratorySequence();
   }
}
function LaboratorySequence() /*: 5 */
{
   function startDialog()
   {
      day2items._visible = false;
      LoadHunterNPC(scene.window._x, scene.window._y);
   }
   finalSequence = true;
   _root.takeClick._visible = true;
   charBat.LoseControl();
   com.greensock.TweenLite.to(charBat, 2, {_x: 888, _y: 520, onComplete: startDialog});
}
function FinalSequence()
{
   scene.panChar = scene.hunterNPC;
   _root.manualSay(scene.hunterNPC, "I've got you now, foul demon!\nPrepare to eat a juicy stake!");
   scene.hunterNPC.sayFunction = function()
   {
      delete scene.hunterNPC.sayFunction;
      BatIntoChar();
      scene.panChar = char;
      char.clickClipTarget(scene.charPoint);
      char.reachedTargetFunction = function()
      {
         _root.manualSay(scene.hunterNPC, "What?\nYou -- you're no longer a vampire?");
         scene.hunterNPC.sayFunction = function()
         {
            delete scene.hunterNPC.sayFunction;
            _root.manualSay(char, "That's right!\nThere's a cure!");
            char.sayFunction = function()
            {
               delete char.sayFunction;
               _root.manualSay(scene.hunterNPC, "I've dedicated my life to\ndestroying these bloodsuckers.\nI thought there was no other choice.");
               scene.hunterNPC.sayFunction = function()
               {
                  delete scene.hunterNPC.sayFunction;
                  _root.manualSay(char, "There's a better way, Cactus Von Garlic.\nWe can help the vampires.");
                  char.sayFunction = function()
                  {
                     delete char.sayFunction;
                     _root.manualSay(scene.hunterNPC, "You're right. And who better\nto cure every vampire than me?");
                     scene.hunterNPC.sayFunction = function()
                     {
                        delete scene.hunterNPC.sayFunction;
                        _root.manualSay(scene.hunterNPC, "From this day on, I shall be known as\nCactus Von Garlic,\nVampire Savior!");
                        scene.hunterNPC.sayFunction = function()
                        {
                           delete scene.hunterNPC.sayFunction;
                           scene.hunterNPC.clickClipTarget(scene.npcPoint);
                           scene.hunterNPC.reachedTargetFunction = function()
                           {
                              scene.hunterNPC._visible = false;
                              _root.manualSay(char, "What a weirdo.");
                              char.sayFunction = function()
                              {
                                 char.avatar.completeEvent("vampire_day2Complete");
                                 delete char.sayFunction;
                                 delete scene.hunterNPC.sayFunction;
                                 delete char.reachedTargetFunction;
                                 delete scene.hunterNPC.reachedTargetFunction;
                                 _root.takeClick._visible = false;
                                 scene.window.onRelease = scene.savedWindowF;
                                 scene.walkwayDoor.onRelease = scene.savedDoorF;
                                 _root.popup("Vampire/bonusQuestFinish.swf", true);
                              };
                           };
                        };
                     };
                  };
               };
            };
         };
      };
   };
}
function LoadHunterNPC($x, $y) /*: 4 3 2 */
{
   scene.createEmptyMovieClip("hunterNPC", scene.getNextHighestDepth());
   scene.hunterNPC._x = $x;
   scene.hunterNPC._y = $y;
   hunterLoader = new MovieClipLoader();
   hunterLoader.loadClip("char.swf", scene.hunterNPC);
   createEmptyMovieClip("hunterLoadCheck", getNextHighestDepth());
   hunterLoadCheck.onEnterFrame = function()
   {
      if(scene.hunterNPC.loadingFinished)
      {
         delete this.onEnterFrame;
         initHunterNPC();
      }
   };
}
function initHunterNPC()
{
   scene.hunterNPC.isMasked = true;
   scene.hunterNPC.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16639670, 0, "squint", "astroGuard1", "VChunter", "VChunter", 1, "mtEdison", "mtEdison", "VChunter", 1, "VChunter", "montgomery");
   scene.hunterNPC.avatar.nextFrame();
   scene.hunterNPC.nextFrame();
   scene.hunterNPC.checkHits = true;
   scene.hunterNPC.baseGround = scene.baseGround;
   scene.hunterNPC._visible = false;
   delete scene.hunterNPC.onRollOver;
   delete scene.hunterNPC.onPress;
   if(finalSequence == false)
   {
      _global.setTimeout(Delegate.create(this, HunterMonologue), 4000);
   }
   else
   {
      scene.hunterNPC._xscale = -100;
      scene.hunterNPC._visible = true;
      _global.setTimeout(Delegate.create(this, FinalSequence), 1000);
   }
}
function HunterMonologue()
{
   if(scene.hunterNPC._x < charBat._x)
   {
      scene.hunterNPC._xscale = -100;
   }
   else
   {
      scene.hunterNPC._xscale = 100;
   }
   charBat.LoseControl();
   scene.hunterNPC._visible = true;
   scene.panChar = scene.hunterNPC;
   _root.takeClick._visible = true;
   switch(Math.ceil(Math.random() * 6))
   {
      case 1:
         _root.manualSay(scene.hunterNPC, "You vampires are all the same:\nyou all bite!");
         break;
      case 2:
         _root.manualSay(scene.hunterNPC, "Welcome to your doom!");
         break;
      case 3:
         _root.manualSay(scene.hunterNPC, "Die, monster!\nYou don't belong in this world.");
         break;
      case 4:
         _root.manualSay(scene.hunterNPC, "Enought talk. Have at you!");
         break;
      case 5:
         _root.manualSay(scene.hunterNPC, "I won't rest until\nthe world is free of vampires!");
         break;
      case 6:
         _root.manualSay(scene.hunterNPC, "The only good vampire is\na dead vampire!");
         break;
   }
   scene.hunterNPC.sayFunction = function()
   {
      delete scene.hunterNPC.sayFunction;
      HunterEquipXBow();
      _global.setTimeout(Delegate.create(this, ResetCamera), 1000);
   };
}
function HunterMonologue2()
{
   switch(Math.ceil(Math.random() * 3))
   {
      case 1:
         _root.manualSay(scene.hunterNPC, "A fine shot!");
         break;
      case 2:
         _root.manualSay(scene.hunterNPC, "Aha! Take that\nyou winged devil!");
         break;
      case 3:
         _root.manualSay(scene.hunterNPC, "Cactus Von Garlic\nstrikes again!");
         break;
   }
   scene.hunterNPC.sayFunction = function()
   {
      delete scene.hunterNPC.sayFunction;
      fireCount = 0;
   };
}
function ResetCamera()
{
   _root.takeClick._visible = false;
   scene.panChar = charBat;
   charBat.RegainControl();
}
function HunterEquipXBow()
{
   sharedContent.boltFollowCam = false;
   scene.hunterNPC.avatar.loadPart("pack", 1);
   scene.hunterNPC.avatar.loadPart("item", "VCcrossbow");
   HunterAimFire();
   scene.hunterNPC.avatar.onEnterFrame = HunterOEF;
}
function HunterOEF()
{
   if(scene.hunterNPC._x < charBat._x)
   {
      scene.hunterNPC._xscale = -100;
   }
   else
   {
      scene.hunterNPC._xscale = 100;
   }
   sharedContent.moveNPCHand(scene.hunterNPC, charBat);
   if(fireCount == 75)
   {
      sharedContent.npcFireCrossbow(scene.hunterNPC, charBat);
      fireCount = 0;
   }
   else if(fireCount < 75)
   {
      fireCount++;
   }
}
function HitCharBat()
{
   fireCount = 100;
   scene.hunterNPC.action("proud");
   HunterMonologue2();
   charBat.TakeHit();
   _root.showSound("ouch", charBat._x, charBat._y);
}
function HunterChase()
{
   scene.hunterNPC.followPlayer(charBat);
}
function HunterAimFire()
{
}
var camera = _parent._parent;
var scene = _parent;
var char = _parent.char;
var charOEF;
var savedOR;
var savedOP;
var savedOL;
var sharedContent = scene.sharedContent;
var charBat;
var fireCount = 0;
var day2items;
var neededItems = 0;
var finalSequence = false;
