function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGameShow/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 0, null, 9531728, 4470824, "open", "farmerBoy", "scuffMarks", "GSfactoryWorker", "Sears1", "GSfactoryWorker", "GSfactoryWorker", 1, "screwdriver", 1, "MTHshopkeeper");
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 1, null, 13806194, 0, "squint", "hades", "goat5", "GSfactoryWorker", "MTeiffel", "GSfactoryWorker", "GSfactoryWorker", 1, 1, 1, "MTHshopkeeper");
   char2.avatar.nextFrame();
   char3.createNPC(100, 100, 0, 0, "specific", 0, null, 16703704, 15162414, "open", "HunterGiveUp", "scuffMarks", "GSfactoryWorker", "tourGuide", "GSfactoryWorker", "GSfactoryWorker", 1, "wrench", 1, "MTHshopkeeper");
   char3.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   setCrane();
   setScrollMessage();
   setWallBlock();
   setConveyers();
   if(char.avatar.checkItem(fanNum))
   {
      setGotFan();
      setGears();
      factoryIsOn = true;
   }
   else
   {
      setStart();
      setBreakerBox();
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
   char1._visible = char2._visible = char3._visible = false;
}
function setStart()
{
   char1.interaction = "phrase";
   char1.talkyText = "If we don't get this conveyor\nbelt moving soon, we'll be in\nbig trouble with Holmes.";
   char2.interaction = "phrase";
   char2.talkyText = "I wish I knew where the Inventor\nis. He's the only one smart\nenough to put these darned\nrobots back in their place.";
   char3.interaction = "chat";
   char3.q2 = "What are you guys building?";
   char3.a2 = "All sorts of robot gadgets.\nPropellors, jet pack attachments,\nthermal goggles...";
   char3.q3 = "Sounds like a neat job.";
   char3.a3 = "It might be if Holmes wasn't\nforcing us to do it.";
}
function setGotFan()
{
   char1.interaction = "phrase";
   char1.talkyText = "Thanks for your help.\nThings are bad enough without\nHolmes on our case.";
   char2.interaction = "phrase";
   char2.talkyText = "Any luck finding\nthe inventor?";
   char2.sayFunction = function()
   {
      _root.manualSay(char, "Not yet.");
   };
   char3.interaction = "phrase";
   char3.talkyText = "I hope you find\nthat fan useful.";
}
function goGetFan()
{
   char3.onPress();
   char3.interaction = "phrase";
   char3.talkyText = "It's so hot. Why don't you take\none of these fans? Careful, though.\nThey can be pretty powerful.";
   char3.sayFunction = function()
   {
      delete this.sayFunction;
      _root.char.avatar.getItem(fanNum);
      _root.pickedItem = fanNum;
      _root.popup("getcard.swf");
      setGotFan();
      _root.takeClick._visible = false;
   };
}
function turnOnFactory()
{
   _root.takeClick._visible = true;
   panChar = panTarget;
   panTarget.wait = 0;
   panTarget.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > 150)
      {
         delete this.onEnterFrame;
         panChar = char;
         goGetFan();
      }
      else if(this.wait == 60)
      {
         setGears();
         factoryIsOn = true;
      }
   };
}
function setBreakerBox()
{
   _root.convertToBitmap(breakerDoor, true);
   breakerBox.onRollOver = _root.useArrow;
   breakerBox.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   breakerBox.targetFunction = function()
   {
      _root.manualSay(char, "Hmm... it looks like the main\npower box is screwed shut.");
   };
}
function useToolkit()
{
   if(char._x > wallBlockHit._x && char._y < breakerRoomHit._y + 20)
   {
      if(openedBreakerBox || char.avatar.checkItem(fanNum))
      {
         _root.manualSay(char, "I already used\nthe tools here.");
      }
      else
      {
         char.clickClipTarget(breakerBox);
         breakerBox.targetFunction = function()
         {
            _root.popup("GameShow/breakerBox.swf", true, true);
         };
      }
   }
   else
   {
      _root.manualSay(char, "This isn't the right place\nto use the tools.");
   }
}
function flipSwitch()
{
   _root.takeClick._visible = true;
   breakerBox._visible = false;
   _root.manualSay(char, "Looks like the breaker switch\njust needs to be flipped.");
   char.sayFunction = function()
   {
      char.action("pointItem");
      delete this.sayFunction;
      turnOnFactory();
   };
}
function setCrane()
{
   _root.convertToBitmap(crane.craneVector, false);
   crane.vy = 0;
   crane.ay = 0;
   crane.onEnterFrame = function()
   {
      this.vy += this.ay;
      this.vy *= 0.8;
      this._y += this.vy;
      if(this._y > 1148)
      {
         this._y = 1148;
         this.vy = 0;
         this.ay = 0;
      }
      else if(this._y < 0)
      {
         this._y = 0;
         this.vy = 0;
         this.ay = 0;
      }
      craneHit._y = this._y;
   };
   for(i = 1; i <= 3; i++)
   {
      btnUp = this["btnUp" + i];
      btnDown = this["btnDown" + i];
      btnUp._alpha = btnDown._alpha = 0;
      btnUp.onRollOver = btnDown.onRollOver = _root.useArrow;
      btnUp.onPress = function()
      {
         this._alpha = 25;
         crane.ay = -1;
      };
      btnDown.onPress = function()
      {
         this._alpha = 25;
         crane.ay = 1;
      };
      btnUp.onRelease = btnUp.onReleaseOutside = btnDown.onRelease = btnDown.onReleaseOutside = function()
      {
         this._alpha = 0;
         crane.ay = 0;
      };
   }
}
function setGears()
{
   for(i = 1; i <= 4; i++)
   {
      gear = this["gear" + i];
      _root.convertToBitmap(gear.gearVector, true);
      gear.vrTarget = i;
      gear.vr = 0;
      gear.onEnterFrame = turnGear;
   }
}
function turnGear()
{
   if(this.vr < this.vrTarget)
   {
      this.vr += 0.05;
   }
   this._rotation += this.vr;
}
function setScrollMessage()
{
   scrollMessage.scrollMessageText.startX = scrollMessage.scrollMessageText._x;
   scrollMessage.scrollMessageText.wait = 0;
   scrollMessage.scrollMessageText.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > 2)
      {
         this.wait = 0;
         this._x += -7.7;
         if(this._x < -1038)
         {
            this._x = this.startX;
         }
      }
   };
}
function setWallBlock()
{
   _root.convertToBitmap(wallBlock, false);
   computerHit.onRollOver = _root.useArrow;
   computerHit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   computerHit.targetFunction = function()
   {
      char._xscale = char.charScale;
      char.action("type");
      this.wait = 0;
      _root.takeClick._visible = true;
      this.onEnterFrame = function()
      {
         this.wait++;
         if(this.wait > 100)
         {
            delete this.onEnterFrame;
            panChar = char;
            _root.takeClick._visible = false;
            char.charState = null;
         }
         else if(this.wait == 20)
         {
            panChar = wallBlockHit;
            switchWallBlock();
         }
      };
   };
   wallBlock.gy = wallBlock._y;
   wallBlock.onEnterFrame = function()
   {
      this.dy = (this.gy - this._y) / 4;
      if(this.dy > 4)
      {
         this.dy = 4;
      }
      else if(this.dy < -4)
      {
         this.dy = -4;
      }
      this._y += this.dy;
   };
   computerLight.t = 0;
   computerLight.onEnterFrame = function()
   {
      this.t += 0.5;
      this._alpha = 50 + 50 * Math.sin(this.t);
   };
   breakerRoomHit.onEnterFrame = function()
   {
      if(wallBlockHit.id == "hit" && char.currentHit == this)
      {
         switchWallBlock();
      }
   };
}
function switchWallBlock()
{
   if(wallBlockHit.id == "hit")
   {
      wallBlock.gy = -290;
      wallBlockHit.id = null;
   }
   else
   {
      wallBlock.gy = 0;
      wallBlockHit.id = "hit";
   }
}
function setConveyers()
{
   for(j = 1; j <= 2; j++)
   {
      c = this["conveyer" + j];
      cHit = this["cHit" + j];
      cMask = this["cMask" + j];
      cHit.speed = 2.5;
      if(j == 3)
      {
         cHit.speed = -2.5;
      }
      c.hit = cHit;
      if(cMask)
      {
         c.maskClip = cMask;
      }
      c.num = j;
      setConveyerLines(c);
      cHit.baseSpeed = cHit.speed;
      cHit.onEnterFrame = checkConveyerHit;
   }
}
function checkConveyerHit()
{
   if(char.currentHit == this && char.vSpeed > 0)
   {
      char.airControl = false;
   }
   if(factoryIsOn)
   {
      if(this.speed < 2)
      {
         this.speed += 0.05;
      }
   }
   else
   {
      this.speed = 0;
   }
}
function setConveyerLines(clip)
{
   var _loc1_ = createEmptyMovieClip("conveyerLines" + clip.num, getNextHighestDepth());
   _loc1_._rotation = clip._rotation;
   clip._rotation = 0;
   _loc1_._x = clip._x;
   _loc1_._y = clip._y;
   _loc1_.radius = clip._height / 2;
   _loc1_.length = clip._width;
   _loc1_.numLines = Math.round(clip._width / 7.5);
   _loc1_.totalLength = 6.283185307179586 * _loc1_.radius + 2 * _loc1_.length;
   _loc1_.totalRadians = _loc1_.totalLength / _loc1_.radius;
   _loc1_.middleRadians = (_loc1_.totalRadians - 6.283185307179586) / 2;
   _loc1_.radiansSpacing = _loc1_.totalRadians / _loc1_.numLines;
   _loc1_.lengthSpacing = _loc1_.totalLength / _loc1_.numLines;
   _loc1_.lengthPerRadian = _loc1_.totalLength / _loc1_.totalRadians;
   _loc1_.lines = new Array();
   _loc1_.t = 0;
   _loc1_.hit = clip.hit;
   _loc1_.swapDepths(clip);
   if(clip.maskClip)
   {
      _loc1_.setMask(clip.maskClip);
   }
   clip.removeMovieClip();
   for(i = 0; i < _loc1_.numLines; i++)
   {
      conveyerLine = _loc1_.attachMovie("ConveyerLine", "line" + i, i);
      conveyerLine.num = i;
      _loc1_.lines.push(conveyerLine);
   }
   _loc1_.onEnterFrame = moveConveyerLines;
}
function moveConveyerLines()
{
   this.t += this.hit.speed / 10;
   if(this.t > this.totalRadians)
   {
      this.t -= this.totalRadians;
   }
   else if(this.t < 0)
   {
      this.t += this.totalRadians;
   }
   for(i = 0; i < this.lines.length; i++)
   {
      curLine = this.lines[i];
      curLine.radians = this.t + i * this.radiansSpacing;
      if(curLine.radians > this.totalRadians)
      {
         curLine.radians -= this.totalRadians;
      }
      else if(curLine.radians < 0)
      {
         curLine.radians += this.totalRadians;
      }
      if(curLine.radians > 2 * this.middleRadians + 4.71238898038469)
      {
         curLine._x = this.length / 2 + this.radius * Math.cos(curLine.radians - 2 * this.middleRadians);
         curLine._y = this.radius * Math.sin(curLine.radians - 2 * this.middleRadians);
         curLine._rotation = 180 * (curLine.radians - 2 * this.middleRadians) / 3.141592653589793;
      }
      else if(curLine.radians > this.middleRadians + 4.71238898038469)
      {
         curLine._x = -this.length / 2 + this.lengthPerRadian * (curLine.radians - this.middleRadians - 4.71238898038469);
         curLine._y = -this.radius;
         curLine._rotation = 270;
      }
      else if(curLine.radians > this.middleRadians + 1.5707963267948966)
      {
         curLine._x = -this.length / 2 + this.radius * Math.cos(curLine.radians - this.middleRadians);
         curLine._y = this.radius * Math.sin(curLine.radians - this.middleRadians);
         curLine._rotation = 180 * (curLine.radians - this.middleRadians) / 3.141592653589793;
      }
      else if(curLine.radians > 1.5707963267948966)
      {
         curLine._x = this.length / 2 - this.lengthPerRadian * (curLine.radians - 1.5707963267948966);
         curLine._y = this.radius;
         curLine._rotation = 90;
      }
      else
      {
         curLine._x = this.length / 2 + this.radius * Math.cos(curLine.radians);
         curLine._y = this.radius * Math.sin(curLine.radians);
         curLine._rotation = 180 * curLine.radians / 3.141592653589793;
      }
   }
}
baseGround = 1628;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Factory Interior";
roomNo = 516;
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
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(3);
