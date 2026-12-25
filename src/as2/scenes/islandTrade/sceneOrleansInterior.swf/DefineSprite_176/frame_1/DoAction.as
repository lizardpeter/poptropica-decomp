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
   char1.interaction = "phrase";
   char1.talkyText = "Sorry, can't talk...\nlots of work to do.";
   makeCrew(char2, 3, 15000);
   char2.interaction = "chat";
   char2.q1 = "Who are you?";
   char2.a1 = "I'm a Cargo Master.\nI can increase your\ncargo capacity by 50%!";
   char2.q2 = "How much would it\ncost to hire you?";
   char2.a2 = "I'll join your crew\nfor 15,000 Doubloons.";
   char2.q3 = "You're hired!";
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200, 200, 0, 0, "specific", 1, null, 13806194, 4470824, "squint", 16, "freckles", 1, "skullCannon", "skullPirate2", "skullPirate4", 1, 1, "skullWarehouse", "skullCannon");
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 1, null, 16639670, 16362007, "squint", 15, "beardMed2", 1, "skullWarehouse1", "skullMainFarmer2", "skullMainServant", 1, 1, 1, "skullCannon");
   char2.avatar.nextFrame();
   loadTrade();
}
baseGround = 855;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Bouffant Bay Interior";
roomNo = 301;
hasItems = false;
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(2);
