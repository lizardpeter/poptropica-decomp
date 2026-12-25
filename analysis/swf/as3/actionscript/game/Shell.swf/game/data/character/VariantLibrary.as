package game.data.character
{
   import engine.Manager;
   import flash.utils.Dictionary;
   
   public class VariantLibrary extends Manager
   {
      
      public const RIG_XML:String = "rigDefault.xml";
      
      public const SPRING_XML:String = "springConfig.xml";
      
      public const SIZE_XML:String = "sizeDefault.xml";
      
      public const SKIN_XML:String = "skinDefault.xml";
      
      public const LIMB_XML:String = "drawLimbConfig.xml";
      
      private var _variantDict:Dictionary = new Dictionary(true);
      
      public function VariantLibrary()
      {
         super();
      }
      
      public function add(param1:String) : void
      {
         var _loc2_:VariantData = null;
         if(!_variantDict[param1])
         {
            _loc2_ = createVariantData(param1);
            _variantDict[param1] = _loc2_;
            _loc2_.xmlLoaded = false;
            shellApi.loadFiles([_loc2_.skinXmlPath,_loc2_.rigXmlPath,_loc2_.sizeXmlPath,_loc2_.springXmlPath,_loc2_.limbXmlPath],onXMLLoaded,_loc2_);
         }
      }
      
      public function onXMLLoaded(param1:VariantData) : void
      {
         if(!_variantDict[param1.variant])
         {
            this._variantDict[param1.variant] = param1;
         }
         _variantDict[param1.variant].rigXml = shellApi.getFile(param1.rigXmlPath);
         _variantDict[param1.variant].springXml = shellApi.getFile(param1.springXmlPath);
         _variantDict[param1.variant].sizeXml = shellApi.getFile(param1.sizeXmlPath);
         _variantDict[param1.variant].skinXml = shellApi.getFile(param1.skinXmlPath);
         _variantDict[param1.variant].limbXml = shellApi.getFile(param1.limbXmlPath);
         _variantDict[param1.variant].xmlLoaded = true;
      }
      
      public function getVariantData(param1:String) : VariantData
      {
         var _loc2_:VariantData = _variantDict[param1];
         if(_loc2_)
         {
            if(_loc2_.xmlLoaded)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function createVariantData(param1:String) : VariantData
      {
         var _loc2_:VariantData = new VariantData();
         _loc2_.variant = param1;
         _loc2_.rigXmlPath = shellApi.dataPrefix + "entity/character/variants/" + param1 + "/" + "rigDefault.xml";
         _loc2_.springXmlPath = shellApi.dataPrefix + "entity/character/variants/" + param1 + "/" + "springConfig.xml";
         _loc2_.sizeXmlPath = shellApi.dataPrefix + "entity/character/variants/" + param1 + "/" + "sizeDefault.xml";
         _loc2_.skinXmlPath = shellApi.dataPrefix + "entity/character/variants/" + param1 + "/" + "skinDefault.xml";
         _loc2_.limbXmlPath = shellApi.dataPrefix + "entity/character/variants/" + param1 + "/" + "drawLimbConfig.xml";
         return _loc2_;
      }
   }
}

