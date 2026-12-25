function checkLetter(l)
{
   failed = true;
   won = true;
   for(i = 1; i <= word.length; i++)
   {
      lCheck = this["letter" + i];
      if(lCheck.fldLetter.text == l)
      {
         failed = false;
         lCheck.fldLetter._visible = true;
         lCheck.fldLetter._alpha = 0;
         lCheck.onEnterFrame = function()
         {
            if(this.fldLetter._alpha < 100)
            {
               this.fldLetter._alpha += 10;
            }
            else
            {
               delete this.onEnterFrame;
            }
         };
      }
      if(!lCheck.fldLetter._visible)
      {
         won = false;
      }
   }
   if(failed)
   {
      curSet = aParts[setNum];
      for(j = 0; j < curSet.length; j++)
      {
         curSet[j]._visible = true;
      }
      pop();
      setNum++;
      if(setNum > numSets)
      {
         lose();
      }
   }
   if(won)
   {
      win();
   }
}
function pop()
{
   a.t = 0;
   a.onEnterFrame = function()
   {
      this.t += 0.5235987755982988;
      this._xscale = this._yscale = 36 + 2 * Math.sin(this.t);
      if(this.t >= 3.141592653589793)
      {
         delete this.onEnterFrame;
         this._xscale = this._yscale = 36;
      }
   };
}
function lose()
{
   takeClick.onRollOver = function()
   {
      _root.pointer.gotoAndStop("loading");
   };
   bars.onEnterFrame = function()
   {
      if(this._y < this.baseY - 10)
      {
         this._y += 10;
      }
      else
      {
         this._y = this.baseY;
         delete this.onEnterFrame;
      }
   };
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 60)
      {
         delete onEnterFrame;
         _root.camera.scene.loseJail();
         _root.unPauseGame();
         _root.popupBack._visible = false;
         _root.popupClip.removeMovieClip();
      }
   };
}
function win()
{
   takeClick.onRollOver = function()
   {
      _root.pointer.gotoAndStop("loading");
   };
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 60)
      {
         delete onEnterFrame;
         _root.camera.scene.winJail();
         _root.unPauseGame();
         _root.popupBack._visible = false;
         _root.popupClip.removeMovieClip();
      }
   };
}
stop();
char.avatar.gotoAndPlay("stand");
bars.setMask(barsMask);
bars.baseY = bars._y;
bars._y -= 195;
size = 50;
letterCount = 0;
takeClick.swapDepths(1000);
a = char.avatar;
alphabet = ["A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z"];
words = [];
word1 = ["C", "A", "P", "S", "U", "L", "E"];
word2 = ["D", "E", "T", "E", "N", "T", "I", "O", "N"];
word3 = ["S", "C", "U", "B", "A"];
word4 = ["I", "S", "L", "A", "N", "D"];
word5 = ["S", "E", "A", "G", "U", "L", "L"];
word6 = ["L", "O", "C", "K", "E", "R"];
word7 = ["C", "O", "M", "I", "C", "S"];
word8 = ["L", "O", "B", "S", "T", "E", "R"];
word9 = ["T", "E", "L", "E", "S", "C", "O", "P", "E"];
word10 = ["S", "C", "H", "O", "O", "L"];
word11 = ["C", "H", "A", "R", "A", "C", "T", "E", "R"];
word12 = ["P", "U", "F", "F", "I", "N"];
word13 = ["P", "I", "C", "T", "U", "R", "E"];
word14 = ["O", "C", "E", "A", "N"];
word15 = ["S", "C", "I", "E", "N", "C", "E"];
word16 = ["G", "O", "D", "F", "R", "E", "Y"];
word17 = ["J", "E", "N", "N", "Y"];
word18 = ["S", "P", "I", "T", "S", "Y"];
word19 = ["O", "Y", "S", "T", "E", "R"];
word20 = ["B", "U", "B", "B", "L", "E", "G", "U", "M"];
word21 = ["H", "O", "M", "E", "W", "O", "R", "K"];
word22 = ["P", "A", "I", "N", "T", "I", "N", "G"];
word23 = ["C", "H", "E", "M", "I", "S", "T", "R", "Y"];
word24 = ["C", "L", "A", "P", "P", "E", "R"];
word25 = ["S", "O", "C", "C", "E", "R"];
word26 = ["B", "A", "S", "E", "B", "A", "L", "L"];
word27 = ["B", "O", "A", "T"];
word28 = ["F", "R", "O", "G"];
word29 = ["J", "O", "K", "E"];
word30 = ["D", "O", "C", "K"];
word31 = ["F", "I", "S", "H"];
word32 = ["C", "A", "G", "E"];
word33 = ["R", "E", "C", "E", "S", "S"];
word34 = ["C", "L", "A", "S", "S"];
word35 = ["S", "P", "O", "R", "T", "S"];
numWords = 35;
for(i = 1; i <= numWords; i++)
{
   words.push(this["word" + i]);
}
setNum = 0;
aSet1 = [a.head];
if(a.gender == 0)
{
   aSet2 = [a.head.eyes, a.head.eyelashes];
}
else
{
   aSet2 = [a.head.eyes];
}
aSet3 = [a.head.mouth];
if(a.hair._visible)
{
   aSet4 = [a.head.marks, a.head.facial, a.hair];
}
else
{
   aSet4 = [a.head.marks, a.head.facial];
}
aSet5 = [a.body, a.pack];
aSet6 = [a.arm1, a.hand1, a.item];
aSet7 = [a.arm2, a.hand2];
aSet8 = [a.leg1, a.foot1];
aSet9 = [a.leg2, a.foot2];
numSets = 9;
aParts = [];
for(i = 1; i <= numSets; i++)
{
   aParts.push(this["aSet" + i]);
}
for(i = 0; i < aParts.length; i++)
{
   curSet = aParts[i];
   for(j = 0; j < curSet.length; j++)
   {
      curSet[j]._visible = false;
   }
}
word = words[Math.floor(Math.random() * words.length)];
w = size * word.length;
startX = stageWidth / 2 - w / 2 + size / 2;
boxX = 400;
boxY = 130;
col = 0;
row = 0;
cols = 4;
smallSize = 36;
smallScale = smallSize / size;
for(i = 0; i < word.length; i++)
{
   letterCount++;
   letter = attachMovie("Letter", "letter" + letterCount, letterCount);
   letter._y = 416;
   letter._x = startX + i * size;
   letter.fldLetter.text = word[i];
   letter.fldLetter._visible = false;
}
for(i = 0; i < alphabet.length; i++)
{
   letterCount++;
   letter = attachMovie("Letter", "letter" + letterCount, letterCount);
   letter.underscore._visible = false;
   letter._xscale = letter._yscale = smallScale * 100;
   letter._x = boxX + col * smallSize;
   letter._y = boxY + row * smallSize;
   col++;
   if(col == cols)
   {
      col = 0;
      row++;
   }
   letter.fldLetter.text = alphabet[i];
   letter.hit.onRollOver = _root.useArrow;
   letter.hit.onRelease = function()
   {
      delete this.onRollOver;
      delete this.onRelease;
      this._parent._alpha = 20;
      checkLetter(this._parent.fldLetter.text);
   };
}
char.filters = startFilters;
char.blendMode = "multiply";
char._x = 231;
char._y = 360;
