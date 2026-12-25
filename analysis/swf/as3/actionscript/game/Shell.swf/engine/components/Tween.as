package engine.components
{
   import ash.core.Component;
   import com.greensock.TweenMax;
   import flash.utils.Dictionary;
   
   public class Tween extends Component
   {
      
      public var tweens:Vector.<TweenMax>;
      
      public var name_lookup:Dictionary;
      
      private var paused:Boolean = false;
      
      public function Tween()
      {
         super();
         tweens = new Vector.<TweenMax>();
         name_lookup = new Dictionary(true);
      }
      
      override public function destroy() : void
      {
         killAll();
         name_lookup = null;
         tweens = null;
      }
      
      public function killAll() : void
      {
         for each(var _loc1_:TweenMax in tweens)
         {
            _loc1_.kill();
         }
         tweens.length = 0;
         super.destroy();
      }
      
      public function removeTweenByName(param1:String) : Boolean
      {
         var _loc2_:TweenMax = name_lookup[param1];
         if(_loc2_)
         {
            delete name_lookup[param1];
            tweens.splice(tweens.indexOf(_loc2_),1);
            _loc2_.kill();
            return true;
         }
         return false;
      }
      
      public function to(param1:*, param2:Number, param3:Object, param4:String = "") : TweenMax
      {
         return addTween(TweenMax.to(param1,param2,param3),param4);
      }
      
      public function from(param1:*, param2:Number, param3:Object, param4:String = "") : TweenMax
      {
         return addTween(TweenMax.from(param1,param2,param3),param4);
      }
      
      public function fromTo(param1:*, param2:Number, param3:Object, param4:Object, param5:String = "") : TweenMax
      {
         return addTween(TweenMax.fromTo(param1,param2,param3,param4),param5);
      }
      
      public function pauseAllTweens(param1:Boolean = true) : void
      {
         paused = param1;
      }
      
      public function getTweenByName(param1:String) : TweenMax
      {
         if(name_lookup[param1] != null)
         {
            return name_lookup[param1] as TweenMax;
         }
         return null;
      }
      
      public function get tweening() : Boolean
      {
         return tweens.length > 0;
      }
      
      public function getTweensByComponent(param1:Component) : Vector.<TweenMax>
      {
         var _loc3_:Vector.<TweenMax> = new Vector.<TweenMax>();
         for each(var _loc2_:TweenMax in tweens)
         {
            if(_loc2_.target == param1)
            {
               _loc3_.push(_loc2_);
            }
         }
         return _loc3_;
      }
      
      public function updateTweenByName(param1:String, param2:Object, param3:Boolean = false) : void
      {
         var _loc4_:TweenMax = getTweenByName(param1);
         if(_loc4_)
         {
            _loc4_.updateTo(param2,param3);
            if(param2.hasOwnProperty("delay"))
            {
               _loc4_.delay = param2.delay;
            }
            if(_loc4_.totalProgress == 1)
            {
               _loc4_.restart();
               _loc4_.pause();
            }
         }
      }
      
      public function updateDelta(param1:Number) : void
      {
         var _loc3_:uint = 0;
         if(!paused && tweens != null)
         {
            _loc3_ = 0;
            for each(var _loc2_:TweenMax in tweens)
            {
               if(_loc2_.totalProgress < 1)
               {
                  if(_loc2_.delay > 0)
                  {
                     _loc2_.delay -= param1;
                  }
                  else
                  {
                     _loc2_.totalTime += param1;
                  }
               }
               else
               {
                  tweens.splice(_loc3_,1);
                  _loc3_--;
               }
               _loc3_++;
            }
         }
      }
      
      protected function addTween(param1:TweenMax, param2:String) : TweenMax
      {
         param1.pause();
         if(tweens == null)
         {
            tweens = new Vector.<TweenMax>();
         }
         tweens.push(param1);
         if(param2.length > 0)
         {
            name_lookup[param2] = param1;
         }
         return param1;
      }
   }
}

