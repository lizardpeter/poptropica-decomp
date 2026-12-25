package game.data.display
{
   import game.creators.data.EffectDataCreator;
   
   public class EffectData
   {
      
      public var filters:Array;
      
      public function EffectData(param1:XML = null)
      {
         super();
         filters = [];
         if(param1 != null)
         {
            parse(param1);
         }
      }
      
      public function parse(param1:XML) : void
      {
         var _loc2_:* = EffectDataCreator.parseEffect(param1);
         if(_loc2_ != null)
         {
            this.filters.push(_loc2_);
         }
      }
      
      public function duplicate() : EffectData
      {
         var _loc1_:EffectData = new EffectData();
         _loc1_.filters = filters.concat();
         return _loc1_;
      }
   }
}

