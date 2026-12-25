package game.scenes.lands.shared.tileLib.classes
{
   import engine.util.Command;
   import flash.utils.Dictionary;
   import game.scenes.lands.shared.LandGroup;
   import game.scenes.lands.shared.classes.ObjectIconPair;
   import game.scenes.lands.shared.tileLib.tileSets.TileSet;
   import game.scenes.lands.shared.tileLib.tileTypes.ClipTileType;
   import game.scenes.lands.shared.tileLib.tileTypes.TileType;
   import org.osflash.signals.Signal;
   
   public class LandProgress
   {
      
      private const endProgress:int = 1500;
      
      private var progression:Array = [0,50,150,300,500,800,1200,1700,2300,3000,3800,4700,5700,6800,8000];
      
      private var biomeIcons:Array;
      
      private var _curLevel:int = 1;
      
      public var onLevelUp:Signal;
      
      public var onLevelChanged:Signal;
      
      private var tileSets:Dictionary;
      
      private var landGroup:LandGroup;
      
      public function LandProgress(group:LandGroup)
      {
         super();
         this.onLevelUp = new Signal(int,Vector.<ObjectIconPair>);
         this.onLevelChanged = new Signal(int);
         this.landGroup = group;
         this.tileSets = group.gameData.tileSets;
      }
      
      public function setBiomeIcons(icons:Array) : void
      {
         this.biomeIcons = icons;
      }
      
      public function recalculateLevel(levelPoints:int) : void
      {
         var oldLevel:int = this._curLevel;
         this._curLevel = this.getLevelByAmount(levelPoints);
         if(oldLevel != this._curLevel)
         {
            if(this._curLevel >= 5)
            {
               this.landGroup.shellApi.getItem("pound",null,true);
               if(this._curLevel >= 10)
               {
                  this.landGroup.shellApi.getItem("hammerang",null,true);
                  if(this._curLevel >= 15)
                  {
                     this.landGroup.shellApi.getItem("creator",null,true);
                  }
               }
            }
            this.onLevelChanged.dispatch(this._curLevel);
         }
      }
      
      public function recalculateAndLevelUp(levelPoints:int) : void
      {
         var oldLevel:int = this._curLevel;
         this.recalculateLevel(levelPoints);
         if(oldLevel != this._curLevel)
         {
            this.triggerLevelUp();
         }
      }
      
      public function tryLevelUp(levelPoints:int) : void
      {
         var required:int = this.getRequiredForLevel(this._curLevel + 1);
         if(levelPoints < required)
         {
            return;
         }
         this._curLevel++;
         this.triggerLevelUp();
         if(this._curLevel == 5)
         {
            this.landGroup.shellApi.getItem("pound",null,true);
         }
         else if(this._curLevel == 10)
         {
            this.landGroup.shellApi.getItem("hammerang",null,true);
         }
         else if(this._curLevel == 15)
         {
            this.landGroup.shellApi.getItem("creator",null,true);
         }
      }
      
      private function triggerLevelUp() : void
      {
         var tileType:TileType = null;
         var loadList:Dictionary = null;
         var type:* = null;
         var typeList:Vector.<TileType> = undefined;
         var i:int = 0;
         var unlocked:Vector.<ObjectIconPair> = new Vector.<ObjectIconPair>();
         var loadCount:int = 0;
         for each(var tset:TileSet in this.tileSets)
         {
            typeList = tset.tileTypes;
            for(i = typeList.length - 1; i >= 0; )
            {
               if(typeList[i].level == this._curLevel)
               {
                  tileType = typeList[i];
                  if(tileType.allowEdit)
                  {
                     if(tileType.image == null && tileType is ClipTileType)
                     {
                        if(!loadList)
                        {
                           loadList = new Dictionary();
                        }
                        loadList[tileType] = tileType;
                        loadCount++;
                     }
                     unlocked.push(new ObjectIconPair(tileType,tileType.image,tset.setType == "natural"));
                  }
               }
               i--;
            }
         }
         if(loadCount > 0)
         {
            this.landGroup.assetLoader.loadDecalTypes(loadList,Command.create(this.levelUpIconsLoaded,unlocked));
         }
         else
         {
            this.onLevelUp.dispatch(this._curLevel,unlocked);
         }
      }
      
      public function getProgressPercent(levelPoints:int) : Number
      {
         var lastAmount:int = this.getRequiredForLevel(this._curLevel);
         var percent:Number = (levelPoints - lastAmount) / (this.getRequiredForLevel(this._curLevel + 1) - lastAmount);
         if(percent > 1)
         {
            percent = 0;
         }
         return percent;
      }
      
      private function levelUpIconsLoaded(unlocked:Vector.<ObjectIconPair>) : void
      {
         var clipType:ClipTileType = null;
         var pair:ObjectIconPair = null;
         var i:int = 0;
         for(i = unlocked.length - 1; i >= 0; )
         {
            pair = unlocked[i];
            if(pair.icon == null)
            {
               clipType = pair.object as ClipTileType;
               if(clipType)
               {
                  pair.icon = clipType.image;
               }
            }
            i--;
         }
         this.onLevelUp.dispatch(this._curLevel,unlocked);
      }
      
      public function getLevelByAmount(levelPoints:int) : int
      {
         var i:int = this.progression.length - 1;
         var max:int = int(this.progression[i]);
         if(levelPoints >= max)
         {
            return Math.floor((levelPoints - max) / 1500) + i + 1;
         }
         for(i -= 1; i > 0; )
         {
            if(levelPoints >= this.progression[i])
            {
               return i + 1;
            }
            i--;
         }
         return 1;
      }
      
      public function getRequiredForLevel(level:int) : int
      {
         if(level > this.progression.length)
         {
            return this.progression[this.progression.length - 1] + 1500 * (level - this.progression.length);
         }
         return this.progression[level - 1];
      }
      
      public function hasSuperJump() : Boolean
      {
         return this._curLevel >= 15;
      }
      
      public function hasHammerang() : Boolean
      {
         return this._curLevel >= 10;
      }
      
      public function hasHammerPound() : Boolean
      {
         return this._curLevel >= 5;
      }
      
      public function destroy() : void
      {
         this.onLevelUp.removeAll();
         this.tileSets = null;
      }
      
      public function get curLevel() : int
      {
         return this._curLevel;
      }
      
      public function get nextLevel() : int
      {
         return this._curLevel + 1;
      }
   }
}

