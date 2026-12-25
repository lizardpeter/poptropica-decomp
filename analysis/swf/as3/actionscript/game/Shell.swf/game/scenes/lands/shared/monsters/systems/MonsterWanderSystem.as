package game.scenes.lands.shared.monsters.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Spatial;
   import flash.utils.Dictionary;
   import game.scenes.lands.shared.LandGroup;
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.classes.TileBitmapHits;
   import game.scenes.lands.shared.classes.TileSelector;
   import game.scenes.lands.shared.classes.TileTypeSpecial;
   import game.scenes.lands.shared.components.TileInteractor;
   import game.scenes.lands.shared.monsters.MonsterWander;
   import game.scenes.lands.shared.monsters.components.LandMonster;
   import game.scenes.lands.shared.monsters.nodes.MonsterWanderNode;
   import game.scenes.lands.shared.systems.LandInteractionSystem;
   import game.scenes.lands.shared.tileLib.LandTile;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.tileTypes.TileType;
   
   public class MonsterWanderSystem extends System
   {
      
      private var monsterList:NodeList;
      
      private var tileHits:TileBitmapHits;
      
      private var propMap:TileMap;
      
      private var tileSpecials:Dictionary;
      
      private var gameData:LandGameData;
      
      private var interactions:LandInteractionSystem;
      
      private var foodTypes:Vector.<uint>;
      
      public function MonsterWanderSystem(landGroup:LandGroup)
      {
         super();
         var gameData:LandGameData = landGroup.gameData;
         this.tileHits = gameData.tileHits;
         this.tileSpecials = gameData.tileSpecials;
         this.gameData = gameData;
         this.propMap = gameData.getDecalMap();
         this.interactions = landGroup.getSystem(LandInteractionSystem) as LandInteractionSystem;
         this.initFoodTypes();
      }
      
      private function initFoodTypes() : void
      {
         var special:TileTypeSpecial = null;
         this.foodTypes = new Vector.<uint>();
         var specials:Dictionary = this.tileSpecials;
         for(var type:TileType in specials)
         {
            special = specials[type];
            if(special.specialType == "food")
            {
               this.foodTypes.push(type.type);
            }
         }
      }
      
      override public function update(time:Number) : void
      {
         var wander:MonsterWander = null;
         var node:MonsterWanderNode = null;
         node = this.monsterList.head;
         for(; node; node = node.next)
         {
            if(!node.entity.sleeping)
            {
               wander = node.wander;
               wander.waitTimer -= time;
               if(wander.waitTimer <= 0)
               {
                  if(node.monster.hunger > 10 || node.life.curLife < 10)
                  {
                     if(this.searchFood(node))
                     {
                        node.monster.action = 4;
                        node.entity.remove(MonsterWander);
                        continue;
                     }
                  }
                  wander.waitTimer = wander.maxWaitTime * Math.random();
                  if(Math.random() < 0.5)
                  {
                     this.tileHits.directionSearch(node.entity,node.spatial,-1);
                  }
                  else
                  {
                     this.tileHits.directionSearch(node.entity,node.spatial,1);
                  }
               }
            }
         }
      }
      
      private function searchFood(node:MonsterWanderNode) : Boolean
      {
         var spatial:Spatial = node.spatial;
         if(!this.propMap)
         {
            return false;
         }
         if(!gameData)
         {
            return false;
         }
         var tile:LandTile = this.propMap.getTileAt(-gameData.mapOffsetX + spatial.x,spatial.y);
         if(!tile)
         {
            return false;
         }
         tile = this.findTileOfType(tile.row - 3,tile.row + 3,tile.col - 3,tile.col + 3,this.propMap,this.foodTypes);
         if(!tile == null)
         {
            return false;
         }
         var selector:TileSelector = new TileSelector(tile,this.propMap.getType(tile),this.propMap);
         var tileInteractor:TileInteractor = this.interactions.interactTile(node.entity,selector);
         if(!tileInteractor)
         {
            return false;
         }
         tileInteractor.onInteracted.addOnce(this.onEatingDone);
         return true;
      }
      
      private function onEatingDone(actor:Entity, special:TileTypeSpecial) : void
      {
         var amount:int = 0;
         var sp:Spatial = null;
         var monster:LandMonster = actor.get(LandMonster) as LandMonster;
         if(monster == null)
         {
            return;
         }
         if(special.specialType == "food")
         {
            monster.mood += special.bonus / 10;
            if(monster.mood > 64)
            {
               monster.mood = 64;
            }
            monster.hunger -= special.bonus / 5;
            if(monster.hunger < 0)
            {
               amount = special.bonus / 5;
               if(monster.hostility == 1)
               {
                  amount *= 0.75;
               }
               else if(monster.hostility == 3)
               {
                  amount *= 1.5;
               }
               sp = actor.get(Spatial);
               if(sp)
               {
                  (this.group as LandGroup).spawnPoptanium(sp.x,sp.y,amount);
               }
               monster.hunger = 0;
            }
         }
         monster.action = 1;
         if(actor.get(MonsterWander) == null)
         {
            actor.add(new MonsterWander());
         }
      }
      
      private function findTileOfType(minRow:int, maxRow:int, minCol:int, maxCol:int, tMap:TileMap, types:Vector.<uint>) : LandTile
      {
         var curType:uint = 0;
         var landTile:LandTile = null;
         var r:int = 0;
         var c:int = 0;
         var i:int = 0;
         if(minRow < 0)
         {
            minRow = 0;
         }
         if(maxRow >= tMap.rows)
         {
            maxRow = tMap.rows - 1;
         }
         if(minCol < 0)
         {
            minCol = 0;
         }
         if(maxCol >= tMap.cols)
         {
            maxCol = tMap.cols - 1;
         }
         for(r = minRow; r <= maxRow; )
         {
            for(c = minCol; c <= maxCol; )
            {
               landTile = tMap.getTile(r,c);
               curType = landTile.type;
               if(curType != 0)
               {
                  for(i = types.length - 1; i >= 0; )
                  {
                     if(curType == types[i])
                     {
                        return landTile;
                     }
                     i--;
                  }
               }
               c++;
            }
            r++;
         }
         return null;
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         this.monsterList = systemManager.getNodeList(MonsterWanderNode);
      }
   }
}

