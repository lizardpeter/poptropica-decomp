class pong.Pong extends MovieClip
{
   var gameBoard;
   var gameOverMC;
   var highscoreSO;
   var intro;
   var model;
   var scoreBoard;
   var stage;
   var userPaddle;
   function Pong(_stage)
   {
      super();
      this.model = new pong.DataModel();
      this.stage = _stage;
      this.initAssets();
      this.initSO();
   }
   function initAssets()
   {
      this.gameBoard = this.stage.attachMovie("gameBoard","gameBoard",this.stage.getNextHighestDepth());
      this.gameBoard._x = (640 - this.gameBoard._width) / 2;
      this.gameBoard._y = (480 - this.stage._height) / 2;
      this.scoreBoard = this.stage.attachMovie("scoreBoard","scoreBoard",this.stage.getNextHighestDepth());
      this.scoreBoard._x = this.gameBoard._x + this.gameBoard._width / 2 - this.scoreBoard._width / 2;
      this.scoreBoard._y = 100;
      this.userPaddle = this.gameBoard.attachMovie("paddle","userPaddle",this.gameBoard.getNextHighestDepth());
      this.userPaddle._y = this.gameBoard._height / 2 - this.userPaddle._height / 2;
      this.intro = this.gameBoard.attachMovie("introScreen","introScreen",this.gameBoard.getNextHighestDepth());
      this.intro._x = this.gameBoard._width / 2 - this.intro._width / 2;
      this.intro._y = this.gameBoard._height / 2 - this.intro._height / 2;
      this.gameOverMC = this.stage.attachMovie("gameOverScreen","gameOverScreen",this.stage.getNextHighestDepth());
      this.gameOverMC._x = this.gameBoard._x + this.gameBoard._width / 2 - this.gameOverMC._width / 2;
      this.gameOverMC._y = this.gameBoard._y + this.gameBoard._height / 2 - this.gameOverMC._height / 2;
      this.gameOverMC._visible = false;
   }
   function initSO()
   {
      this.highscoreSO = SharedObject.getLocal("persist","/");
      if(this.highscoreSO.data.pong == undefined)
      {
         this.highscoreSO.data.pong = new Object();
         this.highscoreSO.data.pong.highscore = 0;
      }
      this.scoreBoard.userScore_txt.text = this.highscoreSO.data.pong.highscore;
   }
   function startGame()
   {
      var _loc2_;
      if(this.model.paused)
      {
         this.gameOverMC._visible = false;
         this.scoreBoard._visible = true;
         this.model.score = 0;
         this.scoreBoard.userScore_txt.text = this.model.score;
         _loc2_ = this.gameBoard.attachMovie("ball","ball" + this.gameBoard.getNextHighestDepth(),this.gameBoard.getNextHighestDepth());
         _loc2_.xMove = 6;
         _loc2_._x = this.gameBoard._width;
         _loc2_._y = this.gameBoard._height / 2;
         this.model.balls.push(_loc2_);
         this.model.paused = false;
         this.userPaddle.startDrag(true,this.userPaddle._x,36,this.userPaddle._x,325);
         this.gameBoard.onEnterFrame = function()
         {
            this._parent.pong.timerTick();
         };
      }
   }
   function timerTick()
   {
      this.model.dispenseCounter += 1;
      if(this.model.dispenseCounter == this.model.dispenseRate)
      {
         this.addBall();
         this.model.bonusCount--;
         if(this.model.bonusCount < 1)
         {
            this.addBonus();
         }
      }
      this.analyzeBallVectors();
   }
   function addBall()
   {
      var _loc2_ = this.gameBoard.attachMovie("ball","ball" + this.gameBoard.getNextHighestDepth(),this.gameBoard.getNextHighestDepth());
      _loc2_.xMove = 6;
      if(this.model.score > 10)
      {
         if(String(this.model.score / 2).length > 2)
         {
            _loc2_.yMove = random(4) - 2;
         }
      }
      _loc2_._x = this.gameBoard._width;
      _loc2_._y = random(this.gameBoard._height) + 11 - 22;
      _loc2_.cacheAsBitmap = true;
      this.model.balls.push(_loc2_);
      this.model.dispenseCounter = 0;
      if(this.model.dispenseRate > 25)
      {
         this.model.dispenseRate -= 1;
      }
   }
   function addBonus()
   {
      this.model.bonusCount = 5;
      var _loc2_ = this.gameBoard.attachMovie("bonus","bonus" + this.gameBoard.getNextHighestDepth(),this.gameBoard.getNextHighestDepth());
      _loc2_.xMove = 3.8;
      _loc2_.yMove = random(3.5) - 1.5;
      _loc2_._x = this.gameBoard._width;
      _loc2_._y = random(this.gameBoard._height) + 11 - 22;
      this.model.balls.push(_loc2_);
   }
   function analyzeBallVectors()
   {
      var _loc4_ = this.model.balls.length;
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < _loc4_)
      {
         _loc2_ = null;
         _loc2_ = this.model.balls[_loc3_];
         _loc2_._x -= _loc2_.xMove;
         _loc2_._y -= _loc2_.yMove;
         if(_loc2_._y < 11)
         {
            _loc2_._y = 11;
            _loc2_.yMove *= -1;
         }
         if(_loc2_._y > 340)
         {
            _loc2_._y = 340;
            _loc2_.yMove *= -1;
         }
         if(this.userPaddle.hitTest(_loc2_))
         {
            if(_loc2_.bigBonus)
            {
               this.explosion(_loc2_._y);
               _loc2_.removeMovieClip();
               this.model.balls.splice(_loc3_,1);
               this.score(10);
            }
            else
            {
               _loc2_._x += 2;
               _loc2_.xMove = - _loc2_.xMove;
               this.score();
            }
         }
         if(_loc2_._x < 0)
         {
            if(_loc2_.bonus == true || _loc2_.bigBonus == true)
            {
               _loc2_.removeMovieClip();
               this.model.balls.splice(_loc3_,1);
            }
            else
            {
               this.gameOver();
            }
         }
         if(_loc2_._x > 490)
         {
            if(_loc2_.bonus)
            {
               _loc2_.xMove *= -1;
            }
            else
            {
               _loc2_.removeMovieClip();
               this.model.balls.splice(_loc3_,1);
            }
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function score(value)
   {
      if(value)
      {
         this.model.score += 10;
      }
      else
      {
         this.model.score++;
      }
      this.scoreBoard.userScore_txt.text = this.model.score;
      this.playSound();
   }
   function explosion(y)
   {
      var _loc4_ = this.model.dirArray.length;
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < _loc4_)
      {
         _loc2_ = this.gameBoard.attachMovie("bonusBall","ball" + this.gameBoard.getNextHighestDepth(),this.gameBoard.getNextHighestDepth());
         _loc2_.bonus = true;
         _loc2_.xMove = - (random(25) + 35) / 10;
         _loc2_.yMove = this.model.dirArray[_loc3_];
         _loc2_._x = 5;
         _loc2_._y = y;
         _loc2_.cacheAsBitmap = true;
         this.model.balls.push(_loc2_);
         _loc3_ = _loc3_ + 1;
      }
   }
   function playSound()
   {
      var _loc2_ = new Sound(this.stage);
      _loc2_.attachSound(this.model.sounds[random(this.model.sounds.length)]);
      _loc2_.start(0,1);
   }
   function gameOver()
   {
      this.model.paused = true;
      this.gameBoard.onEnterFrame = null;
      var _loc2_ = 0;
      while(_loc2_ < this.model.balls.length)
      {
         this.model.balls[_loc2_].removeMovieClip();
         _loc2_ = _loc2_ + 1;
      }
      this.model.balls.length = 0;
      this.model.dispenseCounter = 0;
      this.model.dispenseRate = 65;
      this.scoreBoard._visible = false;
      if(this.highscoreSO.data.pong.highscore < this.model.score)
      {
         this.highscoreSO.data.pong.highscore = this.model.score;
      }
      this.gameOverMC.fldScore.text = this.model.score;
      this.gameOverMC.hiScore.text = this.highscoreSO.data.pong.highscore;
      this.gameOverMC._visible = true;
   }
}
