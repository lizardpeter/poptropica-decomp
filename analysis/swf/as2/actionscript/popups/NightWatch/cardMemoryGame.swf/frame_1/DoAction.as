function prepGame()
{
   iFlips = 0;
   aCards = [0,0,0,0,0,0,0,0,0,0,0];
   aFlipped = new Array();
   var _loc4_ = 0;
   var _loc3_;
   var _loc2_;
   while(_loc4_ < 5)
   {
      _loc3_ = 0;
      while(_loc3_ < 4)
      {
         _loc2_ = holderMC.attachMovie("cardFlipMC","c" + holderMC.getNextHighestDepth(),holderMC.getNextHighestDepth());
         _loc2_._x = _loc4_ * 100;
         _loc2_._y = _loc3_ * 115;
         _loc2_.cardMC = _loc2_.cardFrontMC.attachMovie("cardsMC","card",_loc2_.cardFrontMC.getNextHighestDepth());
         _loc2_.cardIndex = getAvailableCard();
         _loc2_.cardMC.gotoAndStop(_loc2_.cardIndex);
         _loc2_.onRelease = function()
         {
            if(aFlipped.length < 2 && this._currentframe == 1)
            {
               this.gotoAndPlay("flip");
               aFlipped.push(this);
               if(aFlipped.length == 2)
               {
                  testFlip();
               }
            }
         };
         _loc3_ = _loc3_ + 1;
      }
      _loc4_ = _loc4_ + 1;
   }
}
function retryGame()
{
   var _loc1_ = 0;
   while(holderMC["c" + _loc1_] != null)
   {
      holderMC["c" + _loc1_].removeMovieClip();
      _loc1_ = _loc1_ + 1;
   }
   dialogueAmationMC._visible = false;
   prepGame();
}
function testFlip()
{
   iFlips++;
   var _loc2_;
   var _loc1_;
   if(aFlipped[0].cardIndex == aFlipped[1].cardIndex)
   {
      setTimeout(showFlipResult,1500,true);
      trace("match");
   }
   else if(aFlipped[0].cardIndex > 9 && aFlipped[1].cardIndex > 9)
   {
      _loc2_ = true;
      _loc1_ = 0;
      while(_loc1_ < 20)
      {
         trace("holderMC[c" + _loc1_ + "]._currentframe = " + holderMC["c" + _loc1_]._currentframe + "  " + (holderMC["c" + _loc1_] != aFlipped[0]) + "  " + (holderMC["c" + _loc1_] != aFlipped[1]));
         if(holderMC["c" + _loc1_]._currentframe == 1 && holderMC["c" + _loc1_] != aFlipped[0] && holderMC["c" + _loc1_] != aFlipped[1])
         {
            _loc2_ = false;
            _loc1_ = 20;
         }
         _loc1_ = _loc1_ + 1;
      }
      if(_loc2_)
      {
         setTimeout(showGameResult,2000,true);
         if(aFlipped[0]._y < aFlipped[1]._y)
         {
            aFlipped[0].cardMC.gotoAndStop(12);
            aFlipped[1].cardMC.gotoAndStop(13);
         }
         else
         {
            aFlipped[1].cardMC.gotoAndStop(12);
            aFlipped[0].cardMC.gotoAndStop(13);
         }
      }
      else
      {
         setTimeout(showGameResult,2000,false);
      }
   }
   else
   {
      setTimeout(showFlipResult,1500,false);
   }
}
function showInstructions()
{
   trace("showInstructions!");
   dialogueAmationMC.dialogueMC.tMsg.text = "Memory Challenge: Flip & match all the players cards without matching \"GAME\" \"OVER\" first, and you win!";
   dialogueAmationMC.dialogueMC.fldRetry.text = "OK, Play!";
   dialogueAmationMC._visible = true;
}
function showGameResult(bWin)
{
   if(bWin)
   {
      dialogueAmationMC.dialogueMC.tMsg.text = "Great Job!  You win with " + iFlips + " card flips!  Want to play again & try to beat your record?";
   }
   else
   {
      dialogueAmationMC.dialogueMC.tMsg.text = "Sorry, but you didn\'t make it.  Want to try again?";
   }
   dialogueAmationMC.dialogueMC.fldRetry.text = "OK, Play!";
   dialogueAmationMC._visible = true;
   dialogueAmationMC.gotoAndPlay(2);
}
function showFlipResult(bMatch)
{
   trace("showFlipResult: bMatch = " + bMatch);
   if(bMatch)
   {
      aFlipped[0].gotoAndPlay("match");
      aFlipped[1].gotoAndPlay("match");
   }
   else
   {
      aFlipped[0].gotoAndPlay("restore");
      aFlipped[1].gotoAndPlay("restore");
   }
   aFlipped = new Array();
}
function getAvailableCard()
{
   var _loc1_ = Math.floor(Math.random() * 11);
   while(_loc1_ < 9 && aCards[_loc1_] > 1 || _loc1_ >= 9 && aCards[_loc1_] > 0)
   {
      _loc1_ = Math.floor(Math.random() * 11);
   }
   aCards[_loc1_]++;
   return _loc1_ + 1;
}
var aCards;
var aFlipped;
var iFlips = 0;
dialogueAmationMC.dialogueMC.btnRetry.onRelease = retryGame;
showInstructions();
prepGame();
_root.useArrow();
