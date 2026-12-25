package game.particles
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.group.Group;
   import engine.util.Command;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.filters.BlurFilter;
   import flash.filters.DropShadowFilter;
   import flash.filters.GlowFilter;
   import game.components.particles.Flame;
   import game.components.timeline.BitmapSequence;
   import game.components.timeline.BitmapTimeline;
   import game.components.timeline.Timeline;
   import game.components.timeline.TimelineMaster;
   import game.creators.entity.BitmapTimelineCreator;
   import game.scene.template.AudioGroup;
   import game.systems.particles.FlameSystem;
   import game.util.BitmapUtils;
   import game.util.ColorUtil;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PlatformUtils;
   import game.util.TimelineUtils;
   
   public class FlameCreator
   {
      
      private const AUDIO_RANGE_DEFAULT:int = 1000;
      
      private const RANDOM:String = "random";
      
      private var _bitmapSequence:BitmapSequence;
      
      private var _timeline:Timeline;
      
      private const FLAME_TIMELINE_PATH:String = "particles/flameTimeline.swf";
      
      private const FLAME_DYNAMIC_PATH:String = "particles/flameDynamic.swf";
      
      public function FlameCreator()
      {
         super();
      }
      
      public function setup(param1:Group, param2:MovieClip = null, param3:Array = null, param4:Function = null) : void
      {
         if(PlatformUtils.isMobileOS)
         {
            this.loadTimelineFlame(param1,param2,param3,param4);
         }
         else
         {
            param1.addSystem(new FlameSystem());
            if(param4 != null)
            {
               param4();
            }
         }
      }
      
      public function destroy() : void
      {
         if(_bitmapSequence != null)
         {
            _bitmapSequence.destroy();
         }
         _bitmapSequence = null;
         _timeline = null;
      }
      
      public function createFlame(param1:Group, param2:MovieClip, param3:Boolean = false) : Entity
      {
         if(PlatformUtils.isMobileOS)
         {
            return createTimelineFlame(param1,param2,null,null,param3);
         }
         return createDynamicFlame(param1,param2,null,null,param3);
      }
      
      private function createDynamicFlame(param1:Group, param2:DisplayObjectContainer, param3:Entity = null, param4:Array = null, param5:Boolean = false) : Entity
      {
         var _loc10_:Entity = null;
         var _loc8_:MovieClip = null;
         var _loc9_:int = param2.numChildren;
         var _loc6_:Boolean = false;
         var _loc7_:uint = _loc9_ - 1;
         while(param2.numChildren > 0)
         {
            _loc8_ = param2.getChildAt(0) as MovieClip;
            if(!_loc6_)
            {
               _loc6_ = true;
               if(param3 == null)
               {
                  param3 = EntityUtils.createSpatialEntity(param1,param2);
               }
               param3.add(new Id("flame"));
               param3.add(new Flame(_loc8_,false));
               if(param5)
               {
                  addFlameAudio(param1,param3,param2.scaleX);
               }
            }
            else
            {
               _loc10_ = new Entity();
               _loc10_.add(new Flame(_loc8_,true));
               EntityUtils.addParentChild(_loc10_,param3);
               _loc10_.managedSleep = false;
               param1.addEntity(_loc10_);
            }
         }
         return param3;
      }
      
      private function createDynamicFlameFromSwf(param1:Group, param2:DisplayObjectContainer, param3:Array = null, param4:Function = null) : Entity
      {
         var _loc5_:Entity = EntityUtils.createSpatialEntity(param1,param2);
         param1.addEntity(_loc5_);
         param1.shellApi.loadFile(param1.shellApi.assetPrefix + "particles/flameDynamic.swf",Command.create(onDynamicFlameLoaded,_loc5_,param3,param4));
         return _loc5_;
      }
      
      private function createTimelineFlame(param1:Group, param2:DisplayObjectContainer = null, param3:Entity = null, param4:Array = null, param5:Boolean = false) : Entity
      {
         var _loc8_:Timeline = null;
         var _loc6_:Display = null;
         var _loc7_:Bitmap = null;
         if(param3 == null)
         {
            param3 = EntityUtils.createSpatialEntity(param1,param2);
            param3.add(new Id("flame"));
         }
         if(_bitmapSequence == null)
         {
            param1.shellApi.loadFile(param1.shellApi.assetPrefix + "particles/flameDynamic.swf",Command.create(onTimelineFlameLoaded,param4,param3,param2));
         }
         else
         {
            param3.add(_bitmapSequence);
            _loc8_ = _timeline.duplicate();
            param3.add(_loc8_);
            param3.add(new TimelineMaster());
            _loc8_.reset();
            _loc6_ = param3.get(Display);
            DisplayUtils.removeAllChildren(_loc6_.displayObject);
            _loc7_ = new Bitmap(null,"auto",true);
            _loc6_.displayObject.addChild(_loc7_);
            _loc6_.alpha = param2.alpha;
            MovieClip(_loc6_.displayObject).filters = [];
            param3.add(new BitmapTimeline(_loc7_));
            if(param5)
            {
               addFlameAudio(param1,param3,param2.scaleX);
            }
         }
         return param3;
      }
      
      private function loadTimelineFlame(param1:Group, param2:MovieClip = null, param3:Array = null, param4:Function = null) : void
      {
         param1.shellApi.loadFile(param1.shellApi.assetPrefix + "particles/flameTimeline.swf",Command.create(onTimelineFlameLoaded,param3,null,param2,param4));
      }
      
      private function onTimelineFlameLoaded(param1:MovieClip, param2:Array = null, param3:Entity = null, param4:MovieClip = null, param5:Function = null) : void
      {
         var _loc7_:int = 0;
         var _loc8_:Array = null;
         var _loc9_:int = 0;
         var _loc6_:int = 0;
         if(_bitmapSequence == null)
         {
            if(param2 == null)
            {
               param2 = getFlameColors(param4);
            }
            param1 = param1.content;
            if(param2)
            {
               applyColors(param1,param2);
            }
            _loc8_ = param4.filters;
            _loc9_ = 2;
            _loc6_ = 0;
            while(_loc6_ < _loc8_.length)
            {
               if(_loc8_[_loc6_] is GlowFilter || _loc8_[_loc6_] is BlurFilter || _loc8_[_loc6_] is DropShadowFilter)
               {
                  _loc8_[_loc6_].blurX *= _loc9_;
                  _loc8_[_loc6_].blurY *= _loc9_;
                  _loc7_ = Math.max(_loc7_,Math.max(_loc8_[_loc6_].blurX,_loc8_[_loc6_].blurY));
               }
               _loc6_++;
            }
            param1.filters = _loc8_;
            _bitmapSequence = BitmapTimelineCreator.createSequence(param1);
            _timeline = new Timeline();
            TimelineUtils.parseMovieClip(_timeline,param1);
            if(param3 != null)
            {
               createTimelineFlame(param3.group,param4,param3,param2);
            }
            if(param5 != null)
            {
               param5();
            }
         }
      }
      
      private function getFlameColors(param1:MovieClip) : Array
      {
         var _loc5_:Array = null;
         var _loc3_:BitmapData = null;
         var _loc4_:int = 0;
         var _loc2_:Number = NaN;
         _loc4_ = 0;
         while(_loc4_ < param1.numChildren)
         {
            _loc3_ = BitmapUtils.createBitmapData(param1);
            _loc2_ = _loc3_.getPixel(_loc3_.width / 2,_loc3_.height / 2);
            if(_loc5_ == null)
            {
               _loc5_ = [];
            }
            _loc5_.push(_loc2_);
            _loc3_.dispose();
            _loc4_++;
         }
         return _loc5_;
      }
      
      private function addFlameAudio(param1:Group, param2:Entity, param3:Number) : void
      {
         param2.add(new AudioRange(1000 * param3,0.01,1));
         AudioGroup(param1.getGroupById("audioGroup")).addAudioToEntity(param2);
         var _loc4_:Audio = param2.get(Audio);
         _loc4_.playCurrentAction("random");
      }
      
      private function applyColors(param1:MovieClip, param2:Array) : void
      {
         var _loc4_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc5_:int = 0;
         if(param2 != null && param2.length == 2)
         {
            _loc4_ = param1.numChildren;
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               _loc3_ = param1.getChildAt(_loc5_) as MovieClip;
               if(_loc5_ < 5)
               {
                  ColorUtil.colorize(_loc3_.color,param2[0]);
               }
               else
               {
                  ColorUtil.colorize(_loc3_.color,param2[1]);
               }
               _loc5_++;
            }
         }
      }
      
      private function onDynamicFlameLoaded(param1:DisplayObjectContainer, param2:Entity, param3:Array = null, param4:Function = null) : void
      {
         var _loc5_:Display = param2.get(Display);
         DisplayUtils.swap(_loc5_.displayObject,param1);
         _loc5_.displayObject = param1;
         createDynamicFlame(param2.group,_loc5_.displayObject,param2,param3);
         if(param4 != null)
         {
            param4();
         }
      }
   }
}

