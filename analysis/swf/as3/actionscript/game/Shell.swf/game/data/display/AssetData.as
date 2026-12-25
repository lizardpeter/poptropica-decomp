package game.data.display
{
   import game.data.ConditionalData;
   import game.util.DataUtils;
   
   public class AssetData
   {
      
      public var id:String;
      
      public var assetPath:String;
      
      public var effectData:EffectData;
      
      public var conditional:ConditionalData;
      
      public function AssetData(param1:XML = null)
      {
         super();
         if(param1)
         {
            parse(param1);
         }
      }
      
      public function parse(param1:XML) : void
      {
         this.id = DataUtils.getString(param1.attribute("id"));
         if(param1.hasOwnProperty("assetPath"))
         {
            this.assetPath = DataUtils.getString(param1.assetPath);
         }
         if(param1.hasOwnProperty("effect"))
         {
            this.effectData = new EffectData(XML(param1.effect));
         }
         if(param1.hasOwnProperty("conditional"))
         {
            this.conditional = new ConditionalData(XML(param1.conditional));
         }
      }
      
      public function duplicate() : AssetData
      {
         var _loc1_:AssetData = new AssetData();
         _loc1_.id = id;
         _loc1_.assetPath = assetPath;
         _loc1_.effectData = effectData.duplicate();
         _loc1_.conditional = conditional.duplicate();
         return _loc1_;
      }
   }
}

