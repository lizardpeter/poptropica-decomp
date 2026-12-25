class Map
{
   var dispatchEvent;
   var mActorContainer;
   var mBackgroundContainer;
   var mBlockShape;
   var mCastleContainer;
   var mEnemies;
   var mEnemyAddTimer;
   var mEnemyUpdateTimer;
   var mGridHeight;
   var mGridWidth;
   var mMap;
   var mMapContainer;
   var mMapHeight;
   var mMapWidth;
   var mMousePosition;
   var mNodeAssets;
   var mNodeSize;
   var mPathMap;
   var mPlayer;
   var mPosition;
   var mScope;
   var mState;
   var mBlock = null;
   var mCurrentWave = 0;
   var mPlayerEnclosed = false;
   var mEnemyAddRate = 1000;
   var mMaxEnemies = 10;
   var mTotalBlocks = 0;
   var mOutsidePlacementArea = false;
   var mImpossibleMode = false;
   static var STATE_INIT = -1;
   static var STATE_BUILD = 0;
   static var STATE_FIGHT = 1;
   static var STATE_REPAIR = 2;
   static var STATE_GAMEOVER = 3;
   static var STATE_GAMEWIN = 4;
   static var NODE_TYPE_EMPTY = 0;
   static var NODE_TYPE_LAND = 1;
   static var NODE_TYPE_WATER = 2;
   static var NODE_TYPE_WALL = 3;
   static var NODE_TYPE_PLAYER = 4;
   static var NODE_TYPE_CASTLE_INTERIOR = 5;
   static var NODE_TYPE_ENEMY = 6;
   static var PATH_TYPE_OPEN = 1;
   static var PATH_TYPE_WALL = 0;
   static var LAND_ASSET = "land";
   static var WATER_ASSET = "water";
   static var WALL_ASSET = "wall";
   static var PLAYER_ASSET = "wizard";
   static var CASTLE_INTERIOR_ASSET = "interior";
   static var ENEMY_ASSET = "ogre";
   static var BACKGROUND_ASSET = "background";
   static var MAX_BLOCKS = 20;
   var PLAYER_INIT_X = 320;
   var PLAYER_INIT_Y = 240;
   var ENEMY_UPDATE_RATE = 750;
   var MAP_BORDER = 60;
   static var TOTAL_BLOCK_SHAPES = 6;
   static var BLOCK_SHAPE0 = [[3,0,0],[0,0,0],[0,0,0]];
   static var BLOCK_SHAPE1 = [[3,3,0],[0,0,0],[0,0,0]];
   static var BLOCK_SHAPE2 = [[3,3,3],[0,0,0],[0,0,0]];
   static var BLOCK_SHAPE3 = [[3,3,0],[3,3,0],[0,0,0]];
   static var BLOCK_SHAPE4 = [[3,3,3],[3,0,0],[0,0,0]];
   static var BLOCK_SHAPE5 = [[3,3,0],[0,3,3],[0,0,0]];
   static var CANNON_SHAPE = [[6,0,0],[0,0,0],[0,0,0]];
   function Map(scope, x, y, width, height, nodeSize)
   {
      this.mScope = scope;
      this.mPosition = new flash.geom.Point(x,y);
      this.mGridWidth = width;
      this.mGridHeight = height;
      this.mNodeSize = nodeSize;
      this.mMapWidth = this.convertGridToMapCoord(this.mGridWidth);
      this.mMapHeight = this.convertGridToMapCoord(this.mGridHeight);
      this.mMapContainer = this.mScope.createEmptyMovieClip("mapContainer",this.mScope.getNextHighestDepth());
      this.mBackgroundContainer = this.mMapContainer.attachMovie(BACKGROUND_ASSET,"background",this.mMapContainer.getNextHighestDepth());
      this.mCastleContainer = this.mMapContainer.createEmptyMovieClip("castleContainer",this.mMapContainer.getNextHighestDepth());
      this.mActorContainer = this.mMapContainer.createEmptyMovieClip("actorContainer",this.mMapContainer.getNextHighestDepth());
      this.mNodeAssets = new Array();
      this.mEnemies = new Array();
      this.mMousePosition = new flash.geom.Point(0,0);
      this.mNodeAssets[NODE_TYPE_EMPTY] = null;
      this.mNodeAssets[NODE_TYPE_LAND] = LAND_ASSET;
      this.mNodeAssets[NODE_TYPE_WALL] = WALL_ASSET;
      this.mNodeAssets[NODE_TYPE_PLAYER] = PLAYER_ASSET;
      this.mNodeAssets[NODE_TYPE_CASTLE_INTERIOR] = CASTLE_INTERIOR_ASSET;
      this.mNodeAssets[NODE_TYPE_ENEMY] = ENEMY_ASSET;
      this.createMap();
      this.addPlayer();
      Pathfinding.updateSettings(10,14,true,true);
      mx.events.EventDispatcher.initialize(this);
      caurina.transitions.properties.ColorShortcuts.init();
      this.setState(STATE_INIT);
   }
   function nextState()
   {
      trace("Map :: currentState : " + this.mState);
      switch(this.mState)
      {
         case STATE_INIT:
            this.setState(STATE_BUILD);
            break;
         case STATE_BUILD:
            if(this.checkEnclosure(this.mPlayer.getClip()))
            {
               this.setState(STATE_FIGHT);
            }
            else
            {
               this.setState(STATE_GAMEOVER);
            }
            break;
         case STATE_FIGHT:
            this.setState(STATE_GAMEWIN);
            this.stopEnemyUpdate();
            this.removeEnemies();
            break;
         case STATE_REPAIR:
            if(this.checkEnclosure(this.mPlayer.getClip()))
            {
               this.setState(STATE_FIGHT);
            }
            else
            {
               this.setState(STATE_GAMEOVER);
            }
            break;
         case STATE_GAMEWIN:
            this.setState(STATE_REPAIR);
      }
      trace("Map :: nextState : " + this.mState);
      return this.mState;
   }
   function setState(state)
   {
      this.mState = state;
   }
   function initState(mapX, mapY)
   {
      var _loc3_ = this.convertMapToGridCoord(mapX);
      var _loc2_ = this.convertMapToGridCoord(mapY);
      this.resetBlock();
      trace("Map :: init state : " + this.mState);
      this.mTotalBlocks = 0;
      var _loc5_;
      var _loc6_;
      var _loc4_;
      switch(this.mState)
      {
         case STATE_INIT:
         case STATE_BUILD:
            this.generateBlock(_loc3_,_loc2_);
            this.checkBlock(_loc3_,_loc2_,NODE_TYPE_WALL,NODE_TYPE_LAND,true);
            break;
         case STATE_FIGHT:
            if(this.mImpossibleMode)
            {
               this.mMaxEnemies = 20;
               this.mEnemyAddRate = 250;
               this.ENEMY_UPDATE_RATE = 250;
            }
            else
            {
               _loc5_ = [5,7,8,9];
               _loc6_ = [1500,1000,1000,900];
               _loc4_ = [600,450,400,400];
               this.mMaxEnemies = _loc5_[this.mCurrentWave];
               this.mEnemyAddRate = _loc6_[this.mCurrentWave];
               this.ENEMY_UPDATE_RATE = _loc4_[this.mCurrentWave];
            }
            this.doEnemyAdd();
            this.doEnemyUpdate();
            this.mCurrentWave = this.mCurrentWave + 1;
            break;
         case STATE_REPAIR:
            this.generateBlock(_loc3_,_loc2_);
            this.checkBlock(_loc3_,_loc2_,NODE_TYPE_WALL,NODE_TYPE_LAND,true);
         default:
            return;
      }
   }
   function resetBlock()
   {
      this.mBlock.removeMovieClip();
      this.mBlock = null;
      this.mBlockShape = null;
   }
   function getState()
   {
      return this.mState;
   }
   function mouseMove(mapX, mapY)
   {
      var _loc4_ = this.convertMapToGridCoord(mapX);
      var _loc2_ = this.convertMapToGridCoord(mapY);
      var _loc7_ = 0;
      var _loc6_ = 0;
      var _loc5_ = mapX;
      var _loc3_ = mapY;
      if(this.mBlock)
      {
         _loc7_ = this.mBlock._width;
         _loc6_ = this.mBlock._height;
      }
      if(_loc5_ >= this.MAP_BORDER && _loc5_ < com.poptropica.models.PopModelConst._gameplayWidth - this.MAP_BORDER - _loc7_ && _loc3_ >= this.MAP_BORDER && _loc3_ < com.poptropica.models.PopModelConst._gameplayHeight - this.MAP_BORDER - _loc6_)
      {
         this.mOutsidePlacementArea = false;
      }
      else
      {
         this.mOutsidePlacementArea = true;
      }
      if(_loc4_ != this.mMousePosition.x || _loc2_ != this.mMousePosition.y)
      {
         this.updateMousePosition(_loc4_,_loc2_);
      }
   }
   function checkBlock(x, y, blockType, nodeType, updateActiveBlock)
   {
      if(x == undefined)
      {
         x = this.mMousePosition.x;
      }
      if(y == undefined)
      {
         y = this.mMousePosition.y;
      }
      if(nodeType == undefined)
      {
         nodeType = NODE_TYPE_LAND;
      }
      if(blockType == undefined)
      {
         blockType = NODE_TYPE_WALL;
      }
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < this.mBlockShape.length)
      {
         _loc2_ = 0;
         while(_loc2_ < this.mBlockShape[_loc3_].length)
         {
            if(this.mOutsidePlacementArea || this.mBlockShape[_loc3_][_loc2_] == blockType && this.mMap[Number(y + _loc3_)][Number(x + _loc2_)] != nodeType)
            {
               if(updateActiveBlock)
               {
                  this.changeBlockPiecesFrame(this.mBlock,"bad");
               }
               return false;
            }
            _loc2_ = _loc2_ + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
      if(updateActiveBlock)
      {
         this.changeBlockPiecesFrame(this.mBlock,"good");
      }
      return true;
   }
   function mapPressed(mapX, mapY)
   {
      var _loc3_ = this.convertMapToGridCoord(mapX);
      var _loc2_ = this.convertMapToGridCoord(mapY);
      switch(this.mState)
      {
         case STATE_BUILD:
         case STATE_REPAIR:
            if(this.mBlock != null)
            {
               if(this.checkBlock(_loc3_,_loc2_))
               {
                  this.placeBlock(_loc3_,_loc2_,NODE_TYPE_WALL);
                  if(this.mTotalBlocks < MAX_BLOCKS)
                  {
                     this.mTotalBlocks = this.mTotalBlocks + 1;
                     this.generateBlock(_loc3_,_loc2_);
                     this.checkBlock(_loc3_,_loc2_,NODE_TYPE_WALL,NODE_TYPE_LAND,true);
                     this.dispatchEvent({type:"PlacedBlock",remaining:MAX_BLOCKS - this.mTotalBlocks});
                  }
                  else
                  {
                     this.mTotalBlocks = 0;
                     if(this.checkEnclosure(this.mPlayer.getClip()))
                     {
                        this.setState(STATE_FIGHT);
                        this.dispatchEvent({type:"WaveComplete",state:this.mState});
                     }
                     else
                     {
                        this.setState(STATE_GAMEOVER);
                        this.dispatchEvent({type:"NoEnclosures",noBlocks:true});
                     }
                  }
               }
            }
            break;
         case STATE_FIGHT:
            this.fire(mapX,mapY);
         default:
            return;
      }
   }
   function spacePress()
   {
      switch(this.mState)
      {
         case STATE_BUILD:
         case STATE_REPAIR:
            if(this.mBlock != null)
            {
               this.mBlock.removeMovieClip();
               this.mBlockShape = utils.ArrayUtils.rotate2DArray(this.mBlockShape);
               this.drawBlock(undefined,undefined,NODE_TYPE_WALL);
               this.checkBlock(undefined,undefined,NODE_TYPE_WALL,NODE_TYPE_LAND,true);
            }
         default:
            return;
      }
   }
   function update()
   {
      this.mPlayer.update();
      this.checkEnemyHits();
   }
   function reset()
   {
      this.stopEnemyUpdate();
      this.removeEnemies();
      this.resetBlock();
      this.mPlayer.removeEventListener("Attack",this.playerAttackEvent);
      this.mPlayer.destroy();
      this.mCurrentWave = 0;
      this.mActorContainer.removeMovieClip();
      this.mCastleContainer.removeMovieClip();
      this.mCastleContainer = this.mMapContainer.createEmptyMovieClip("castleContainer",this.mMapContainer.getNextHighestDepth());
      this.mActorContainer = this.mMapContainer.createEmptyMovieClip("actorContainer",this.mMapContainer.getNextHighestDepth());
      this.createMap();
      this.addPlayer();
      this.setState(STATE_INIT);
   }
   function setImpossibleMode(makeImpossible)
   {
      this.mImpossibleMode = makeImpossible;
   }
   function checkEnemyHits()
   {
      var _loc3_;
      var _loc4_;
      var _loc2_ = 0;
      while(_loc2_ < this.mEnemies.length)
      {
         _loc3_ = this.mEnemies[_loc2_];
         _loc4_ = _loc3_.getClip();
         if(this.mPlayer.checkForBolt(_loc4_))
         {
            _loc3_.die();
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function showPlayerBricks(show)
   {
      this.mActorContainer.player.bricks._visible = show;
   }
   function addPlayer()
   {
      var _loc3_ = this.mActorContainer.attachMovie(PLAYER_ASSET,"player",this.mActorContainer.getNextHighestDepth(),{_x:this.PLAYER_INIT_X,_y:this.PLAYER_INIT_Y});
      this.showPlayerBricks(false);
      this.mPlayer = new mapElement.Player(this.mActorContainer,_loc3_,new flash.geom.Point(this.PLAYER_INIT_X,this.PLAYER_INIT_Y));
      this.mPlayer.addEventListener("Attack",Delegate.create(this,this.playerAttackEvent));
      var _loc2_ = new flash.geom.Point(this.convertMapToGridCoord(this.PLAYER_INIT_X),this.convertMapToGridCoord(this.PLAYER_INIT_Y));
      this.setMapNode(_loc2_.x,_loc2_.y,NODE_TYPE_PLAYER);
      this.setMapNode(_loc2_.x - 1,_loc2_.y,NODE_TYPE_PLAYER);
   }
   function doEnemyUpdate()
   {
      if(this.mState == STATE_FIGHT)
      {
         this.cleanUpDeadEnemies();
         this.updateEnemies();
         this.mEnemyUpdateTimer = _global.setTimeout(Delegate.create(this,this.doEnemyUpdate),this.ENEMY_UPDATE_RATE);
      }
   }
   function doEnemyAdd()
   {
      if(this.mEnemies.length < this.mMaxEnemies)
      {
         this.addEnemy();
      }
      this.mEnemyAddTimer = _global.setTimeout(Delegate.create(this,this.doEnemyAdd),this.mEnemyAddRate);
   }
   function stopEnemyUpdate()
   {
      _global.clearTimeout(this.mEnemyUpdateTimer);
      _global.clearTimeout(this.mEnemyAddTimer);
   }
   function cleanUpDeadEnemies()
   {
      var _loc3_;
      var _loc2_ = 0;
      while(_loc2_ < this.mEnemies.length)
      {
         _loc3_ = this.mEnemies[_loc2_];
         if(!_loc3_ || !_loc3_.getClip())
         {
            this.mEnemies.splice(_loc2_,1);
            _loc2_ = _loc2_ - 1;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function fire(mapX, mapY)
   {
      this.mPlayer.fire(mapX,mapY);
   }
   function updateEnemies()
   {
      var _loc2_;
      var _loc3_;
      var _loc4_;
      var _loc9_ = this.getNodePositions(NODE_TYPE_WALL);
      var _loc8_ = this.mPlayer.getClip();
      var _loc7_;
      var _loc6_;
      var _loc10_;
      var _loc5_ = 0;
      while(_loc5_ < this.mEnemies.length)
      {
         _loc2_ = this.mEnemies[_loc5_];
         if(!_loc2_.isAttacking() && _loc2_ && _loc2_.getClip() != null)
         {
            _loc3_ = _loc2_.getClip();
            _loc4_ = new flash.geom.Point(this.convertMapToGridCoord(_loc3_._x),this.convertMapToGridCoord(_loc3_._y));
            if(_loc8_._x > _loc3_._x)
            {
               _loc7_ = _loc4_.x + 1;
            }
            else
            {
               _loc7_ = _loc4_.x - 1;
            }
            if(_loc8_._y > _loc3_._y)
            {
               _loc6_ = _loc4_.y + 1;
            }
            else
            {
               _loc6_ = _loc4_.y - 1;
            }
            this.advanceEnemyToGridPosition(_loc2_,_loc7_,_loc6_);
            if(!this.mPlayerEnclosed)
            {
               _loc2_.frenzy();
            }
         }
         _loc5_ = _loc5_ + 1;
      }
   }
   function advanceEnemyToGridPosition(enemy, x, y)
   {
      if(this.mMap[y][x] != NODE_TYPE_WALL)
      {
         if(this.mMap[y][x] == NODE_TYPE_PLAYER)
         {
            this.setState(STATE_GAMEOVER);
            this.dispatchEvent({type:"WaveComplete",state:this.mState});
         }
         else
         {
            enemy.moveTo(this.convertGridToMapCoord(x),this.convertGridToMapCoord(y));
         }
      }
      else
      {
         enemy.attack(this.convertGridToMapCoord(x),this.convertGridToMapCoord(y));
      }
   }
   function addEnemy()
   {
      var _loc5_;
      var _loc4_;
      var _loc3_ = 50;
      if(utils.Utils.pickRandomNumber([0,1]) == 0)
      {
         _loc5_ = utils.Utils.pickRandomNumber([- _loc3_,this.mMapWidth + _loc3_]);
         _loc4_ = utils.Utils.getRandomNumber(0,this.mMapHeight);
      }
      else
      {
         _loc5_ = utils.Utils.getRandomNumber(0,this.mMapWidth);
         _loc4_ = utils.Utils.pickRandomNumber([- _loc3_,this.mMapHeight + _loc3_]);
      }
      var _loc8_ = new flash.geom.Point(this.convertMapToGridCoord(_loc5_),this.convertMapToGridCoord(_loc4_));
      var _loc6_ = this.mActorContainer.getNextHighestDepth();
      var _loc7_ = this.mActorContainer.attachMovie(ENEMY_ASSET,"enemy" + _loc6_,_loc6_,{_x:_loc5_,_y:_loc4_});
      var _loc2_ = new mapElement.Enemy(this.mActorContainer,_loc7_,_loc8_);
      _loc2_.addEventListener("Attack",Delegate.create(this,this.enemyAttackEvent));
      _loc2_.addEventListener("Destroyed",Delegate.create(this,this.enemyDestroyedEvent));
      _loc2_.addEventListener("ReachedTarget",Delegate.create(this,this.enemyReachedPlayer));
      this.mEnemies.push(_loc2_);
   }
   function playerAttackEvent(event)
   {
      var _loc3_;
      var _loc2_ = 0;
      while(_loc2_ < this.mEnemies.length)
      {
         _loc3_ = this.mEnemies[_loc2_];
         if(event.clip.hitTest(_loc3_.getClip()))
         {
            _loc3_.takeDamage(event.damage);
         }
         _loc2_ = _loc2_ + 1;
      }
      event.clip.removeMovieClip();
   }
   function enemyAttackEvent(event)
   {
      var _loc2_;
      var _loc3_;
      if(this.mState == STATE_FIGHT)
      {
         _loc2_ = new flash.geom.Point(this.convertMapToGridCoord(event.position.x),this.convertMapToGridCoord(event.position.y));
         if(this.mMap[_loc2_.y][_loc2_.x] == NODE_TYPE_WALL)
         {
            _loc3_ = this.mCastleContainer["node" + NODE_TYPE_WALL + "_" + _loc2_.x + "_" + _loc2_.y];
            this.removeNode(_loc3_,NODE_TYPE_LAND,PATH_TYPE_OPEN,true);
            if(this.mPlayerEnclosed)
            {
               this.mPlayerEnclosed = this.updateEnclosure(true);
               if(!this.mPlayerEnclosed)
               {
                  this.dispatchEvent({type:"NoEnclosures"});
               }
            }
         }
      }
   }
   function enemyReachedPlayer(event)
   {
      if(this.mState == STATE_FIGHT)
      {
         this.setState(STATE_GAMEOVER);
         this.dispatchEvent({type:"WaveComplete",state:this.mState});
      }
   }
   function enemyDestroyedEvent(event)
   {
      this.removeInstance(event.enemy,this.mEnemies);
   }
   function removeInstance(instance, group)
   {
      var _loc2_ = 0;
      while(_loc2_ < group.length)
      {
         if(group[_loc2_].getClip() == instance.getClip())
         {
            instance.removeEventListener("Attack",this.enemyAttackEvent);
            instance.removeEventListener("Destroyed",this.enemyDestroyedEvent);
            instance.destroy();
            return undefined;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function removeEnemies()
   {
      var _loc2_ = 0;
      while(_loc2_ < this.mEnemies.length)
      {
         mapElement.Enemy(this.mEnemies[_loc2_]).destroy();
         _loc2_ = _loc2_ + 1;
      }
      this.mEnemies = new Array();
   }
   function placeBlock(x, y, type)
   {
      if(x == undefined)
      {
         x = this.mMousePosition.x;
      }
      if(y == undefined)
      {
         y = this.mMousePosition.y;
      }
      this.mBlock.removeMovieClip();
      this.mBlock = null;
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < this.mBlockShape.length)
      {
         _loc2_ = 0;
         while(_loc2_ < this.mBlockShape[_loc3_].length)
         {
            if(type == this.mBlockShape[_loc3_][_loc2_])
            {
               this.addNode(type,Number(x + _loc2_),Number(y + _loc3_),true,PATH_TYPE_WALL);
            }
            _loc2_ = _loc2_ + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
      this.updateEnclosure();
   }
   function setMapNode(x, y, type, pathType)
   {
      this.mMap[y][x] = type;
      if(pathType != undefined)
      {
         this.mPathMap[y][x] = pathType;
      }
   }
   function getNodePositions(type)
   {
      var _loc4_ = new Array();
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < this.mGridHeight)
      {
         _loc2_ = 0;
         while(_loc2_ < this.mGridWidth)
         {
            if(this.mMap[_loc3_][_loc2_] == type)
            {
               _loc4_.push(new flash.geom.Point(_loc2_,_loc3_));
            }
            _loc2_ = _loc2_ + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
      return _loc4_;
   }
   function updateEnclosure(remove)
   {
      var _loc2_ = false;
      if(remove)
      {
         if(!this.checkEnclosure(this.mPlayer.getClip()))
         {
            if(this.mPlayer.isEnclosed())
            {
               this.removeEnclosure(this.mPlayer);
            }
         }
         else
         {
            _loc2_ = true;
         }
      }
      else if(!this.mPlayer.isEnclosed())
      {
         if(this.checkEnclosure(this.mPlayer.getClip()))
         {
            this.mPlayerEnclosed = _loc2_ = true;
            this.mPlayer.enclose();
            this.fillCastleEnclosure(this.mPlayer);
         }
      }
      else
      {
         _loc2_ = true;
      }
      this.showPlayerBricks(_loc2_);
      return _loc2_;
   }
   function removeEnclosure(player)
   {
      var _loc3_ = player.getEnclosure();
      var _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         this.removeNode(_loc3_[_loc2_],NODE_TYPE_LAND,PATH_TYPE_OPEN,true);
         _loc2_ = _loc2_ + 1;
      }
      player.clearEnclosure();
   }
   function checkEnclosure(clip)
   {
      var _loc3_ = Pathfinding.findPath(this.mPathMap,this.convertMapToGridCoord(clip._x),this.convertMapToGridCoord(clip._y),Math.ceil(this.mGridWidth),this.convertMapToGridCoord(clip._y));
      return _loc3_ == null;
   }
   function fillCastleEnclosure(player)
   {
      this.doFill(this.convertMapToGridCoord(player.getClip()._x),this.convertMapToGridCoord(player.getClip()._y),NODE_TYPE_CASTLE_INTERIOR,NODE_TYPE_LAND,true,player);
   }
   function doFill(x, y, fillType, fillTarget, init, player)
   {
      var _loc7_;
      if(this.mMap[y][x] == fillTarget || init)
      {
         if(!init)
         {
            _loc7_ = this.addNode(NODE_TYPE_CASTLE_INTERIOR,x,y,true);
            if(player)
            {
               player.addToEnclosure(_loc7_);
            }
         }
         this.doFill(x + 1,y,fillType,fillTarget,false,player);
         this.doFill(x - 1,y,fillType,fillTarget,false,player);
         this.doFill(x,y + 1,fillType,fillTarget,false,player);
         this.doFill(x,y - 1,fillType,fillTarget,false,player);
      }
   }
   function updateMousePosition(x, y)
   {
      this.mMousePosition.x = x;
      this.mMousePosition.y = y;
      switch(this.mState)
      {
         case STATE_BUILD:
         case STATE_REPAIR:
            if(this.mBlock != null)
            {
               this.mBlock._x = this.convertGridToMapCoord(x);
               this.mBlock._y = this.convertGridToMapCoord(y);
               this.checkBlock(x,y,NODE_TYPE_WALL,NODE_TYPE_LAND,true);
            }
         default:
            return;
      }
   }
   function changeBlockPiecesFrame(block, frame)
   {
      for(var _loc3_ in block)
      {
         block[_loc3_].gotoAndStop(frame);
      }
   }
   function generateBlock(x, y)
   {
      if(x == undefined)
      {
         x = this.mMousePosition.x;
      }
      if(y == undefined)
      {
         y = this.mMousePosition.y;
      }
      var _loc2_ = utils.Utils.getRandomNumber(0,TOTAL_BLOCK_SHAPES,Math.floor);
      this.drawBlock(x,y,NODE_TYPE_WALL,Map["BLOCK_SHAPE" + _loc2_]);
   }
   function drawBlock(x, y, type, shape)
   {
      if(x == undefined)
      {
         x = this.mMousePosition.x;
      }
      if(y == undefined)
      {
         y = this.mMousePosition.y;
      }
      if(shape == undefined)
      {
         shape = this.mBlockShape;
      }
      else
      {
         this.mBlockShape = shape.slice();
      }
      var _loc13_ = this.mMapContainer.getNextHighestDepth();
      var _loc4_;
      var _loc6_ = this.mNodeAssets[type];
      this.mBlock = this.mMapContainer.createEmptyMovieClip("block" + _loc13_,_loc13_);
      this.mBlock._x = this.convertGridToMapCoord(x);
      this.mBlock._y = this.convertGridToMapCoord(y);
      var _loc3_ = 0;
      var _loc2_;
      var _loc10_;
      while(_loc3_ < shape.length)
      {
         _loc2_ = 0;
         while(_loc2_ < shape[_loc3_].length)
         {
            if(shape[_loc3_][_loc2_] == type)
            {
               _loc4_ = this.mBlock.getNextHighestDepth();
               _loc10_ = this.mBlock.attachMovie(_loc6_,_loc6_ + _loc4_,_loc4_,{_x:this.convertGridToMapCoord(_loc2_),_y:this.convertGridToMapCoord(_loc3_),_width:this.mNodeSize,_height:this.mNodeSize});
            }
            _loc2_ = _loc2_ + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function createMap()
   {
      this.mMap = new Array(this.mGridHeight);
      this.mPathMap = new Array(this.mGridHeight);
      var _loc3_ = 0;
      var _loc2_;
      var _loc4_;
      while(_loc3_ < this.mGridHeight)
      {
         this.mMap[_loc3_] = new Array(this.mGridWidth);
         this.mPathMap[_loc3_] = new Array(this.mGridWidth);
         _loc2_ = 0;
         while(_loc2_ < this.mGridWidth)
         {
            _loc4_ = NODE_TYPE_LAND;
            this.mPathMap[_loc3_][_loc2_] = PATH_TYPE_OPEN;
            this.setMapNode(_loc2_,_loc3_,_loc4_);
            _loc2_ = _loc2_ + 1;
         }
         this.mPathMap[_loc3_][this.mGridWidth] = PATH_TYPE_OPEN;
         _loc3_ = _loc3_ + 1;
      }
   }
   function addNode(type, x, y, updateMap, pathType)
   {
      var _loc7_ = this.mNodeAssets[type];
      var _loc6_ = this.mCastleContainer.getNextHighestDepth();
      var _loc5_ = "node" + type + "_" + x + "_" + y;
      var _loc4_ = this.mCastleContainer.attachMovie(_loc7_,_loc5_,_loc6_,{_x:this.convertGridToMapCoord(x),_y:this.convertGridToMapCoord(y)});
      if(updateMap)
      {
         this.setMapNode(x,y,type);
      }
      if(pathType != undefined)
      {
         this.mPathMap[y][x] = pathType;
      }
      return _loc4_;
   }
   function removeNode(nodeClip, replaceType, pathType, burn)
   {
      var _loc6_ = this.convertMapToGridCoord(nodeClip._x);
      var _loc5_ = this.convertMapToGridCoord(nodeClip._y);
      if(replaceType != undefined)
      {
         this.setMapNode(_loc6_,_loc5_,replaceType);
      }
      if(pathType != undefined)
      {
         this.mPathMap[_loc5_][_loc6_] = pathType;
      }
      var _loc3_;
      if(burn)
      {
         _loc3_ = nodeClip.art;
         if(!_loc3_)
         {
            _loc3_ = nodeClip;
         }
         caurina.transitions.Tweener.addTween(_loc3_,{_color:16750848,time:0.5,transition:"linear"});
         caurina.transitions.Tweener.addTween(_loc3_,{delay:0.5,_color:13500416,time:0.5,transition:"linear"});
         caurina.transitions.Tweener.addTween(_loc3_,{delay:1,_alpha:0,_color:3355443,time:0.5,transition:"linear"});
         _global.setTimeout(Delegate.create(this,this.removeClip,nodeClip),2000);
      }
      else
      {
         nodeClip.removeMovieClip();
      }
   }
   function removeClip(clip)
   {
      clip.removeMovieClip();
   }
   function convertGridToMapCoord(coord)
   {
      return coord * this.mNodeSize;
   }
   function convertMapToGridCoord(coord)
   {
      return Math.floor(coord / this.mNodeSize);
   }
}
