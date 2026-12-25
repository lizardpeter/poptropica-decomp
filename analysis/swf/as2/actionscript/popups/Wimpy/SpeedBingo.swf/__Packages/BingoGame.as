class BingoGame extends MovieClip
{
   var ballHolder;
   var cardHolder;
   var gamePlaying;
   var mainBG;
   var troll;
   var numCards = 3;
   var correctMatches = 0;
   var availableNumbers = [];
   var allCardNumbers = [];
   var activeBalls = [];
   var scrollSpeed = 18;
   var prevPickedNum = 0;
   function BingoGame()
   {
      super();
   }
   function init()
   {
      Mouse.hide();
      _root.pointer._visible = false;
      var _loc4_ = this.attachMovie("Troll","troll",this.getNextHighestDepth());
      this.activeBalls = [];
      this.gamePlaying = true;
      this.createCards();
      _global.setTimeout(this,"gameLost",180000);
   }
   function createCards()
   {
      var _loc3_ = this.cardHolder;
      var _loc2_ = 0;
      var _loc4_;
      while(_loc2_ < this.numCards)
      {
         _loc4_ = _loc3_.attachMovie("BingoCard","card" + _loc3_.getNextHighestDepth(),_loc3_.getNextHighestDepth());
         _loc4_._x = 250 + _loc2_ * 390;
         _loc2_ = _loc2_ + 1;
      }
      this.addNewBall();
   }
   function addNewBall()
   {
      var _loc4_;
      do
      {
         _loc4_ = this.getRandBallNum();
      }
      while(_loc4_ == this.prevPickedNum);
      this.prevPickedNum = _loc4_;
      var _loc3_ = 0;
      while(_loc3_ < this.allCardNumbers.length)
      {
         if(_loc4_ == this.allCardNumbers[_loc3_])
         {
            this.allCardNumbers.splice(_loc3_,1);
         }
         _loc3_ = _loc3_ + 1;
      }
      var _loc6_ = this.ballHolder;
      var _loc5_ = _loc6_.attachMovie("BingoBall","ball" + _loc6_.getNextHighestDepth(),_loc6_.getNextHighestDepth());
      _loc5_.ballSpeed = 100;
      _loc5_.label_txt.text = _loc4_;
      if(_loc4_ < 16)
      {
         _loc5_.letter_txt.text = "B";
      }
      else if(_loc4_ < 31)
      {
         _loc5_.letter_txt.text = "I";
      }
      else if(_loc4_ < 46)
      {
         _loc5_.letter_txt.text = "N";
      }
      else if(_loc4_ < 61)
      {
         _loc5_.letter_txt.text = "G";
      }
      else
      {
         _loc5_.letter_txt.text = "O";
      }
      _loc5_._y = -15;
      if(_loc4_ == 6 || _loc4_ == 9)
      {
         _loc5_.underline._alpha = 100;
      }
      this.availableNumbers.push(_loc4_);
      this.activeBalls.push(_loc5_);
      var _loc7_ = 6000 + Math.floor(Math.random() * 2000);
      if(this.gamePlaying == true)
      {
         _global.setTimeout(this,"addNewBall",_loc7_);
      }
   }
   function getRandBallNum()
   {
      var _loc2_ = Math.floor(Math.random() * this.allCardNumbers.length);
      var _loc3_ = this.allCardNumbers[_loc2_];
      return _loc3_;
   }
   function removeFirstBall()
   {
      this.availableNumbers.splice(0,1);
      delete this.activeBalls[0];
      this.activeBalls[0] = null;
      this.activeBalls.splice(0,1);
   }
   function numberAvailable(num)
   {
      var _loc3_ = false;
      var _loc2_ = 0;
      while(_loc2_ < this.availableNumbers.length)
      {
         num != this.availableNumbers[_loc2_] ? null : (_loc3_ = true);
         _loc2_ = _loc2_ + 1;
      }
      return _loc3_;
   }
   function gameWon()
   {
      _root.pointer._visible = true;
      var _loc3_ = this.attachMovie("gameWon","gameWon",this.getNextHighestDepth());
      this.gamePlaying = false;
      this.onEnterFrame = null;
      this.troll._alpha = 0;
      this.stopBalls();
   }
   function gameLost()
   {
      var _loc3_;
      if(this.gamePlaying == true)
      {
         _root.pointer._visible = true;
         _loc3_ = this.attachMovie("gameLost","gameLost",this.getNextHighestDepth());
         this.gamePlaying = false;
         this.onEnterFrame = null;
         this.troll._alpha = 0;
         this.stopBalls();
      }
   }
   function stopBalls()
   {
      for(var _loc2_ in this.activeBalls)
      {
         delete this.activeBalls[_loc2_].onEnterFrame;
         this.activeBalls[_loc2_].onEnterFrame = null;
      }
   }
   function onEnterFrame()
   {
      var _loc2_;
      var _loc4_;
      var _loc3_;
      if(this.gamePlaying == true)
      {
         _loc2_ = this._xmouse / 640;
         _loc2_ >= 0.1 ? null : (_loc2_ = 0);
         _loc2_ <= 0.9 ? null : (_loc2_ = 1);
         _loc4_ = - _loc2_ * 1000;
         this.cardHolder._x -= (this.cardHolder._x - _loc4_) / this.scrollSpeed;
         _loc3_ = - _loc2_ * 750;
         this.mainBG._x -= (this.mainBG._x - _loc3_) / this.scrollSpeed;
         this.troll._x -= (this.troll._x - this._xmouse) / 4;
         this.troll._y -= (this.troll._y - this._ymouse) / 4;
         this.troll._rotation = (this.troll._x - this._xmouse) / 4;
      }
   }
}
