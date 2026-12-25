class TrashGame extends MovieClip
{
   var char;
   var charEnterSave;
   var clickMask;
   var falling;
   var grabBlock;
   var grid;
   var isDead;
   var leftArrow;
   var onEnterFrame;
   var rightArrow;
   var scene;
   static var Game;
   static var ROWS = 8;
   static var COLS = 17;
   static var PADDING = 20;
   function TrashGame()
   {
      super();
      Game = TrashBlock.Game = this;
      this.isDead = false;
   }
   function init(s)
   {
      this.scene = s;
      TrashBlock.Bitmaps = {};
      TrashBlock.Char = this.char = s.char;
      TrashBlock.Grid = this.grid = new TrashGrid(this,ROWS,COLS);
      this.falling = [];
      this.initObjects();
      this.initMask();
      this.initArrows();
      this.onEnterFrame = this.doUpdate;
   }
   function initArrows()
   {
      function arrowRollIn()
      {
         _root.useArrow();
         this.filters = [rollFilter];
      }
      function arrowRollOut()
      {
         this.filters = [];
      }
      var _loc3_ = this.scene.getNextHighestDepth();
      this.rightArrow = this.scene.attachMovie("PullArrow","rightArrow",_loc3_++);
      this.rightArrow._visible = false;
      this.leftArrow = this.scene.attachMovie("PullArrow","leftArrow",_loc3_);
      this.leftArrow._xscale = -100;
      this.leftArrow._visible = false;
      var rollFilter = new flash.filters.GlowFilter(365127,0.5,8,8,2,3);
      this.leftArrow.onRollOver = this.rightArrow.onRollOver = arrowRollIn;
      this.leftArrow.onRollOut = this.rightArrow.onRollOut = arrowRollOut;
      this.rightArrow.onRelease = function()
      {
         Game.moveBlockRight();
      };
      this.leftArrow.onRelease = function()
      {
         Game.moveBlockLeft();
      };
   }
   function initMask()
   {
      this.clickMask = this.scene.createEmptyMovieClip("clickMask",this.scene.getNextHighestDepth());
      this.clickMask.moveTo(0,0);
      this.clickMask.beginFill(0,0);
      this.clickMask.lineTo(800,0);
      this.clickMask.lineTo(800,600);
      this.clickMask.lineTo(0,600);
      this.clickMask.endFill();
      this.clickMask._visible = false;
      this.clickMask.onRelease = function()
      {
         Game.doResume();
      };
   }
   function initObjects()
   {
      var _loc2_;
      for(var _loc3_ in this.scene)
      {
         _loc2_ = this.scene[_loc3_];
         if(typeof _loc2_ == "movieclip")
         {
            if(_loc2_.id == "hit")
            {
               if(_loc2_.funcName == "wallHit")
               {
                  this.grid.setVerWalls(_loc2_);
               }
               else
               {
                  this.grid.setHorWalls(_loc2_);
               }
            }
            else if(_loc2_ instanceof TrashBlock)
            {
               this.grid.addObject(_loc2_);
               _loc2_.init();
            }
         }
      }
   }
   function doPause()
   {
      delete this.onEnterFrame;
      var _loc2_ = this.falling.length - 1;
      while(_loc2_ >= 0)
      {
         this.falling[_loc2_].pauseFall();
         _loc2_ = _loc2_ - 1;
      }
   }
   function doResume()
   {
      this.hideArrows();
      this.clickMask._visible = false;
      this.grabBlock = null;
      var _loc2_ = this.falling.length - 1;
      while(_loc2_ >= 0)
      {
         this.falling[_loc2_].resumeFall();
         _loc2_ = _loc2_ - 1;
      }
      this.char.onEnterFrame = this.charEnterSave;
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      var _loc5_ = this.grid.getRow(this.char._y - this.char._height);
      var _loc8_ = this.grid.getRow(this.char._y + PADDING);
      var _loc6_ = this.grid.getCol(this.char._x - PADDING);
      var _loc7_ = this.grid.getCol(this.char._x + PADDING);
      var _loc3_;
      if(_loc5_ < 0)
      {
         _loc5_ = 0;
      }
      else if(_loc8_ >= ROWS)
      {
         _loc8_ = ROWS - 1;
      }
      if(_loc6_ < 0)
      {
         _loc6_ = 0;
      }
      else if(_loc7_ >= COLS)
      {
         _loc7_ = COLS - 1;
      }
      var _loc2_;
      var _loc4_;
      if(this.char.currentHit instanceof TrashBlock)
      {
         if(this.char.currentHit.doHit(this.char) != TrashCell.TOP)
         {
            this.char.ground = this.char.baseGround;
            this.char.falling = true;
            this.char.currentHit = null;
         }
      }
      true;
      while(_loc5_ <= _loc8_)
      {
         _loc3_ = _loc6_;
         while(_loc3_ <= _loc7_)
         {
            _loc2_ = this.grid.getObject(_loc5_,_loc3_);
            if(_loc2_ != null)
            {
               _loc4_ = _loc2_.doHit(this.char);
               if(_loc4_ != 0)
               {
                  if(_loc4_ == TrashCell.TOP)
                  {
                     if(this.char.currentHit == null)
                     {
                        this.char._y = this.char.ground = _loc2_._y;
                        this.char.falling = false;
                        this.char.currentHit = _loc2_;
                     }
                  }
                  else if(_loc4_ == TrashCell.BOTTOM)
                  {
                     if(this.char.vSpeed < 0)
                     {
                        this.char.vSpeed *= -0.5;
                     }
                  }
                  else if(_loc2_ == this.grabBlock)
                  {
                     this.doGrab(MovieClip(_loc2_));
                  }
               }
            }
            _loc3_ = _loc3_ + 1;
         }
         _loc5_ = _loc5_ + 1;
      }
      _loc3_ = this.falling.length - 1;
      while(_loc3_ >= 0)
      {
         _loc4_ = this.falling[_loc3_].doHit(this.char);
         if(_loc4_ == TrashCell.TOP)
         {
            if(this.char.currentHit == null)
            {
               this.char._y = this.char.ground = _loc2_._y;
               this.char.falling = false;
               this.char.currentHit = this.falling[_loc3_];
            }
         }
         else if(_loc4_ == TrashCell.BOTTOM && this.isDead == false)
         {
            this.doLose();
         }
         _loc3_ = _loc3_ - 1;
      }
   }
   function doGrab(block)
   {
      if(this.char.falling == true || this.char.jumping == true || this.char.hurting == true)
      {
         return undefined;
      }
      this.scene.useTargetControl = false;
      this.showArrows();
      var _loc3_ = block.curCell;
      var _loc2_ = this.grid.getCell(_loc3_.row,_loc3_.col + 1);
      if((_loc3_.walls & TrashCell.RIGHT) != 0)
      {
         this.rightArrow._visible = false;
      }
      else if(_loc2_ == null || _loc2_.obj != null)
      {
         this.rightArrow._visible = false;
      }
      else if(this.char._x > block._x + block._width / 2)
      {
         _loc2_ = this.grid.getCell(_loc2_.row,_loc2_.col + 1);
         if(_loc2_ == null || _loc2_.obj != null || (_loc2_.walls & TrashCell.LEFT) != 0)
         {
            this.rightArrow._visible = false;
         }
      }
      _loc2_ = this.grid.getCell(_loc3_.row,_loc3_.col - 1);
      if((_loc3_.walls & TrashCell.LEFT) != 0)
      {
         this.leftArrow._visible = false;
      }
      else if(_loc2_ == null || _loc2_.obj != null)
      {
         this.leftArrow._visible = false;
      }
      else if(this.char._x < block._x + block._width / 2)
      {
         _loc2_ = this.grid.getCell(_loc2_.row,_loc2_.col - 1);
         if(_loc2_ == null || _loc2_.obj != null || (_loc2_.walls & TrashCell.RIGHT) != 0)
         {
            this.leftArrow._visible = false;
         }
      }
      if(this.leftArrow._visible || this.rightArrow._visible)
      {
         this.charEnterSave = this.char.onEnterFrame;
         delete this.char.onEnterFrame;
         this.doPause();
      }
      else
      {
         this.hideArrows();
      }
   }
   function doLose()
   {
      function waitReset()
      {
         if(++timer >= 60)
         {
            delete this.onEnterFrame;
            player.loadScene("TrashCan");
         }
      }
      this.isDead = true;
      _root.showSound("crunch",this.char._x,this.char._y - 100);
      this.char.avatar.gotoAndPlay("smash");
      _root.takeClick._visible = true;
      this.char.speed = 0;
      var timer = 0;
      var player = this.char;
      this.clickMask.onEnterFrame = waitReset;
   }
   function moveBlockRight()
   {
      _root.takeClick._visible = true;
      this.hideArrows();
      if(this.char._x <= this.grabBlock._x)
      {
         this.char._xscale = - this.char.charScale;
         this.char.avatar.gotoAndPlay("push");
      }
      else
      {
         this.char._xscale = this.char.charScale;
         this.char.avatar.gotoAndPlay("pull");
      }
      this.grabBlock.moveTo(this.grabBlock._x + this.grid.getCellWidth());
   }
   function moveBlockLeft()
   {
      _root.takeClick._visible = true;
      this.hideArrows();
      if(this.char._x <= this.grabBlock._x)
      {
         this.char._xscale = - this.char.charScale;
         this.char.avatar.gotoAndPlay("pull");
      }
      else
      {
         this.char._xscale = this.char.charScale;
         this.char.avatar.gotoAndPlay("push");
      }
      this.grabBlock.moveTo(this.grabBlock._x - this.grid.getCellWidth());
   }
   function endBlockMove(oldCell, newCell)
   {
      if(oldCell == newCell)
      {
         _root.takeClick._visible = false;
         this.doResume();
         return undefined;
      }
      oldCell.clearObject();
      this.dropCellBlocks(oldCell);
      this.grabBlock.curCell = newCell;
      if(newCell.walls & TrashCell.BOTTOM)
      {
         newCell.setObject(this.grabBlock);
      }
      else
      {
         this.doBlockFall(this.grabBlock);
      }
      _root.takeClick._visible = false;
      this.doResume();
   }
   function dropCellBlocks(curCell)
   {
      var _loc3_;
      var _loc4_;
      var _loc2_ = curCell.row;
      var _loc6_ = curCell.col;
      while(_loc2_ > 0 && (curCell.walls & TrashCell.TOP) == 0)
      {
         _loc2_ = _loc2_ - 1;
         _loc3_ = this.grid.getCell(_loc2_,_loc6_);
         _loc4_ = _loc3_.getObject();
         if(_loc4_ == null)
         {
            return undefined;
         }
         _loc4_.shakeBlock();
         curCell = _loc3_;
      }
   }
   function endBlockFall(block)
   {
      var _loc3_ = this.falling.length - 1;
      var _loc2_ = _loc3_;
      while(_loc2_ >= 0)
      {
         if(this.falling[_loc2_] == block)
         {
            this.falling[_loc2_] = this.falling[_loc3_];
            this.falling.length--;
            return undefined;
         }
         _loc2_ = _loc2_ - 1;
      }
   }
   function doBlockFall(block)
   {
      this.falling.push(block);
      block.curCell.clearObject();
      block.startFall();
   }
   function getFalling()
   {
      return this.falling;
   }
   function hideArrows()
   {
      this.leftArrow._visible = this.rightArrow._visible = this.clickMask._visible = false;
   }
   function showArrows()
   {
      this.leftArrow._x = this.grabBlock._x - 20;
      this.rightArrow._y = this.leftArrow._y = this.grabBlock._y + this.grabBlock._height / 2;
      this.rightArrow._x = this.grabBlock._x + this.grabBlock._width + 20;
      this.clickMask._x = - _root.camera._x;
      this.clickMask._y = - _root.camera._y;
      this.leftArrow._visible = this.rightArrow._visible = this.clickMask._visible = true;
   }
   function tryGrab(block)
   {
      this.grabBlock = block;
      this.char.clickTarget(block._x + block._width / 2,block._y + block._height);
      this.scene.useTargetControl = true;
   }
}
