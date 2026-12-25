class MapElement
{
   var mAsset;
   var mAssetLoadCallback;
   var mBitmap;
   var mInitialPosition;
   var mLoader;
   var mLoaderListener;
   var mPosition;
   var mScope;
   var mContainer = null;
   var mScale = 100;
   var mRotation = 0;
   var mWidth = 100;
   var mHeight = 100;
   var mAssetLoaded = false;
   var mStatic = true;
   var mTemporary = false;
   var mID = null;
   var mMapID = null;
   var mRemovePending = false;
   var COLLISION_DAMAGE = 0;
   function MapElement(scope, position, asset)
   {
      this.mScope = scope;
      this.mAsset = asset;
      this.mInitialPosition = this.mPosition = position;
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
      var _loc3_ = scope.getNextHighestDepth();
      this.mContainer = scope.attachMovie(this.mAsset,this.mAsset + _loc3_,_loc3_,{_x:this.mPosition.x,_y:this.mPosition.y});
      trace("display : " + scope + " : " + this.mAsset + " mClip : " + this.mContainer);
      return this.mContainer;
   }
   function displayExternalAsset(scope, callback)
   {
      this.mAssetLoaded = false;
      if(scope == undefined)
      {
         scope = this.mScope;
      }
      if(callback != undefined)
      {
         this.mAssetLoadCallback = callback;
      }
      else
      {
         this.mAssetLoadCallback = null;
      }
      var _loc2_ = scope.getNextHighestDepth();
      this.mContainer = scope.createEmptyMovieClip("element" + _loc2_,_loc2_);
      this.mContainer._x = this.mPosition.x;
      this.mContainer._y = this.mPosition.y;
      this.mLoaderListener = new Object();
      this.mLoaderListener.onLoadInit = Delegate.create(this,this.assetLoadComplete);
      this.mLoaderListener.onLoadError = Delegate.create(this,this.assetLoadError);
      this.mLoader = new MovieClipLoader();
      this.mLoader.addListener(this.mLoaderListener);
      trace("MapElement :: Asset load : " + Map.EXTERNAL_ASSET_PREFIX + this.mAsset);
      this.mLoader.loadClip(Map.EXTERNAL_ASSET_PREFIX + this.mAsset,this.mContainer);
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
   function getID()
   {
      return this.mID;
   }
   function setID(id)
   {
      this.mID = id;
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
   function setCollisionDamage(damage)
   {
      this.COLLISION_DAMAGE = damage;
   }
   function getCollisionDamage()
   {
      return this.COLLISION_DAMAGE;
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
   function assetLoadComplete(clip)
   {
      trace("MapElement :: Asset Loaded :: " + clip);
      this.mContainer._rotation = this.mRotation;
      this.mContainer._xscale = this.mContainer._yscale = this.mScale;
      this.mAssetLoaded = true;
      if(this.mAssetLoadCallback)
      {
         this.mAssetLoadCallback();
      }
   }
   function assetLoadError(e)
   {
      trace("MapElement :: Asset Load ERROR :: " + e);
   }
}
