function charIsReady()
{
   if(char.avatar.overshirtFrame == "TTamulet")
   {
      showAmuletMenu();
   }
}
function showAmuletMenu()
{
   if(_root.woodland_amuletMenu == undefined)
   {
      _root.createEmptyMovieClip("woodland_amuletMenu", _root.navDepth - 15);
      _root.woodland_amuletMenu.loadMovie("scenes/islandWoodland/assets/amuletMenu.swf");
   }
   else
   {
      _root.woodland_amuletMenu._visible = true;
      _root.woodland_amuletMenu.init();
   }
}
function hideAmuletMenu()
{
   _root.woodland_amuletMenu._visible = false;
   removeStrength();
   removeFlight();
   removeSpeed();
}
function equipStrength()
{
   removeFlight();
   removeSpeed();
   growClip.grounded = false;
   growClip.onEnterFrame = growChar;
   strengthEquipped = true;
   char.avatar.FunBrain_so.data.woodland_strengthEquipped = true;
   char.avatar.facialFrame = "pTroll";
   char.avatar.setParts();
   char.action("stomp");
   buttonGlow._visible = true;
   buttonGlow._x = this._x;
   buttonGlow._y = this._y;
}
function removeStrength()
{
   growClip.onEnterFrame = shrinkChar;
   strengthEquipped = false;
   char.avatar.FunBrain_so.data.woodland_strengthEquipped = false;
   if(char.avatar.facialFrame == "pTroll")
   {
      char.avatar.facialFrame = 1;
      char.avatar.setParts();
      char.avatar.savePartsToSO();
   }
}
function equipFlight()
{
   removeStrength();
   removeSpeed();
   char.soaring = true;
   flightEquipped = true;
   char.avatar.FunBrain_so.data.woodland_flightEquipped = true;
   char.airControl = false;
   char.avatar.packFrame = "TT_elfQueen";
   char.avatar.setParts();
   char.action("score");
}
function removeFlight()
{
   char.soaring = false;
   flightEquipped = false;
   char.avatar.FunBrain_so.data.woodland_flightEquipped = false;
   if(char.avatar.packFrame == "TT_elfQueen")
   {
      char.avatar.packFrame = 1;
      char.avatar.setParts();
      char.avatar.savePartsToSO();
   }
}
function equipSpeed()
{
   removeStrength();
   removeFlight();
   speedEquipped = true;
   char.avatar.FunBrain_so.data.woodland_speedEquipped = true;
   char.avatar.facialFrame = "TT_goblin";
   char.avatar.setParts();
   char.action("proud");
   if(_root.desc == "FinalBattle")
   {
      char.speedFactor = 2;
   }
   else
   {
      char.speedFactor = 1.5;
   }
}
function removeSpeed()
{
   char.speedFactor = 1;
   speedEquipped = false;
   char.avatar.FunBrain_so.data.woodland_speedEquipped = false;
   if(char.avatar.facialFrame == "TT_goblin")
   {
      char.avatar.facialFrame = 1;
      char.avatar.setParts();
      char.avatar.savePartsToSO();
   }
}
function growChar()
{
   if(char._yscale < 150)
   {
      char.charScale *= 1.05;
      char._yscale *= 1.05;
      char._xscale *= 1.05;
   }
   else if(!char.jumping)
   {
      if(!this.grounded)
      {
         this.grounded = true;
         shakeScene();
      }
   }
   else
   {
      this.grounded = false;
   }
}
function shrinkChar()
{
   if(char._yscale > 100)
   {
      char.charScale *= 0.95;
      char._yscale *= 0.95;
      char._xscale *= 0.95;
   }
   else
   {
      delete this.onEnterFrame;
   }
}
function shakeScene()
{
   createEmptyMovieClip("sceneShaker", getNextHighestDepth());
   sceneShaker.t = 0;
   sceneShaker.mag = 6;
   sceneShaker.onEnterFrame = function()
   {
      this.t += 0.7853981633974483;
      scene._y = Math.abs(this.mag * Math.sin(this.t));
      this.mag -= 0.1;
      if(this.mag <= 0)
      {
         delete this.onEnterFrame;
         scene._y = 0;
      }
   };
}
camera = _parent._parent;
scene = _parent;
char = _parent.char;
gameWidth = 640;
gameHeight = 480;
createEmptyMovieClip("growClip", getNextHighestDepth());
scene.campaignName = "WoodlandPromo";
onEnterFrame = function()
{
   if(char.avatar._currentframe > 1)
   {
      delete onEnterFrame;
      charIsReady();
   }
};
