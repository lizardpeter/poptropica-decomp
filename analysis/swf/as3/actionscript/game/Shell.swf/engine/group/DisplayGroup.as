package engine.group
{
   import ash.core.NodeList;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import game.data.display.BitmapWrapper;
   import game.nodes.ViewportNode;
   import game.util.BitmapUtils;
   import game.util.DisplayUtils;
   import game.util.GroupUtils;
   
   public class DisplayGroup extends Group
   {
      
      private var _groupContainer:DisplayObjectContainer;
      
      private var _container:DisplayObjectContainer;
      
      private var _bitmapWrappers:Vector.<BitmapWrapper>;
      
      private var _bitmapDatas:Vector.<BitmapData> = new Vector.<BitmapData>();
      
      public var groupPrefix:String = "";
      
      public function DisplayGroup(param1:DisplayObjectContainer = null)
      {
         super();
         _container = param1;
         _bitmapWrappers = new Vector.<BitmapWrapper>();
      }
      
      override public function destroy() : void
      {
         disposeSceneryBitmaps();
         if(super.shellApi != null)
         {
            super.shellApi.fileLoadComplete.remove(loaded);
         }
         if(_groupContainer != null && _container.contains(_groupContainer))
         {
            _container.removeChild(_groupContainer);
         }
         while(this._bitmapDatas.length > 0)
         {
            this._bitmapDatas.pop().dispose();
         }
         super.destroy();
         _groupContainer = null;
         _container = null;
      }
      
      public function init(param1:DisplayObjectContainer = null) : void
      {
         if(param1 && _container == null)
         {
            _container = param1;
         }
         if(_groupContainer == null)
         {
            _groupContainer = new Sprite();
            _groupContainer.name = "groupContainer";
            _container.addChild(_groupContainer);
         }
      }
      
      public function getAsset(param1:String, param2:Boolean = false, param3:Boolean = false, param4:Boolean = true) : *
      {
         var _loc5_:String = getFullUrl(param1,param3,param4);
         return super.shellApi.getFile(_loc5_,param2);
      }
      
      public function getData(param1:String, param2:Boolean = false, param3:Boolean = false, param4:Boolean = true) : XML
      {
         var _loc5_:String = getFullUrl(param1,param3,param4);
         return super.shellApi.getFile(_loc5_,param2);
      }
      
      public function getFullUrl(param1:String, param2:Boolean = false, param3:Boolean = true) : String
      {
         var _loc5_:String = null;
         var _loc4_:String = GroupUtils.replaceGroupPrefixString(param1,this);
         if(!param2)
         {
            _loc4_ = groupPrefix + param1;
         }
         if(param3)
         {
            _loc5_ = super.shellApi.assetPrefix;
            if(param1.indexOf(".xml") > -1)
            {
               _loc5_ = super.shellApi.dataPrefix;
            }
            _loc4_ = _loc5_ + _loc4_;
         }
         return _loc4_;
      }
      
      public function loadFile(param1:String, param2:Function = null, ... rest) : void
      {
         rest.splice(0,0,getFullUrl(param1),param2);
         super.shellApi.loadFile.apply(null,rest);
      }
      
      public function loadFileDeluxe(param1:String, param2:Boolean = false, param3:Boolean = true, param4:Function = null, ... rest) : void
      {
         rest.splice(0,0,getFullUrl(param1,param2,param3),param4);
         super.shellApi.loadFile.apply(null,rest);
      }
      
      public function loadFiles(param1:Array, param2:Boolean = false, param3:Boolean = true, param4:Function = null, ... rest) : void
      {
         var _loc7_:String = null;
         var _loc8_:Number = NaN;
         var _loc6_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < param1.length)
         {
            _loc7_ = getFullUrl(param1[_loc8_],param2,param3);
            _loc6_[_loc8_] = _loc7_;
            _loc8_++;
         }
         rest.splice(0,0,_loc6_,param4);
         super.shellApi.loadFiles.apply(null,rest);
      }
      
      public function stopFileLoad(param1:Array, param2:Boolean = false, param3:Boolean = true) : void
      {
         var _loc5_:String = null;
         var _loc6_:Number = NaN;
         var _loc4_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc5_ = getFullUrl(param1[_loc6_],param2,param3);
            _loc4_[_loc6_] = _loc5_;
            _loc6_++;
         }
         super.shellApi.stopFileLoad(_loc4_);
      }
      
      public function resize(param1:Number, param2:Number) : void
      {
         var _loc3_:ViewportNode = null;
         var _loc4_:NodeList = super.systemManager.getNodeList(ViewportNode);
         _loc3_ = _loc4_.head;
         while(_loc3_)
         {
            _loc3_.viewport.setDimensions(param1,param2);
            _loc3_ = _loc3_.next;
         }
      }
      
      public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
      }
      
      public function loaded() : void
      {
         super.groupReady();
      }
      
      public function convertContainer(param1:DisplayObjectContainer, param2:Number = 1) : void
      {
         BitmapUtils.convertContainer(param1,param2,this._bitmapDatas);
      }
      
      public function createBitmapData(param1:DisplayObject, param2:Number = 1, param3:Rectangle = null, param4:Boolean = true, param5:uint = 0) : BitmapData
      {
         var _loc6_:BitmapData = BitmapUtils.createBitmapData(param1,param2,param3,param4,param5);
         this._bitmapDatas.push(_loc6_);
         return _loc6_;
      }
      
      public function createBitmap(param1:DisplayObject, param2:Number = 1, param3:Rectangle = null, param4:Boolean = true, param5:uint = 0, param6:Boolean = true) : Bitmap
      {
         var _loc8_:Bitmap = BitmapUtils.createBitmap(param1,param2,param3,param4,param5);
         var _loc7_:BitmapData = _loc8_.bitmapData;
         this._bitmapDatas.push(_loc7_);
         if(param6)
         {
            DisplayUtils.swap(_loc8_,param1);
         }
         return _loc8_;
      }
      
      public function createBitmapSprite(param1:DisplayObject, param2:Number = 1, param3:Rectangle = null, param4:Boolean = true, param5:uint = 0, param6:BitmapData = null, param7:Boolean = true) : Sprite
      {
         var _loc8_:BitmapData = null;
         var _loc9_:Sprite = BitmapUtils.createBitmapSprite(param1,param2,param3,param4,param5,param6);
         if(param6 == null)
         {
            _loc8_ = Bitmap(_loc9_.getChildAt(0)).bitmapData;
            this._bitmapDatas.push(_loc8_);
         }
         if(param7)
         {
            DisplayUtils.swap(_loc9_,param1);
         }
         return _loc9_;
      }
      
      public function createBitmapSpriteTiled(param1:DisplayObject, param2:uint, param3:uint, param4:Number = 1, param5:Rectangle = null, param6:Boolean = true, param7:uint = 0, param8:uint = 0, param9:Boolean = true) : Sprite
      {
         var _loc10_:int = 0;
         var _loc11_:BitmapData = null;
         var _loc12_:Sprite = BitmapUtils.createBitmapSpriteTiled(param1,param2,param3,param4,param5,param6,param7,param8);
         var _loc13_:uint = uint(_loc12_.numChildren);
         _loc10_ = 0;
         while(_loc10_ < _loc13_)
         {
            _loc11_ = Bitmap(_loc12_.getChildAt(_loc10_)).bitmapData;
            this._bitmapDatas.push(_loc11_);
            _loc10_++;
         }
         if(param9)
         {
            DisplayUtils.swap(_loc12_,param1);
         }
         return _loc12_;
      }
      
      public function convertToBitmap(param1:DisplayObject, param2:Number = 1) : BitmapWrapper
      {
         var _loc3_:BitmapWrapper = DisplayUtils.convertToBitmap(param1,true,0,null,null,true,param2);
         _bitmapWrappers.push(_loc3_);
         return _loc3_;
      }
      
      public function convertToBitmapSprite(param1:DisplayObject, param2:DisplayObjectContainer = null, param3:Boolean = true, param4:Number = 1) : BitmapWrapper
      {
         var _loc5_:BitmapWrapper = DisplayUtils.convertToBitmapSprite(param1,null,param4,param3,param2);
         _bitmapWrappers.push(_loc5_);
         return _loc5_;
      }
      
      protected function storeBitmapWrapper(param1:BitmapWrapper) : void
      {
         _bitmapWrappers.push(param1);
      }
      
      private function disposeSceneryBitmaps() : void
      {
         var _loc1_:int = 0;
         if(_bitmapWrappers)
         {
            _loc1_ = 0;
            while(_loc1_ < _bitmapWrappers.length)
            {
               BitmapWrapper(_bitmapWrappers[_loc1_]).destroy();
               _loc1_++;
            }
            _bitmapWrappers.length = 0;
            _bitmapWrappers = null;
         }
      }
      
      public function set groupContainer(param1:DisplayObjectContainer) : void
      {
         _groupContainer = param1;
      }
      
      public function get groupContainer() : DisplayObjectContainer
      {
         return _groupContainer;
      }
      
      public function set container(param1:DisplayObjectContainer) : void
      {
         _container = param1;
      }
      
      public function get container() : DisplayObjectContainer
      {
         return _container;
      }
   }
}

