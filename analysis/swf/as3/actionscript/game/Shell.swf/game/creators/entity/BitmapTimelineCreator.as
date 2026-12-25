package game.creators.entity
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import game.components.timeline.BitmapSequence;
   import game.components.timeline.BitmapTimeline;
   import game.components.timeline.Timeline;
   import game.components.timeline.TimelineMaster;
   import game.components.timeline.TimelineMasterVariable;
   import game.data.BitmapFrameData;
   import game.systems.timeline.BitmapSequenceSystem;
   import game.util.BitmapUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.TimelineUtils;
   
   public class BitmapTimelineCreator
   {
      
      public function BitmapTimelineCreator()
      {
         super();
      }
      
      public static function createBitmapTimeline(param1:MovieClip, param2:Boolean = true, param3:Boolean = true, param4:BitmapSequence = null, param5:Number = 1, param6:int = 32) : Entity
      {
         return createEntity(null,param1,param4,param2,param5,param6,param3);
      }
      
      public static function convertToBitmapTimeline(param1:Entity = null, param2:MovieClip = null, param3:Boolean = true, param4:BitmapSequence = null, param5:Number = 1, param6:int = 32) : Entity
      {
         return createEntity(param1,param2,param4,param3,param5,param6);
      }
      
      private static function createEntity(param1:Entity, param2:MovieClip, param3:BitmapSequence = null, param4:Boolean = true, param5:Number = 1, param6:int = 32, param7:Boolean = true) : Entity
      {
         var _loc9_:TimelineMaster = null;
         if(!param1)
         {
            param1 = new Entity();
         }
         var _loc8_:Display = param1.get(Display);
         if(!_loc8_)
         {
            _loc8_ = new Display();
            param1.add(_loc8_);
         }
         if(!param2)
         {
            param2 = _loc8_.displayObject;
         }
         var _loc13_:Spatial = param1.get(Spatial);
         if(!_loc13_)
         {
            _loc13_ = new Spatial();
            param1.add(_loc13_);
         }
         var _loc12_:Timeline = param1.get(Timeline);
         if(!_loc12_)
         {
            _loc12_ = new Timeline();
            param1.add(_loc12_);
         }
         TimelineUtils.parseMovieClip(_loc12_,param2);
         if(param6 != 32)
         {
            param1.remove(TimelineMaster);
            param1.add(new TimelineMasterVariable(param6));
         }
         else
         {
            _loc9_ = param1.get(TimelineMaster);
            if(!_loc9_)
            {
               _loc9_ = new TimelineMaster();
               param1.add(_loc9_);
            }
         }
         if(!param3)
         {
            param3 = createSequence(param2,param4,param5);
         }
         else
         {
            param5 = param3.quality;
         }
         var _loc11_:Sprite = new Sprite();
         _loc11_.transform = param2.transform;
         _loc11_.mouseEnabled = false;
         param2.parent.addChild(_loc11_);
         var _loc10_:Bitmap = new Bitmap();
         _loc10_.scaleX = 1 / param5;
         _loc10_.scaleY = 1 / param5;
         _loc11_.addChild(_loc10_);
         if(param7)
         {
            _loc8_.displayObject = DisplayUtils.swap(_loc11_,param2);
         }
         else
         {
            _loc8_.displayObject = _loc11_;
         }
         EntityUtils.syncSpatial(_loc13_,_loc8_.displayObject);
         param1.add(param3);
         param1.add(new BitmapTimeline(_loc10_));
         if(param1.group)
         {
            param1.group.addSystem(new BitmapSequenceSystem());
         }
         return param1;
      }
      
      public static function createSequence(param1:MovieClip, param2:Boolean = true, param3:Number = 1) : BitmapSequence
      {
         var _loc11_:int = 0;
         var _loc4_:Rectangle = null;
         var _loc8_:BitmapData = null;
         var _loc5_:BitmapSequence = new BitmapSequence(param3);
         param1.gotoAndStop(1);
         var _loc7_:Rectangle = param1.getBounds(param1);
         var _loc9_:BitmapData = BitmapUtils.createBitmapData(param1,param3,null,param2);
         _loc5_.frameData[1] = new BitmapFrameData(_loc9_,_loc7_.left,_loc7_.top);
         _loc5_.keyFrames.push(1);
         var _loc6_:BitmapData = new BitmapData(1,1,param2,0);
         var _loc10_:int = param1.totalFrames;
         _loc11_ = 2;
         while(_loc11_ <= _loc10_)
         {
            param1.gotoAndStop(_loc11_);
            _loc4_ = param1.getBounds(param1);
            _loc8_ = _loc4_.isEmpty() ? _loc6_ : BitmapUtils.createBitmapData(param1,param3,null,param2);
            if(!BitmapUtils.equalBitmapData(_loc8_,_loc9_,param2))
            {
               _loc5_.frameData[_loc11_] = new BitmapFrameData(_loc8_,_loc4_.left,_loc4_.top);
               _loc5_.keyFrames.push(_loc11_);
               _loc9_ = _loc8_;
            }
            else if(_loc7_.left != _loc4_.left || _loc7_.top != _loc4_.top)
            {
               _loc5_.frameData[_loc11_] = new BitmapFrameData(_loc8_,_loc4_.left,_loc4_.top);
               _loc5_.keyFrames.push(_loc11_);
            }
            _loc7_ = _loc4_;
            _loc11_++;
         }
         return _loc5_;
      }
   }
}

