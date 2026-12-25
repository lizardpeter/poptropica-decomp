class mapElement.MapElement
{
   var mAsset;
   var mBitmap;
   var mDisplayElementClips;
   var mDisplayElements;
   var mGridPosition;
   var mLoader;
   var mLoaderListener;
   var mMapPosition;
   var mScope;
   var mContainer = null;
   var mWidth = 100;
   var mHeight = 100;
   var mPathCost = 0;
   var mAssetLoaded = false;
   var mStatic = true;
   var COLLISION_DAMAGE = 0;
   function MapElement(scope, gridPosition, asset)
   {
      this.mScope = scope;
      this.mAsset = asset;
      this.mGridPosition = gridPosition;
      this.mMapPosition = MapGrid.getNodePosition(gridPosition.x,gridPosition.y);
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
   function hide()
   {
      this.mBitmap.dispose();
      this.mContainer.removeMovieClip();
      this.mContainer = null;
   }
   function isVisible()
   {
      return this.mContainer != null;
   }
   function setNode(gridPosition, positionHere)
   {
      this.mGridPosition = gridPosition;
      var _loc2_;
      if(positionHere)
      {
         _loc2_ = MapGrid.getNodePosition(gridPosition.x,gridPosition.y);
         this.mContainer._x = _loc2_.x;
         this.mContainer._y = _loc2_.y;
      }
   }
   function setMapPosition(position)
   {
      this.mContainer._x = this.mMapPosition.x = position.x;
      this.mContainer._y = this.mMapPosition.y = position.y;
      this.mGridPosition = MapGrid.getNodeFromPosition(position.x,position.y);
   }
   function display(scope)
   {
      if(scope == undefined)
      {
         scope = this.mScope;
      }
      var _loc2_ = scope.getNextHighestDepth();
      this.mContainer = scope.attachMovie(this.mAsset,this.mAsset + _loc2_,_loc2_,{_x:this.mMapPosition.x,_y:this.mMapPosition.y});
      return this.mContainer;
   }
   function displayExternalAsset(scope)
   {
      this.mAssetLoaded = false;
      if(scope == undefined)
      {
         scope = this.mScope;
      }
      var _loc2_ = scope.getNextHighestDepth();
      this.mContainer = scope.createEmptyMovieClip("element" + _loc2_,_loc2_);
      this.mContainer._x = this.mMapPosition.x;
      this.mContainer._y = this.mMapPosition.y;
      this.mLoaderListener = new Object();
      this.mLoaderListener.onLoadInit = mx.utils.Delegate.create(this,this.assetLoadComplete);
      this.mLoaderListener.onLoadError = mx.utils.Delegate.create(this,this.assetLoadError);
      this.mLoader = new MovieClipLoader();
      this.mLoader.addListener(this.mLoaderListener);
      this.mLoader.loadClip(BattleMap.EXTERNAL_ASSET_PREFIX + this.mAsset,this.mContainer);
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
      this.mContainer._x = this.mMapPosition.x;
      this.mContainer._y = this.mMapPosition.y;
      _loc3_.removeMovieClip();
      return this.mContainer;
   }
   function addDisplayElement(scope, element)
   {
      this.mDisplayElements.push({scope:scope,element:element});
   }
   function getHitClip()
   {
      return this.mContainer.hit;
   }
   function getClip()
   {
      return this.mContainer;
   }
   function getMapPosition()
   {
      return new flash.geom.Point(this.mContainer._x,this.mContainer._y);
   }
   function getGridPosition()
   {
      return this.mGridPosition;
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
            _loc6_ = _loc5_.attachMovie(_loc3_.element,_loc3_.element + _loc4_,_loc4_,{_x:this.mMapPosition.x,_y:this.mMapPosition.y});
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
      this.mAssetLoaded = true;
   }
   function assetLoadError(e)
   {
      trace("MapElement :: Asset Load ERROR :: " + e);
   }
}
