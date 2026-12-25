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
   if(char.avatar.checkItem(CRACKER_NUM) || char.avatar.checkEvent("trade_gotParrot"))
   {
      cracker._visible = false;
      cracker.id = null;
   }
}
function init2()
{
}
function setStart()
{
   char1.interaction = "phrase";
   char1.talkyText = "If I had a treasure map,\nI wouldn't have to work\nin this dingy pub\nday and night!";
   char2.interaction = "phrase";
   char2.talkyText = "If ye come across an ugly cur\nnamed Scurvy Sam, let me know.";
   char3.interaction = "phrase";
   char3.talkyText = "This cracker be hard as\nrock! How am I supposed to\neat it with no teeth?";
   makeCrew(char4, 2, 12000);
   char4.interaction = "chat";
   char4.q1 = "Who are you?";
   char4.a1 = "I'm a Navigator. I can\nincrease your ship's speed.";
   char4.q2 = "How much would it\ncost to hire you?";
   char4.a2 = "Fork over 12,000 Doubloons\nand I'll join your crew.";
   char4.q3 = "You're hired!";
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16506827, 7489066, "squint", "pPharaoh", "beardMed3", 1, "skullBartender", "skullPirate2", "skullMainGov", 1, 1, "fisherman3", "skullSam");
   char1.avatar.nextFrame();
   char2.createNPC(200, 200, 0, 0, "specific", 0, null, 13806194, 0, "squint", "skullPirate9", 1, 1, "skullPirate9", "skullPirate9", "skullPirate4", 1, 1, "skullPirate3", "skullPirate7");
   char2.avatar.nextFrame();
   char3.createNPC(200, 200, 0, 0, "specific", 1, null, 16703704, 10066329, "squint", "FLpirate3", "skullPirate8", "eyePatch", "skullPirate8", "skullPirate8", "skullPirate8", 1, 1, "skullMainFarmer2", "FLpirate3");
   char3.avatar.nextFrame();
   char4.createNPC(100, 100, 0, 0, "specific", 0, null, 16703704, 13457961, "open", "skullNavigator", "freckles", 1, "skullNavigator", "skullNavigator", "skullNavigator", 1, "scroll", 1, "skullNavigator");
   char4.avatar.nextFrame();
   loadTrade();
}
baseGround = 862;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Parrot Port Interior";
roomNo = 303;
hasItems = false;
CRACKER_NUM = 185;
_root.makeBackground();
_root.loadSceneChars(4);
