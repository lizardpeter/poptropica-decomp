function init()
{
   _root.navBar._visible = false;
   char.isPlayer = false;
   char._xscale = -100;
   delete char.jump;
   avatar = char.avatar;
   delete bg.onPress;
   delete _root.camera.onEnterFrame;
}
function init2()
{
   sledGame.init();
   backScroller.init(sledGame, true, 0.2 * sledGame.SCALE);
   this.onEnterFrame = doUpdate;
}
function doUpdate()
{
   paperScroller._x = -sledGame._x * invScale;
   paperScroller._y = -sledGame._y * invScale;
}
function doLose()
{
   delete this.onEnterFrame;
   var _loc2_ = this.attachMovie("LoseClip", "loseClip", this.getNextHighestDepth());
   _loc2_._x = 320;
   _loc2_._y = -_loc2_._height;
   _loc2_.vy = 0;
   _loc2_.btnRetry.onRelease = function()
   {
      char.loadScene("MineCart");
   };
   _loc2_.btnClose.onRelease = function()
   {
      char.loadScene("Mine01", 2900, 470);
   };
   _loc2_.onEnterFrame = function()
   {
      this.vy += -this._y / 16;
      this._y += this.vy;
      this.vy *= 0.8;
      if(Math.abs(this._y) <= 2 && Math.abs(this.vy) < 1)
      {
         this._y = 0;
         delete this.onEnterFrame;
      }
   };
}
function doLose()
{
   paperScroller.doStop();
   backScroller.doStop();
   var _loc3_ = this.attachMovie("LoseBox", "loseBox", this.getNextHighestDepth());
   _loc3_._x = -_root.camera._x + (640 - _loc3_._width) / 2;
   _loc3_._y = -_root.camera._y + (480 - _loc3_._height) / 2;
   _loc3_.btnClose.onRollOver = _root.useArrow;
   _loc3_.btnRetry.onRollOver = _root.useArrow;
   _loc3_.btnClose.onRelease = function()
   {
      char.loadScene("SurreyStreet", 110, 842);
   };
   _loc3_.btnRetry.onRelease = function()
   {
      char.loadScene("Sledding");
   };
}
function initChars()
{
   function startGame()
   {
      paperScroller.blendMode = "multiply";
      paperScroller._xscale *= invScale;
      paperScroller._yscale *= invScale;
      paperScroller.init(sledGame, true, 0.2);
      loader.removeListener(this);
      delete loader;
      _root.nextFrame();
   }
   char.createBackPlayer();
   char.avatar.nextFrame();
   paperScroller = sledGame.attachMovie("SimpleScroller", "paperScroller", sledGame.SLED_DEPTH - 10);
   var _loc3_ = paperScroller.createEmptyMovieClip("vectorArt", 1);
   invScale = 1 / sledGame.SCALE;
   var loader = new MovieClipLoader();
   loader.addListener(this);
   this.onLoadInit = startGame;
   loader.loadClip("scenes/islandWimpy/assets/PaperTile.jpg", _loc3_);
}
var HAND_RADIUS = 80;
var gravity = 1;
baseGround = 0;
gravity = 1.5;
leftLimit = 0;
rightLimit = 640;
upLimit = 0;
downLimit = 480;
roomName = "Descriptive Name";
roomNo = 0;
var char = sledGame.sled.char;
var avatar;
var paperScroller;
var invScale;
var bg = backScroller;
_root.loadSceneChars(0);
