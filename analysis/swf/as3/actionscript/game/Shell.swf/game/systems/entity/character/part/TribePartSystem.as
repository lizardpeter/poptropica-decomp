package game.systems.entity.character.part
{
   import ash.tools.ListIteratingSystem;
   import flash.display.MovieClip;
   import game.components.entity.character.part.TribePart;
   import game.data.profile.TribeData;
   import game.nodes.entity.character.part.TribePartNode;
   import game.util.TribeUtils;
   
   public class TribePartSystem extends ListIteratingSystem
   {
      
      public function TribePartSystem()
      {
         super(TribePartNode,updateNode);
         super._defaultPriority = 92;
      }
      
      private function updateNode(param1:TribePartNode, param2:Number) : void
      {
         var _loc3_:int = 0;
         var _loc4_:TribeData = TribeUtils.getTribeByEntity(param1.parent.parent);
         if(!_loc4_)
         {
            _loc3_ = TribeUtils.tribeTotal;
         }
         else
         {
            _loc3_ = _loc4_.index;
         }
         var _loc5_:MovieClip = param1.tribePart.instanceData.getInstanceFrom(param1.display.displayObject) as MovieClip;
         if(_loc5_)
         {
            _loc5_.gotoAndStop(_loc3_ + 1);
            param1.entity.remove(TribePart);
         }
      }
   }
}

