function startTonicTimer()
{
   tonicTimer = scene.createEmptyMovieClip("tonicTimer" + scene.getNextHighestDepth(),scene.getNextHighestDepth());
   tonicTimer.wait = 0;
   tonicTimer.tonicEndFunction = tonicEndFunction;
   tonicTimer.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > 310)
      {
         delete this.onEnterFrame;
         this.tonicEndFunction();
         this.removeMovieClip();
      }
   };
}
interactive = true;
char = _root.camera.scene.char;
scene = _root.camera.scene;
btnUse.onRelease = function()
{
   if(char.avatar.inHorse)
   {
      _root.manualSay(char,"It\'s probably not a good\nidea to use this while\nriding a horse.");
   }
   else
   {
      tonicFunction();
      char.action("pop");
      _root.makeTonicSmoke();
   }
   _root.popupBack.btnClose.onRelease();
};
i = 1;
while(i <= 5)
{
   btn = this["btnDrink" + i];
   btn.num = i;
   btn.onRelease = function()
   {
      tonics.gotoAndStop(this.num);
      tonicFunction = this.tonicFunction;
   };
   i++;
}
tonicFunction = btnDrink1.tonicFunction = function()
{
   _root.camera.scene.startInvisibilityPotion();
   char.phantom(15);
   _root.manualSay(char,"I\'m nearly invisible!\nI wonder how long\nthis will last.");
   tonicEndFunction = function()
   {
      if(_root.desc == "CanyonHideout")
      {
         return undefined;
      }
      _root.makeTonicSmoke();
      _root.camera.scene.char.unPhantom();
      _root.camera.scene.char.action("pop");
   };
   startTonicTimer();
};
btnDrink2.tonicFunction = function()
{
   _root.manualSay(char,"Strange, I feel like my mind and\neyes are working twice as fast!\nThis could come in handy.");
};
btnDrink3.tonicFunction = function()
{
   char.shrink();
   _root.manualSay(char,"I\'m tiny! Let\'s hope\nthis doesn\'t last long.");
   tonicEndFunction = function()
   {
      _root.makeTonicSmoke();
      _root.camera.scene.char.unShrink();
      _root.camera.scene.char.action("pop");
   };
   startTonicTimer();
};
btnDrink4.tonicFunction = function()
{
   char.bigHead(200);
   _root.manualSay(char,"What happened to\nmy head!? I hope this\nwears off soon!");
   tonicEndFunction = function()
   {
      _root.makeTonicSmoke();
      _root.camera.scene.char.unBigHead();
      _root.camera.scene.char.action("pop");
   };
   startTonicTimer();
};
btnDrink5.tonicFunction = function()
{
   char.avatar.marksFrame = "MaintenanceMan";
   char.avatar.loadPart("marks",char.avatar.marksFrame);
   char.avatar.head.marks.onEnterFrame = function()
   {
      delete this.onEnterFrame;
      this.hairShape._yscale = 150;
   };
   _root.manualSay(char,"Maybe that wasn\'t\nsuch a good idea.\nI look ridiculous!");
   tonicEndFunction = function()
   {
      _root.makeTonicSmoke();
      _root.camera.scene.char.avatar.head.marks.hairShape._yscale = 100;
      _root.camera.scene.char.avatar.marksFrame = 1;
      _root.camera.scene.char.avatar.loadPart("marks",1);
      _root.camera.scene.char.action("pop");
   };
   startTonicTimer();
};
_root.makeTonicSmoke = function()
{
   i = 0;
   var _loc2_;
   while(i < 20)
   {
      _loc2_ = _root.camera.scene.attachMovie("Dust","dust" + _root.camera.scene.getNextHighestDepth(),_root.camera.scene.getNextHighestDepth());
      _loc2_.xVel = Math.random() * 10 - 5;
      _loc2_.yVel = Math.random() * 10 - 5;
      _loc2_._x = char._x + Math.random() * 20 - 10;
      _loc2_._y = char._y - 20 - Math.random() * 60;
      _loc2_._xscale = _loc2_._yscale = Math.random() * 50 + 50;
      _loc2_._alpha = 500;
      i++;
   }
};
