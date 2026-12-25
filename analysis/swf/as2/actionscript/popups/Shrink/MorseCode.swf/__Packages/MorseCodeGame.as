class MorseCodeGame extends MovieClip
{
   var answerTxt;
   var avatar;
   var buttonHolder;
   var char1;
   var clickedButton;
   var currentAnswer;
   var currentCode;
   var flashlight;
   var onEnterFrame;
   var outputTxt;
   var repeatButton;
   var scaleTo;
   var totalLetters;
   var answer1 = "FLUSH THE THUMB*DRIVE";
   var answer2 = "THIEF IS*MR SILVA";
   var allLetters = ["A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","W","X","Y","Z"];
   var allMorseCodes = [[0,1],[1,0,0,0],[1,0,1,0],[1,0,0],[0],[0,0,1,0],[1,1,0],[0,0,0,0],[0,0],[0,1,1,1],[1,0,1],[0,1,0,0],[1,1],[1,0],[1,1,1],[0,1,1,0],[1,1,0,1],[0,1,0],[0,0,0],[1],[0,0,1],[0,0,0,1],[0,1,1],[1,0,0,1],[1,0,1,1],[1,1,0,0]];
   var outputPositive = ["Great Job! Now for the next letter","Awesome!\nKeep Going","Nice!","You are a pro."];
   var outputNegative = ["Let\'s try that again.","Nope. Try again.","Close, but not the right letter."];
   var currentLetter = 0;
   var currentCodePos = 0;
   function MorseCodeGame()
   {
      super();
      trace("Morse Code Game");
      this.init();
   }
   function init()
   {
      this.flashlight.gotoAndStop(1);
      if(_root.camera.scene.char.avatar.checkEvent("shrink_flushedThumbDrive"))
      {
         this.loadAnswer(this.answer2);
      }
      else
      {
         this.loadAnswer(this.answer1);
      }
      var _loc3_ = new MovieClipLoader();
      _loc3_.loadClip("char.swf",this.char1);
   }
   function loadAnswer(answer)
   {
      this.currentAnswer = answer;
      this.totalLetters = this.currentAnswer.length;
      this.currentLetter = 0;
      _global.setTimeout(this,"playLetterCode",2500);
   }
   function playLetterCode()
   {
      this.outputTxt.text = "";
      var _loc3_ = this.currentAnswer.split("");
      var _loc2_ = _loc3_[this.currentLetter];
      if(_loc2_ == " ")
      {
         this.answerTxt.text += _loc2_;
         this.currentLetter++;
         _loc2_ = _loc3_[this.currentLetter];
      }
      else if(_loc2_ == "*")
      {
         this.answerTxt.text += "\n";
         this.currentLetter++;
         _loc2_ = _loc3_[this.currentLetter];
      }
      var _loc4_ = this.getArrayPos(this.allLetters,_loc2_);
      this.currentCodePos = 0;
      this.currentCode = this.allMorseCodes[_loc4_];
      this.playSignal();
   }
   function playSignal()
   {
      this.currentCode[this.currentCodePos] != 0 ? this.flashlight.gotoAndPlay("Longblip") : this.flashlight.gotoAndPlay("Shortblip");
   }
   function signalFinishedEvt()
   {
      this.currentCodePos++;
      this.currentCodePos == this.currentCode.length ? this.addButtonEvents() : this.playSignal();
   }
   function checkAnswer(answer)
   {
      var _loc4_ = this.currentAnswer.split("");
      var _loc3_ = _loc4_[this.currentLetter];
      this.removeButtonEvents();
      if(answer == "button" + _loc3_)
      {
         this.answerTxt.text += _loc3_;
         if(this.currentLetter == this.totalLetters - 1)
         {
            _global.setTimeout(this,"gameWon",2500);
         }
         else
         {
            this.currentLetter++;
            _global.setTimeout(this,"playLetterCode",1500);
         }
      }
      else
      {
         this.outputTxt.text = this.outputNegative[Math.floor(Math.random() * this.outputNegative.length)];
         _global.setTimeout(this,"playLetterCode",2500);
         this.buttonHolder.xClip._x = this.clickedButton._x;
         this.buttonHolder.xClip._y = this.clickedButton._y;
         this.clickedButton.gotoAndStop(1);
         this.buttonHolder.xClip._alpha = 100;
         this.buttonHolder.xClip.alphaTo(0,1.6,null,1);
      }
   }
   function gameWon()
   {
      if(this.currentAnswer === this.answer1)
      {
         _root.camera.scene.finishMessage1();
         trace("You WON game 1!");
      }
      else
      {
         trace("You WON game 2!");
         this.char1.createNPC(0,0,0,0,"specific",1,null,13806194,4470824,"squint","skiMask",1,"SRsilva","SRsilva","SRsilva","frenchman",1,1,1,1);
         this.char1.avatar.nextFrame();
         this.char1.charScale = this.char1._xscale = this.char1._yscale = 260;
         this.char1._xscale *= -1;
         var num = 0;
         this.char1.onEnterFrame = function()
         {
            num++;
            if(num == 2)
            {
               this.avatar.gotoAndPlay("walk");
            }
            if(this._x < 700)
            {
               this._x += 2;
            }
            else
            {
               delete this.onEnterFrame;
               _root.camera.scene.finishMessage2();
            }
         };
      }
   }
   function addButtonEvents()
   {
      var _loc2_ = 0;
      while(_loc2_ < 26)
      {
         this.buttonHolder["button" + this.allLetters[_loc2_]].gotoAndStop(1);
         this.buttonHolder["button" + this.allLetters[_loc2_]].onRollOver = function()
         {
            this.gotoAndStop(2);
            this.scaleTo(115,0.5);
         };
         this.buttonHolder["button" + this.allLetters[_loc2_]].onRollOut = function()
         {
            this.gotoAndStop(1);
            this.scaleTo(100,0.5);
         };
         this.buttonHolder["button" + this.allLetters[_loc2_]].onPress = function()
         {
            this._parent._parent.clickedButton = this;
            this._parent._parent.checkAnswer(this._name);
         };
         _loc2_ = _loc2_ + 1;
      }
      this.repeatButton.onRollOver = function()
      {
         this.gotoAndStop(2);
      };
      this.repeatButton.onRollOut = function()
      {
         this.gotoAndStop(1);
      };
      this.repeatButton.onPress = function()
      {
         this._parent.playLetterCode();
      };
   }
   function removeButtonEvents()
   {
      var _loc2_ = 0;
      while(_loc2_ < 26)
      {
         delete this.buttonHolder["button" + this.allLetters[_loc2_]].onRollOver;
         delete this.buttonHolder["button" + this.allLetters[_loc2_]].onRollOut;
         delete this.buttonHolder["button" + this.allLetters[_loc2_]].onPress;
         _loc2_ = _loc2_ + 1;
      }
      delete this.repeatButton.onRollOver;
      delete this.repeatButton.onRollOut;
      delete this.repeatButton.onPress;
   }
   function getArrayPos(arr, item)
   {
      var _loc1_ = 0;
      while(_loc1_ < arr.length)
      {
         if(arr[_loc1_] === item)
         {
            return _loc1_;
         }
         _loc1_ = _loc1_ + 1;
      }
      return null;
   }
}
