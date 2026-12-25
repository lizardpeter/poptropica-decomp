function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandWoodland/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 0, "undefined", 16703704, 15764267, "squint", "astroPrincess", "townie8", "sponsorMargo", "Sears1", "mtFeeder", "TT_mom", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 16703704, 15764267, "open", 14, "freckles", 1, 10, "TT_boy", "edison", 1, 1, 1, 1);
   char2.avatar.nextFrame();
   _root.blankNPC(char3);
   _root.nextFrame();
}
function adPrep()
{
   adRemove1.id = null;
}
function init()
{
   _root.checkNPCFriend(char3);
   if(char.avatar.checkItem(medalNum))
   {
      setEnd();
   }
   else
   {
      setStart();
   }
   setSign();
}
function init2()
{
}
function setStart()
{
   char1.interaction = "phrase";
   char1.talkyText = "Our village is being attacked\nby monsters in the woods!\nNo one is safe!";
   char2.interaction = "phrase";
   char2.talkyText = "I saw one. A goblin.\nJust like the movies!";
}
function setEnd()
{
   char1.interaction = "phrase";
   char1.talkyText = "Our village is safe\nagain, thanks to you.";
   char2.interaction = "phrase";
   char2.talkyText = "I can't believe you actually went\ninto the woods and saw all\nthose creatures! I'm so jealous!";
}
function setSign()
{
   sign.radius = sign._y - signPlatform._y;
   sign.vr = 0;
   sign.onEnterFrame = function()
   {
      this.vr += -this._rotation / 12;
      if(char.currentHit == signPlatform)
      {
         this.vr += (char._x - this._x) / 50;
      }
      this.vr *= 0.8;
      this._rotation += this.vr;
      this.radians = 3.141592653589793 * this._rotation / 180 - 1.5707963267948966;
      signPlatform._rotation = this._rotation;
      signPlatform._x = this._x + this.radius * Math.cos(this.radians);
      signPlatform._y = this._y + this.radius * Math.sin(this.radians);
      signPlatform.speed = this.vr * 2;
   };
}
baseGround = 1840;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Main Street";
roomNo = 620;
rune1Num = 430;
rune2Num = 431;
rune3Num = 432;
rune4Num = 433;
rune5Num = 434;
amuletNum = 435;
shardsNum = 436;
medalNum = 1026;
loadSharedContent();
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(3);
