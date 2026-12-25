package game.data.scene.hit
{
   import ash.core.Component;
   import flash.utils.Dictionary;
   
   public class HitAudioData extends Component
   {
      
      public var allEventAudio:Dictionary;
      
      public var currentActions:Dictionary = new Dictionary();
      
      public function HitAudioData()
      {
         super();
      }
      
      public function eventTriggered(param1:String, param2:Boolean = true, param3:Boolean = false, param4:String = null) : void
      {
         var _loc5_:Dictionary = null;
         if(this.allEventAudio != null)
         {
            _loc5_ = this.allEventAudio[param1];
            if(_loc5_ != null && param2)
            {
               for(var _loc6_:String in _loc5_)
               {
                  if(param4 == null || param4 == this.currentActions[_loc6_].event)
                  {
                     this.currentActions[_loc6_] = _loc5_[_loc6_];
                  }
               }
            }
         }
      }
   }
}

