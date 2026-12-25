package game.scenes.lands.shared.tileLib.templates
{
   import flash.utils.Dictionary;
   import game.scenes.lands.shared.tileLib.classes.LandAssetLoader;
   import game.scenes.lands.shared.tileLib.tileTypes.ClipTileType;
   
   public class TemplateRegister
   {
      
      private var list:Vector.<TemplateFileInfo>;
      
      private var treasures:Vector.<TemplateFileInfo>;
      
      private var treasureProps:Vector.<ClipTileType>;
      
      public function TemplateRegister()
      {
         super();
      }
      
      public function parseRegistry(xml:XML, propTiles:Dictionary, assetLoader:LandAssetLoader) : void
      {
         var infoNode:XML = null;
         var i:int = 0;
         var templateNodes:XMLList = xml.template;
         var len:int = templateNodes.length();
         this.list = new Vector.<TemplateFileInfo>(len,true);
         for(i = 0; i < len; )
         {
            infoNode = templateNodes[i];
            this.list[i] = new TemplateFileInfo(infoNode.@url);
            i++;
         }
         templateNodes = xml.treasure;
         len = templateNodes.length();
         this.treasures = new Vector.<TemplateFileInfo>(len,true);
         for(i = 0; i < len; )
         {
            infoNode = templateNodes[i];
            this.treasures[i] = new TemplateFileInfo(infoNode.@url);
            i++;
         }
         this.treasureProps = new Vector.<ClipTileType>();
         templateNodes = xml.treasureProps;
         if(!templateNodes)
         {
            return;
         }
         infoNode = templateNodes[0];
         if(infoNode)
         {
            this.parsePropTreasures(infoNode,propTiles,assetLoader);
         }
      }
      
      private function parsePropTreasures(treasureNode:XML, props:Dictionary, assetLoader:LandAssetLoader) : void
      {
         var prop:ClipTileType = null;
         var i:int = 0;
         var string_ids:Array = treasureNode.attribute("ids").toString().split(",");
         for(i = string_ids.length - 1; i >= 0; )
         {
            prop = props[parseInt(string_ids[i])];
            if(prop)
            {
               this.treasureProps.push(prop);
            }
            i--;
         }
         assetLoader.loadDecalVector(this.treasureProps);
      }
      
      public function getRandomProp() : ClipTileType
      {
         return this.treasureProps[Math.floor(Math.random() * this.treasureProps.length)];
      }
      
      public function getRandomTreasure() : TemplateFileInfo
      {
         return this.treasures[Math.floor(Math.random() * this.treasures.length)];
      }
      
      public function getRandom() : TemplateFileInfo
      {
         return this.list[Math.floor(Math.random() * this.list.length)];
      }
   }
}

