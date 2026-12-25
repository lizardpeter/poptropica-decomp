function init()
{
   steamHit.id = null;
   if(char.avatar.checkEvent("gotHauntedItem4"))
   {
      ice._visible = false;
   }
   if(char.avatar.checkEvent("gotHauntedItem3"))
   {
      item3._visible = false;
      delete item3.fall;
   }
   char1.phantom(50);
   char1.interaction = "chat";
   char1.q1 = "Meeow?";
   char1.a1 = "Meeeoow yourself.";
   char1.q2 = "You can speak?";
   char1.a2 = "Nine lives did\nnot suffice.";
   char1.q3 = "So you're dead?";
   char1.a3 = "When their 4 treasures are found,\nI will guide you to the dead.";
   checkItems();
}
function checkItems()
{
   if(char.avatar.checkEvent("gotHauntedItem2") && char.avatar.checkEvent("gotHauntedItem4") && char.avatar.checkEvent("gotHauntedItem5") && char.avatar.checkEvent("gotHauntedItem6"))
   {
      char1.interaction = "phrase";
      if(char.avatar.checkEvent("litHauntedLantern"))
      {
         char1.talkyText = "Bring the treasures to\nwhere the cherub cries.";
         char1.targetFunction = function()
         {
            if(!char.avatar.checkEvent("gotHauntedItems"))
            {
               char.avatar.completeEvent("gotHauntedItems");
            }
         };
      }
      else
      {
         char1.talkyText = "Return to me when\nthe lantern is lit.";
      }
   }
}
function ringPhone()
{
   this.wait++;
   if(this.wait > 30)
   {
      this.wait = 0;
      this.ringing = !this.ringing;
   }
   if(this.ringing)
   {
      this._rotation = Math.random() * 12 - 6;
   }
   else
   {
      this._rotation = 0;
   }
   this._x += (this.bx - this._x) / 4;
   this._y += (this.by - this._y) / 4;
   this._rotation += -this._rotation / 4;
}
function answerPhone()
{
   this.t += 0.1;
   this._x += (this.bx - 30 - this._x) / 4;
   this._y = this.by + 8 * Math.sin(this.t);
   this._rotation += (-90 - this._rotation) / 4;
}
function scareWitch()
{
   witch.nextFrame();
   broom.vy = 0;
   broom.onEnterFrame = function()
   {
      this.ax = 0;
      this.ay = 0;
      this.vy += 1;
      this._y += this.vy;
      if(this._y > 1200)
      {
         this.t = 0;
         this.vx = 0;
         this.vy = 0;
         this.onEnterFrame = moveBroom;
         _root.takeClick._visible = false;
         panChar = char;
         broom.shape.onRollOver = _root.useArrow;
         broom.shape.onRelease = clickBroom;
      }
   };
}
function clickBroom()
{
   if(char.currentHit != broomHit)
   {
      broom.vx = (char._x - broom._x) / 10;
      broom.vy = (char._y - broom._y) / 10;
   }
   broom.clicked = true;
}
function moveBroom()
{
   if(char.currentHit == broomHit)
   {
      this.ax = (_xmouse - this._x) / 100;
      this.ay = (_ymouse - this._y) / 100;
      if(!this.clicked)
      {
         this.clicked = true;
      }
      delete broom.shape.onRollOver;
      delete broom.shape.onRelease;
   }
   else
   {
      broom.shape.onRollOver = _root.useArrow;
      broom.shape.onRelease = clickBroom;
      this.ax = 0;
      this.ay = 0;
      this.t += 0.1;
      this._y += Math.sin(this.t);
      this.dx = char._x - this._x;
      this.dy = char._y - this._y;
      this.dist = Math.sqrt(this.dx * this.dx + this.dy * this.dy);
      if(this.dist > 300 && this.clicked)
      {
         this.vx = this.dx / 10;
         this.vy = this.dy / 10;
      }
   }
   this.vx += this.ax;
   this.vy += this.ay;
   this.vx *= 0.9;
   this.vy *= 0.9;
   if(char.currentHit == broomHit)
   {
      for(var _loc4_ in scene)
      {
         _loc3_ = scene[_loc4_];
         if(_loc3_._name != broomHit && _loc3_.stopBroom && _loc3_.id == "hit" && _loc3_.hitTest(this.hit))
         {
            switch(_loc3_.funcName)
            {
               case "ceilingHit":
                  if(this.vy < 0)
                  {
                     this.vy = 0;
                  }
                  break;
               case "platformHit":
                  if(this.vy > 0)
                  {
                     this.vy = 0;
                  }
                  break;
               case "wallHit":
                  if(this.vx > 0 && this._x < _loc3_._x)
                  {
                     this.vx = 0;
                  }
                  else if(this.vx < 0 && this._x > _loc3_._x)
                  {
                     this.vx = 0;
                  }
                  break;
            }
         }
      }
   }
   this._x += this.vx;
   this._y += this.vy;
   if(this._y > downLimit - 70)
   {
      this._y = downLimit - 70;
   }
   else if(this._y < padding)
   {
      this._y = padding;
   }
   this._rotation = -this.vx;
   broomHit._x = this._x;
   broomHit._y = this._y;
   broomHit.speed = this.vx;
   broomHit._rotation = this._rotation;
}
function openChest()
{
   if(!chestIsOpen)
   {
      if(!char.avatar.checkEvent("gotHauntedItem5"))
      {
         item5.init();
      }
      chestIsOpen = true;
      chestDoor.onEnterFrame = function()
      {
         this._yscale += (40 - this._yscale) / 4;
         if(this._yscale < 41)
         {
            delete this.onEnterFrame;
         }
      };
   }
}
function showLantern()
{
   clocks._alpha = 100;
   if(!lanternIsShown)
   {
      if(!char.avatar.checkEvent("gotHauntedItem6"))
      {
         item6.init();
      }
      lanternIsShown = true;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200, 200, 0, 0, "specific", 1, null, 16777215, 16777215, "squint", "cat", 1, "cat", "cat", "bare", "bare", "cat", 1);
   char1.avatar.nextFrame();
   char1._xscale = char1._yscale = char1.charScale = 80;
   _root.nextFrame();
}
baseGround = 1770;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2566;
upLimit = 0;
downLimit = 1827;
roomName = "Haunted House Interior";
roomNo = 0;
hasItems = false;
padding = 100;
scene = this;
_root.createEmptyMovieClip("hauntedIface", _root.navDepth - 100);
_root.hauntedIface.loadMovie("popups/haunted/haunted_if.swf");
fridge.hitArea = fridgeDoor;
fridgeDoor.isClosed = true;
fridge.onRollOver = _root.useArrow;
fridge.onRelease = function()
{
   char.clickClipTarget(this);
};
fridge.targetFunction = function()
{
   char._xscale = char.charScale;
   fridgeDoor.isClosed = !fridgeDoor.isClosed;
   fridgeDoor.onEnterFrame = function()
   {
      if(this.isClosed)
      {
         this._xscale += (100 - this._xscale) / 4;
      }
      else
      {
         this._xscale += (-50 - this._xscale) / 4;
      }
   };
};
ghost.setMask(ghostMask);
curtain.onRollOver = _root.useArrow;
curtain.isClosed = true;
curtain.onRelease = function()
{
   this.isClosed = !this.isClosed;
   this.onEnterFrame = function()
   {
      if(this.isClosed)
      {
         this._xscale += (100 - this._xscale) / 4;
      }
      else
      {
         this._xscale += (15 - this._xscale) / 4;
      }
      ghostMask._xscale = this._xscale;
   };
};
ice.hitArea = iceHit;
ice.num = 4;
ice.onRollOver = _root.useArrow;
ice.onRelease = function()
{
   char.clickClipTarget(this);
};
ice.targetFunction = function()
{
   if(char.avatar.checkEvent("gotHauntedItem3"))
   {
      _root.takeClick._visible = true;
      _root.manualSay(char, "This ice pick\nshould do the job!");
      char.sayFunction = function()
      {
         _root.takeClick._visible = false;
         delete this.sayFunction;
         _root.hauntedIface.getItem(ice);
      };
   }
   else
   {
      _root.manualSay(char, "I can't chisel out the\nice with my bare hands.");
   }
};
chest.hitArea = chestDoor;
chest.onRollOver = _root.useArrow;
chest.onRelease = function()
{
   char.clickClipTarget(this);
};
chest.targetFunction = function()
{
   char._xscale = char.charScale;
   _root.popup("haunted/haunted_puzzle.swf", true);
};
phoneHandle.wait = 0;
phoneHandle.ringing = false;
phoneHandle.onEnterFrame = ringPhone;
phoneHandle.bx = phoneHandle._x;
phoneHandle.by = phoneHandle._y;
phone.hitArea = phoneHandle;
phone.onRollOver = _root.useArrow;
phone.onRelease = function()
{
   char.clickClipTarget(this);
};
phone.targetFunction = function()
{
   char._xscale = char.charScale;
   phoneHandle.t = 0;
   phoneHandle.onEnterFrame = answerPhone;
   phoneText.wait = 0;
   phoneText.onEnterFrame = function()
   {
      if(this._alpha < 100)
      {
         this._alpha += 5;
      }
      this.wait++;
      if(this.wait > 180)
      {
         delete this.onEnterFrame;
         this._alpha = 0;
         phoneHandle.onEnterFrame = ringPhone;
      }
   };
};
clocks.onRollOver = _root.useArrow;
clocks.onRelease = function()
{
   char.clickClipTarget(this);
};
clocks.targetFunction = function()
{
   char._xscale = char.charScale;
   _root.popup("haunted/haunted_clocks.swf", true);
};
arrowHit.onEnterFrame = function()
{
   if(this.hitTest(char.hit))
   {
      delete this.onEnterFrame;
      arrowShoot.play();
   }
};
item5.setMask(chaliceMask);
head1.hit = headHit1;
head2.hit = headHit2;
head1.hand = hand1;
head2.hand = hand2;
head1.by = head2.by = head1._y;
head1.onEnterFrame = head2.onEnterFrame = function()
{
   if(char.currentHit == this.hit)
   {
      this._y += (this.by + 10 - this._y) / 4;
      this.hand.nextFrame();
      if(this == head2 && !item3.fallen)
      {
         item3.fall();
      }
   }
   else
   {
      this._y += (this.by - this._y) / 4;
      this.hand.prevFrame();
   }
   this.hit._y = this._y;
};
_root.makeBackground();
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
var loader1 = new MovieClipLoader();
loader1.loadClip("creature.swf", char1);
Chars.push(char1);
this.createEmptyMovieClip("loadCheck", 1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   for(var _loc2_ = 0; _loc2_ < Chars.length; _loc2_++)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_, 1);
      }
   }
};
