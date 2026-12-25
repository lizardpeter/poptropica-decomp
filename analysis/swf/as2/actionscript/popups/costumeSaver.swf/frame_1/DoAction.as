function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char.nextFrame();
   buildChar(1);
   buildChar(2);
   buildChar(3);
   play();
}
function buildChar(id)
{
   this["mod" + id].avatar.nextFrame();
   this["mod" + id].nextFrame();
   this["mod" + id].npc = true;
   this["mod" + id].ground = this["char" + id]._y;
   if(this["savedChar" + id])
   {
      this["mod" + id].avatar.setLook(this["savedChar" + id].split(","));
      this["mod" + id].avatar.specialAbility = "none";
      this["mod" + id].avatar.specialAbilityParams = null;
      this["mod" + id].avatar.setParts();
   }
   else
   {
      this["btnCostumize" + id]._alpha = 30;
      this["btnCostumize" + id].enabled = false;
      this["mod" + id]._visible = false;
   }
}
function loadLooks()
{
   if(cookie.userData)
   {
      if(cookie.userData.savedChar1)
      {
         savedChar1 = cookie.userData.savedChar1[0];
      }
      if(cookie.userData.savedChar2)
      {
         savedChar2 = cookie.userData.savedChar2[0];
      }
      if(cookie.userData.savedChar3)
      {
         savedChar3 = cookie.userData.savedChar3[0];
      }
   }
   else
   {
      cookie.userData = new Object();
   }
}
stop();
_root.useArrow();
confirmBox._visible = false;
_root.popupBack._visible = true;
baseGround = char._y;
gravity = 1.5;
bg.onRollOver = function()
{
};
var cookie = _root.camera.scene.char.avatar.FunBrain_so.data;
var savedChar1 = null;
var savedChar2 = null;
var savedChar3 = null;
var Chars = new Array();
var loader0 = new MovieClipLoader();
loader0.loadClip("char.swf",char);
Chars.push(char);
var loader1 = new MovieClipLoader();
loader1.loadClip("char.swf",mod1);
Chars.push(mod1);
var loader2 = new MovieClipLoader();
loader2.loadClip("char.swf",mod2);
Chars.push(mod2);
var loader3 = new MovieClipLoader();
loader3.loadClip("char.swf",mod3);
Chars.push(mod3);
loadLooks();
this.createEmptyMovieClip("loadCheck",1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   var _loc2_ = 0;
   while(_loc2_ < Chars.length)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_,1);
      }
      _loc2_ = _loc2_ + 1;
   }
};
