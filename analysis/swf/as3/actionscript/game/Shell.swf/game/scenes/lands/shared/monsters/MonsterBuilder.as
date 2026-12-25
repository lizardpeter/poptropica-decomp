package game.scenes.lands.shared.monsters
{
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.components.Interaction;
   import flash.utils.Dictionary;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.scene.SceneInteraction;
   import game.data.character.CharacterData;
   import game.data.character.LookAspectData;
   import game.data.character.LookData;
   import game.scene.template.CharacterGroup;
   import game.scenes.lands.shared.LandGroup;
   import game.scenes.lands.shared.components.HitTileComponent;
   import game.scenes.lands.shared.components.Life;
   import game.scenes.lands.shared.monsters.components.LandMonster;
   import game.scenes.lands.shared.monsters.nodes.MonsterNode;
   import game.scenes.virusHunter.heart.components.ColorBlink;
   
   public class MonsterBuilder
   {
      
      private static var MonsterCount:int = 0;
      
      public const MIN_SCALE:Number = 0.5;
      
      public const MAX_SCALE:Number = 2;
      
      private const IntEncodings:String = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=";
      
      private var variants:Array;
      
      private var facial:Array;
      
      private var eyes:Array;
      
      private var marks:Array;
      
      private var mouth:Array;
      
      private var hair:Array;
      
      private var shirt:Array;
      
      private var pants:Array;
      
      private var overshirt:Array;
      
      private var overpants:Array;
      
      private var pack:Array;
      
      private var item:Array;
      
      private var skinColor:Array;
      
      private var hairColor:Array;
      
      private var biomeTypes:Dictionary;
      
      private var loadingMonsters:Vector.<Entity>;
      
      private var charGroup:CharacterGroup;
      
      private var landGroup:LandGroup;
      
      public var onMonstersLoaded:Function;
      
      public function MonsterBuilder(landGroup:LandGroup, charGroup:CharacterGroup)
      {
         super();
         this.landGroup = landGroup;
         this.charGroup = charGroup;
         charGroup.addCompleteListener(this.monstersLoaded);
         charGroup.addToolTips = false;
         this.loadingMonsters = new Vector.<Entity>();
         this.biomeTypes = new Dictionary();
      }
      
      public function addBiomeType(biome:String, biomeType:BiomeMonsterType) : void
      {
         this.biomeTypes[biome] = biomeType;
      }
      
      private function monstersLoaded() : void
      {
         var e:Entity = null;
         var monster:LandMonster = null;
         var life:Life = null;
         var motionControl:CharacterMotionControl = null;
         var i:int = 0;
         for(i = this.loadingMonsters.length - 1; i >= 0; )
         {
            e = this.loadingMonsters[i];
            monster = e.get(LandMonster) as LandMonster;
            life = new Life(30 * monster.data.scale,0.5 * monster.data.scale);
            e.add(life,Life);
            e.add(new ColorBlink(8912896,0.43,0.5),ColorBlink);
            e.remove(SceneInteraction);
            e.remove(Interaction);
            e.add(new HitTileComponent(),HitTileComponent);
            this.charGroup.addFSM(e);
            motionControl = e.get(CharacterMotionControl);
            if(motionControl)
            {
               motionControl.runSpeed = 300;
               motionControl.maxVelocityX = 400;
            }
            i--;
         }
         if(Boolean(this.onMonstersLoaded))
         {
            this.onMonstersLoaded(this.loadingMonsters);
         }
         this.loadingMonsters.length = 0;
      }
      
      public function loadMonster(charData:CharacterData, monster:LandMonster) : void
      {
         var entity:Entity = this.charGroup.createNpcFromData(charData);
         entity.add(monster,LandMonster);
         this.loadingMonsters.push(entity);
      }
      
      public function getMultiSceneMonsterXML() : XML
      {
         var monster:LandMonster = null;
         var xmlNode:XML = null;
         var node:MonsterNode = null;
         var monsterList:NodeList = this.landGroup.systemManager.getNodeList(MonsterNode);
         if(monsterList.head == null)
         {
            return null;
         }
         var xmlParent:XML = <monsters />;
         node = monsterList.head;
         while(node)
         {
            monster = node.monster;
            if(monster.multiScene)
            {
               xmlNode = <npc mood={monster.mood} dna={this.encodeMonsterLook(monster.data)} />;
               xmlParent.appendChild(xmlNode);
            }
            node = node.next;
         }
         return xmlParent;
      }
      
      public function loadMultiSceneMonsters(monsterXML:XML, playerX:Number, playerY:Number) : void
      {
         var monster:LandMonster = null;
         var node:XML = null;
         var i:int = 0;
         var children:XMLList = monsterXML.children();
         var count:int = children.length();
         for(i = 0; i < count; )
         {
            node = children[i];
            monster = new LandMonster();
            monster.mood = node.@mood;
            monster.data = this.decodeMonsterLook(node.@dna);
            if(node.hasOwnProperty("@x"))
            {
               this.loadMonster(this.getMonsterCharData(monster.data,node.@x,node.@y),monster);
            }
            else
            {
               this.loadMonster(this.getMonsterCharData(monster.data,playerX - 40 + 80 * Math.random(),playerY),monster);
            }
            i++;
         }
      }
      
      public function loadSceneMonsters(monsterList:XMLList) : void
      {
         var npcXML:XML = null;
         var monster:LandMonster = null;
         var i:int = 0;
         var len:int = monsterList.length();
         for(i = len - 1; i >= 0; )
         {
            npcXML = monsterList[i];
            monster = new LandMonster();
            monster.mood = npcXML.@mood;
            monster.data = this.decodeMonsterLook(npcXML.@dna);
            this.loadMonster(this.getMonsterCharData(monster.data,npcXML.@x,npcXML.@y),monster);
            i--;
         }
      }
      
      public function saveMonsterXML(sceneParent:XML) : void
      {
         var monster:LandMonster = null;
         var xmlNode:XML = null;
         var node:MonsterNode = null;
         var monsterList:NodeList = this.landGroup.systemManager.getNodeList(MonsterNode);
         node = monsterList.head;
         while(node)
         {
            monster = node.monster;
            xmlNode = <npc mood={monster.mood} x={Math.round(node.spatial.x)} y={Math.round(node.spatial.y)} dna={this.encodeMonsterLook(monster.data)} />;
            if(monster.multiScene != true)
            {
               sceneParent.appendChild(xmlNode);
            }
            node = node.next;
         }
      }
      
      public function randomMonsterData() : MonsterData
      {
         var ind:int = 0;
         var data:MonsterData = new MonsterData();
         var biomeType:BiomeMonsterType = this.biomeTypes[this.landGroup.loadBiome];
         data.variantIndex = Math.random() * this.variants.length;
         data.facialIndex = this.getRandomPart(this.facial);
         data.eyeIndex = this.getRandomPart(this.eyes);
         data.mouthIndex = this.getRandomPart(this.mouth);
         data.marksIndex = this.getRandomPart(this.marks);
         data.hairIndex = this.getRandomPart(this.hair);
         data.shirtIndex = this.getRandomPart(this.shirt);
         data.pantsIndex = this.getRandomPart(this.pants);
         data.overshirtIndex = this.getRandomPart(this.overshirt);
         data.overpantsIndex = this.getRandomPart(this.overpants);
         data.packIndex = this.getRandomPart(this.pack);
         data.itemIndex = this.getRandomPart(this.item);
         if(biomeType != null)
         {
            ind = biomeType.getRandomPartIndex("skinColor");
            if(ind == -1)
            {
               data.skinColorIndex = this.getRandomPart(this.skinColor);
            }
            else
            {
               data.skinColorIndex = ind;
            }
            ind = biomeType.getRandomPartIndex("hairColor");
            if(ind == -1)
            {
               data.hairColorIndex = this.getRandomPart(this.hairColor);
            }
            else
            {
               data.hairColorIndex = ind;
            }
         }
         else
         {
            data.skinColorIndex = this.getRandomPart(this.skinColor);
            data.hairColorIndex = this.getRandomPart(this.hairColor);
         }
         data.scale = 0.5 + Math.random() * (2 - 0.5);
         return data;
      }
      
      private function getRandomPart(partArray:Array) : int
      {
         if(partArray.length == 0)
         {
            return -1;
         }
         return Math.random() * partArray.length;
      }
      
      private function getBiomePart(part:String, biomeType:BiomeMonsterType) : int
      {
         var ind:int = 0;
         var partArray:Array = this[part];
         if(partArray.length == 0)
         {
            return -1;
         }
         if(biomeType)
         {
            ind = biomeType.getRandomPartIndex(part);
            if(ind != -1)
            {
               return ind;
            }
         }
         return Math.random() * partArray.length;
      }
      
      public function getMonsterCharData(monsterData:MonsterData, x:int, y:int) : CharacterData
      {
         var charData:CharacterData = new CharacterData();
         charData.type = "npc";
         charData.variant = this.variants[monsterData.variantIndex];
         charData.id = "m" + MonsterBuilder.MonsterCount++;
         charData.look = this.getMonsterLookData(monsterData);
         if(Math.random() < 0.5)
         {
            charData.direction = "right";
         }
         else
         {
            charData.direction = "left";
         }
         charData.scale = 0.3 * monsterData.scale;
         charData.position.x = x;
         charData.position.y = y;
         charData.event = "default";
         return charData;
      }
      
      public function getMonsterLookData(monsterData:MonsterData) : LookData
      {
         var ind:int = 0;
         var lookData:LookData = new LookData();
         ind = monsterData.skinColorIndex;
         if(ind >= 0)
         {
            lookData.applyAspect(new LookAspectData("skinColor",this.skinColor[ind]));
         }
         ind = monsterData.hairColorIndex;
         if(ind >= 0)
         {
            lookData.applyAspect(new LookAspectData("hairColor",this.hairColor[ind]));
         }
         ind = monsterData.facialIndex;
         if(ind >= 0)
         {
            lookData.applyAspect(new LookAspectData("facial",this.facial[ind]));
         }
         ind = monsterData.eyeIndex;
         if(ind >= 0)
         {
            lookData.applyAspect(new LookAspectData("eyeState",this.eyes[ind]));
         }
         ind = monsterData.mouthIndex;
         if(ind >= 0)
         {
            lookData.applyAspect(new LookAspectData("mouth",this.mouth[ind]));
         }
         ind = monsterData.hairIndex;
         if(ind >= 0)
         {
            lookData.applyAspect(new LookAspectData("hair",this.hair[ind]));
         }
         ind = monsterData.marksIndex;
         if(ind >= 0)
         {
            lookData.applyAspect(new LookAspectData("marks",this.marks[ind]));
         }
         ind = monsterData.shirtIndex;
         if(ind >= 0)
         {
            lookData.applyAspect(new LookAspectData("shirt",this.shirt[ind]));
         }
         ind = monsterData.pantsIndex;
         if(ind >= 0)
         {
            lookData.applyAspect(new LookAspectData("pants",this.pants[ind]));
         }
         ind = monsterData.overshirtIndex;
         if(ind >= 0)
         {
            lookData.applyAspect(new LookAspectData("overshirt",this.overshirt[ind]));
         }
         ind = monsterData.overpantsIndex;
         if(ind >= 0)
         {
            lookData.applyAspect(new LookAspectData("overpants",this.overpants[ind]));
         }
         ind = monsterData.packIndex;
         if(ind >= 0)
         {
            lookData.applyAspect(new LookAspectData("pack",this.pack[ind]));
         }
         ind = monsterData.itemIndex;
         if(ind >= 0)
         {
            lookData.applyAspect(new LookAspectData("item",this.item[ind]));
         }
         return lookData;
      }
      
      public function encodeMonsterXML(monster:LandMonster) : XML
      {
         return <monster mood={monster.mood} look={this.encodeMonsterLook(monster.data)} />;
      }
      
      public function encodeMonsterLook(data:MonsterData) : String
      {
         var output:String = "";
         output += "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=".charAt(data.variantIndex + 1);
         output += "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=".charAt(data.facialIndex + 1);
         output += "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=".charAt(data.eyeIndex + 1);
         output += "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=".charAt(data.mouthIndex + 1);
         output += "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=".charAt(data.hairIndex + 1);
         output += "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=".charAt(data.marksIndex + 1);
         output += "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=".charAt(data.shirtIndex + 1);
         output += "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=".charAt(data.pantsIndex + 1);
         output += "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=".charAt(data.overshirtIndex + 1);
         output += "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=".charAt(data.overpantsIndex + 1);
         output += "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=".charAt(data.packIndex + 1);
         output += "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=".charAt(data.itemIndex + 1);
         output += "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=".charAt(data.skinColorIndex + 1);
         output += "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=".charAt(data.hairColorIndex + 1);
         return output + "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=".charAt(data.scale * 10);
      }
      
      public function decodeMonsterLook(str:String) : MonsterData
      {
         var data:MonsterData = new MonsterData();
         var index:int = 0;
         data.variantIndex = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=".indexOf(str.charAt(index++)) - 1;
         data.facialIndex = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=".indexOf(str.charAt(index++)) - 1;
         data.eyeIndex = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=".indexOf(str.charAt(index++)) - 1;
         data.mouthIndex = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=".indexOf(str.charAt(index++)) - 1;
         data.hairIndex = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=".indexOf(str.charAt(index++)) - 1;
         data.marksIndex = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=".indexOf(str.charAt(index++)) - 1;
         data.shirtIndex = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=".indexOf(str.charAt(index++)) - 1;
         data.pantsIndex = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=".indexOf(str.charAt(index++)) - 1;
         data.overshirtIndex = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=".indexOf(str.charAt(index++)) - 1;
         data.overpantsIndex = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=".indexOf(str.charAt(index++)) - 1;
         data.packIndex = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=".indexOf(str.charAt(index++)) - 1;
         data.itemIndex = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=".indexOf(str.charAt(index++)) - 1;
         data.skinColorIndex = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=".indexOf(str.charAt(index++)) - 1;
         data.hairColorIndex = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=".indexOf(str.charAt(index++)) - 1;
         data.scale = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/=".indexOf(str.charAt(index++)) / 10;
         return data;
      }
      
      public function setPropertyList(propName:String, list:Array) : void
      {
         this[propName] = list;
      }
   }
}

