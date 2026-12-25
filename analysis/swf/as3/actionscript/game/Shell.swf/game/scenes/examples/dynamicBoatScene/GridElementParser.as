package game.scenes.examples.dynamicBoatScene
{
   import game.data.scene.DoorParser;
   import game.util.DataUtils;
   
   public class GridElementParser
   {
      
      public function GridElementParser()
      {
         super();
      }
      
      public function parse(xml:XML) : Vector.<GridElementData>
      {
         var elementXML:XML = null;
         var element:GridElementData = null;
         var i:uint = 0;
         var elements:Vector.<GridElementData> = new Vector.<GridElementData>();
         var elementXMLs:XMLList = xml.children() as XMLList;
         var doorParser:DoorParser = new DoorParser();
         for(i = 0; i < elementXMLs.length(); )
         {
            elementXML = elementXMLs[i];
            element = new GridElementData();
            element.id = DataUtils.getString(elementXML.attribute("id"));
            element.url = DataUtils.getString(elementXML.display.url);
            element.bitmap = DataUtils.getBoolean(elementXML.display.bitmap);
            element.x = DataUtils.getNumber(elementXML.position.x);
            element.y = DataUtils.getNumber(elementXML.position.y);
            if(elementXML.hasOwnProperty("door"))
            {
               element.door = doorParser.parseDoor(elementXML.door);
            }
            elements.push(element);
            i++;
         }
         return elements;
      }
   }
}

