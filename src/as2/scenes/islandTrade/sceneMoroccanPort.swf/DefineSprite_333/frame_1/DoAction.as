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
            t.a3 = "Ye cannot afford\nto hire me.";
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
   setStart();
   setLights();
   if(char.avatar.checkEvent(map.eventName))
   {
      gotMap = true;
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
   char2.talkyText = "All of the town's\nlights are connected.\nI wonder why that is?";
   char3.interaction = "phrase";
   char3.talkyText = "When you turn on one lamp,\ntwo others turn off!\nIt's maddening!";
   char4.interaction = "phrase";
   char4.talkyText = "Look to the archway for\nthe proper combination.\nIf you get it right, a\nparchment will appear!";
   char5.interaction = "phrase";
   char5.talkyText = "Rumor has it that the town's\nlamplighter hid a piece of\nthe map in an ingenious way.";
   char6.interaction = "phrase";
   char6.talkyText = "Don't even think about it.";
}
function setLights()
{
   lights = new Array();
   for(i = 0; i <= 4; i++)
   {
      light = this["light" + i];
      lights.push(light);
      turnOff(light);
   }
   light0.lights = [lights[2], lights[4]];
   light1.lights = [lights[0], lights[2]];
   light2.lights = [lights[1], lights[3]];
   light3.lights = [lights[0], lights[4]];
   light4.lights = [lights[1], lights[2]];
}
function flicker()
{
   this._xscale = this._yscale = Math.random() * 10 - 95;
}
function turnOn()
{
   delete this.onRollOver;
   delete this.onRelease;
   this.onEnterFrame = flicker;
   this._alpha = 100;
   panTo(this.lights[0], this.lights[1]);
}
function turnOff(clip)
{
   clip.onRollOver = _root.useArrow;
   clip.onRelease = turnOn;
   clip._alpha = 0;
   delete clip.onEnterFrame;
}
function panTo(clip1, clip2) /*: 4 3 2 */
{
   _root.takeClick._visible = true;
   panLight1 = clip1;
   panLight2 = clip2;
   wait = 0;
   onEnterFrame = waitToPan;
}
function waitToPan()
{
   wait++;
   if(wait > 20)
   {
      if(panLight1._alpha == 100)
      {
         panChar = panLight1;
      }
      else if(panLight2._alpha == 100)
      {
         panChar = panLight2;
      }
      else
      {
         delete onEnterFrame;
         checkLights();
         return;
      }
      onEnterFrame = panToLight;
   }
}
function panToLight()
{
   if(Math.abs(_root.delX) < 0.1 && Math.abs(_root.delY) < 0.1)
   {
      turnOff(panChar);
      wait = 0;
      onEnterFrame = waitToPan;
   }
}
function checkLights()
{
   if(!gotMap && light0._alpha == 100 && light1._alpha == 100 && light2._alpha == 0 && light3._alpha == 100 & light4._alpha == 0)
   {
      showMap();
   }
   else
   {
      panChar = char;
      _root.takeClick._visible = false;
   }
}
function showMap()
{
   gotMap = true;
   _root.takeClick._visible = true;
   panChar = map;
   map.by = map._y;
   map._y -= 100;
   map._visible = true;
   map.onEnterFrame = function()
   {
      this._y += 1;
      if(this._y >= this.by)
      {
         delete this.onEnterFrame;
         this.init();
         panChar = char;
         _root.takeClick._visible = false;
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 0, null, 13806194, 4470824, "open", "aphrodite", 1, 1, "skullMoroLady1", "skullMoroLady1", "skullMoroLady1", 1, "bag", "skullMoroLady1", "skullMoroLady1");
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 0, null, 13806194, 5257770, "squint", "skullNavigator", 1, "skullMoroLady2", "skullMoroLady2", "skullMoroLady2", "skullMoroLady2", 1, 1, "skullElegantLady", "skullMoroLady2");
   char2.avatar.nextFrame();
   char3.createNPC(100, 100, 0, 0, "specific", 1, null, 13806194, 5257770, "squint", "fisherman", "goat7", 1, "skullMoroGuy1", "skullMoroGuy1", "skullMoroGuy1", 1, 1, 1, "skullMoroGuy1");
   char3.avatar.nextFrame();
   char4.createNPC(100, 100, 0, 0, "specific", 1, null, 13806194, 13421772, "squint", "leo", "beardMed1", 1, "skullMoroGuy2", "skullMoroGuy2", "skullMoroGuy2", 1, 1, 1, "skullMoroGuy2");
   char4.avatar.nextFrame();
   char5.createNPC(100, 100, 0, 0, "specific", 0, null, 13806194, 4470824, "open", "skullNavigator", 1, "skullMoroLady3", "skullMoroLady3", "skullMoroLady3", "skullMoroLady3", 1, 1, "skullMoroLady3", "skullMoroLady3");
   char5.avatar.nextFrame();
   char6.createNPC(100, 100, 0, 0, "specific", 1, null, 13806194, 13421772, "squint", "leo", 1, "egyptDigger", "egyptDigger", "skullMoroGuy3", "skullMoroGuy3", "skullMoroGuy3", "skullMoroGuy3", 1, "skullMoroGuy3");
   char6.avatar.nextFrame();
   loadTrade();
}
baseGround = 1530;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Golden Harbor Port";
roomNo = 305;
hasItems = false;
portID = 1;
MAP_NUM = 186;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(6);
