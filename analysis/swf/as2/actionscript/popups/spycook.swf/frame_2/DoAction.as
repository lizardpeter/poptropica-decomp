function shake(clip)
{
   clip.mag = 4;
   clip.t = 0;
   clip.onEnterFrame = function()
   {
      this.t += 0.8;
      this.mag -= 0.2;
      if(this.mag <= 0)
      {
         delete this.onEnterFrame;
      }
      this._rotation = this.mag * Math.sin(this.t);
   };
}
function startSeq()
{
   fg._visible = true;
   seqLength++;
   curLength = 0;
   seq = [];
   guessNum = 0;
   point();
}
function point()
{
   num = Math.ceil(Math.random() * numSymbols);
   if(num == lastNum)
   {
      point();
      return undefined;
   }
   if(curLength == seqLength)
   {
      ts = s0;
   }
   else
   {
      ts = this["s" + num];
   }
   stick.onEnterFrame = function()
   {
      this.delX = ts._x - this._x;
      this.delY = ts._y - this._y;
      if(this.delX < - maxSpeed)
      {
         this.delX = - maxSpeed;
      }
      else if(this.delX > maxSpeed)
      {
         this.delX = maxSpeed;
      }
      if(this.delY < - maxSpeed)
      {
         this.delY = - maxSpeed;
      }
      else if(this.delY > maxSpeed)
      {
         this.delY = maxSpeed;
      }
      this._x += this.delX / 4;
      this._y += this.delY / 4 + Math.abs(this.delX) / 4;
      this._rotation = this._y / 10 - 20;
      if(Math.abs(this.delX) < 4 && Math.abs(this.delY) < 4)
      {
         delete this.onEnterFrame;
         if(ts == s0)
         {
            fg._visible = false;
         }
         else
         {
            seq.push(ts);
            shake(ts);
            curLength++;
            point();
         }
      }
   };
   lastNum = num;
}
function endGame()
{
   if(winning)
   {
      _root.camera.scene.passExam();
   }
   else if(correct == tries)
   {
      _root.manualSay(_root.camera.scene.char1,"Your vision is perfect.");
   }
   else if(correct >= tries - 2)
   {
      _root.manualSay(_root.camera.scene.char1,"Your vision seems ok.");
   }
   else
   {
      _root.manualSay(_root.camera.scene.char1,"You could use\nsome glasses.");
   }
   _root.popupBack._visible = false;
   _root.unPauseGame();
   _root.popupClip.removeMovieClip();
}
numSymbols = 7;
wait = 0;
maxSpeed = 40;
seqLength = 2;
i = 1;
while(i <= numSymbols)
{
   curS = this["s" + i];
   curS.onRollOver = _root.useArrow;
   curS.onPress = function()
   {
      shake(this);
      if(seq[guessNum] != this)
      {
         trace("wrong");
         _root.camera.scene.loseCook();
         _root.unPauseGame();
         _root.popupBack._visible = false;
         _root.popupClip.removeMovieClip();
      }
      else
      {
         guessNum++;
         if(guessNum == seqLength)
         {
            if(seqLength == 5)
            {
               trace("you win!");
               _root.camera.scene.winCook();
               _root.unPauseGame();
               _root.popupBack._visible = false;
               _root.popupClip.removeMovieClip();
            }
            else
            {
               startSeq();
            }
         }
      }
   };
   i++;
}
onEnterFrame = function()
{
   wait++;
   if(wait > 80)
   {
      instructions.bubble.onEnterFrame = instructions.shrink;
      startSeq();
      delete this.onEnterFrame;
   }
};
