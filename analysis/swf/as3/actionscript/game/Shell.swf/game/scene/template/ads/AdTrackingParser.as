package game.scene.template.ads
{
   public class AdTrackingParser
   {
      
      public function AdTrackingParser()
      {
         super();
      }
      
      public static function parse(xml:XML) : Object
      {
         var vTrackSubNodes:XMLList = null;
         var vTrackXML:XML = null;
         var vID:String = null;
         var vTrackSubXML:XML = null;
         var vSubObject:Object = null;
         var i:uint = 0;
         var j:uint = 0;
         if(xml == null)
         {
            return {};
         }
         var vData:Object = {};
         var vTrackNodes:XMLList = xml.children();
         for(i = 0; i < vTrackNodes.length(); )
         {
            vTrackXML = vTrackNodes[i];
            vID = String(vTrackXML.attribute("id"));
            vTrackSubNodes = vTrackXML.children();
            vSubObject = {};
            for(j = 0; j < vTrackSubNodes.length(); )
            {
               vTrackSubXML = vTrackSubNodes[j];
               vSubObject[String(vTrackSubXML.name())] = String(vTrackSubXML.valueOf());
               j++;
            }
            vData[vID] = vSubObject;
            i++;
         }
         return vData;
      }
   }
}

