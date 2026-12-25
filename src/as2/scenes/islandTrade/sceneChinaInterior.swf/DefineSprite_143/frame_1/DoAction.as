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
   char1.interaction = "chat";
   char1.q1 = "";
   char1.q2 = "Who are you?";
   char1.a2 = "I'm a ship merchant.\nAre you interested\nin purchasing a ship?";
   char1.q3 = "I'd like to\nbuy a ship.";
   if(tradeClip.loanPastDue())
   {
      char1.a3 = "You seem to have bad credit.\nTry repaying your loan first.";
   }
   else
   {
      char1.a3 = "Excellent.";
      char1.chatFunction3 = function()
      {
         tradeClip.showShipPane();
      };
   }
   makeCrew(char2, 5, 20000);
   char2.interaction = "chat";
   char2.q1 = "Who are you?";
   char2.a1 = "I'm an expert Shipwright.\nI can make repairs to a\nship while still at sea!";
   char2.q2 = "Can I hire you?";
   char2.a2 = "You can hire my services\nfor 20,000 doubloons.";
   char2.q3 = "You're hired!";
}
function boughtShip()
{
   char1.q2 = "Where's my ship?";
   char1.a2 = "Your new ship will be\nfitted and ready at the dock.\nNice doing business with you!";
   _root.manualSay(char1, char1.a2);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, null, 16639670, 10066329, "squint", "greekWiseGuy", "skullChinaGuy2", "skullChinaMerch", "bald", "skullChinaShipSell", "skullChinaShipSell", 1, "scroll", 1, "skullChinaShipSell");
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 1, null, 16639670, 0, "squint", "pPharaoh", "magician", 1, "skullChinaShipwright", "skullChinaShipwright", "skullOrleansGuard", 1, "mallet", "skullChinaShipwright", "skullChinaShipwright");
   char2.avatar.nextFrame();
   loadTrade();
}
baseGround = 944;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Dragon Cove Interior";
roomNo = 302;
hasItems = false;
_root.makeBackdrop();
_root.makeBackground();
_root.loadSceneChars(2);
