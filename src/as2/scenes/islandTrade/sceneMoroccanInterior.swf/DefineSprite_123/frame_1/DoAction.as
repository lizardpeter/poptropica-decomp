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
function init()
{
   char1.interaction = "chat";
   char1.q1 = "";
   char2.interaction = "phrase";
   char2.talkyText = "If you need a loan,\nplease speak with\nthe Loan Officer.";
   char1.targetFunction = setLoanTalk;
   setLoanTalk();
}
function setLoanTalk()
{
   if(_global.TradeGame.player.loan != null)
   {
      char1.q2 = "Who are you?";
      char1.a2 = "I'm the Loan Officer. Are\nyou ready to pay back your loan?";
      char1.q3 = "I'd like to pay back\nmy loan now.";
      setPayText();
   }
   else
   {
      char1.q2 = "Who are you?";
      char1.a2 = "I'm the Loan Officer. Are\nyou in need of a loan?";
      char1.q3 = "I need a loan.";
      char1.a3 = "Very well...";
      char1.chatFunction3 = tryGetLoan;
   }
}
function setNoLoan()
{
}
function setPayText()
{
   if(_global.TradeGame.player.canPayLoan() == true)
   {
      char1.a3 = "Very well...\nThank you for your payment.";
      char1.chatFunction3 = tryPayLoan;
   }
   else
   {
      char1.a3 = "You can't afford to pay off\nyour loan right now.";
   }
}
function tryPayLoan()
{
   tradeClip.repayLoan();
}
function tryGetLoan()
{
   if(tradeClip.showNewLoan() == false)
   {
      _root.manualSay(char1, "You already have a loan.");
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 1, null, 13806194, 5257770, "squint", "rat", "goat4", 1, "skullMoroBank1", "skullMoroBank1", "skullMoroBank", 1, 1, 1, "skullMoroBank1");
   char2.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, null, 13806194, 4470824, "squint", 18, 1, 1, "skullMoroBank2", "skullMoroBank1", "skullMoroBank", 1, "scroll", 1, "skullMoroBank1");
   char1.avatar.nextFrame();
   loadTrade();
}
baseGround = 868;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Golden Harbor Interior";
roomNo = 305;
hasItems = false;
_root.makeBackground();
_root.loadSceneChars(2);
