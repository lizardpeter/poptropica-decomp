package game.scenes.virusHunter.shared
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.creators.InteractionCreator;
   import engine.group.DisplayGroup;
   import engine.group.Group;
   import engine.group.Scene;
   import engine.systems.MotionSystem;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import game.components.entity.Sleep;
   import game.components.entity.character.Player;
   import game.components.entity.collider.ItemCollider;
   import game.components.hit.MovieClipHit;
   import game.components.input.Input;
   import game.components.motion.Edge;
   import game.components.motion.MotionControlBase;
   import game.creators.entity.EmitterCreator;
   import game.data.scene.hit.HitData;
   import game.data.scene.hit.HitDataComponent;
   import game.managers.EntityPool;
   import game.scene.template.AudioGroup;
   import game.scene.template.CollisionGroup;
   import game.scenes.virusHunter.shared.components.DamageTarget;
   import game.scenes.virusHunter.shared.components.EnemySpawn;
   import game.scenes.virusHunter.shared.components.GameState;
   import game.scenes.virusHunter.shared.components.Melee;
   import game.scenes.virusHunter.shared.components.SceneWeaponTarget;
   import game.scenes.virusHunter.shared.components.Weapon;
   import game.scenes.virusHunter.shared.creators.EnemyCreator;
   import game.scenes.virusHunter.shared.creators.LifeBarCreator;
   import game.scenes.virusHunter.shared.creators.ProjectileCreator;
   import game.scenes.virusHunter.shared.creators.ShipCreator;
   import game.scenes.virusHunter.shared.data.EnemyDataParser;
   import game.scenes.virusHunter.shared.emitters.ShipExhaust;
   import game.scenes.virusHunter.shared.nodes.WhiteBloodCellMotionNode;
   import game.scenes.virusHunter.shared.systems.BacteriaSystem;
   import game.scenes.virusHunter.shared.systems.EnemySpawnSystem;
   import game.scenes.virusHunter.shared.systems.EvoVirusSystem;
   import game.scenes.virusHunter.shared.systems.ProjectileAgeSystem;
   import game.scenes.virusHunter.shared.systems.RedBloodCellSystem;
   import game.scenes.virusHunter.shared.systems.ShipDamageSystem;
   import game.scenes.virusHunter.shared.systems.ShipMotionSystem;
   import game.scenes.virusHunter.shared.systems.VirusSystem;
   import game.scenes.virusHunter.shared.systems.WeaponCollisionSystem;
   import game.scenes.virusHunter.shared.systems.WeaponControlSystem;
   import game.scenes.virusHunter.shared.systems.WeaponInputMapSystem;
   import game.scenes.virusHunter.shared.systems.WeaponSelectionSystem;
   import game.scenes.virusHunter.shared.systems.WhiteBloodCellSystem;
   import game.systems.hit.MovieClipHitSystem;
   import game.systems.hit.ResetColliderFlagSystem;
   import game.systems.input.MotionControlInputMapSystem;
   import game.systems.motion.DestinationSystem;
   import game.systems.motion.MotionControlBaseSystem;
   import game.systems.motion.MotionTargetSystem;
   import game.systems.motion.MoveToTargetSystem;
   import game.systems.motion.NavigationSystem;
   import game.systems.motion.PositionSmoothingSystem;
   import game.systems.motion.RotateToTargetSystem;
   import game.systems.motion.TargetEntitySystem;
   import game.systems.ui.ProgressBarSystem;
   import game.ui.hud.Hud;
   import game.util.DataUtils;
   import game.util.GeomUtils;
   import game.util.PerformanceUtils;
   import game.util.PlatformUtils;
   import game.util.TimelineUtils;
   
   public class ShipGroup extends DisplayGroup
   {
      
      private static const VIRUS_CONSUME:String = "consume_virus_L.mp3";
      
      public static const GROUP_ID:String = "shipGroup";
      
      private var _loadedCallback:Function;
      
      private var _loading:Number = 0;
      
      private var _targetGroup:Scene;
      
      private var _shipCreator:ShipCreator;
      
      private var _projectileCreator:ProjectileCreator;
      
      private var _enemyCreator:EnemyCreator;
      
      private var _entityPool:EntityPool;
      
      private var _shipExhaustContainer:DisplayObjectContainer;
      
      private var _gameState:GameState;
      
      [Inject]
      public var _systemManager:Engine;
      
      public function ShipGroup(container:DisplayObjectContainer = null)
      {
         super(container);
         this.id = "shipGroup";
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         _entityPool = new EntityPool();
         _projectileCreator = new ProjectileCreator(_entityPool,super.parent);
      }
      
      override public function destroy() : void
      {
         super.groupContainer = null;
         super.destroy();
      }
      
      public function setupScene(scene:Scene, shipContainer:DisplayObjectContainer, loadedCallback:Function = null, audioGroup:AudioGroup = null) : void
      {
         _targetGroup = scene;
         if(PlatformUtils.isMobileOS)
         {
            _targetGroup.ready.addOnce(sceneReady);
         }
         super.groupPrefix = scene.groupPrefix;
         super.container = scene.container;
         super.groupContainer = shipContainer;
         _shipExhaustContainer = new Sprite();
         super.groupContainer.addChild(_shipExhaustContainer);
         _shipExhaustContainer.mouseChildren = false;
         _shipExhaustContainer.mouseEnabled = false;
         scene.addChildGroup(this);
         _shipCreator = new ShipCreator(scene,audioGroup);
         _enemyCreator = new EnemyCreator(_entityPool,scene,super.groupContainer,audioGroup);
         loadEnemyData();
         scene.addSystem(new ShipMotionSystem(),8);
         scene.addSystem(new RotateToTargetSystem(),10);
         scene.addSystem(new ProjectileAgeSystem(_projectileCreator),2);
         scene.addSystem(new WeaponCollisionSystem(_projectileCreator),14);
         scene.addSystem(new WeaponControlSystem(_projectileCreator,super.groupContainer,this.shellApi.inputEntity.get(Input)),2);
         scene.addSystem(new WeaponSelectionSystem(),2);
         scene.addSystem(new WeaponInputMapSystem(),2);
         scene.addSystem(new MovieClipHitSystem(),12);
         scene.addSystem(new ResetColliderFlagSystem(),11);
         scene.addSystem(new ShipDamageSystem(_shipCreator,super.parent as ShipScene),14);
         scene.addSystem(new MoveToTargetSystem(super.shellApi.viewportWidth,super.shellApi.viewportHeight),7);
         scene.addSystem(new MotionSystem(),10);
         scene.addSystem(new PositionSmoothingSystem(),81);
         scene.addSystem(new MotionControlInputMapSystem(),2);
         scene.addSystem(new MotionTargetSystem(),10);
         scene.addSystem(new MotionControlBaseSystem(),10);
         scene.addSystem(new NavigationSystem(),2);
         scene.addSystem(new DestinationSystem(),2);
         scene.addSystem(new TargetEntitySystem(),2);
         scene.addSystem(new ProgressBarSystem(),114);
         _gameState = new GameState();
         _gameState.maxVirus = 0;
         _gameState.maxRedBloodCells = 0;
         var entity:Entity = new Entity();
         entity.add(new Id("gameState"));
         entity.add(_gameState);
         super.parent.addEntity(entity);
         _loadedCallback = loadedCallback;
      }
      
      public function loadEnemyData() : void
      {
         super.shellApi.loadFile(super.shellApi.dataPrefix + "scenes/virusHunter/shared/enemy.xml",parseEnemyData);
      }
      
      public function loadShip(x:Number, y:Number, isPlayer:Boolean = false, id:String = null) : void
      {
         super.shellApi.loadFile(super.shellApi.assetPrefix + "scenes/virusHunter/shared/ship.swf",shipLoaded,x,y,isPlayer,id);
         _loading++;
      }
      
      private function parseEnemyData(xml:XML) : void
      {
         var enemyDataParser:EnemyDataParser = new EnemyDataParser();
         _enemyCreator.allEnemyData = enemyDataParser.parse(xml);
      }
      
      private function shipLoaded(clip:MovieClip, x:Number, y:Number, isPlayer:Boolean = false, id:String = null) : void
      {
         var currentDamage:Number = NaN;
         var damageTarget:DamageTarget = null;
         var entity:Entity = _shipCreator.create(super.groupContainer,clip,x,y,_targetGroup.sceneData.bounds,id);
         _targetGroup.addEntity(entity);
         if(isPlayer)
         {
            InteractionCreator.addToEntity(entity,["down","keyDown","keyUp"],clip["selectable"]);
            entity.add(new ItemCollider());
            entity.add(new Player());
            addWeapons(entity,shellApi.getUserField("activeWeapon",shellApi.island));
            currentDamage = shellApi.getUserField("damage",shellApi.island) as Number;
            if(!DataUtils.isNull(currentDamage))
            {
               damageTarget = entity.get(DamageTarget);
               damageTarget.damage = currentDamage;
            }
         }
         else
         {
            addWeapons(entity);
         }
         addDamageFactor(entity,"enemyHit",1);
         var lifeBarCreator:LifeBarCreator = new LifeBarCreator(super.parent,super.groupContainer);
         lifeBarCreator.create(entity,"scenes/virusHunter/shared/lifeBar.swf",new Point(0,Edge(entity.get(Edge)).rectangle.top - 20));
         _loading--;
         if(_loading == 0)
         {
            allShipsLoaded();
         }
      }
      
      private function allShipsLoaded() : void
      {
         _loadedCallback();
         _enemyCreator.target = super.shellApi.player.get(Spatial);
         super.parent.addSystem(new EnemySpawnSystem(_enemyCreator),114);
         super.parent.addSystem(new VirusSystem(_enemyCreator),10);
         super.parent.addSystem(new RedBloodCellSystem(_enemyCreator),10);
         super.parent.addSystem(new BacteriaSystem(_enemyCreator),10);
         super.parent.addSystem(new EvoVirusSystem(_enemyCreator),10);
         super.parent.addSystem(new WhiteBloodCellSystem(_enemyCreator),10);
      }
      
      private function sceneReady(scene:Group) : void
      {
         var hud:Hud = super.getGroupById("hud") as Hud;
         hud.ready.addOnce(hudReady);
      }
      
      private function hudReady(hud:Hud) : void
      {
         var actionButton:Entity = hud.createActionButton();
         var weaponInputMapSystem:WeaponInputMapSystem = _targetGroup.getSystem(WeaponInputMapSystem) as WeaponInputMapSystem;
         weaponInputMapSystem.actionButtonInteraction = actionButton.get(Interaction);
      }
      
      public function createWhiteBloodCellSwarm(target:Spatial) : void
      {
         var spawn:EnemySpawn = createOffscreenSpawn("whiteBloodCell",12,0.1,300,300,0,target);
         spawn.enemyDamage = 0;
      }
      
      public function whiteBloodCellExit() : void
      {
         var node:WhiteBloodCellMotionNode = null;
         var randomPosition:Point = null;
         var sleep:Sleep = null;
         var nodeList:NodeList = _systemManager.getNodeList(WhiteBloodCellMotionNode);
         var distanceFromEdge:Number = 1000;
         node = nodeList.head;
         while(node)
         {
            node.whiteBloodCell.state = "exit";
            randomPosition = GeomUtils.getRandomPositionOutside(-distanceFromEdge,-distanceFromEdge,super.shellApi.viewportWidth + distanceFromEdge,super.shellApi.viewportHeight + distanceFromEdge);
            node.target.target = new Spatial(randomPosition.x,randomPosition.y);
            sleep = node.entity.get(Sleep);
            sleep.ignoreOffscreenSleep = false;
            node = node.next;
         }
      }
      
      public function addDamageFactor(entity:Entity, type:String, factor:Number = 1, maxDamage:Number = 1, damageCooldown:Number = 0.5) : DamageTarget
      {
         var damageTarget:DamageTarget = entity.get(DamageTarget);
         if(damageTarget == null)
         {
            damageTarget = new DamageTarget();
            entity.add(damageTarget);
            damageTarget.maxDamage = maxDamage;
            damageTarget.cooldown = damageCooldown;
         }
         if(damageTarget.damageFactor == null)
         {
            damageTarget.damageFactor = new Dictionary();
         }
         damageTarget.damageFactor[type] = factor;
         return damageTarget;
      }
      
      public function addSpawn(entity:Entity, type:String, max:Number, createRange:Point, minVelocity:Point, maxVelocity:Point, rate:Number = 0.5, targetOffset:Number = 0) : EnemySpawn
      {
         var spawn:EnemySpawn = new EnemySpawn(type,rate);
         spawn.distanceFromAreaEdge = 100;
         spawn.max = max;
         spawn.createRange = createRange;
         spawn.minInitialVelocity = minVelocity;
         spawn.maxInitialVelocity = maxVelocity;
         spawn.targetOffset = targetOffset;
         entity.add(spawn);
         return spawn;
      }
      
      public function createOffscreenSpawn(type:String, max:Number, rate:Number = 0.5, minVelocity:* = 40, maxVelocity:* = 140, targetOffset:Number = 0, target:Spatial = null) : EnemySpawn
      {
         if(target == null)
         {
            target = super.shellApi.player.get(Spatial);
         }
         var entity:Entity = new Entity();
         entity.add(new Id(type));
         var spawn:EnemySpawn = new EnemySpawn(type,rate,new Rectangle(0,0,super.shellApi.viewportWidth,super.shellApi.viewportHeight),target);
         spawn.distanceFromAreaEdge = 100;
         spawn.max = max;
         spawn.minInitialVelocity = minVelocity;
         spawn.maxInitialVelocity = maxVelocity;
         spawn.targetOffset = targetOffset;
         entity.add(spawn);
         var spatial:Spatial = entity.get(Spatial);
         if(spatial == null)
         {
            spatial = new Spatial();
            entity.add(spatial);
         }
         super.parent.addEntity(entity);
         return spawn;
      }
      
      public function updateOffscreenSpawn(type:Class, max:Number, rate:Number = 0.5) : void
      {
         var entity:Entity = super.parent.getEntityById(String(type));
         var spawn:EnemySpawn = entity.get(EnemySpawn);
         spawn.rate = rate;
         spawn.max = max;
      }
      
      public function removeWeapon(ship:Entity, type:String) : void
      {
         var damageTarget:DamageTarget = null;
         var motionControlBase:MotionControlBase = null;
         var motion:Motion = null;
         var emitter:ShipExhaust = null;
         var displayObject:DisplayObjectContainer = Display(ship.get(Display)).displayObject;
         var weaponEntity:Entity = super.parent.getEntityById(type,ship);
         if(ship.get(Player))
         {
            if(shellApi.getUserField("activeWeapon",shellApi.island) == type)
            {
               shellApi.setUserField("activeWeapon","basicGun",shellApi.island);
            }
         }
         switch(type)
         {
            case "basicGun":
            case "scalpel":
            case "shock":
            case "goo":
               super.removeEntity(weaponEntity,true);
               break;
            case "shield":
               displayObject["noShield"].alpha = 1;
               damageTarget = ship.get(DamageTarget);
               damageTarget.maxDamage *= 0.5;
               damageTarget.damage *= 0.5;
               break;
            case "antiGrav":
               displayObject["reactor"].visible = false;
               motionControlBase = ship.get(MotionControlBase);
               motionControlBase.acceleration = 900;
               motion = ship.get(Motion);
               motion.maxVelocity = new Point(300,300);
               super.parent.removeEntity(super.parent.getEntityById("exhaust"));
               if(PerformanceUtils.qualityLevel > 50)
               {
                  emitter = new ShipExhaust();
                  emitter.init(false);
                  EmitterCreator.create(super.parent,_shipExhaustContainer,emitter,0,0,ship,"exhaust",ship.get(Spatial));
               }
         }
      }
      
      public function addWeapon(ship:Entity, type:String, makeActive:Boolean = false) : Entity
      {
         var weaponEntity:Entity = null;
         var timelineEntity:* = null;
         var gunLevel:Number = NaN;
         var melee:Melee = null;
         var damageTarget:DamageTarget = null;
         var motionControlBase:MotionControlBase = null;
         var motion:Motion = null;
         var emitter:ShipExhaust = null;
         var weapon:Weapon = new Weapon();
         weapon.type = type;
         var displayObject:DisplayObjectContainer = Display(ship.get(Display)).displayObject;
         var tween:Tween = ship.get(Tween);
         switch(type)
         {
            case "basicGun":
               weapon.offsetX = 100;
               weapon.offsetY = -10;
               weapon.selectionRotation = 270;
               weapon.gunBarrels = 2;
               weapon.gunBarrelSeparation = 20;
               weaponEntity = _shipCreator.addWeapon(ship,weapon,displayObject[weapon.type],super.shellApi.inputEntity.get(Spatial),makeActive);
               gunLevel = shellApi.getUserField("gunLevel",shellApi.island) as Number;
               if(ship.get(Player) && !DataUtils.isNull(gunLevel))
               {
                  _shipCreator.changeGunLevel(ship,gunLevel,true);
               }
               else
               {
                  _shipCreator.changeGunLevel(ship,0,true);
               }
               TimelineUtils.convertClip(displayObject[weapon.type].body,_targetGroup,weaponEntity);
               break;
            case "scalpel":
               weapon.offsetX = 100;
               weapon.offsetY = 0;
               weapon.minimumShotInterval = 0.05;
               weapon.damage = 4;
               weapon.selectionRotation = 90;
               weaponEntity = _shipCreator.addWeapon(ship,weapon,displayObject[weapon.type],super.shellApi.inputEntity.get(Spatial),makeActive);
               break;
            case "shock":
               weapon.offsetX = 100;
               weapon.offsetY = 0;
               weapon.minimumShotInterval = 0.2;
               weapon.damage = 0.25;
               weapon.selectionRotation = 0;
               weaponEntity = _shipCreator.addWeapon(ship,weapon,displayObject[weapon.type],super.shellApi.inputEntity.get(Spatial),makeActive);
               melee = weaponEntity.get(Melee);
               melee.alwaysOn = false;
               melee.active = false;
               TimelineUtils.convertClip(displayObject[weapon.type].body,_targetGroup,weaponEntity);
               break;
            case "goo":
               weapon = new Weapon();
               weapon.offsetX = 100;
               weapon.offsetY = 0;
               weapon.type = "goo";
               weapon.projectileLifespan = 0.7;
               weapon.projectileColor = 65280;
               weapon.minimumShotInterval = 0.07;
               weapon.damage = 0.005;
               weapon.velocity = 350;
               weapon.selectionRotation = 180;
               weaponEntity = _shipCreator.addWeapon(ship,weapon,displayObject[weapon.type],super.shellApi.inputEntity.get(Spatial),makeActive);
               TimelineUtils.convertClip(displayObject[weapon.type].body,_targetGroup,weaponEntity);
               break;
            case "shield":
               displayObject["noShield"].alpha = 1;
               damageTarget = ship.get(DamageTarget);
               damageTarget.maxDamage *= 2;
               tween.to(displayObject["noShield"],2,{"alpha":0});
               break;
            case "antiGrav":
               tween.to(displayObject["reactor"],2,{"alpha":1});
               motionControlBase = ship.get(MotionControlBase);
               motionControlBase.acceleration = 1200;
               motion = ship.get(Motion);
               motion.maxVelocity = new Point(400,400);
               if(PerformanceUtils.qualityLevel > 50)
               {
                  super.parent.removeEntity(super.parent.getEntityById("exhaust"));
                  emitter = new ShipExhaust();
                  emitter.init(true);
                  EmitterCreator.create(super.parent,_shipExhaustContainer,emitter,0,0,ship,"exhaust",ship.get(Spatial));
               }
         }
         return weaponEntity;
      }
      
      private function addWeapons(ship:Entity, activeType:String = null) : void
      {
         var scalpel:Entity = null;
         var audio:Audio = null;
         var emitter:ShipExhaust = null;
         var motionControlBase:MotionControlBase = null;
         var motion:Motion = null;
         var damageTarget:DamageTarget = null;
         var displayObject:DisplayObjectContainer = Display(ship.get(Display)).displayObject;
         var gunActive:Boolean = false;
         var scalpelActive:Boolean = false;
         var shockActive:Boolean = false;
         var gooActive:Boolean = false;
         switch(activeType)
         {
            case "scalpel":
               scalpelActive = true;
               break;
            case "shock":
               shockActive = true;
               break;
            case "goo":
               gooActive = true;
               break;
            default:
               gunActive = true;
         }
         addWeapon(ship,"basicGun",gunActive);
         if(super.shellApi.checkEvent("got_scalpel"))
         {
            scalpel = addWeapon(ship,"scalpel",scalpelActive);
            if(scalpelActive)
            {
               audio = scalpel.get(Audio);
               audio.playCurrentAction("weaponFire");
            }
         }
         else
         {
            displayObject["scalpel"].visible = false;
         }
         if(super.shellApi.checkEvent("got_shock"))
         {
            addWeapon(ship,"shock",shockActive);
         }
         else
         {
            displayObject["shock"].visible = false;
         }
         if(super.shellApi.checkEvent("got_goo"))
         {
            addWeapon(ship,"goo",gooActive);
         }
         else
         {
            displayObject["goo"].visible = false;
         }
         if(PerformanceUtils.qualityLevel > 50)
         {
            emitter = new ShipExhaust();
            emitter.init(super.shellApi.checkEvent("got_antiGrav"));
            EmitterCreator.create(super.parent,_shipExhaustContainer,emitter,0,0,ship,"exhaust",ship.get(Spatial));
         }
         if(super.shellApi.checkEvent("got_antiGrav"))
         {
            addWeapon(ship,"antiGrav");
         }
         else
         {
            displayObject["reactor"].alpha = false;
            motionControlBase = ship.get(MotionControlBase);
            motionControlBase.acceleration = 900;
            motion = ship.get(Motion);
            motion.maxVelocity = new Point(300,300);
         }
         if(super.shellApi.checkEvent("got_shield"))
         {
            addWeapon(ship,"shield");
         }
         else
         {
            damageTarget = ship.get(DamageTarget);
            damageTarget.maxDamage *= 0.5;
         }
      }
      
      public function createSceneWeaponTargets(container:DisplayObjectContainer) : void
      {
         var target:MovieClip = null;
         var n:Number = NaN;
         var total:Number = container.numChildren;
         var collisionGroup:CollisionGroup = super.getGroupById("collisionGroup") as CollisionGroup;
         for(n = total - 1; n >= 0; )
         {
            target = container.getChildAt(n) as MovieClip;
            if(target is MovieClip)
            {
               if(target.name.toLowerCase().indexOf("target") > -1)
               {
                  addSceneWeaponTarget(target,collisionGroup.allHitData[target.name]);
               }
            }
            n--;
         }
      }
      
      private function addSceneWeaponTarget(target:MovieClip, hitData:HitData) : void
      {
         var component:HitDataComponent = null;
         var weapons:XMLList = null;
         var weapon:XML = null;
         var n:uint = 0;
         var entity:Entity = new Entity();
         var damageTarget:DamageTarget = new DamageTarget();
         entity.add(damageTarget);
         entity.add(new MovieClipHit("enemyHit","shipMelee"));
         entity.add(new Spatial());
         entity.add(new Display(target));
         entity.add(new Id(target.name));
         entity.add(new Sleep());
         entity.add(new SceneWeaponTarget());
         if(hitData != null)
         {
            component = hitData.components["weaponTarget"];
            if(component)
            {
               damageTarget.damageFactor = new Dictionary();
               damageTarget.maxDamage = DataUtils.getNumber(component.xml.maxDamage.toString());
               weapons = component.xml.vulnerable.weapon;
               for(n = 0; n < weapons.length(); )
               {
                  weapon = weapons[n] as XML;
                  damageTarget.damageFactor[DataUtils.getString(weapon.type.toString())] = DataUtils.getNumber(weapon.factor.toString());
                  n++;
               }
            }
            super.parent.addEntity(entity);
         }
      }
      
      public function get gameState() : GameState
      {
         return _gameState;
      }
      
      public function get enemyCreator() : EnemyCreator
      {
         return _enemyCreator;
      }
      
      public function get shipCreator() : ShipCreator
      {
         return _shipCreator;
      }
      
      public function get entityPool() : EntityPool
      {
         return _entityPool;
      }
      
      public function get shipExhaustContainer() : DisplayObjectContainer
      {
         return _shipExhaustContainer;
      }
   }
}

