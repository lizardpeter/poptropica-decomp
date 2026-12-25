function loadTrade()
{
   this.tradeClip = _root.createEmptyMovieClip("TradeClip", _root.popupBackDepth - 13);
   this.tradeClip.loadMovie("scenes/islandTrade/tradeInterface.swf");
   _global.gTradeUser = this;
}
function makeCrew(t, id, price)
{
   if(_global.TradeGame.player.hasCrew(id) == false)
   {
      t.targetFunction = function()
      {
         if(_global.TradeGame.player.gold < price)
         {
            t.a3 = "You cannot afford\nto hire me.";
         }
         else
         {
            t.a3 = "Aye Aye, Captain!\nI'll meet you at the ship.";
            t.askFunction3 = function()
            {
               _root.TradeClip.buyCrew(id, price);
               this.talkyText = this.a3;
               this.interaction = "phrase";
            };
         }
      };
   }
   else
   {
      t._visible = false;
   }
}
function tradeReady()
{
   _root.nextFrame();
}
function tradeReady(island)
{
   island.loadCrew(this, this.isCrewLeft);
   var myInit2 = init2;
   this.init2 = function()
   {
      tradeClip.visitPort();
      myInit2();
   };
}
function crewLoaded()
{
   shipNum = _global.TradeGame.player.ship.sType.id;
   shipFilters = shipLoader.filters;
   shipLoader.loadMovie("scenes/islandTrade/assets/shipSide" + shipNum + ".swf");
}
function makeTrader(t)
{
   t.interaction = "phrase";
   t.talkyText = "Let's trade!";
   t.sayFunction = function()
   {
      tradeClip.showTrade();
   };
}
function init()
{
   shipLoader.filters = shipFilters;
   setCannons();
   setStart();
   if(char.avatar.checkEvent(map.eventName))
   {
      hideBarrel();
      tooth._visible = false;
   }
   if(char.avatar.checkItem(KIT_NUM))
   {
      kit._visible = false;
      kit.id = null;
   }
}
function init2()
{
}
function setStart()
{
   makeTrader(char1);
   char1.q1 = "Who are you?";
   char1.a1 = "I'm a merchant.";
   char1.q2 = "What do you trade?";
   char1.a2 = "Grain, Spice, and Treasure.";
   char1.q3 = "I'd like to trade.";
   char1.a3 = "Ok.";
   char2.interaction = "phrase";
   char2.talkyText = "This be a dangerous place.\nToo dangerous for\nthe likes of you!";
   char3.interaction = "phrase";
   char3.talkyText = "Arr... ye best be movin' on.\nThis be a pirate's den!";
   char4.interaction = "phrase";
   char4.talkyText = "I be lookin' for a treasure\nmap. I hear it be in\nthe cavity in the cove.\nBut what be a cavity?";
}
function setCannons()
{
   cannon1.vx = 38;
   cannon1.vy = -15;
   cannon2.vx = -60;
   cannon2.vy = -10;
   cannon3.vx = 60;
   cannon3.vy = 0;
   cannon4.vx = 60;
   cannon4.vy = -10;
   cannon1.px = 1303;
   cannon1.py = 2525;
   cannon2.px = 518;
   cannon2.py = 2088;
   cannon3.px = 3222;
   cannon3.py = 1897;
   cannon4.px = 3233;
   cannon4.py = 1254;
}
function moveSmoke()
{
   this.vx *= 0.9;
   this.vy *= 0.9;
   this._x += this.vx;
   this._y += this.vy;
   this._xscale = this._yscale -= 4;
   if(this._xscale < 5)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
function addCannonBall(px, py, vx, vy) /*: 6 5 4 3 2 */
{
   ball = attachMovie("CannonBall", "ball" + getNextHighestDepth(), getNextHighestDepth());
   ball._x = px;
   ball._y = py;
   ball.vx = vx;
   ball.vy = vy;
   _root.takeClick._visible = true;
   panChar = ball;
   ball.onEnterFrame = moveBall;
}
function moveBall()
{
   this.vy += gravity;
   this._x += this.vx;
   this._y += this.vy;
   if(this._y > downLimit)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
      panChar = char;
      _root.takeClick._visible = false;
   }
   if(barrel._visible && barrel.currentHit == waterHit && this.hitTest(barrel.hit))
   {
      delete this.onEnterFrame;
      explode();
      this.removeMovieClip();
   }
}
function explode()
{
   for(i = 1; i <= 15; i++)
   {
      smoke = attachMovie("Smoke", "smoke" + getNextHighestDepth(), getNextHighestDepth());
      smoke._x = barrel._x + Math.random() * 10 - 5;
      smoke._y = barrel._y - Math.random() * 20;
      smoke.vx = Math.random() * 40 - 20;
      smoke.vy = Math.random() * 40 - 20;
      smoke._xscale = smoke._yscale = Math.random() * 100 + 100;
      smoke._rotation = Math.random() * 360;
      smoke.onEnterFrame = moveSmoke;
   }
   panChar = barrel;
   hideBarrel();
   shakeScene();
}
function hideBarrel()
{
   delete barrel.onEnterFrame;
   barrel._visible = false;
   barrel.id = null;
   gc1.id = null;
}
function shakeScene()
{
   mag = 6;
   t = 0;
   onEnterFrame = function()
   {
      t += 2;
      _x = mag * Math.sin(t);
      mag -= 0.1;
      if(mag <= 0)
      {
         delete onEnterFrame;
         _x = 0;
         dropTooth();
      }
   };
}
function dropTooth()
{
   map._visible = true;
   map.init();
   tooth.vy = 0;
   tooth.onEnterFrame = moveTooth;
}
function moveTooth()
{
   this.vy += gravity;
   this._y += this.vy;
   if(this._y > downLimit)
   {
      delete this.onEnterFrame;
      this._visible = false;
      _root.takeClick._visible = false;
      panChar = char;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(50, 50, 0, 0, "specific", 1, null, 9531728, 4470824, "open", "greekWiseGuy", "goat1", 1, "skullMerchant4", "skullMerchant4", "skullNavigator", 1, "bag", 1, "skullSam");
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 1, null, 9531728, 4470824, "squint", "skullPirate4", "scar", 1, "skullPirate4", "skullPirate4", "skullPirate4", 1, "pirateSword2", 1, "skullPirate2");
   char2.avatar.nextFrame();
   char3.createNPC(100, 100, 0, 0, "specific", 0, null, 16703704, 16362007, "open", "skullPirate5", "scuffMarks", "eyePatch", "skullPirate5", "skullPirate5", "skullPirate5", 1, "pirateSword2", "1 ", "skullPirate5");
   char3.avatar.nextFrame();
   char4.createNPC(100, 100, 0, 0, "specific", 1, null, 16639670, 0, "squint", "pPharaoh", "skullPirate6", 1, "skullPirate6", "skullPirate6", "skullMainServant", 1, "pirateSword2", 1, "skullPirate2");
   char4.avatar.nextFrame();
   loadTrade();
}
baseGround = 2770;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Pirate Outpost Port";
roomNo = 304;
hasItems = false;
portID = 4;
MAP_NUM = 186;
KIT_NUM = 188;
var isCrewLeft = true;
flipShip = true;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(4);
