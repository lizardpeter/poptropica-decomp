package engine.systems
{
   import ash.core.Engine;
   import ash.tools.ListIteratingSystem;
   import com.greensock.easing.Linear;
   import engine.ShellApi;
   import engine.nodes.PositionalAudioNode;
   
   public class PositionalAudioSystem extends ListIteratingSystem
   {
      
      [Inject]
      public var _shellApi:ShellApi;
      
      public function PositionalAudioSystem()
      {
         super(PositionalAudioNode,updateNode);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(PositionalAudioNode);
         super.removeFromEngine(param1);
      }
      
      private function updateNode(param1:PositionalAudioNode, param2:Number) : void
      {
         var _loc10_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc4_:Function = null;
         var _loc11_:Number = NaN;
         if(_shellApi.camera != null)
         {
            _loc10_ = -_shellApi.camera.x;
            _loc6_ = -_shellApi.camera.y;
         }
         else
         {
            _loc10_ = _shellApi.viewportWidth * 0.5;
            _loc6_ = _shellApi.viewportHeight * 0.5;
         }
         var _loc7_:Number = param1.spatial.x;
         var _loc8_:Number = param1.spatial.y;
         var _loc5_:Number = Math.sqrt(Math.pow(_loc10_ - _loc7_,2) + Math.pow(_loc6_ - _loc8_,2));
         if(_loc5_ >= param1.range.radius)
         {
            _loc3_ = param1.range.minVolume;
         }
         else if(_loc5_ == 0)
         {
            _loc3_ = param1.range.maxVolume;
         }
         else
         {
            _loc4_ = param1.range.tween != null ? param1.range.tween : Linear.easeInOut;
            _loc11_ = 1 - _loc5_ / param1.range.radius;
            _loc3_ = _loc4_(_loc11_ * param1.range.radius,param1.range.minVolume,param1.range.maxVolume - param1.range.minVolume,param1.range.radius);
         }
         _loc9_ = Math.min(1,Math.max(-1,(_loc7_ - _loc10_) / (_shellApi.viewportWidth * 0.5)));
         param1.audio.setPosition(_loc3_,_loc9_);
      }
   }
}

