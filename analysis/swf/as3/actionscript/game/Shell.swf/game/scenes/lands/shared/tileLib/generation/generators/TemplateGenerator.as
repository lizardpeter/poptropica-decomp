package game.scenes.lands.shared.tileLib.generation.generators
{
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import game.scenes.lands.shared.LandGroup;
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.classes.LandEncoder;
   import game.scenes.lands.shared.tileLib.classes.RandomMap;
   import game.scenes.lands.shared.tileLib.templates.TemplateFileInfo;
   import game.scenes.lands.shared.tileLib.templates.TemplateProc;
   import game.scenes.lands.shared.tileLib.templates.TemplateRegister;
   import game.scenes.lands.shared.tileLib.templates.TileTemplate;
   import game.scenes.lands.shared.tileLib.tileTypes.ClipTileType;
   
   public class TemplateGenerator extends MapGenerator
   {
      
      private var register:TemplateRegister;
      
      private var group:LandGroup;
      
      private var applyX:int;
      
      private var applyY:int;
      
      private var rowOffset:int = 17;
      
      private var generateList:Vector.<TemplateProc>;
      
      private var onGenerateComplete:Function;
      
      private var minSeparation:int = 8;
      
      private var loadsWaiting:int = 0;
      
      private var hasTemplates:Boolean = false;
      
      public function TemplateGenerator(group:LandGroup, register:TemplateRegister, onGenerate:Function)
      {
         super();
         this.group = group;
         this.onGenerateComplete = onGenerate;
         this.register = register;
         this.generateList = new Vector.<TemplateProc>();
      }
      
      override public function generate(gameData:LandGameData = null) : void
      {
         var c:int = 0;
         var n:Number = Math.random();
         var isTreasure:Boolean = false;
         var rate:Number = 0.77;
         if(Math.random() < 0.8)
         {
            this.placeTreasureProps(gameData.tileMaps["decal"]);
         }
         if(n < 0.3)
         {
            this.tryCallback();
            return;
         }
         if(n < 0.5)
         {
            isTreasure = true;
         }
         var r:int = Math.random();
         var templateMap:RandomMap = gameData.worldRandoms.treeMap;
         for(c = this.tileMap.cols - 10; c >= 2; )
         {
            r = super.getTopRow(this.tileMap,c);
            if(r >= 0)
            {
               if(templateMap.getNumberAt(c,r + rowOffset) > rate)
               {
                  this.queueRandomTemplate(r,c,isTreasure);
                  c -= this.minSeparation;
               }
            }
            c--;
         }
         if(this.generateList.length > 0)
         {
            this.loadTemplateFiles(this.generateList);
         }
         else
         {
            this.tryCallback();
         }
      }
      
      private function placeTreasureProps(propMap:TileMap) : void
      {
         var row:int = 0;
         var col:int = 0;
         var clipType:ClipTileType = null;
         var clip:MovieClip = null;
         var treasures:int = 6 * Math.random();
         for(var rect:Rectangle = new Rectangle(); treasures-- >= 0; )
         {
            col = Math.random() * this.tileMap.cols;
            row = super.getTopRow(this.tileMap,col);
            if(row >= 0)
            {
               row += Math.random() * (this.tileMap.rows - row);
               if(this.tileMap.getTile(row,col).type != 0)
               {
                  clipType = this.register.getRandomProp();
                  clip = clipType.clip;
                  if(clip != null)
                  {
                     rect.setTo(2 * col * propMap.tileSize,2 * row * propMap.tileSize,clip.loaderInfo.width,clip.loaderInfo.height);
                     clipType.dropDecal(propMap,rect);
                  }
               }
            }
         }
      }
      
      private function tryCallback() : void
      {
         if(this.loadsWaiting <= 0 && this.onGenerateComplete)
         {
            this.onGenerateComplete(this.hasTemplates);
         }
      }
      
      private function queueRandomTemplate(r:int, c:int, treasure:Boolean = false) : void
      {
         var info:TemplateFileInfo = null;
         if(treasure)
         {
            info = this.register.getRandomTreasure();
         }
         else
         {
            info = this.register.getRandom();
         }
         this.generateList.push(new TemplateProc(info.fileName,c * this.tileMap.tileSize,r * this.tileMap.tileSize));
      }
      
      private function loadTemplateFiles(files:Vector.<TemplateProc>) : void
      {
         var proc:TemplateProc = null;
         var file:String = null;
         var i:int = 0;
         this.loadsWaiting++;
         var fileList:Array = [];
         var prefix:String = group.templateDataURL;
         for(i = files.length - 1; i >= 0; )
         {
            proc = files[i];
            file = prefix + proc.file + ".xml";
            if(fileList.indexOf(file) < 0)
            {
               fileList.push(file);
            }
            i--;
         }
         group.shellApi.loadFiles(fileList,this.templateFilesLoaded);
      }
      
      private function templateFilesLoaded() : void
      {
         var template:TileTemplate = null;
         var proc:TemplateProc = null;
         var fileName:String = null;
         var templateXML:XML = null;
         var i:int = 0;
         var prefix:String = group.templateDataURL;
         var maps:Dictionary = this.group.gameData.tileMaps;
         var encoder:LandEncoder = new LandEncoder();
         var maxX:Number = this.group.sceneBounds.right;
         var lastX:Number = 0;
         for(i = this.generateList.length - 1; i >= 0; )
         {
            proc = generateList[i];
            fileName = prefix + proc.file + ".xml";
            templateXML = this.group.shellApi.getFile(fileName,false);
            if(templateXML != null)
            {
               template = new TileTemplate();
               if(!encoder.decodeTemplate(template,templateXML))
               {
                  trace("error decoding template: " + fileName);
               }
               else
               {
                  if(proc.templateX < lastX)
                  {
                     proc.templateX = lastX + 64;
                  }
                  lastX = proc.templateX + template.width;
                  if(lastX > maxX)
                  {
                     break;
                  }
                  template.pasteTemplate(maps,proc.templateX,proc.templateY - template.height + this.tileMap.tileSize * template.rowOffset);
               }
            }
            i--;
         }
         this.hasTemplates = true;
         this.generateList.length = 0;
         this.loadsWaiting--;
         this.tryCallback();
      }
      
      private function templateLoaded(file:XML) : void
      {
         if(file == null)
         {
            return;
         }
         var template:TileTemplate = new TileTemplate();
         var encoder:LandEncoder = new LandEncoder();
         if(!encoder.decodeTemplate(template,file))
         {
            trace("error decoding template");
            return;
         }
         template.pasteTemplate(this.group.gameData.tileMaps,0,0);
      }
      
      public function setMap(tileMap:TileMap) : void
      {
         this.tileMap = tileMap;
         this.tileSet = tileMap.tileSet;
      }
   }
}

