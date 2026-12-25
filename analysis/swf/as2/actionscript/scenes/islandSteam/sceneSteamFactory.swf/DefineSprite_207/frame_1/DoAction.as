function init()
{
   function loadSprocket()
   {
      createEmptyMovieClip("sprocket",getNextHighestDepth());
      sprocket.loadMovie("scenes/islandSteam/assets/sprocket.swf");
   }
   if(char.avatar.checkEvent("steam_sprocketFollows") || _root.desc == "SteamShop")
   {
      loadSprocket();
   }
   if(char.avatar.checkItem(MOTOR_NUM) || char.avatar.checkEvent("steam_usedMotor"))
   {
      motor._visible = false;
      motor.id = null;
   }
   else
   {
      getFunction = function()
      {
         delete getFunction;
         _root.manualSay(sprocket,"The Steam Motor! Another\nitem Zack was missing.");
      };
   }
   if(char.avatar.checkEvent("steam_poweredFactory"))
   {
      startFactory();
   }
   else
   {
      setFactory();
   }
   setPullLever();
   setBubbles();
}
function init2()
{
}
function initSprocketTalk()
{
   sprocket.interaction = "phrase";
   sprocket.talkyText = "Wow! I\'ve never been\ndown here before.";
}
function setSprocketHelp()
{
   sprocket.interaction = "phrase";
   sprocket.talkyText = "Need some help?";
   sprocket.targetFunction = function()
   {
      _root.takeClick._visible = true;
   };
   sprocket.sayFunction = function()
   {
      _root.manualSay(char,"Yes! Can you hold\ndown that lever for me?");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         panChar = sprocket;
         sprocket.targetClip = leverTarget;
         sprocket.changeFace(3);
         leverTarget.wait = 0;
         leverTarget.onEnterFrame = function()
         {
            this._y = lever2._y + 70;
            if(Math.abs(sprocket.vx) < 1)
            {
               this.wait++;
               if(this.wait == 10)
               {
                  lever2.forceDown = true;
               }
               else if(this.wait == 30)
               {
                  _root.takeClick._visible = false;
                  delete this.onEnterFrame;
                  panChar = char;
                  delete sprocket.sayFunction;
                  delete sprocket.targetFunction;
                  sprocket.interaction = "statement";
                  char.talkyText = "Thanks for the help!";
               }
            }
         };
      };
   };
}
function setFactory()
{
   i = 1;
   while(i <= 6)
   {
      this["light" + i]._visible = false;
      btn = this["btn" + i];
      btn.targetClip = this["btnTarget" + i];
      btn.targetClip.btn = btn;
      btn.light = this["light" + i];
      btn.onRollOver = _root.useArrow;
      btn.onRelease = function()
      {
         char.clickClipTarget(this.targetClip);
      };
      btn.targetClip.targetFunction = function()
      {
         delete this.btn.onRollOver;
         delete this.btn.onRelease;
         this.btn.play();
         this.btn.light._visible = true;
      };
      i++;
   }
   i = 1;
   while(i <= 2)
   {
      lever = this["lever" + i];
      lever.platform = this["lp" + i];
      lever.topY = lever._y;
      lever.botY = 2690;
      lever.onEnterFrame = moveLever;
      lever.onRollOver = _root.useArrow;
      lever.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      i++;
   }
}
function moveLever()
{
   if(this.forceDown || char.currentHit == this.platform && char.vSpeed == 0)
   {
      this.activated = true;
      this._y = this.platform._y += (this.botY - this._y) / 8;
      if(!this.checking && this._y > this.botY - 2)
      {
         this.checking = true;
         checkLevers();
      }
   }
   else
   {
      this.checking = false;
      this.activated = false;
      this._y = this.platform._y += (this.topY - this._y) / 4;
   }
}
function checkLevers()
{
   winning = true;
   i = 1;
   while(i <= 6)
   {
      if(!this["light" + i]._visible)
      {
         winning = false;
      }
      i++;
   }
   if(!winning)
   {
      _root.manualSay(char,"Hmm, Nothing happened.");
      return undefined;
   }
   i = 1;
   while(i <= 2)
   {
      if(!this["lever" + i].activated)
      {
         winning = false;
      }
      i++;
   }
   if(winning)
   {
      char.avatar.completeEvent("steam_poweredFactory");
      startFactory();
      _root.takeClick._visible = true;
      panChar = rPlatform2;
      wait = 0;
      onEnterFrame = function()
      {
         wait++;
         if(wait > 90)
         {
            delete onEnterFrame;
            panChar = char;
            _root.takeClick._visible = false;
         }
      };
   }
   else
   {
      _root.manualSay(char,"Nothing... perhaps both\nlevers need to be\npressed down at once??");
      if(!sprocketCanHelp)
      {
         sprocketCanHelp = true;
         setSprocketHelp();
      }
   }
}
function startFactory()
{
   delete lever1.onEnterFrame;
   delete lever2.onEnterFrame;
   hand.onEnterFrame = function()
   {
      this._rotation += (80 - this._rotation) / 12;
   };
   sprocket.targetClip = char;
   rPlatform1.init();
   rPlatform2.init();
}
function setPullLever()
{
   pullLever.onRollOver = _root.useArrow;
   pullLever.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   pullLever.targetFunction = function()
   {
      delete this.onRollOver;
      delete this.onRelease;
      startLift();
      this.art.onEnterFrame = function()
      {
         this._rotation += 3;
         if(this._rotation > 15)
         {
            delete this.onEnterFrame;
         }
      };
   };
}
function startLift()
{
   lift.t = 0;
   lift.by = lift._y - 150;
   lift.onEnterFrame = function()
   {
      this.t += 0.04;
      this._y = this.by + 150 * Math.cos(this.t);
      liftHit._y = this._y;
   };
}
function setBubbles()
{
   bubbleTopY = bubble1._y;
   bubbleMidY = bubble2._y;
   bubbleBotY = 695;
   bubble1.vy = bubble2.vy = 0;
   bubble1.t = bubble2.t = 0;
   bubble1.onEnterFrame = bubble2.onEnterFrame = moveBubble;
   monsterTarget.onEnterFrame = function()
   {
      if(char._y < 500 && char._x > 2700)
      {
         if(!sprocketScared)
         {
            sprocketScared = true;
            sprocket.targetClip = monsterTarget;
            sprocket.changeFace(4);
            delete sprocket.targetFunction;
            sprocket.interaction = "statement";
            char.talkyText = "Something\'s scared him!";
         }
      }
      else if(sprocketScared)
      {
         sprocketScared = false;
         sprocket.targetClip = char;
         sprocket.interaction = "phrase";
      }
   };
}
function moveBubble()
{
   if(char._y < 550)
   {
      this._visible = true;
      this.id = "hit";
      this.vy += 1;
      if(this._y < bubbleMidY)
      {
         this.vy *= 0.8;
      }
      else
      {
         this.t += 0.5;
         this._yscale = 100 + 20 * Math.sin(this.t);
      }
      this._y += this.vy;
      if(this._y > bubbleBotY)
      {
         this.vy = 0;
         this.t = 0;
         this._yscale = 100;
         this._y = bubbleTopY;
      }
   }
   else
   {
      this._visible = false;
      this.id = null;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 2744;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Steam Factory";
roomNo = 332;
hasItems = false;
MOTOR_NUM = 209;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
