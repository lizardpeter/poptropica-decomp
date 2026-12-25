package game.scenes.map.map.groups
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.creators.EntityCreator;
   import engine.creators.ObjectCreator;
   import engine.group.DisplayGroup;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import game.util.DisplayAlignment;
   import game.util.EntityUtils;
   
   public class IslandPopupPage extends DisplayGroup
   {
      
      public static const PAGE_WIDTH:int = 836;
      
      public static const PAGE_HEIGHT:int = 512;
      
      public static const PAGE_BUFFER_X:int = 30;
      
      protected var assetsToLoad:int = 0;
      
      public const MAP_FOLDER:String = "scenes/map/map/";
      
      public const ISLANDS_FOLDER:String = "islands/";
      
      public const SHARED_FOLDER:String = "shared/";
      
      public var islandFolder:String;
      
      public var pageFolder:String;
      
      public var page:int;
      
      protected var layoutXML:XML;
      
      protected var pageXML:XML;
      
      protected var pageContainer:DisplayObjectContainer;
      
      public function IslandPopupPage(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function destroy() : void
      {
         this.pageXML = null;
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.init(container);
         var page:int = this.page - 1;
         this.groupContainer.x = page * 836 + page * 30;
         this.groupPrefix = this.islandFolder + this.pageFolder;
         this.loadFile("page.xml",this.pageXMLLoaded);
      }
      
      private function pageXMLLoaded(pageXML:XML) : void
      {
         this.pageXML = pageXML;
         var layout:String = String(this.pageXML.layout);
         this.shellApi.loadFile(this.shellApi.dataPrefix + "scenes/map/map/layouts/" + layout + ".xml",this.layoutXMLLoaded);
      }
      
      private function layoutXMLLoaded(layoutXML:XML) : void
      {
         this.layoutXML = layoutXML;
         var layout:String = String(this.pageXML.layout);
         this.shellApi.loadFile(this.shellApi.assetPrefix + "scenes/map/map/layouts/" + layout + ".swf",this.layoutSWFLoaded);
      }
      
      private function layoutSWFLoaded(clip:MovieClip) : void
      {
         this.pageContainer = clip;
         this.pageContainer.visible = false;
         this.groupContainer.addChild(clip);
         this.createDisplayObjects(this.layoutXML);
         this.createDisplayObjects(this.pageXML);
         this.loadAssets(this.layoutXML);
         this.loadAssets(this.pageXML);
      }
      
      private function createDisplayObjects(xml:XML) : void
      {
         var displayObject:DisplayObject = null;
         var assetsXML:XMLList = xml.displayObjects.children();
         for each(var assetXML:XML in assetsXML)
         {
            displayObject = ObjectCreator.parseConstructorXML(assetXML);
            this.setupAsset(displayObject,assetXML);
         }
      }
      
      private function loadAssets(xml:XML) : void
      {
         var prefix:String = null;
         var assetsXML:XMLList = xml.assets.children();
         for each(var assetXML:XML in assetsXML)
         {
            prefix = this.getAssetPrefix(assetXML);
            ++this.assetsToLoad;
            this.shellApi.loadFile(prefix + assetXML.name,this.assetLoaded,assetXML);
         }
      }
      
      protected function setupAsset(clip:DisplayObject, assetXML:XML) : Entity
      {
         var formatsXML:XMLList = null;
         var componentsXML:XML = null;
         var alignXML:XML = null;
         var child:DisplayObject = null;
         var area:Rectangle = null;
         var display:DisplayObject = null;
         var spatial:Spatial = null;
         var alignment:String = null;
         if(!clip)
         {
            return null;
         }
         this.pageContainer.addChild(clip);
         ObjectCreator.parsePropertiesXML(assetXML,clip);
         if(this.pageXML.hasOwnProperty("formats"))
         {
            formatsXML = this.pageXML.formats.children();
            for each(var formatXML:XML in formatsXML)
            {
               if(clip.name == String(formatXML.name))
               {
                  ObjectCreator.parsePropertiesXML(formatXML,clip);
                  break;
               }
            }
         }
         var entity:Entity = EntityUtils.createSpatialEntity(this,clip);
         if(assetXML.hasOwnProperty("components"))
         {
            componentsXML = XML(assetXML.components);
            EntityCreator.addComponents(componentsXML,entity);
         }
         if(assetXML.hasOwnProperty("align"))
         {
            alignXML = XML(assetXML.align);
            child = this.pageContainer.getChildByName(String(alignXML.name));
            if(child != null)
            {
               area = child.getBounds(child.parent);
               display = Display(entity.get(Display)).displayObject;
               spatial = entity.get(Spatial);
               alignment = String(alignXML.alignment);
               if(display is TextField)
               {
                  display.width = area.width;
                  DisplayAlignment.alignToArea(display,area,null,alignment);
               }
               else
               {
                  DisplayAlignment.fitAndAlign(display,area,null,alignment);
               }
               display.parent.setChildIndex(display,child.parent.getChildIndex(child) + 1);
               spatial.x = display.x;
               spatial.y = display.y;
               spatial.scaleX = display.scaleX;
               spatial.scaleY = display.scaleY;
            }
         }
         return entity;
      }
      
      private function assetLoaded(clip:MovieClip, assetXML:XML) : void
      {
         this.setupAsset(clip,assetXML);
         this.checkLoading();
      }
      
      protected function checkLoading() : void
      {
         if(--this.assetsToLoad == 0)
         {
            this.allXMLAssetsLoaded();
            this.pageContainer.visible = true;
            this.load();
         }
      }
      
      protected function allXMLAssetsLoaded() : void
      {
      }
      
      protected function getAssetPrefix(assetXML:XML) : String
      {
         var prefix:String = this.shellApi.assetPrefix;
         var folder:String = assetXML.folder;
         if(folder == "map")
         {
            prefix += "scenes/map/map/";
         }
         else if(folder == "shared")
         {
            prefix += "scenes/map/map/" + "shared/";
         }
         else if(folder == "islands")
         {
            prefix += "scenes/map/map/" + "islands/";
         }
         else if(folder == "island")
         {
            prefix += this.islandFolder;
         }
         else if(folder == "page")
         {
            prefix += this.islandFolder + this.pageFolder;
         }
         return prefix;
      }
   }
}

