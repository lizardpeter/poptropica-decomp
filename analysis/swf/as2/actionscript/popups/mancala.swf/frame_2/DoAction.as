function selectCup(clip)
{
   if(clip.stones.length > 0)
   {
      stonesInPlay = clip.stones.length;
      shift = 0;
      s = 0;
      while(s < clip.stones.length)
      {
         curStone = clip.stones[s];
         curStone.num += s + 1;
         if(curStone.num > 14)
         {
            curStone.num -= 14;
         }
         if(yourTurn && curStone.num == 14)
         {
            shift++;
         }
         else if(!yourTurn && curStone.num == 7)
         {
            shift++;
         }
         curStone.num += shift;
         if(curStone.num > 14)
         {
            curStone.num -= 14;
         }
         curStone.cup = this["cup" + curStone.num];
         curStone.cup.stones.push(curStone);
         stoneDepth++;
         curStone.swapDepths(stoneDepth);
         moveStone(curStone);
         s++;
      }
      clip.stones = [];
      amount.targetAlpha = 0;
      takeClick._visible = true;
      yt.onEnterFrame = ot.onEnterFrame = fadeOut;
   }
}
function selectRandomCup()
{
   if(Math.random() < 0.7)
   {
      r = 13;
      while(r >= 8)
      {
         randomCup = this["cup" + r];
         randomCheckNum = r + randomCup.stones.length;
         randomCheckCup = this["cup" + randomCheckNum];
         if(randomCheckNum < 14 && randomCheckCup.stones.length == 0 && r != randomCheckNum)
         {
            selectCup(randomCup);
            return undefined;
         }
         r--;
      }
      r = 13;
      while(r >= 8)
      {
         randomCup = this["cup" + r];
         if(r + randomCup.stones.length == 14)
         {
            selectCup(randomCup);
            return undefined;
         }
         r--;
      }
      r = 13;
      while(r >= 8)
      {
         randomCup = this["cup" + r];
         if(randomCup.stones.length > 0)
         {
            selectCup(randomCup);
            return undefined;
         }
         r--;
      }
   }
   randomCupNum = Math.ceil(Math.random() * 6) + 7;
   randomCup = this["cup" + randomCupNum];
   if(randomCup.stones.length == 0)
   {
      selectRandomCup();
      return undefined;
   }
   selectCup(randomCup);
}
function moveStone(clip)
{
   clip.tempNum++;
   if(yourTurn && clip.tempNum == 14)
   {
      clip.tempNum++;
   }
   else if(!yourTurn && clip.tempNum == 7)
   {
      clip.tempNum++;
   }
   if(clip.tempNum > 14)
   {
      clip.tempNum = 1;
   }
   clip.tempCup = this["cup" + clip.tempNum];
   clip.startX = clip._x;
   clip.startY = clip._y;
   if(clip.tempNum == 7 || clip.tempNum == 14)
   {
      clip.delX = clip.tempCup._x + clip.offsetX - clip.startX;
      clip.delY = clip.tempCup._y + clip.offsetY * 3 - clip.startY;
   }
   else
   {
      clip.delX = clip.tempCup._x + clip.offsetX - clip.startX;
      clip.delY = clip.tempCup._y + clip.offsetY - clip.startY;
   }
   clip.t = 0;
   clip.dur = 10;
   clip.onEnterFrame = function()
   {
      if(this.t <= this.dur)
      {
         this._x = easeInOutQuad(this.t,this.startX,this.delX,this.dur);
         this._y = easeInOutQuad(this.t,this.startY,this.delY,this.dur);
         this._xscale = this._yscale = 150 - 100 / this.dur * Math.abs(this.dur / 2 - this.t);
         this.t++;
      }
      else
      {
         delete this.onEnterFrame;
         if(this.tempNum != this.num)
         {
            moveStone(this);
         }
         else
         {
            shakeStone(this);
            stonesInPlay--;
            if(stonesInPlay <= 0)
            {
               if(this.num == 7)
               {
                  yourTurn = false;
                  changeTurns();
                  showHint(this,"You ended in your tray. You get to go again!");
               }
               else if(this.num == 14)
               {
                  yourTurn = true;
                  changeTurns();
                  showHint(this,"Your opponent ended in his tray. He gets to go again.");
               }
               else if(this.cup.stones.length == 1)
               {
                  captureNum = 14 - this.num;
                  captureCup = this._parent["cup" + captureNum];
                  if(this.num < 7 && yourTurn || this.num > 7 && !yourTurn)
                  {
                     this.cup.stones = [];
                     stonesInPlay = captureCup.stones.length + 1;
                     captureStone(this,20);
                     s = 0;
                     while(s < captureCup.stones.length)
                     {
                        curStone = captureCup.stones[s];
                        captureStone(curStone,20);
                        s++;
                     }
                     captureCup.stones = [];
                     if(yourTurn)
                     {
                        showHint(this,"You ended in an empty cup on your side and captured the stones from that cup and the one across from it.");
                     }
                     else
                     {
                        showHint(this,"Your opponent ended in an empty cup on his side and captured the stones from that cup and the one across from it.");
                     }
                     showCupGlow(captureCup);
                  }
                  else
                  {
                     changeTurns();
                  }
               }
               else
               {
                  changeTurns();
               }
            }
         }
      }
   };
}
function captureStone(clip, delay)
{
   stoneDepth++;
   clip.swapDepths(stoneDepth);
   if(yourTurn)
   {
      clip.num = 7;
      clip.cup = cup7;
      cup7.stones.push(clip);
   }
   else
   {
      clip.num = 14;
      clip.cup = cup14;
      cup14.stones.push(clip);
   }
   clip.startX = clip._x;
   clip.startY = clip._y;
   clip.delX = clip.cup._x + clip.offsetX - clip.startX;
   clip.delY = clip.cup._y + clip.offsetY * 3 - clip.startY;
   clip.t = 0;
   clip.dur = Math.random() * 4 + 18;
   if(delay == undefined)
   {
      delay = 0;
   }
   clip.wait = 0;
   clip.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > delay)
      {
         this.onEnterFrame = function()
         {
            if(this.t <= this.dur)
            {
               this._x = easeInOutQuad(this.t,this.startX,this.delX,this.dur);
               this._y = easeInOutQuad(this.t,this.startY,this.delY,this.dur);
               this._xscale = this._yscale = 150 - 5 * Math.abs(this.dur / 2 - this.t);
               this.t++;
            }
            else
            {
               delete this.onEnterFrame;
               shakeStone(this);
               stonesInPlay--;
               if(stonesInPlay <= 0)
               {
                  changeTurns();
               }
            }
         };
      }
   };
}
function changeTurns()
{
   createEmptyMovieClip("waitClip",10001);
   waitClip.wait = 0;
   waitClip.waitMax = 5;
   if(yourTurn && !gameOver)
   {
      waitClip.waitMax = 30;
      if(hints._visible && hints._alpha > 0)
      {
         waitClip.waitMax += 30;
      }
   }
   waitClip.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > this.waitMax)
      {
         row1Clear = true;
         i = 1;
         while(i <= 6)
         {
            checkCup = this._parent["cup" + i];
            if(checkCup.stones.length > 0)
            {
               row1Clear = false;
            }
            i++;
         }
         row2Clear = true;
         i = 8;
         while(i <= 13)
         {
            checkCup = this._parent["cup" + i];
            if(checkCup.stones.length > 0)
            {
               row2Clear = false;
            }
            i++;
         }
         if(row1Clear && row2Clear)
         {
            gameOver = true;
            takeClick._visible = false;
            yt.onEnterFrame = ot.onEnterFrame = fadeOut;
            btnReplay._visible = true;
            btnReplay.onEnterFrame = fadeIn;
            if(cup7.stones.length > cup14.stones.length)
            {
               showEndClip("YOU WIN!!!");
               if(!_root.camera.scene.char.avatar.checkEvent("wonMancala"))
               {
                  takeClick2.onRollOver = function()
                  {
                     _root.pointer.gotoAndStop("loading");
                  };
                  takeClick2.wait = 0;
                  takeClick2.onEnterFrame = function()
                  {
                     this.wait++;
                     if(this.wait > 60)
                     {
                        delete this.onEnterFrame;
                        _root.camera.scene.winGame();
                        _root.unPauseGame();
                        _root.popupBack._visible = false;
                        _root.popupClip.removeMovieClip();
                     }
                  };
               }
            }
            else if(cup7.stones.length < cup14.stones.length)
            {
               showEndClip("YOU LOST");
            }
            else
            {
               showEndClip("TIE GAME");
            }
         }
         else if(row1Clear)
         {
            gameOver = true;
            yourTurn = false;
            stonesInPlay = 0;
            i = 8;
            while(i <= 13)
            {
               checkCup = this._parent["cup" + i];
               stonesInPlay += checkCup.stones.length;
               s = 0;
               while(s < checkCup.stones.length)
               {
                  curStone = checkCup.stones[s];
                  captureStone(curStone);
                  s++;
               }
               checkCup.stones = [];
               i++;
            }
            showHint(takeClick,"The game ends when all the cups on one side are empty. Your opponent captured all the stones remaining on his side.",true);
         }
         else if(row2Clear)
         {
            gameOver = true;
            yourTurn = true;
            stonesInPlay = 0;
            i = 1;
            while(i <= 6)
            {
               checkCup = this._parent["cup" + i];
               stonesInPlay += checkCup.stones.length;
               s = 0;
               while(s < checkCup.stones.length)
               {
                  curStone = checkCup.stones[s];
                  captureStone(curStone);
                  s++;
               }
               checkCup.stones = [];
               i++;
            }
            showHint(takeClick,"The game ends when all the cups on one side are empty. You captured all the stones remaining on your side!",true);
         }
         else if(yourTurn)
         {
            yourTurn = false;
            selectRandomCup();
            ot.onEnterFrame = fadeIn;
            yt.onEnterFrame = fadeOut;
         }
         else
         {
            yourTurn = true;
            takeClick._visible = false;
            yt.onEnterFrame = fadeIn;
            ot.onEnterFrame = fadeOut;
         }
         this.removeMovieClip();
      }
   };
}
function shakeStone(clip)
{
   clip.mag = Math.random() * 1 + 1.5;
   clip.startX = clip._x;
   clip.startY = clip._y;
   clip.t = 0;
   clip.onEnterFrame = function()
   {
      this.t += 1;
      this._x = this.startX + this.mag * Math.sin(this.t);
      this._y = this.startY + this.mag * Math.cos(this.t);
      this._rotation = 10 * this.mag * Math.sin(this.t);
      this.mag -= 0.1;
      if(this.mag <= 0)
      {
         delete this.onEnterFrame;
      }
   };
}
function easeInOutQuad(t, b, c, d)
{
   t /= d / 2;
   if(t < 1)
   {
      return c / 2 * t * t + b;
   }
   t = t - 1;
   return (- c) / 2 * (t * (t - 2) - 1) + b;
}
function fadeIn()
{
   if(this._alpha < 100)
   {
      this._alpha += 10;
   }
   else
   {
      this._alpha = 100;
      delete this.onEnterFrame;
   }
}
function fadeOut()
{
   if(this._alpha > 0)
   {
      this._alpha -= 10;
   }
   else
   {
      this._alpha = 0;
      delete this.onEnterFrame;
   }
}
function showHint(clip, hintText, showArrow)
{
   hints._alpha = 0;
   hints.textBox.fldHint.autoSize = "left";
   hints.textBox.fldHint.text = hintText;
   hints.textBox.box._height = hints.textBox.fldHint._height + 20;
   hints.targetClip = clip;
   hints.onEnterFrame = function()
   {
      this._x = this.targetClip._x;
      this.textBox._x = -0.25 * (hints._x - stageWidth / 2);
      if(this._alpha < 100)
      {
         this._alpha += 10;
      }
   };
   if(showArrow)
   {
      hints.arrowFront._visible = hints.arrowBack._visible = false;
   }
   else
   {
      hints.arrowFront._visible = hints.arrowBack._visible = true;
   }
}
function showEndClip(endText)
{
   endClip.fldFront.text = endText;
   endClip.fldBack.text = endText;
   endClip.onEnterFrame = fadeIn;
   amount1.fldAmount.text = cup7.stones.length;
   amount2.fldAmount.text = cup14.stones.length;
   amount1.onEnterFrame = amount2.onEnterFrame = fadeIn;
   amount._visible = false;
}
function showCupGlow(clip)
{
   cupGlow._x = clip._x;
   cupGlow._alpha = 0;
   cupGlow.onEnterFrame = function()
   {
      if(this._alpha < 100)
      {
         this._alpha += 10;
      }
      else
      {
         this.onEnterFrame = function()
         {
            if(this._alpha > 0)
            {
               this._alpha -= 5;
            }
            else
            {
               delete this.onEnterFrame;
            }
         };
      }
   };
}
stop();
stoneDepth = 0;
spreadX = 30;
spreadY = 50;
stonesInPlay = 0;
yourTurn = true;
leftLimit = hints._width / 2 + 12;
rightLimit = stageWidth - leftLimit;
started = false;
takeClick.onRollOver = function()
{
   _root.pointer.gotoAndStop("loading");
};
takeClick.onRollOut = _root.useArrow;
takeClick.useHandCursor = false;
takeClick._visible = false;
btnReplay._visible = false;
btnReplay._alpha = endClip._alpha = 0;
btnReplay.onRelease = function()
{
   play();
};
ot._alpha = 0;
yt._alpha = 0;
yt.onEnterFrame = fadeIn;
hints._alpha = 0;
cupGlow._alpha = 0;
amount._alpha = 0;
amount.targetAlpha = 0;
amount.swapDepths(10000);
amount1.swapDepths(9999);
amount2.swapDepths(9998);
amount1._alpha = amount2._alpha = 0;
amount.onEnterFrame = function()
{
   this._x += (_xmouse - this._x) / 4;
   this._y += (_ymouse - 40 - this._y) / 4;
   this._alpha += (this.targetAlpha - this._alpha) / 4;
};
btnHints.onRelease = play;
showHint(amount,"Select one of the 6 cups on your side (the bottom).\n\nYour goal is to get the most stones in your tray on the right side.");
i = 1;
while(i <= 7)
{
   glow = this["glow" + i];
   glow.t = (7 - i) / 2;
   glow.onEnterFrame = function()
   {
      this.t += 0.12;
      this._alpha = 70 * Math.sin(this.t) + 30;
      if(started)
      {
         delete this.onEnterFrame;
         this._visible = false;
      }
   };
   i++;
}
i = 1;
while(i <= 14)
{
   cup = this["cup" + i];
   cup.stones = [];
   if(i != 7 && i != 14)
   {
      j = 1;
      while(j <= 3)
      {
         stoneDepth++;
         stone = attachMovie("Stone","stone" + stoneDepth,stoneDepth);
         stone.num = i;
         stone.cup = cup;
         stone.tempNum = i;
         stone.tempCup = cup;
         stone.offsetX = Math.random() * spreadX - spreadX / 2;
         stone.offsetY = Math.random() * spreadY - spreadY / 2;
         stone._x = cup._x + stone.offsetX;
         stone._y = cup._y + stone.offsetY;
         cup.stones.push(stone);
         j++;
      }
   }
   cup.onRollOver = function()
   {
      if(this.stones.length > 0)
      {
         amount.fldAmount.text = this.stones.length;
         amount.targetAlpha = 100;
      }
   };
   cup.onRollOut = function()
   {
      amount.targetAlpha = 0;
   };
   if(i < 7)
   {
      cup.onRelease = function()
      {
         selectCup(this);
         hints.onEnterFrame = fadeOut;
         started = true;
      };
   }
   else
   {
      cup.useHandCursor = false;
   }
   i++;
}
