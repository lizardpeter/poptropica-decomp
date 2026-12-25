class topDown.Engine
{
   function Engine(base, view, pan, hitList, objList) /*: 7 4 2 5 3 6 */
   {
      this.scene = base;
      this.panner = pan;
      this.active = [];
      this.hits = hitList;
      this.xmax = view.XMax;
      this.ymax = view.YMax;
      this.mainView = view;
      this.grid = new topDown.Grid(10, 10, this.xmax, this.ymax);
      this.hitGrid = new topDown.Grid(10, 10, this.xmax, this.ymax);
      this.hitRound = 0;
      this.placeHits();
      this.placeObjects(objList);
      this.collider = new topDown.Collider();
   }
   function doStart()
   {
      this.scene.onEnterFrame = mx.utils.Delegate.create(this, this.update);
   }
   function doStop()
   {
      delete this.scene.onEnterFrame;
   }
   function update()
   {
      var _loc2_ = undefined;
      this.hitRound++;
      for(var _loc3_ = this.active.length - 1; _loc3_ >= 0; _loc3_--)
      {
         _loc2_ = this.active[_loc3_];
         _loc2_.update();
         this.testHits(_loc2_);
         this.testObjs(_loc2_);
         this.updateInGrid(_loc2_);
         if(_loc2_.active == false)
         {
            this.active[_loc3_] = this.active[this.active.length - 1];
            this.active.pop();
         }
      }
      this.panner.update();
      this.updateVisible();
   }
   function testHits(cur)
   {
      var _loc4_ = undefined;
      var _loc9_ = cur.geom;
      var _loc7_ = undefined;
      var _loc6_ = undefined;
      for(var _loc8_ = cur.minRow; _loc8_ <= cur.maxRow; _loc8_++)
      {
         for(_loc3_ = cur.minCol; _loc3_ <= cur.maxCol; _loc3_++)
         {
            _loc7_ = this.hitGrid.getCell(_loc8_, _loc3_);
            for(_loc2_ = _loc7_.length - 1; _loc2_ >= 0; _loc2_--)
            {
               _loc4_ = _loc7_[_loc2_];
               _loc6_ = _loc9_.testHit(_loc4_);
               if(_loc6_ != null)
               {
                  this.collider.collideWall(cur, _loc4_, _loc6_);
               }
            }
         }
      }
   }
   function testObjs(cur)
   {
      var _loc2_ = undefined;
      var _loc9_ = cur.geom;
      cur.hitRound = this.hitRound;
      var _loc7_ = undefined;
      var _loc4_ = undefined;
      for(var _loc8_ = cur.minRow; _loc8_ <= cur.maxRow; _loc8_++)
      {
         for(_loc6_ = cur.minCol; _loc6_ <= cur.maxCol; _loc6_++)
         {
            _loc7_ = this.grid.getCell(_loc8_, _loc6_);
            for(_loc5_ = _loc7_.length - 1; _loc5_ >= 0; _loc5_--)
            {
               _loc2_ = _loc7_[_loc5_];
               if(_loc2_.hitRound >= this.hitRound)
               {
               }
               else
               {
                  _loc4_ = _loc9_.testHit(_loc2_.geom);
                  if(_loc4_ != null)
                  {
                     if(_loc2_.onHit != null || cur.onHit != null)
                     {
                        if(_loc2_.onHit(cur, _loc4_) || cur.onHit(_loc2_, _loc4_))
                        {
                        }
                        else
                        {
                           this.collider.collidePhysics(cur, _loc2_, _loc4_);
                        }
                     }
                     else
                     {
                        this.collider.collidePhysics(cur, _loc2_, _loc4_);
                     }
                     if(_loc2_.active != true)
                     {
                        this.active.push(_loc2_);
                        _loc2_.active = true;
                     }
                  }
               }
            }
         }
      }
   }
   function updateVisible()
   {
      var _loc10_ = this.grid.getRow(-this.mainView._y - 200);
      var _loc9_ = this.grid.getRow(-this.mainView._y + 680);
      var _loc8_ = this.grid.getCol(-this.mainView._x - 200);
      var _loc7_ = this.grid.getCol(-this.mainView._x + 840);
      if(_loc10_ == this.minVisRow && _loc9_ == this.maxVisRow && _loc8_ == this.minVisCol && _loc7_ == this.maxVisCol)
      {
         return;
      }
      var _loc6_ = undefined;
      var _loc2_ = undefined;
      var _loc5_ = undefined;
      var _loc3_ = undefined;
      var _loc4_ = undefined;
      for(_loc5_ = this.minVisRow; _loc5_ <= this.maxVisRow; _loc5_++)
      {
         if(_loc5_ < _loc10_ || _loc5_ > _loc9_)
         {
            for(_loc3_ = this.minVisCol; _loc3_ <= this.maxVisCol; _loc3_++)
            {
               _loc6_ = this.grid.getCell(_loc5_, _loc3_);
               for(_loc4_ = _loc6_.length - 1; _loc4_ >= 0; _loc4_--)
               {
                  _loc2_ = _loc6_[_loc4_];
                  if(_loc2_.visible == true && (_loc2_.minRow > _loc9_ || _loc2_.maxRow < _loc10_ || _loc2_.minCol > _loc7_ || _loc2_.maxCol < _loc8_))
                  {
                     _loc2_.doHide();
                  }
               }
            }
         }
         else
         {
            for(_loc3_ = this.minVisCol; _loc3_ <= this.maxVisCol; _loc3_++)
            {
               if(_loc3_ < _loc8_ || _loc3_ > _loc7_)
               {
                  _loc6_ = this.grid.getCell(_loc5_, _loc3_);
                  for(_loc4_ = _loc6_.length - 1; _loc4_ >= 0; _loc4_--)
                  {
                     _loc2_ = _loc6_[_loc4_];
                     if(_loc2_.visible == true && (_loc2_.minRow > _loc9_ || _loc2_.maxRow < _loc10_ || _loc2_.minCol > _loc7_ || _loc2_.maxCol < _loc8_))
                     {
                        _loc2_.doHide();
                     }
                  }
               }
            }
         }
      }
      for(_loc5_ = _loc10_; _loc5_ <= _loc9_; _loc5_++)
      {
         if(_loc5_ < this.minVisRow || _loc5_ > this.maxVisRow)
         {
            for(_loc3_ = _loc8_; _loc3_ <= _loc7_; _loc3_++)
            {
               this.grid.showCell(_loc5_, _loc3_);
            }
         }
         else
         {
            for(_loc3_ = _loc8_; _loc3_ <= _loc7_; _loc3_++)
            {
               if(_loc3_ < this.minVisCol || _loc3_ > this.maxVisCol)
               {
                  this.grid.showCell(_loc5_, _loc3_);
               }
            }
         }
      }
      this.minVisRow = _loc10_;
      this.maxVisRow = _loc9_;
      this.minVisCol = _loc8_;
      this.maxVisCol = _loc7_;
   }
   function removeEntity(e)
   {
      this.grid.removeInRange(e, e.minRow, e.maxRow, e.minCol, e.maxCol);
      e.kill();
   }
   function updateInGrid(obj)
   {
      var _loc9_ = obj.geom;
      var _loc11_ = _loc9_.getWidth();
      var _loc10_ = _loc9_.getHeight();
      var _loc8_ = this.grid.getRow(_loc9_.y - _loc10_ / 2);
      var _loc7_ = this.grid.getRow(_loc9_.y + _loc10_ / 2);
      var _loc6_ = this.grid.getCol(_loc9_.x - _loc11_ / 2);
      var _loc5_ = this.grid.getCol(_loc9_.x + _loc11_ / 2);
      if(_loc8_ == obj.minRow && _loc7_ == obj.maxRow && _loc6_ == obj.minCol && _loc5_ == obj.maxCol)
      {
         return;
      }
      if(obj.visible == false)
      {
         if(_loc8_ <= this.maxVisRow && _loc7_ >= this.minVisRow && _loc6_ <= this.maxVisCol && _loc5_ >= this.minVisCol)
         {
            obj.doShow();
         }
      }
      var _loc4_ = undefined;
      var _loc2_ = undefined;
      for(_loc4_ = obj.minRow; _loc4_ <= obj.maxRow; _loc4_++)
      {
         if(_loc4_ < _loc8_ || _loc4_ > _loc7_)
         {
            for(_loc2_ = obj.minCol; _loc2_ <= obj.maxCol; _loc2_++)
            {
               this.grid.removeAt(_loc4_, _loc2_, obj);
            }
         }
         else
         {
            for(_loc2_ = obj.minCol; _loc2_ <= obj.maxCol; _loc2_++)
            {
               if(_loc2_ < _loc6_ || _loc2_ > _loc5_)
               {
                  this.grid.removeAt(_loc4_, _loc2_, obj);
               }
            }
         }
      }
      for(_loc4_ = _loc8_; _loc4_ <= _loc7_; _loc4_++)
      {
         if(_loc4_ < obj.minRow || _loc4_ > obj.maxRow)
         {
            for(_loc2_ = _loc6_; _loc2_ <= _loc5_; _loc2_++)
            {
               this.grid.putAt(_loc4_, _loc2_, obj);
            }
         }
         else
         {
            for(_loc2_ = _loc6_; _loc2_ <= _loc5_; _loc2_++)
            {
               if(_loc2_ < obj.minCol || _loc2_ > obj.maxCol)
               {
                  this.grid.putAt(_loc4_, _loc2_, obj);
               }
            }
         }
      }
      obj.minRow = _loc8_;
      obj.maxRow = _loc7_;
      obj.minCol = _loc6_;
      obj.maxCol = _loc5_;
   }
   function placeHits()
   {
      var _loc2_ = undefined;
      var _loc5_ = undefined;
      var _loc4_ = undefined;
      for(var _loc3_ = this.hits.length - 1; _loc3_ >= 0; _loc3_--)
      {
         _loc2_ = this.hits[_loc3_];
         _loc5_ = _loc2_.getWidth();
         _loc4_ = _loc2_.getHeight();
         this.hitGrid.putInRange(_loc2_, this.hitGrid.getRow(_loc2_.y - _loc4_ / 2), this.hitGrid.getRow(_loc2_.y + _loc4_ / 2), this.hitGrid.getCol(_loc2_.x - _loc5_ / 2), this.hitGrid.getCol(_loc2_.x + _loc5_ / 2));
      }
   }
   function placeObjects(objList)
   {
      var _loc3_ = undefined;
      var _loc6_ = undefined;
      var _loc5_ = undefined;
      for(var _loc4_ = objList.length - 1; _loc4_ >= 0; _loc4_--)
      {
         _loc3_ = objList[_loc4_];
         _loc3_.active = false;
         _loc6_ = _loc3_.geom.getWidth();
         _loc5_ = _loc3_.geom.getHeight();
         if(_loc6_ == undefined || _loc5_ == undefined)
         {
            _root.trc("unexpected geometry at: " + _loc3_.x + "," + _loc3_.y);
         }
         else
         {
            _loc3_.minRow = this.grid.getRow(_loc3_.y - _loc5_ / 2);
            _loc3_.maxRow = this.grid.getRow(_loc3_.y + _loc5_ / 2);
            _loc3_.minCol = this.grid.getCol(_loc3_.x - _loc6_ / 2);
            _loc3_.maxCol = this.grid.getCol(_loc3_.x + _loc6_ / 2);
            this.grid.putInRange(_loc3_, _loc3_.minRow, _loc3_.maxRow, _loc3_.minCol, _loc3_.maxCol);
         }
      }
   }
   function initVisible()
   {
      this.minVisRow = this.grid.getRow(-this.mainView._y - 200);
      this.maxVisRow = this.grid.getRow(-this.mainView._y + 680);
      this.minVisCol = this.grid.getCol(-this.mainView._x - 200);
      this.maxVisCol = this.grid.getCol(-this.mainView._y + 840);
      var _loc3_ = undefined;
      var _loc2_ = undefined;
      for(_loc3_ = this.minVisRow; _loc3_ <= this.maxVisRow; _loc3_++)
      {
         for(_loc2_ = this.minVisCol; _loc2_ <= this.maxVisCol; _loc2_++)
         {
            this.grid.showCell(_loc3_, _loc2_);
         }
      }
   }
   function activate(e)
   {
      e.active = true;
      this.active.push(e);
   }
   function addEntity(e, inactive)
   {
      if(inactive != true)
      {
         this.active.push(e);
         e.active = true;
      }
      var _loc4_ = e.geom.getWidth();
      var _loc3_ = e.geom.getHeight();
      e.minRow = this.grid.getRow(e.y - _loc3_ / 2);
      e.maxRow = this.grid.getRow(e.y + _loc3_ / 2);
      e.minCol = this.grid.getCol(e.x - _loc4_ / 2);
      e.maxCol = this.grid.getCol(e.x + _loc4_ / 2);
      this.grid.putInRange(e, e.minRow, e.maxRow, e.minCol, e.maxCol);
   }
   function getPanner()
   {
      return this.panner;
   }
   function setGrid(g)
   {
      this.grid = g;
   }
   function getGrid()
   {
      return this.grid;
   }
   function getHitGrid()
   {
      return this.hitGrid;
   }
}
