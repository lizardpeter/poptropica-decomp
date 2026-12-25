package game.scenes.lands.shared.classes
{
   import ash.core.Entity;
   import ash.core.Node;
   import ash.core.NodeList;
   import engine.components.Display;
   import flash.display.MovieClip;
   import game.components.entity.collider.ZoneCollider;
   import game.components.hit.Zone;
   import game.nodes.hit.ZoneHitNode;
   import game.scene.template.ItemGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.lands.shared.LandGroup;
   import game.scenes.lands.shared.components.TriggerEvent;
   import game.scenes.lands.shared.monsters.MonsterBuilder;
   import game.scenes.lands.shared.monsters.systems.MonsterFollowSystem;
   import game.scenes.lands.shared.nodes.ItemNode;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.generation.generators.MapGenerator;
   import game.scenes.lands.shared.tileLib.generation.generators.MonsterGenerator;
   import game.scenes.lands.shared.tileLib.generation.generators.TemplateGenerator;
   import game.scenes.lands.shared.tileLib.templates.TemplateRegister;
   import game.scenes.lands.shared.util.LandUtils;
   import game.scenes.lands.shared.world.LandSceneData;
   import game.scenes.lands.shared.world.LandWorldManager;
   import game.systems.hit.ZoneHitSystem;
   
   public class SceneBuilder
   {
      
      private var landData:LandGameData;
      
      private var landGroup:LandGroup;
      
      private var _monsterBuilder:MonsterBuilder;
      
      private var monsterGenerator:MonsterGenerator;
      
      private var onSceneBuilt:Function;
      
      private var templateGenerator:TemplateGenerator;
      
      public function SceneBuilder(landGroup:LandGroup, onBuild:Function, monsterBuilder:MonsterBuilder, templaterRegister:TemplateRegister)
      {
         super();
         this.landGroup = landGroup;
         this.landData = landGroup.gameData;
         this.onSceneBuilt = onBuild;
         this._monsterBuilder = monsterBuilder;
         this.templateGenerator = new TemplateGenerator(this.landGroup,templaterRegister,this.onGenerateTemplates);
         monsterBuilder.onMonstersLoaded = this.onMonstersLoaded;
         this.monsterGenerator = new MonsterGenerator(this.landGroup,monsterBuilder);
      }
      
      public function get monsterBuilder() : MonsterBuilder
      {
         return this._monsterBuilder;
      }
      
      public function cacheCurScene(changingScene:Boolean = false) : void
      {
         if(!this.landData.sceneMustSave)
         {
            return;
         }
         if(changingScene)
         {
            (this.landGroup.getSystem(MonsterFollowSystem) as MonsterFollowSystem).markFollowerMonsters();
         }
         this.landGroup.worldMgr.cacheCurScene(this.landGroup);
         var sceneData:LandSceneData = this.landGroup.worldMgr.curSceneData;
         var sceneXML:XML = sceneData.xmlData;
         delete sceneXML.npc;
         this._monsterBuilder.saveMonsterXML(sceneXML);
      }
      
      public function buildCurScene() : void
      {
         this.landGroup.pauseGame();
         this.landData.preventSceneSave = false;
         this.landData.sceneMustSave = false;
         this.removeSceneObjects();
         var worldMgr:LandWorldManager = this.landGroup.worldMgr;
         var sceneData:LandSceneData = worldMgr.curSceneData;
         this.landData.worldRandoms.refreshMaps();
         if(sceneData == null && worldMgr.curRealm.hasSavedData(worldMgr.curLoc.x))
         {
            if(worldMgr.tryLoadCurScene(worldMgr.curLoc.x,worldMgr.curLoc.y,this.sceneDataReady))
            {
               return;
            }
         }
         (this.landGroup.getSystem(MonsterFollowSystem) as MonsterFollowSystem).placeFollowersInScene();
         if(sceneData && sceneData.hasTileData())
         {
            this.makeSceneObjects(sceneData.xmlData);
            sceneData.fillSceneMaps(this.landData.tileMaps);
            if(this.monsterGenerator.makeMonsters(this.landData,2,0.02))
            {
               this.landData.sceneMustSave = true;
            }
            this.onSceneBuilt();
         }
         else
         {
            this.generateLand();
         }
      }
      
      private function sceneDataReady(sceneData:LandSceneData, success:Boolean) : void
      {
         if(!success)
         {
            this.landData.preventSceneSave = true;
            this.landGroup.getUIGroup().showDialog("There was an error loading your scene. Changes made to this scene will not be saved.");
         }
         (this.landGroup.getSystem(MonsterFollowSystem) as MonsterFollowSystem).placeFollowersInScene();
         if(sceneData.hasTileData())
         {
            this.makeSceneObjects(sceneData.xmlData);
            sceneData.fillSceneMaps(this.landData.tileMaps);
            this.onSceneBuilt();
         }
         else
         {
            this.landGroup.pauseGame();
            this.generateLand();
         }
      }
      
      public function generateLand(pass:int = 1) : void
      {
         var genList:Vector.<MapGenerator> = undefined;
         var generator:MapGenerator = null;
         var len:int = 0;
         var i:int = 0;
         for each(var tmap:TileMap in this.landData.tileMaps)
         {
            genList = tmap.generators;
            if(pass == 1)
            {
               tmap.clearAllTiles();
            }
            if(genList != null)
            {
               len = int(genList.length);
               for(i = 0; i < len; )
               {
                  generator = tmap.generators[i];
                  if(generator.pass == pass)
                  {
                     generator.generate(this.landData);
                  }
                  i++;
               }
            }
         }
         if(pass == 1)
         {
            this.templateGenerator.generate(this.landData);
         }
         else
         {
            if(this.monsterGenerator.makeMonsters(this.landData))
            {
               this.landData.sceneMustSave = true;
            }
            this.onSceneBuilt();
         }
      }
      
      public function makeSceneObjects(sceneXML:XML) : void
      {
         this.loadSceneItems(sceneXML.items[0]);
         this.createSceneZones(sceneXML.zone);
         this._monsterBuilder.loadSceneMonsters(sceneXML.npc);
      }
      
      private function onMonstersLoaded(monsterList:Vector.<Entity>) : void
      {
         var i:int = 0;
         var mainScene:PlatformerGameScene = this.landGroup.curScene;
         var parent:MovieClip = mainScene.hitContainer as MovieClip;
         parent.setChildIndex((mainScene.player.get(Display) as Display).displayObject,0);
         for(i = monsterList.length - 1; i >= 0; )
         {
            parent.setChildIndex((monsterList[i].get(Display) as Display).displayObject,0);
            i--;
         }
      }
      
      private function onGenerateTemplates(didGenerate:Boolean) : void
      {
         this.landData.sceneMustSave = didGenerate;
         if(didGenerate)
         {
            this.landGroup.shellApi.logWWW("SceneBuilder: Scene must save (Template)");
         }
         this.generateLand(2);
      }
      
      private function createSceneZones(zoneList:XMLList) : void
      {
         var zoneXML:XML = null;
         var e:Entity = null;
         var zone:Zone = null;
         var i:int = 0;
         var len:int = zoneList.length();
         var mainScene:PlatformerGameScene = this.landGroup.curScene;
         if(len > 0)
         {
            mainScene.addSystem(new ZoneHitSystem(),12);
            mainScene.getEntityById("player").add(new ZoneCollider(),ZoneCollider);
         }
         for(i = len - 1; i >= 0; )
         {
            zoneXML = zoneList[i];
            e = LandUtils.makeZone(mainScene,mainScene.hitContainer,zoneXML.@id,zoneXML.@x,zoneXML.@y,zoneXML.@w,zoneXML.@h);
            if(zoneXML.hasOwnProperty("@evt"))
            {
               e.add(new TriggerEvent(zoneXML.@evt),TriggerEvent);
               zone = e.get(Zone);
               zone.entered.add(this.landGroup.zoneEntered);
            }
            i--;
         }
      }
      
      public function removeSceneObjects() : void
      {
         var n:Node = null;
         var nodeList:NodeList = this.landGroup.systemManager.getNodeList(ItemNode);
         n = nodeList.head;
         while(n)
         {
            this.landGroup.removeEntity(n.entity,true);
            n = n.next;
         }
         nodeList = this.landGroup.systemManager.getNodeList(ZoneHitNode);
         n = nodeList.head;
         while(n)
         {
            this.landGroup.removeEntity(n.entity,true);
            n = n.next;
         }
         this.landGroup.parent.removeSystemByClass(ZoneHitSystem,false);
      }
      
      private function loadSceneItems(itemsXML:XML) : void
      {
         if(itemsXML == null)
         {
            return;
         }
         var itemGroup:ItemGroup = this.landGroup.getGroupById("itemGroup") as ItemGroup;
         itemGroup.addItems(itemsXML,null);
      }
      
      public function setBaseMap(terrainMap:TileMap) : void
      {
         this.templateGenerator.setMap(terrainMap);
         this.monsterGenerator.setMap(terrainMap);
      }
   }
}

