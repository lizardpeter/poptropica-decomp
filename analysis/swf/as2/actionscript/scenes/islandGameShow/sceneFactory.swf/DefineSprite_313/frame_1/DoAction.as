function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGameShow/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(50,50,0,0,"specific",1,null,16441545,4470824,1,2,"buckyLucas",1,10,"sponsorFarmBoy","hippie","hiker",1,"sponsorPercyJackson",1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   setConveyers();
   setBox();
   if(char.avatar.checkItem(gogglesNum))
   {
      char1._visible = false;
   }
   else
   {
      setGrimyMan();
   }
}
function init2()
{
}
function useNickel()
{
   if(char._x < 1000)
   {
      _root.takeClick._visible = true;
      char1.onPress();
      char1.interaction = "none";
      char1.targetFunction = function()
      {
         _root.pickedItem = nickelNum;
         _root.giveTarget = char1;
         _root.popup("givecard.swf");
         char1.giveFunction = function()
         {
            startSoapDialogue();
         };
      };
   }
   else
   {
      _root.manualSay(char,"There\'s no reason to use\nthe nickel right here.");
   }
}
function startSoapDialogue()
{
   char1.Static = true;
   _root.manualSay(char1,"Wow, I really owe you one, friend.\nI was starting to attract flies.");
   char1.sayFunction = function()
   {
      _root.manualSay(char,"Don\'t mention it.");
      char.sayFunction = function()
      {
         _root.manualSay(char1,"Here, I found these goggles in\nthe trash bin behind the\nfactory. I’m not sure what they do,\nbut they look pretty sharp.");
         char1.sayFunction = function()
         {
            char.avatar.deleteItem(nickelNum);
            char.avatar.getItem(gogglesNum);
            _root.pickedItem = gogglesNum;
            _root.popup("getcard.swf");
            getFunction = function()
            {
               delete getFunction;
               _root.manualSay(char,"Um... thanks?");
               char.sayFunction = function()
               {
                  delete this.sayFunction;
                  _root.manualSay(char1,"Well, I’m off to\nbuy some soap.");
                  char1.sayFunction = function()
                  {
                     delete char1.onPress;
                     delete char1.onRollOver;
                     char1.clickTarget(-200,char1._y);
                     _root.takeClick._visible = false;
                  };
               };
            };
         };
      };
   };
}
function setGrimyMan()
{
   char1.interaction = "phrase";
   char1.talkyText = "Believe it or not, I was once a\nworld-famous game show champion.\nNow I\'m just a guy wishing I had\na nickel to buy a bar of soap.";
}
function setConveyers()
{
   j = 1;
   while(j <= 5)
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
      cHit.t = j;
      cHit.onEnterFrame = checkConveyerHit;
      j++;
   }
}
function checkConveyerHit()
{
   if(char.currentHit == this && char.vSpeed > 0)
   {
      char.airControl = false;
   }
   this.t += 0.03;
   this.speed = this.baseSpeed + 2 * Math.sin(this.t);
}
function setConveyerLines(clip)
{
   var _loc1_ = createEmptyMovieClip("conveyerLines" + clip.num,getNextHighestDepth());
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
   i = 0;
   while(i < _loc1_.numLines)
   {
      conveyerLine = _loc1_.attachMovie("ConveyerLine","line" + i,i);
      conveyerLine.num = i;
      _loc1_.lines.push(conveyerLine);
      i++;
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
   i = 0;
   while(i < this.lines.length)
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
         curLine._x = (- this.length) / 2 + this.lengthPerRadian * (curLine.radians - this.middleRadians - 4.71238898038469);
         curLine._y = - this.radius;
         curLine._rotation = 270;
      }
      else if(curLine.radians > this.middleRadians + 1.5707963267948966)
      {
         curLine._x = (- this.length) / 2 + this.radius * Math.cos(curLine.radians - this.middleRadians);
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
      i++;
   }
}
function setBox()
{
   box.groundClip = boxHit;
   box.ground = baseGround;
   box.vSpeed = 0;
   box.speed = 0;
   box.startX = box._x;
   box.startY = box._y;
   boxMask._alpha = 0;
   boxMaskHit._alpha = 0;
   boxHit.onEnterFrame = function()
   {
      if(box._y >= baseGround)
      {
         box._x = box.startX;
         box._y = box.startY;
         box.vSpeed = 0;
         box.speed = 0;
      }
      if(box.hitTest(boxMaskHit))
      {
         box.setMask(boxMask);
         if(box.currentHit != cHit5)
         {
            box.ground = 865;
            box.speed = cHit5.speed;
         }
      }
      else
      {
         box.setMask(null);
      }
   };
}
baseGround = 1415;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Factory Exterior";
roomNo = 515;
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
_root.loadSceneChars(1);
