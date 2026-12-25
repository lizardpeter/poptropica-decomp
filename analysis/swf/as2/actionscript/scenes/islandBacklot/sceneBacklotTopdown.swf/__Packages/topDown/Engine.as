class topDown.Engine
{
   var active;
   var collider;
   var grid;
   var hitGrid;
   var hitRound;
   var hits;
   var mainView;
   var maxVisCol;
   var maxVisRow;
   var minVisCol;
   var minVisRow;
   var panner;
   var scene;
   var xmax;
   var ymax;
   function Engine(base, view, pan, hitList, objList)
   {
      this.scene = base;
      this.panner = pan;
      this.active = [];
      this.hits = hitList;
      this.xmax = view.XMax;
      this.ymax = view.YMax;
      this.mainView = view;
      this.grid = new topDown.Grid(10,10,this.xmax,this.ymax);
      this.hitGrid = new topDown.Grid(10,10,this.xmax,this.ymax);
      this.hitRound = 0;
      this.placeHits();
      this.placeObjects(objList);
      this.collider = new topDown.Collider();
   }
   function doStart()
   {
      this.scene.onEnterFrame = mx.utils.Delegate.create(this,this.update);
   }
   function doStop()
   {
      delete this.scene.onEnterFrame;
   }
   function update()
   {
      var _loc2_;
      this.hitRound++;
      var _loc3_ = this.active.length - 1;
      while(_loc3_ >= 0)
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
         _loc3_ = _loc3_ - 1;
      }
      this.panner.update();
      this.updateVisible();
   }
   function testHits(cur)
   {
      var _loc4_;
      var _loc9_ = cur.geom;
      var _loc7_;
      var _loc6_;
      var _loc8_ = cur.minRow;
      var _loc3_;
      var _loc2_;
      while(_loc8_ <= cur.maxRow)
      {
         _loc3_ = cur.minCol;
         while(_loc3_ <= cur.maxCol)
         {
            _loc7_ = this.hitGrid.getCell(_loc8_,_loc3_);
            _loc2_ = _loc7_.length - 1;
            while(_loc2_ >= 0)
            {
               _loc4_ = _loc7_[_loc2_];
               _loc6_ = _loc9_.testHit(_loc4_);
               if(_loc6_ != null)
               {
                  this.collider.collideWall(cur,_loc4_,_loc6_);
               }
               _loc2_ = _loc2_ - 1;
            }
            _loc3_ = _loc3_ + 1;
         }
         _loc8_ = _loc8_ + 1;
      }
   }
   function testObjs(cur)
   {
      var _loc2_;
      var _loc9_ = cur.geom;
      cur.hitRound = this.hitRound;
      var _loc7_;
      var _loc4_;
      var _loc8_ = cur.minRow;
      var _loc6_;
      var _loc5_;
      while(_loc8_ <= cur.maxRow)
      {
         _loc6_ = cur.minCol;
         while(_loc6_ <= cur.maxCol)
         {
            _loc7_ = this.grid.getCell(_loc8_,_loc6_);
            _loc5_ = _loc7_.length - 1;
            while(_loc5_ >= 0)
            {
               _loc2_ = _loc7_[_loc5_];
               if(_loc2_.hitRound < this.hitRound)
               {
                  _loc4_ = _loc9_.testHit(_loc2_.geom);
                  if(_loc4_ != null)
                  {
                     if(_loc2_.onHit != null || cur.onHit != null)
                     {
                        if(!(_loc2_.onHit(cur,_loc4_) || cur.onHit(_loc2_,_loc4_)))
                        {
                           this.collider.collidePhysics(cur,_loc2_,_loc4_);
                        }
                     }
                     else
                     {
                        this.collider.collidePhysics(cur,_loc2_,_loc4_);
                     }
                     if(_loc2_.active != true)
                     {
                        this.active.push(_loc2_);
                        _loc2_.active = true;
                     }
                  }
               }
               _loc5_ = _loc5_ - 1;
            }
            _loc6_ = _loc6_ + 1;
         }
         _loc8_ = _loc8_ + 1;
      }
   }
   function updateVisible()
   {
      var _loc10_ = this.grid.getRow(- this.mainView._y - 200);
      var _loc9_ = this.grid.getRow(- this.mainView._y + 680);
      var _loc8_ = this.grid.getCol(- this.mainView._x - 200);
      var _loc7_ = this.grid.getCol(- this.mainView._x + 840);
      if(_loc10_ == this.minVisRow && _loc9_ == this.maxVisRow && _loc8_ == this.minVisCol && _loc7_ == this.maxVisCol)
      {
         return undefined;
      }
      var _loc6_;
      var _loc2_;
      var _loc5_;
      var _loc3_;
      var _loc4_;
      _loc5_ = this.minVisRow;
      while(_loc5_ <= this.maxVisRow)
      {
         if(_loc5_ < _loc10_ || _loc5_ > _loc9_)
         {
            _loc3_ = this.minVisCol;
            while(_loc3_ <= this.maxVisCol)
            {
               _loc6_ = this.grid.getCell(_loc5_,_loc3_);
               _loc4_ = _loc6_.length - 1;
               while(_loc4_ >= 0)
               {
                  _loc2_ = _loc6_[_loc4_];
                  if(_loc2_.visible == true && (_loc2_.minRow > _loc9_ || _loc2_.maxRow < _loc10_ || _loc2_.minCol > _loc7_ || _loc2_.maxCol < _loc8_))
                  {
                     _loc2_.doHide();
                  }
                  _loc4_ = _loc4_ - 1;
               }
               _loc3_ = _loc3_ + 1;
            }
         }
         else
         {
            _loc3_ = this.minVisCol;
            while(_loc3_ <= this.maxVisCol)
            {
               if(_loc3_ < _loc8_ || _loc3_ > _loc7_)
               {
                  _loc6_ = this.grid.getCell(_loc5_,_loc3_);
                  _loc4_ = _loc6_.length - 1;
                  while(_loc4_ >= 0)
                  {
                     _loc2_ = _loc6_[_loc4_];
                     if(_loc2_.visible == true && (_loc2_.minRow > _loc9_ || _loc2_.maxRow < _loc10_ || _loc2_.minCol > _loc7_ || _loc2_.maxCol < _loc8_))
                     {
                        _loc2_.doHide();
                     }
                     _loc4_ = _loc4_ - 1;
                  }
               }
               _loc3_ = _loc3_ + 1;
            }
         }
         _loc5_ = _loc5_ + 1;
      }
      _loc5_ = _loc10_;
      while(_loc5_ <= _loc9_)
      {
         if(_loc5_ < this.minVisRow || _loc5_ > this.maxVisRow)
         {
            _loc3_ = _loc8_;
            while(_loc3_ <= _loc7_)
            {
               this.grid.showCell(_loc5_,_loc3_);
               _loc3_ = _loc3_ + 1;
            }
         }
         else
         {
            _loc3_ = _loc8_;
            while(_loc3_ <= _loc7_)
            {
               if(_loc3_ < this.minVisCol || _loc3_ > this.maxVisCol)
               {
                  this.grid.showCell(_loc5_,_loc3_);
               }
               _loc3_ = _loc3_ + 1;
            }
         }
         _loc5_ = _loc5_ + 1;
      }
      this.minVisRow = _loc10_;
      this.maxVisRow = _loc9_;
      this.minVisCol = _loc8_;
      this.maxVisCol = _loc7_;
   }
   function removeEntity(e)
   {
      this.grid.removeInRange(e,e.minRow,e.maxRow,e.minCol,e.maxCol);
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
         return undefined;
      }
      if(obj.visible == false)
      {
         if(_loc8_ <= this.maxVisRow && _loc7_ >= this.minVisRow && _loc6_ <= this.maxVisCol && _loc5_ >= this.minVisCol)
         {
            obj.doShow();
         }
      }
      var _loc4_;
      var _loc2_;
      _loc4_ = obj.minRow;
      while(_loc4_ <= obj.maxRow)
      {
         if(_loc4_ < _loc8_ || _loc4_ > _loc7_)
         {
            _loc2_ = obj.minCol;
            while(_loc2_ <= obj.maxCol)
            {
               this.grid.removeAt(_loc4_,_loc2_,obj);
               _loc2_ = _loc2_ + 1;
            }
         }
         else
         {
            _loc2_ = obj.minCol;
            while(_loc2_ <= obj.maxCol)
            {
               if(_loc2_ < _loc6_ || _loc2_ > _loc5_)
               {
                  this.grid.removeAt(_loc4_,_loc2_,obj);
               }
               _loc2_ = _loc2_ + 1;
            }
         }
         _loc4_ = _loc4_ + 1;
      }
      _loc4_ = _loc8_;
      while(_loc4_ <= _loc7_)
      {
         if(_loc4_ < obj.minRow || _loc4_ > obj.maxRow)
         {
            _loc2_ = _loc6_;
            while(_loc2_ <= _loc5_)
            {
               this.grid.putAt(_loc4_,_loc2_,obj);
               _loc2_ = _loc2_ + 1;
            }
         }
         else
         {
            _loc2_ = _loc6_;
            while(_loc2_ <= _loc5_)
            {
               if(_loc2_ < obj.minCol || _loc2_ > obj.maxCol)
               {
                  this.grid.putAt(_loc4_,_loc2_,obj);
               }
               _loc2_ = _loc2_ + 1;
            }
         }
         _loc4_ = _loc4_ + 1;
      }
      obj.minRow = _loc8_;
      obj.maxRow = _loc7_;
      obj.minCol = _loc6_;
      obj.maxCol = _loc5_;
   }
   function placeHits()
   {
      var _loc2_;
      var _loc5_;
      var _loc4_;
      var _loc3_ = this.hits.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.hits[_loc3_];
         _loc5_ = _loc2_.getWidth();
         _loc4_ = _loc2_.getHeight();
         this.hitGrid.putInRange(_loc2_,this.hitGrid.getRow(_loc2_.y - _loc4_ / 2),this.hitGrid.getRow(_loc2_.y + _loc4_ / 2),this.hitGrid.getCol(_loc2_.x - _loc5_ / 2),this.hitGrid.getCol(_loc2_.x + _loc5_ / 2));
         _loc3_ = _loc3_ - 1;
      }
   }
   function placeObjects(objList)
   {
      var _loc3_;
      var _loc6_;
      var _loc5_;
      var _loc4_ = objList.length - 1;
      while(_loc4_ >= 0)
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
            this.grid.putInRange(_loc3_,_loc3_.minRow,_loc3_.maxRow,_loc3_.minCol,_loc3_.maxCol);
         }
         _loc4_ = _loc4_ - 1;
      }
   }
   function initVisible()
   {
      this.minVisRow = this.grid.getRow(- this.mainView._y - 200);
      this.maxVisRow = this.grid.getRow(- this.mainView._y + 680);
      this.minVisCol = this.grid.getCol(- this.mainView._x - 200);
      this.maxVisCol = this.grid.getCol(- this.mainView._y + 840);
      var _loc3_;
      var _loc2_;
      _loc3_ = this.minVisRow;
      while(_loc3_ <= this.maxVisRow)
      {
         _loc2_ = this.minVisCol;
         while(_loc2_ <= this.maxVisCol)
         {
            this.grid.showCell(_loc3_,_loc2_);
            _loc2_ = _loc2_ + 1;
         }
         _loc3_ = _loc3_ + 1;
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
      this.grid.putInRange(e,e.minRow,e.maxRow,e.minCol,e.maxCol);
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
