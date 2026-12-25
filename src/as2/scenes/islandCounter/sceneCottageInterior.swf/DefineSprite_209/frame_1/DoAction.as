function init()
{
   setObjects();
   if(char.avatar.checkEvent("cf_beatBoss"))
   {
      bgVector.nextFrame();
      _root.makeBackground();
      fake._visible = false;
      fakeHit._visible = false;
   }
   else if(char.avatar.checkEvent("cf_escapedBonds"))
   {
      fake._visible = false;
      fakeHit._visible = false;
   }
   else
   {
      hatch._visible = false;
      hatchHit._visible = false;
      setFake();
   }
}
function setObjects()
{
   obj1.sayText = "The chest is locked.";
   obj2.sayText = "There's nothing\nin the pitcher.";
   obj3.sayText = "Nothing but china in there.";
   obj4.sayText = "Nothing important\nin these drawers.";
   obj5.sayText = "I don't see anything\nuseful in here.";
   obj6.sayText = "They smell nice.";
   for(i = 1; i <= 6; i++)
   {
      obj = this["obj" + i];
      obj.onRollOver = _root.useArrow;
      obj.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      obj.targetFunction = function()
      {
         _root.manualSay(char, this.sayText);
      };
   }
}
function setFake()
{
   fakeHit.onRollOver = _root.useArrow;
   fakeHit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   fakeHit.targetFunction = function()
   {
      _root.takeClick._visible = true;
      _root.manualSay(char, "Hmmm, the painting is\nslightly peeled back.");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         char.clickClipTarget(fakeJump);
         fake.play();
      };
   };
}
function revealScream()
{
   _root.manualSay(char, "It's the Scream!!!");
   char.sayFunction = function()
   {
      delete this.sayFunction;
      getThunked();
   };
}
function getThunked()
{
   createEmptyMovieClip("blackness", getNextHighestDepth());
   blackness.lineStyle(0, 0, 0);
   blackness.beginFill(0);
   blackness.moveTo(char._x - 500, char._y - 500);
   blackness.lineTo(char._x + 500, char._y - 500);
   blackness.lineTo(char._x + 500, char._y + 500);
   blackness.lineTo(char._x - 500, char._y + 500);
   blackness.endFill();
   blackness._alpha = 0;
   blackness.onEnterFrame = function()
   {
      if(this._alpha < 100)
      {
         this._alpha += 10;
      }
      else
      {
         delete this.onEnterFrame;
         _root.manualSay(char, "Hey! Who turned\nout the lights?");
         char.sayFunction = function()
         {
            delete this.sayFunction;
            showSounds();
         };
      }
   };
}
function showSounds()
{
   blackness.wait = 0;
   blackness.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait == 120)
      {
         delete this.onEnterFrame;
         char.loadScene("InterrogationRoom", 580, 510);
      }
      else if(this.wait == 40)
      {
         _root.showSound("pow", char._x - 20, char._y - 50, 3);
      }
      else if(this.wait == 20)
      {
         _root.showSound("whack", char._x + 20, char._y - 70, 3);
      }
      else if(this.wait == 10)
      {
         _root.showSound("thump", char._x, char._y - 30, 3);
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 690;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Cottage Interior";
roomNo = 216;
hasItems = false;
INGREDIENT_NUM = 137;
_root.makeBackground();
_root.loadSceneChars(0);
