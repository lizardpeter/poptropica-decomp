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
function init()
{
   setStart();
}
function init2()
{
}
function setStart()
{
   makeCrew(char1, 4, 20000);
   char1.interaction = "phrase";
   char1.talkyText = "I used to serve under\nCaptain Crawfish, but he\nmade me walk the plank!";
   char1.sayFunction = function()
   {
      delete this.sayFunction;
      this.interaction = "chat";
      this.onPress();
   };
   char1.q1 = "What did you do\nfor Captain Crawfish?";
   char1.a1 = "I fired cannons.\nI can fire twice as fast\nas any other man!";
   char1.q2 = "Can I hire you?";
   char1.a2 = "You can have my services\nfor 20,000 doubloons.";
   char1.q3 = "You're hired!";
   char2.interaction = "phrase";
   char2.talkyText = "Arr... can't ye\nsee I be busy?";
   char2.action("hammer");
   char2.sayFunction = function()
   {
      this.action("hammer");
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, null, 13806194, 4470824, "squint", "astroGuard1", "skullPirate1", 1, "skullCannon", "skullPirate8", "skullPirate4", 1, 1, "skullCannon", "skullCannon");
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 13806194, 5257770, "squint", "hades", "skullMainFarmer2", "eyePatch", "skullPirate7", "skullPirate7", "skullPirate7", 1, 1, "skullPirate3", "skullPirate7");
   char2.avatar.nextFrame();
   loadTrade();
}
baseGround = 665;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Pirate Outpost Interior";
roomNo = 304;
hasItems = false;
_root.makeBackground();
_root.loadSceneChars(2);
