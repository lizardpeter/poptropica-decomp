class BrainiacsPodium extends MovieClip
{
   var char;
   var continueFunc;
   var fldName;
   var isNpc;
   var onEnterFrame;
   var playerName;
   var score;
   var scoreBox;
   var selectedResponse;
   var timer;
   static var POSITIVE_SCORE = 5764607;
   static var NEGATIVE_SCORE = 16749967;
   function BrainiacsPodium()
   {
      super();
      this.scoreBox.stop();
      this.score = 0;
      this.scoreBox.fldScore.text = this.score;
   }
   function init(myChar)
   {
      this.char = myChar;
      if(this.char._name == "char")
      {
         this.playerName = this.char.avatar.loadName();
         this.isNpc = false;
         this.gotoAndStop(1);
         this.fldName.text = this.playerName;
      }
      else if(this.char._name == "char1")
      {
         this.playerName = "TYR-1";
         this.gotoAndStop(2);
         this.isNpc = true;
      }
      else
      {
         this.playerName = "H8R-BOT";
         this.gotoAndStop(3);
         this.isNpc = true;
      }
   }
   function doBuzzer(responseClip)
   {
      this.selectedResponse = responseClip;
      this.char.avatar.gotoAndPlay("throw");
      this.timer = 31;
      this.continueFunc = this.buzzerDone;
      this.onEnterFrame = this.waitTime;
   }
   function buzzerDone()
   {
      var _loc3_ = this.selectedResponse.response;
      this.char.sayFunction = function()
      {
         _root.camera.scene.doResponse(this);
      };
      _root.manualSay(this.char,_loc3_.getString());
   }
   function sayFinalAnswer(responseClip)
   {
      this.selectedResponse = responseClip;
      var _loc3_ = this.selectedResponse.response;
      this.char.sayFunction = function()
      {
         _root.camera.scene.saidFinalAnswer();
      };
      _root.manualSay(this.char,_loc3_.getString());
   }
   function doWrong()
   {
      this.char.action("grief");
   }
   function doCorrect()
   {
      this.char.action("celebrate");
   }
   function waitCharAction()
   {
      if(this.char.charState == "null" || this.char.charState == "stand")
      {
         this.char.avatar.gotoAndPlay("stand");
         delete this.onEnterFrame;
         this.continueFunc.call(this);
      }
   }
   function waitTime()
   {
      if(--this.timer <= 0)
      {
         this.char.avatar.gotoAndPlay("stand");
         delete this.onEnterFrame;
         this.continueFunc();
      }
   }
   function addScore(n)
   {
      this.score += n;
      if(this.score < 0)
      {
         this.scoreBox.fldScore.textColor = NEGATIVE_SCORE;
         this.scoreBox.gotoAndStop(2);
      }
      else
      {
         this.scoreBox.fldScore.textColor = POSITIVE_SCORE;
         this.scoreBox.gotoAndStop(1);
      }
      this.scoreBox.fldScore.text = "$" + this.score;
   }
   function getWager()
   {
      return Math.floor(Math.random() * (this.score + 1));
   }
   function getResponseClip()
   {
      return this.selectedResponse;
   }
   function getScore()
   {
      return this.score;
   }
   function getNpc()
   {
      return this.isNpc;
   }
   function getName()
   {
      return this.playerName;
   }
}
