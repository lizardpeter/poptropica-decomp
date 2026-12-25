package game.data.scene.hit
{
   import game.util.DataUtils;
   
   public class BounceWireParser
   {
      
      public function BounceWireParser()
      {
         super();
      }
      
      public function parse(param1:XML) : BounceWireHitData
      {
         var _loc2_:BounceWireHitData = new BounceWireHitData();
         _loc2_.hitChild = DataUtils.getString(param1.hitChild);
         _loc2_.radius = DataUtils.getNumber(param1.radius);
         if(param1.hasOwnProperty("lineColor"))
         {
            _loc2_.lineColor = DataUtils.getUint(param1.lineColor);
         }
         else
         {
            _loc2_.lineColor = 0;
         }
         if(param1.hasOwnProperty("lineSize"))
         {
            _loc2_.lineSize = DataUtils.getNumber(param1.lineSize);
         }
         else
         {
            _loc2_.lineSize = 3;
         }
         if(param1.hasOwnProperty("tension"))
         {
            _loc2_.tension = DataUtils.getNumber(param1.tension);
         }
         else
         {
            _loc2_.tension = 0.5;
         }
         if(param1.hasOwnProperty("dampening"))
         {
            _loc2_.dampening = DataUtils.getNumber(param1.dampening);
         }
         return _loc2_;
      }
   }
}

