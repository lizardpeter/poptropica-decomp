function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGameShow/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   sharedContent.loadAsRobots([char1, char2, char3, char4]);
   _root.loadSceneChars(9);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 3091282, 10066329, "squint", 1, 1, "GSrNowner", 1, "GSrNowner", 1, 1, 1, 1, 1);
   char1._xscale = char1._yscale = char1.charScale = 115;
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 1, null, 4336676, 10066329, "squint", 1, 1, "GSrLoung", 1, "GSrLoung", 1, "GSrLoung", 1, 1, 1);
   char2._xscale = char2._yscale = char2.charScale = 115;
   char2.avatar.nextFrame();
   char3.createNPC(100, 100, 0, 0, "specific", 1, null, 8161462, 10066329, "squint", 1, 1, "GSrFemclub", 1, "GSrFemclub", 1, 1, 1, 1, 1);
   char3.avatar.nextFrame();
   char4.createNPC(100, 100, 0, 0, "specific", 1, null, 1449753, 10066329, "squint", 1, 1, 1, 1, "GSrPool", 1, 1, "Qstick", 1, 1);
   char4.avatar.nextFrame();
   char5.createNPC(100, 100, 0, 0, "specific", 1, null, 9531728, 4470824, "squint", "farmerBoy", 1, "MTferris", "subGuide", "bartenderPub", "badAgent", 1, 1, 1, 1);
   char5.avatar.nextFrame();
   char6.createNPC(0, 0, 0, 0, "specific", 1, null, 16441545, 7489066, "squint", 14, 1, 1, "bartenderPub", "bartenderPub", "badAgent", 1, "oilTray", 1, 1);
   char6.avatar.nextFrame();
   char7.createNPC(0, 0, 0, 0, "specific", 0, null, 13806194, 7489066, "squint", "wwRuby", "bangs4", 1, "SRmom", "bartenderPub", "sponsor_m17", 1, "handFan", 1, 1);
   char7.avatar.nextFrame();
   char8.createNPC(0, 0, 0, 0, "specific", 1, null, 14397787, 10066329, "squint", "subGuide", 1, "GSrHost", "GSrHost", 1, "GSrHost", 1, 1, "GSrHost", 1);
   char8.avatar.nextFrame();
   char9.createNPC(0, 0, 0, 0, "specific", 1, null, 16639670, 5987163, "squint", "astroGuard1", "magician", "nateG", "MTeiffel", "SS", "SS", 1, 1, "labCoat", 1);
   char9.avatar.nextFrame();
   delete char9.onRollOver;
   delete char9.onPress;
   char9.isMasked = true;
   _root.nextFrame();
}
function init()
{
   if(char.avatar.checkEvent("gameshow_foundInventor"))
   {
      sharedContent.sawInventor = true;
      char9.foreigner = true;
   }
   setSpeakers();
   setPool();
   setLasers();
   setDancer();
   setWaiters();
   setDialogue();
   if(char.avatar.checkItem(nickelNum) || char.avatar.checkItem(gogglesNum))
   {
      setGotNickel();
   }
   else
   {
      setUseFan();
   }
   if(char.avatar.checkItem(medalNum))
   {
      setFinal();
   }
}
function init2()
{
}
function setFinal()
{
   char5._visible = char6._visible = char7._visible = false;
   char1.interaction = "phrase";
   char1.talkyText = "I guess I'll have to open\nmy doors to humans, too.";
   char2.interaction = "phrase";
   char2.talkyText = "I'd better find a job!";
   char3.interaction = "phrase";
   char3.talkyText = "Where did all\nthe humans go?";
   char4.interaction = "phrase";
   char4.talkyText = "Maybe you humans aren't\nso bad, after all.";
}
function setDialogue()
{
   char1.interaction = "chat";
   char1.q1 = "Who are you?";
   char1.a1 = "I'm the club owner.";
   char1.q2 = "It's pretty hot in here.";
   char1.a2 = "No kidding! Are you here to\nfix the air conditioner?";
   char1.q3 = "I'll see what I can do.";
   char1.a3 = "Just find a way to cool\nme down and I'll make it\nworth your while.";
   char2.interaction = "phrase";
   char2.talkyText = "This heat is frying my circuits.\nI'll bet the Inventor had something\nto do with it. I can't wait\nuntil they catch that crook.";
   char3.interaction = "phrase";
   char3.talkyText = "I turned my back for one\nminute and my food disappeared.\nThis place must have rodents!";
   char4.interaction = "phrase";
   char4.talkyText = "I'd play you in pool, but you\nhumans are too easy to beat...\nat everything. Ha ha ha!";
   char5.interaction = "chat";
   char5.q3 = "Do you know where I\ncan find the Inventor?";
   char5.a3 = "I’m sure he’s hiding far away\nfrom here and Holmes’s goons.";
   char6.interaction = "phrase";
   char6.talkyText = "This is the pits. I used to be a lawyer\nbefore Holmes came along. Someone needs\nto teach these robots a lesson.";
   char7.interaction = "phrase";
   char7.talkyText = "My arms are getting tired.\nI hope a human finds the Inventor\nbefore Holmes throws him in jail.";
}
function setGotNickel()
{
   char1.interaction = "phrase";
   char1.talkyText = "Don't spend that nickel all\nin one place. Ha ha ha!";
}
function setUseFan()
{
   useFan = function()
   {
      _root.takeClick._visible = true;
      char1.interaction = "phrase";
      char1.talkyText = "What have you got there?";
      char1.onPress();
      char1.targetFunction = function()
      {
         delete this.targetFunction;
         useTargetControl = false;
         _root.takeClick._visible = false;
         fanClick.onPress = startFan;
      };
   };
}
function startFan()
{
   _root.takeClick._visible = true;
   char.avatar.item.active_obj.gotoAndStop("fanOn");
   fanClick.removeMovieClip();
   createEmptyMovieClip("fanCheck", getNextHighestDepth());
   fanCheck.wait = 0;
   fanCheck.onEnterFrame = function()
   {
      char.avatar.hand1._x += (-58 - char.avatar.hand1._x) / 4;
      char.avatar.hand1._y += (-40 - char.avatar.hand1._y) / 4;
      this.wait++;
      char1.avatar.head._y += Math.random() * 20 - 10;
      if(this.wait > 100)
      {
         delete useFan;
         delete this.onEnterFrame;
         sharedContent.equipFan();
         fanClick.onRelease();
         _root.manualSay(char1, "Ahh, that's better...\nHere's a nickel for your troubles. Don't\nspend it all in one place. Ha ha ha!");
         char1.sayFunction = function()
         {
            delete this.sayFunction;
            _root.takeClick._visible = false;
            char.avatar.getItem(nickelNum);
            _root.pickedItem = nickelNum;
            _root.popup("getcard.swf");
            setGotNickel();
         };
      }
   };
}
function moveInventor()
{
   char9.clickTarget(char9._x, -100);
   createEmptyMovieClip("inventorCheck", getNextHighestDepth());
   inventorCheck.onEnterFrame = function()
   {
      if(char9._y <= 0)
      {
         delete this.onEnterFrame;
         delete char9.onEnterFrame;
         char9._visible = false;
      }
   };
   ventShaft.onRollOver = _root.useArrow;
   ventShaft.onRelease = function()
   {
      _root.manualSay(char, "The vent is sealed shut. There's\ngot to be another way to get up there.\nMaybe there's a window outside...");
   };
}
function setWaiters()
{
   char6.followPlayer(char2);
   char6.avatar.hand1._x = -60;
   char6.avatar.hand1._y = -25;
   char7.followPlayer(char3);
   char7.avatar.hand1._x = -60;
   char7.avatar.hand1._y = -25;
   createEmptyMovieClip("waitersCheck", getNextHighestDepth());
   waitersCheck.onEnterFrame = function()
   {
      if(char6.speed == 0)
      {
         char6._xscale = (2 * (char6._x > char2._x) - 1) * 100;
      }
      if(char7.speed == 0)
      {
         char7._xscale = (2 * (char7._x > char3._x) - 1) * 100;
      }
   };
}
function setSpeakers()
{
   setSpeaker(speaker1, 0);
   setSpeaker(speaker2, 2);
   setSpeaker(speaker3, 0);
   setSpeaker(speaker4, 2);
}
function setSpeaker(clip, tOffset)
{
   _root.convertToBitmap(clip, false);
   clip.by = clip._y;
   clip.t = tOffset;
   clip.maxMag = clip.mag = 6;
   clip.onEnterFrame = moveSpeaker;
}
function moveSpeaker()
{
   this.t += 0.7853981633974483;
   this._y = this.by - Math.abs(this.mag * Math.sin(this.t));
   this.mag -= 0.4;
   if(this.mag <= 0)
   {
      this.mag = 0;
   }
   if(this.t > 25.132741228718345)
   {
      this.t = 0;
      this.mag = this.maxMag;
      _root.showSound("thump", this._x + this._width / 2 + Math.random() * 20 - 10, this._y + this._height / 2 + Math.random() * 20 - 10, 4);
      if(char.currentHit == this._parent[this._name + "Hit"])
      {
         char.vSpeed = -10;
      }
   }
}
function setPool()
{
   poolHit.onRollOver = _root.useArrow;
   poolHit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   poolHit.targetFunction = function()
   {
      _root.popup("GameShow/pool.swf", true, true);
   };
}
function setLasers()
{
   bd.createEmptyMovieClip("lasers", bd.getNextHighestDepth());
   bd.lasers._x = 834;
   bd.lasers._y = 320;
   bd.lasers.onEnterFrame = flashLasers;
}
function flashLasers()
{
   if(Math.random() < 0.1)
   {
      this._alpha = 0;
      this.clear();
      this.lineStyle(2, 13383625, Math.random() * 50 + 50);
      this.moveTo(-200, Math.random() * 400 - 200);
      this.lineTo(200, Math.random() * 400 - 200);
      this.moveTo(-200, Math.random() * 400 - 200);
      this.lineTo(200, Math.random() * 400 - 200);
   }
   if(this._alpha < 100)
   {
      this._alpha += 20;
   }
}
function setDancer()
{
   char8.isMasked = true;
   char8.foreigner = true;
   char8._xscale = char8._yscale = 100 * _root.bdScale;
   char8.bx = char8._x * _root.bdScale;
   char8.by = char8._y * _root.bdScale;
   char8.onEnterFrame = function()
   {
      if(this.charState != "action")
      {
         this.action("robotDance");
      }
      this._x = this.bx + bd._x;
      this._y = this.by + bd._y;
   };
}
baseGround = 970;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Club Nouveau Riche";
roomNo = 513;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
gogglesNum = 350;
toolkitNum = 351;
fanNum = 352;
nickelNum = 353;
jetRemoteNum = 354;
thumbDriveNum = 355;
brainiacsTicketNum = 356;
scaredyTicketNum = 357;
spinTicketNum = 358;
kerplunkTicketNum = 359;
yoshiTicketNum = 360;
medalNum = 1022;
loadSharedContent();
