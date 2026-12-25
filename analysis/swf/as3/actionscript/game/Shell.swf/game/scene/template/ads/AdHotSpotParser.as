package game.scene.template.ads
{
   public class AdHotSpotParser
   {
      
      public function AdHotSpotParser()
      {
         super();
      }
      
      public static function parse(xml:XML) : Object
      {
         var vHotSpotSubNodes:XMLList = null;
         var vHotSpotXML:XML = null;
         var vID:String = null;
         var vType:String = null;
         var vHotSpotSubXML:XML = null;
         var vSubObject:Object = null;
         var i:uint = 0;
         var vWidth:String = null;
         var vHeight:String = null;
         var showLikeButton:String = null;
         var endScreensText:String = null;
         var j:uint = 0;
         if(xml == null)
         {
            return {};
         }
         var vData:Object = {};
         var vHotSpotNodes:XMLList = xml.children();
         for(i = 0; i < vHotSpotNodes.length(); )
         {
            vHotSpotXML = vHotSpotNodes[i];
            vID = String(vHotSpotXML.attribute("id"));
            vType = String(vHotSpotXML.attribute("type"));
            if(vType == null || vType == "")
            {
               trace("AdHotSpotParser :: Missing Hot Spot Type Value!");
            }
            vHotSpotSubNodes = vHotSpotXML.children();
            vSubObject = {};
            vSubObject.type = vType;
            vWidth = vHotSpotXML.attribute("width");
            if(vWidth != null && vWidth != "")
            {
               vSubObject.width = vWidth;
            }
            vHeight = vHotSpotXML.attribute("height");
            if(vHeight != null && vHeight != "")
            {
               vSubObject.height = vHeight;
            }
            showLikeButton = vHotSpotXML.attribute("showLikeButton");
            if(showLikeButton != null && showLikeButton == "true")
            {
               vSubObject.showLikeButton = true;
            }
            endScreensText = vHotSpotXML.attribute("endScreens");
            if(endScreensText != null)
            {
               vSubObject.endScreensText = endScreensText;
            }
            for(j = 0; j < vHotSpotSubNodes.length(); )
            {
               vHotSpotSubXML = vHotSpotSubNodes[j];
               vSubObject[String(vHotSpotSubXML.attribute("type"))] = String(vHotSpotSubXML.valueOf());
               j++;
            }
            vData[vID] = vSubObject;
            i++;
         }
         return vData;
      }
   }
}

