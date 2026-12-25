class shared.mapElement.MapElement
{
   var mAsset;
   var mBitmap;
   var mDisplayElementClips;
   var mDisplayElements;
   var mInitialPosition;
   var mLoader;
   var mLoaderListener;
   var mPosition;
   var mScope;
   var mRemovePending = false;
   var mContainer = null;
   var mScale = 100;
   var mRotation = 0;
   var mWidth = 100;
   var mHeight = 100;
   var mPathCost = 0;
   var mAssetLoaded = false;
   var mStatic = true;
   var mTemporary = false;
   var mID = null;
   var mMapID = null;
   var COLLISION_DAMAGE = 0;
   function MapElement(scope, position, asset)
   {
      this.mScope = scope;
      this.mAsset = asset;
      this.mInitialPosition = this.mPosition = position;
      this.mDisplayElements = new Array();
   }
   function toString()
   {
      return "MapElement : " + this.mContainer;
   }
   function destroy()
   {
      this.hide();
   }
   function isRemovePending()
   {
      return this.mRemovePending;
   }
   function removePending(remove)
   {
      this.mRemovePending = remove;
   }
   function hide()
   {
      this.mBitmap.dispose();
      trace("HIDING : " + this.mContainer);
      this.mContainer.removeMovieClip();
      this.mContainer = null;
      return true;
   }
   function isVisible()
   {
      return this.mContainer != null;
   }
   function setRotation(rotation)
   {
      this.mContainer._rotation = this.mRotation = rotation;
   }
   function setScale(scale)
   {
      this.mScale = scale;
      if(this.mContainer)
      {
         this.mContainer._xscale = this.mContainer._yscale = this.mScale;
      }
   }
   function setNode(gridPosition, positionHere)
   {
      this.mPosition = gridPosition;
      if(positionHere)
      {
         this.mContainer._x = this.mPosition.x;
         this.mContainer._y = this.mPosition.y;
      }
   }
   function inPosition(position)
   {
      var _loc2_;
      if(this.mWidth > shared.MapGrid.nodeWidth || this.mHeight > shared.MapGrid.nodeHeight)
      {
         _loc2_ = new flash.geom.Point(Math.ceil(this.mWidth / shared.MapGrid.nodeWidth),Math.ceil(this.mHeight / shared.MapGrid.nodeHeight));
         if(position.x >= this.mPosition.x + _loc2_.x && position.y >= this.mPosition.y + _loc2_.y)
         {
            return true;
         }
         return false;
      }
      var _loc4_ = new flash.geom.Point(Math.ceil(this.mPosition.x / shared.MapGrid.nodeWidth),Math.ceil(this.mPosition.y / shared.MapGrid.nodeHeight));
      return _loc4_.equals(position);
   }
   function inRangeOfPosition(position, xRange, yRange)
   {
      var _loc7_ = new flash.geom.Point(Math.ceil(this.mWidth / shared.MapGrid.nodeWidth) - 1,Math.ceil(this.mHeight / shared.MapGrid.nodeHeight) - 1);
      var _loc2_ = shared.MapGrid.convertToGridPosition(this.getPosition());
      var _loc6_ = position.x - xRange;
      var _loc5_ = position.y - yRange;
      var _loc4_ = position.x + xRange;
      var _loc3_ = position.y + yRange;
      if(_loc6_ < 0)
      {
         _loc6_ = 0;
      }
      if(_loc5_ < 0)
      {
         _loc5_ = 0;
      }
      if(_loc4_ > shared.MapGrid.gridWidth - 1)
      {
         _loc4_ = shared.MapGrid.gridWidth - 1;
      }
      if(_loc3_ > shared.MapGrid.gridHeight - 1)
      {
         _loc3_ = shared.MapGrid.gridHeight - 1;
      }
      if(_loc2_.x > _loc4_ || _loc2_.x + _loc7_.x < _loc6_ || _loc2_.y > _loc3_ || _loc2_.y + _loc7_.y < _loc5_)
      {
         return false;
      }
      return true;
   }
   function setPosition(position)
   {
      this.mContainer._x = position.x;
      this.mContainer._y = position.y;
   }
   function display(scope)
   {
      if(scope == undefined)
      {
         scope = this.mScope;
      }
      var _loc2_ = scope.getNextHighestDepth();
      this.mContainer = scope.attachMovie(this.mAsset,this.mAsset + _loc2_,_loc2_,{_x:this.mPosition.x,_y:this.mPosition.y});
      return this.mContainer;
   }
   function displayExternalAsset(scope)
   {
      this.mAssetLoaded = false;
      if(scope == undefined)
      {
         scope = this.mScope;
      }
      var _loc3_ = scope.getNextHighestDepth();
      this.mContainer = scope.createEmptyMovieClip("element" + _loc3_,_loc3_);
      this.mContainer._x = this.mPosition.x;
      this.mContainer._y = this.mPosition.y;
      this.mLoaderListener = new Object();
      this.mLoaderListener.onLoadInit = mx.utils.Delegate.create(this,this.assetLoadComplete);
      this.mLoaderListener.onLoadError = mx.utils.Delegate.create(this,this.assetLoadError);
      this.mLoader = new MovieClipLoader();
      this.mLoader.addListener(this.mLoaderListener);
      _root.trc("LOADING : " + (shared.Map.EXTERNAL_ASSET_PREFIX + this.mAsset));
      this.mLoader.loadClip(shared.Map.EXTERNAL_ASSET_PREFIX + this.mAsset,this.mContainer);
      return this.mContainer;
   }
   function displayAsBitmap(scope)
   {
      if(scope == undefined)
      {
         scope = this.mScope;
      }
      var _loc2_ = scope.getNextHighestDepth();
      var _loc3_ = scope.attachMovie(this.mAsset,this.mAsset + "Temp" + _loc2_,_loc2_);
      _loc2_ = scope.getNextHighestDepth();
      this.mContainer = scope.createEmptyMovieClip(this.mAsset + _loc2_,_loc2_);
      this.mBitmap = new flash.display.BitmapData(_loc3_._width,_loc3_._height,true,16777215);
      this.mBitmap.draw(_loc3_);
      this.mContainer.attachBitmap(this.mBitmap,this.mContainer.getNextHighestDepth());
      this.mContainer._x = this.mPosition.x;
      this.mContainer._y = this.mPosition.y;
      _loc3_.removeMovieClip();
      return this.mContainer;
   }
   function addDisplayElement(scope, element)
   {
      this.mDisplayElements.push({scope:scope,element:element});
   }
   function getID()
   {
      return this.mID;
   }
   function setID(id)
   {
      this.mID = id;
   }
   function getMapID()
   {
      return this.mMapID;
   }
   function setMapID(id)
   {
      this.mMapID = id;
   }
   function getHitClip()
   {
      return this.mContainer.hit;
   }
   function getClip()
   {
      return this.mContainer;
   }
   function getPosition()
   {
      if(this.mContainer != null)
      {
         return new flash.geom.Point(this.mContainer._x,this.mContainer._y);
      }
      return this.mPosition;
   }
   function setDimensions(width, height)
   {
      this.mWidth = width;
      this.mHeight = height;
   }
   function getDimensions()
   {
      return {width:this.mWidth,height:this.mHeight};
   }
   function setPathCost(cost)
   {
      this.mPathCost = cost;
   }
   function getPathCost()
   {
      return this.mPathCost;
   }
   function setCollisionDamage(damage)
   {
      this.COLLISION_DAMAGE = damage;
   }
   function getCollisionDamage()
   {
      return this.COLLISION_DAMAGE;
   }
   function getCollisionAlphaThreshold()
   {
      return 0;
   }
   function getCollisionType()
   {
      return "solid";
   }
   function isCollectable()
   {
      return false;
   }
   function isStatic()
   {
      return this.mStatic;
   }
   function setStatic(isStatic)
   {
      this.mStatic = isStatic;
   }
   function isTemporary()
   {
      return this.mTemporary;
   }
   function setTemporary(isTemporary)
   {
      this.mTemporary = isTemporary;
   }
   function positionsEqual(position1, position2)
   {
      return position1.equals(position2);
   }
   function showDisplayElements(showNow)
   {
      if(showNow == undefined)
      {
         showNow = true;
      }
      var _loc6_;
      var _loc3_;
      var _loc4_;
      var _loc5_;
      var _loc2_;
      if(showNow)
      {
         this.mDisplayElementClips = new Array();
         _loc2_ = 0;
         while(_loc2_ < this.mDisplayElements.length)
         {
            _loc3_ = this.mDisplayElements[_loc2_];
            _loc5_ = _loc3_.scope;
            _loc4_ = _loc5_.getNextHighestDepth();
            _loc6_ = _loc5_.attachMovie(_loc3_.element,_loc3_.element + _loc4_,_loc4_,{_x:this.mPosition.x,_y:this.mPosition.y});
            this.mDisplayElementClips.push(_loc6_);
            _loc2_ = _loc2_ + 1;
         }
      }
      else
      {
         _loc2_ = 0;
         while(_loc2_ < this.mDisplayElementClips.length)
         {
            this.mDisplayElementClips[_loc2_].removeMovieClip();
            _loc2_ = _loc2_ + 1;
         }
         this.mDisplayElementClips = new Array();
      }
   }
   function assetLoadComplete(clip)
   {
      trace("MapElement :: Asset Loaded :: " + clip);
      this.mContainer._rotation = this.mRotation;
      this.mContainer._xscale = this.mContainer._yscale = this.mScale;
      this.mAssetLoaded = true;
   }
   function assetLoadError(e)
   {
      trace("MapElement :: Asset Load ERROR :: " + e);
   }
}
