package game.scenes.virusHunter.shared.creators
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.EntityType;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.group.Group;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.components.Emitter;
   import game.components.audio.HitAudio;
   import game.components.entity.Parent;
   import game.components.entity.Sleep;
   import game.components.hit.Hazard;
   import game.components.hit.MovieClipHit;
   import game.components.motion.Edge;
   import game.components.motion.FollowTarget;
   import game.components.motion.MotionControlBase;
   import game.components.motion.MotionTarget;
   import game.components.motion.RotateControl;
   import game.components.motion.TargetEntity;
   import game.components.motion.TargetSpatial;
   import game.components.timeline.Timeline;
   import game.creators.entity.EmitterCreator;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.data.sound.SoundData;
   import game.managers.EntityPool;
   import game.particles.emitter.Burst;
   import game.scene.template.AudioGroup;
   import game.scenes.virusHunter.shared.components.Bacteria;
   import game.scenes.virusHunter.shared.components.DamageTarget;
   import game.scenes.virusHunter.shared.components.EnemyEye;
   import game.scenes.virusHunter.shared.components.EnemyGroup;
   import game.scenes.virusHunter.shared.components.EnemySpawn;
   import game.scenes.virusHunter.shared.components.EvoVirus;
   import game.scenes.virusHunter.shared.components.RedBloodCell;
   import game.scenes.virusHunter.shared.components.Virus;
   import game.scenes.virusHunter.shared.components.Weapon;
   import game.scenes.virusHunter.shared.components.WeaponControl;
   import game.scenes.virusHunter.shared.components.WeaponSlots;
   import game.scenes.virusHunter.shared.components.WhiteBloodCell;
   import game.scenes.virusHunter.shared.data.EnemyData;
   import game.scenes.virusHunter.shipDemo.components.OverlordEnemy;
   import game.scenes.virusHunter.shipDemo.components.PointValue;
   import game.scenes.virusHunter.shipDemo.components.SeekerEnemy;
   import game.scenes.virusHunter.shipDemo.components.ShooterEnemy;
   import game.scenes.virusHunter.shipDemo.components.SnakeEnemy;
   import game.scenes.virusHunter.shipDemo.components.SpinnerEnemy;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import game.util.Utils;
   
   public class EnemyCreator
   {
      
      public var target:Spatial;
      
      public var allEnemyData:Dictionary;
      
      private var _pool:EntityPool;
      
      private var _group:Group;
      
      private var _container:DisplayObjectContainer;
      
      private var _total:Dictionary;
      
      private var _audioGroup:AudioGroup;
      
      private var _pickupCreator:PickupCreator;
      
      public function EnemyCreator(pool:EntityPool, group:Group, container:DisplayObjectContainer, audioGroup:AudioGroup = null)
      {
         super();
         _pool = pool;
         _group = group;
         _container = container;
         _audioGroup = audioGroup;
         _total = new Dictionary();
         _pickupCreator = new PickupCreator(group,container);
      }
      
      public function createFromData(enemyData:EnemyData, x:Number, y:Number, randomPosition:Point, parent:Entity = null, childNumber:int = 0) : Entity
      {
         var motion:Motion = null;
         var spatial:Spatial = null;
         var sleep:Sleep = null;
         var hit:MovieClipHit = null;
         var typeComponent:* = undefined;
         var damageTarget:DamageTarget = null;
         var hazard:Hazard = null;
         var velocity:* = null;
         var ikSegment:* = null;
         var ikControl:* = null;
         var parentIkSegment:* = null;
         var weapon:Weapon = null;
         var motionControlBase:MotionControlBase = null;
         var rotateControl:RotateControl = null;
         var waveMotionData:WaveMotionData = null;
         var easeRates:Array = null;
         var parentSnake:SnakeEnemy = null;
         var pickupType:String = null;
         var playerDamageTarget:DamageTarget = null;
         var weaponSlots:WeaponSlots = null;
         var gun:Weapon = null;
         var entity:Entity = _pool.request(enemyData.type);
         var init:Boolean = false;
         if(!_total[enemyData.type])
         {
            _total[enemyData.type] = 0;
         }
         _total[enemyData.type]++;
         hit = new MovieClipHit("enemyHit","ship","shipMelee");
         var aimTarget:Spatial = this.target;
         if(parent)
         {
            aimTarget = parent.get(Spatial);
         }
         if(entity == null)
         {
            init = true;
            entity = new Entity();
            motion = new Motion();
            motion.friction = new Point(enemyData.friction,enemyData.friction);
            motion.minVelocity = new Point(0,0);
            motion.maxVelocity = new Point(enemyData.maxVelocity,enemyData.maxVelocity);
            sleep = new Sleep();
            sleep.useEdgeForBounds = true;
            sleep.ignoreOffscreenSleep = enemyData.ignoreOffscreenSleep;
            spatial = new Spatial();
            spatial.scale = enemyData.scale;
            hazard = new Hazard();
            damageTarget = new DamageTarget();
            damageTarget.damageFactor = new Dictionary();
            damageTarget.damageFactor["basicGun"] = 1;
            damageTarget.damageFactor["scalpel"] = 1;
            damageTarget.hitParticleColor1 = 54337279;
            damageTarget.hitParticleColor2 = 4294967295;
            damageTarget.hitParticleVelocity = 0.8;
            _group.shellApi.loadFile(_group.shellApi.assetPrefix + enemyData.asset,assetLoaded,entity,_container);
            entity.add(spatial);
            entity.add(new Id(enemyData.type + enemyData.level));
            entity.add(new Audio());
            entity.add(new AudioRange(600,0.01,1));
            entity.add(new HitAudio());
            if(_audioGroup)
            {
               _audioGroup.addAudioToEntity(entity);
            }
            entity.add(sleep);
            entity.add(motion);
            entity.add(new Edge(200,200,200,200));
            entity.add(damageTarget);
            entity.add(new EntityType(enemyData.type));
            entity.add(hit);
            entity.add(hazard);
            entity.add(new PointValue(enemyData.value));
            if(enemyData.followTarget)
            {
               motionControlBase = new MotionControlBase();
               motionControlBase.acceleration = enemyData.acceleration;
               motionControlBase.freeMovement = true;
               motionControlBase.accelerate = true;
               entity.add(motionControlBase);
               entity.add(new MotionTarget());
               entity.add(new TargetEntity(0,0,aimTarget,false));
            }
            if(enemyData.faceTarget)
            {
               entity.add(new TargetSpatial(aimTarget));
               rotateControl = new RotateControl();
               rotateControl.origin = spatial;
               rotateControl.ease = enemyData.rotationEasing;
               entity.add(rotateControl);
            }
            _group.addEntity(entity);
         }
         else
         {
            motion = entity.get(Motion);
            sleep = entity.get(Sleep);
            sleep.sleeping = false;
            entity.ignoreGroupPause = false;
            sleep.ignoreOffscreenSleep = enemyData.ignoreOffscreenSleep;
            spatial = entity.get(Spatial);
            entity.add(hit);
            hazard = entity.get(Hazard);
            if(!hazard)
            {
               hazard = new Hazard();
               entity.add(hazard);
            }
            damageTarget = entity.get(DamageTarget);
            damageTarget.damage = 0;
            damageTarget.isTriggered = false;
            damageTarget.isHit = false;
         }
         spatial.x = x;
         spatial.y = y;
         damageTarget.maxDamage = enemyData.maxDamage;
         hazard.damage = enemyData.impactDamage;
         switch(enemyData.type)
         {
            case "virus":
               typeComponent = new Virus();
               Virus(typeComponent).alwaysAquire = true;
               break;
            case "evoVirus":
               typeComponent = new EvoVirus();
               EvoVirus(typeComponent).alwaysAquire = true;
               break;
            case "overlord":
               typeComponent = new OverlordEnemy();
               if(enemyData.level == 4 && init)
               {
                  typeComponent.state = typeComponent.ATTACK;
                  typeComponent.attackDistance = enemyData.attackDistance;
                  weapon = new Weapon();
                  weapon.offsetX = 175 * (-enemyData.scale * 0.5);
                  weapon.offsetY = -40 * enemyData.scale;
                  weapon.type = "enemyGun";
                  weapon.projectileLifespan = 6;
                  weapon.projectileColor = 16711680;
                  weapon.minimumShotInterval = 1;
                  weapon.damage = enemyData.projectileDamage;
                  weapon.velocity = 200;
                  weapon.gunBarrels = 6;
                  weapon.projectileSize = 8;
                  weapon.gunBarrelAngleSeparation = 60;
                  addWeapon(entity,weapon);
                  hit.shapeHit = true;
               }
               break;
            case "seekerWave":
               waveMotionData = new WaveMotionData();
               waveMotionData.magnitude = 50;
               waveMotionData.rate = 0.05;
               if(parent == null)
               {
                  waveMotionData.radians = 0;
               }
               else
               {
                  waveMotionData.radians = 0.75 * (childNumber + 1);
               }
               MotionUtils.addWaveMotion(entity,waveMotionData);
            case "seekerLine":
            case "seeker":
               typeComponent = new SeekerEnemy();
               typeComponent.lifetime = enemyData.lifetime;
               if(randomPosition.x < 0 || randomPosition.x > _group.shellApi.camera.viewportWidth)
               {
                  if(parent == null)
                  {
                     spatial.y = -_group.shellApi.camera.y + Utils.randInRange(-150,150);
                  }
                  else
                  {
                     spatial.y = parent.get(Spatial).y;
                  }
                  if(randomPosition.x < 0)
                  {
                     motion.velocity.x = enemyData.maxVelocity;
                  }
                  else
                  {
                     motion.velocity.x = -enemyData.maxVelocity;
                  }
                  if(enemyData.type == "seekerWave")
                  {
                     waveMotionData.property = "y";
                  }
               }
               else
               {
                  if(parent == null)
                  {
                     spatial.x = -_group.shellApi.camera.x + Utils.randInRange(-150,150);
                  }
                  else
                  {
                     spatial.x = parent.get(Spatial).x;
                  }
                  if(randomPosition.y < 0)
                  {
                     motion.velocity.y = enemyData.maxVelocity;
                  }
                  else
                  {
                     motion.velocity.y = -enemyData.maxVelocity;
                  }
                  if(enemyData.type == "seekerWave")
                  {
                     waveMotionData.property = "x";
                  }
               }
               break;
            case "shooter":
               typeComponent = new ShooterEnemy();
               typeComponent.attackDistance = enemyData.attackDistance;
               typeComponent.baseAcceleration = enemyData.acceleration;
               typeComponent.baseMaxVelocity = enemyData.maxVelocity;
               weapon = new Weapon();
               weapon.offsetX = 175 * (enemyData.scale * 0.5);
               weapon.offsetY = -40 * enemyData.scale;
               weapon.type = "enemyGun";
               weapon.projectileLifespan = 3;
               weapon.projectileColor = 16763904;
               weapon.minimumShotInterval = 0.25 * (7 - enemyData.level);
               weapon.damage = enemyData.projectileDamage;
               weapon.velocity = 200;
               weapon.gunBarrels = 2;
               weapon.gunBarrelSeparation = 80 * enemyData.scale;
               addWeapon(entity,weapon);
               break;
            case "snake":
               typeComponent = new SnakeEnemy();
               typeComponent.state = "aquire";
               break;
            case "snakeSegment":
            case "snakeTail":
               typeComponent = new SnakeEnemy();
               typeComponent.state = "aquire";
               easeRates = [0.04,0.036,0.03,0.023];
               if(init)
               {
                  entity.add(new FollowTarget(parent.get(Spatial),easeRates[enemyData.level - 1],false));
                  if(enemyData.level == 4 && enemyData.type == "snakeTail")
                  {
                     typeComponent.state = typeComponent.ATTACK;
                     typeComponent.attackDistance = enemyData.attackDistance;
                     weapon = new Weapon();
                     weapon.offsetX = 175 * (-enemyData.scale * 0.5);
                     weapon.offsetY = -40 * enemyData.scale;
                     weapon.type = "enemyGun";
                     weapon.projectileLifespan = 6;
                     weapon.projectileColor = 16711680;
                     weapon.minimumShotInterval = 6 - enemyData.level;
                     weapon.damage = enemyData.projectileDamage;
                     weapon.velocity = 200;
                     weapon.gunBarrels = 6;
                     weapon.projectileSize = 8;
                     weapon.gunBarrelAngleSeparation = 60;
                     addWeapon(entity,weapon);
                     entity.add(new TargetEntity(0,0,aimTarget,false));
                  }
               }
               parentSnake = parent.get(SnakeEnemy);
               parentSnake.next = entity;
               break;
            case "spinner":
               typeComponent = new SpinnerEnemy();
               typeComponent.attackDistance = enemyData.attackDistance;
               typeComponent.baseAcceleration = enemyData.acceleration;
               typeComponent.baseMaxVelocity = enemyData.maxVelocity;
               motion.rotationMaxVelocity = 400;
               motion.rotationFriction = 100;
               break;
            case "whiteBloodCell":
               typeComponent = new WhiteBloodCell();
               WhiteBloodCell(typeComponent).alwaysAquire = true;
         }
         entity.add(typeComponent);
         if(parent == null && enemyData.children > 0)
         {
            pickupType = "upgrade";
            playerDamageTarget = _group.shellApi.player.get(DamageTarget);
            weaponSlots = _group.shellApi.player.get(WeaponSlots);
            gun = Entity(weaponSlots.slots["basicGun"]).get(Weapon);
            if(playerDamageTarget.damage > playerDamageTarget.maxDamage * 0.5 || Math.random() > 0.7)
            {
               pickupType = "health";
            }
            else if(gun.level == gun.maxLevel || Math.random() > 0.85)
            {
               pickupType = "bomb";
            }
            entity.add(new EnemyGroup(enemyData.children + 1,pickupType));
            addChildEnemies(entity,enemyData.children,enemyData,x,y,randomPosition);
         }
         else if(parent)
         {
            entity.add(parent.get(EnemyGroup));
         }
         _audioGroup.addAudioToEntity(entity,"enemy");
         return entity;
      }
      
      public function addEnemyEye(parent:Entity, eyeDisplay:MovieClip, follow:Boolean = true) : void
      {
         var entity:Entity = null;
         var rotateControl:RotateControl = null;
         if(parent && eyeDisplay)
         {
            entity = new Entity();
            entity.add(new Spatial(0,0));
            entity.add(new Display(eyeDisplay.pupil));
            entity.add(new EnemyEye());
            entity.add(parent.get(DamageTarget));
            entity.add(new Id("enemyEye"));
            if(follow)
            {
               entity.add(new TargetSpatial(this.target));
               rotateControl = new RotateControl();
               rotateControl.origin = parent.get(Spatial);
               rotateControl.targetInLocal = false;
               rotateControl.ease = 0.2;
               entity.add(rotateControl);
            }
            EntityUtils.addParentChild(entity,parent);
            _group.addEntity(entity);
         }
      }
      
      public function addChildEnemies(parent:Entity, total:Number, enemyData:EnemyData, x:Number, y:Number, randomPosition:Point) : void
      {
         var childX:Number = NaN;
         var childY:Number = NaN;
         var childEnemyData:EnemyData = null;
         var type:String = null;
         var n:uint = 0;
         var previous:Entity = parent;
         for(n = 0; n < total; )
         {
            switch(enemyData.type)
            {
               case "seekerLine":
               case "seekerWave":
                  if(randomPosition.x < 0 || randomPosition.x > _group.shellApi.camera.viewportWidth)
                  {
                     if(randomPosition.x > 0)
                     {
                        childX = x + 80 * (n + 1);
                     }
                     else
                     {
                        childX = x - 80 * (n + 1);
                     }
                  }
                  else if(randomPosition.y > 0)
                  {
                     childY = y + 80 * (n + 1);
                  }
                  else
                  {
                     childY = y - 80 * (n + 1);
                  }
                  createFromData(enemyData,childX,childY,randomPosition,parent,n);
                  break;
               case "snake":
                  childX = x;
                  childY = y;
                  if(n == total - 1)
                  {
                     type = "snakeTail";
                  }
                  else
                  {
                     type = "snakeSegment";
                  }
                  childEnemyData = allEnemyData[type][enemyData.level];
                  previous = createFromData(childEnemyData,childX,childY,randomPosition,previous,n);
            }
            n++;
         }
      }
      
      public function create(type:String, asset:String, x:Number, y:Number, minVelocity:* = null, maxVelocity:* = null, targetOffset:Number = 0, ignoreOffscreenSleep:Boolean = false, alwaysAquire:Boolean = false, aimTarget:Spatial = null, damage:Number = NaN) : Entity
      {
         var motion:Motion = null;
         var spatial:Spatial = null;
         var sleep:Sleep = null;
         var hit:MovieClipHit = null;
         var typeComponent:* = undefined;
         var entity:Entity = null;
         var damageTarget:DamageTarget = null;
         var hazard:Hazard = null;
         var velocity:Point = null;
         var timeline:Timeline = null;
         var randomVelocity:Number = NaN;
         var dx:Number = NaN;
         var dy:Number = NaN;
         var angle:Number = NaN;
         var virus:Virus = null;
         var evoVirus:EvoVirus = null;
         var whiteBloodCell:WhiteBloodCell = null;
         var init:Boolean = false;
         if(type != "virus" || type != "evoVirus")
         {
            entity = _pool.request(type);
         }
         if(!_total[type])
         {
            _total[type] = 0;
         }
         _total[type]++;
         if(aimTarget == null)
         {
            aimTarget = this.target;
         }
         if(entity == null)
         {
            init = true;
            entity = new Entity();
            hit = new MovieClipHit("enemyHit","ship","shipMelee");
            motion = new Motion();
            sleep = new Sleep();
            sleep.useEdgeForBounds = true;
            sleep.ignoreOffscreenSleep = ignoreOffscreenSleep;
            spatial = new Spatial();
            hazard = new Hazard();
            damageTarget = new DamageTarget();
            damageTarget.damageFactor = new Dictionary();
            damageTarget.damageFactor["basicGun"] = 1;
            damageTarget.damageFactor["scalpel"] = 1;
            entity.add(spatial);
            entity.add(new Id(type));
            entity.add(sleep);
            entity.add(motion);
            entity.add(new Edge(200,200,200,200));
            entity.add(new Audio());
            entity.add(new AudioRange(600,0.01,1));
            entity.add(new HitAudio());
            if(_audioGroup)
            {
               _audioGroup.addAudioToEntity(entity);
            }
            entity.add(damageTarget);
            entity.add(new EntityType(type));
            entity.add(hit);
            entity.add(hazard);
            _group.addEntity(entity);
         }
         else
         {
            motion = entity.get(Motion);
            sleep = entity.get(Sleep);
            sleep.sleeping = false;
            entity.ignoreGroupPause = false;
            sleep.ignoreOffscreenSleep = ignoreOffscreenSleep;
            spatial = entity.get(Spatial);
            hit = entity.get(MovieClipHit);
            if(hit)
            {
               hit.isHit = false;
               hit._colliderId = null;
            }
            else
            {
               hit = new MovieClipHit("enemyHit","ship","shipMelee");
               entity.add(hit);
            }
            timeline = entity.get(Timeline);
            if(timeline)
            {
               timeline.gotoAndPlay("idle");
            }
            hazard = entity.get(Hazard);
            damageTarget = entity.get(DamageTarget);
            damageTarget.damage = 0;
            damageTarget.isTriggered = false;
            damageTarget.isHit = false;
         }
         velocity = new Point(0,0);
         if(minVelocity is Point && maxVelocity is Point)
         {
            velocity.x = Utils.randInRange(minVelocity.x,maxVelocity.x);
            velocity.y = Utils.randInRange(minVelocity.y,maxVelocity.y);
         }
         else
         {
            randomVelocity = Utils.randInRange(minVelocity,maxVelocity);
            dx = aimTarget.x - x;
            dy = aimTarget.y - y;
            angle = Math.atan2(dy,dx) + (targetOffset - Math.random() * (targetOffset * 2));
            spatial.rotation = angle * (180 / 3.141592653589793);
            velocity.x = Math.cos(angle) * randomVelocity;
            velocity.y = Math.sin(angle) * randomVelocity;
         }
         spatial.x = x;
         spatial.y = y;
         motion.velocity = velocity.clone();
         switch(type)
         {
            case "virus":
               damageTarget.maxDamage = 1;
               hazard.damage = 0.2;
               virus = new Virus();
               virus.state = "seek";
               virus.alwaysAquire = alwaysAquire;
               entity.add(virus);
               if(asset == null)
               {
                  asset = "scenes/virusHunter/shared/virus.swf";
               }
               break;
            case "evoVirus":
               damageTarget.maxDamage = 4;
               hazard.damage = 0.5;
               evoVirus = new EvoVirus();
               evoVirus.state = "seek";
               evoVirus.alwaysAquire = alwaysAquire;
               entity.add(evoVirus);
               if(asset == null)
               {
                  asset = "scenes/virusHunter/shared/evoVirus.swf";
               }
               break;
            case "redBloodCell":
               damageTarget.maxDamage = 1;
               damageTarget.reactToInvulnerableWeapons = false;
               damageTarget.hitParticleColor1 = 858980352;
               damageTarget.hitParticleColor2 = 4294901760;
               hazard.damage = 0;
               createRedBloodCell(entity,init);
               if(asset == null)
               {
                  asset = "scenes/virusHunter/shared/redBloodCell.swf";
               }
               break;
            case "bacteria":
               damageTarget.maxDamage = 1;
               hazard.damage = 0;
               createBacteria(entity,init);
               if(asset == null)
               {
                  asset = "scenes/virusHunter/shared/bacteria.swf";
               }
               break;
            case "whiteBloodCell":
               damageTarget.maxDamage = 3;
               if(isNaN(damage))
               {
                  damage = 0.2;
               }
               hazard.damage = damage;
               whiteBloodCell = new WhiteBloodCell();
               whiteBloodCell.state = "seek";
               whiteBloodCell.alwaysAquire = alwaysAquire;
               if(randomVelocity)
               {
                  whiteBloodCell.aquireVelocity = randomVelocity;
               }
               entity.add(whiteBloodCell);
               if(asset == null)
               {
                  asset = "scenes/virusHunter/shared/whiteBloodCell.swf";
               }
         }
         if(init)
         {
            entity.add(new TargetSpatial(aimTarget));
            _group.shellApi.loadFile(_group.shellApi.assetPrefix + asset,assetLoaded,entity,_container);
         }
         return entity;
      }
      
      public function createRedBloodCell(entity:Entity, init:Boolean) : void
      {
         var motion:Motion = entity.get(Motion);
         var spatial:Spatial = entity.get(Spatial);
         var redBloodCell:RedBloodCell = new RedBloodCell();
         redBloodCell.angle = Math.random() * 2 * 3.141592653589793;
         redBloodCell.turnSpeed = Math.random() * 0.1 + 0.05;
         redBloodCell.radius = 4;
         redBloodCell.state = "seek";
         motion.rotationVelocity = Math.random() * 200 - 100;
         entity.add(redBloodCell);
         spatial.rotation = Math.random() * 360;
         spatial.scaleX = spatial.scaleY = Math.random() * 0.25 + 0.75;
      }
      
      public function createBacteria(entity:Entity, init:Boolean) : void
      {
         var motion:Motion = entity.get(Motion);
         var spatial:Spatial = entity.get(Spatial);
         var bacteria:Bacteria = new Bacteria();
         bacteria.state = "seek";
         motion.rotationVelocity = Math.random() * 200 - 100;
         entity.add(bacteria);
         spatial.rotation = Math.random() * 360;
         spatial.scaleX = spatial.scaleY = Math.random() * 0.25 + 0.75;
      }
      
      public function addWeapon(enemy:Entity, weapon:Weapon, displayObject:DisplayObjectContainer = null, aimTarget:Spatial = null) : Entity
      {
         var rotateControl:RotateControl = null;
         var entity:Entity = new Entity();
         var spatial:Spatial = enemy.get(Spatial);
         var display:Display = new Display();
         display.isStatic = true;
         if(aimTarget)
         {
            rotateControl = new RotateControl();
            rotateControl.origin = enemy.get(Spatial);
            rotateControl.targetInLocal = true;
            rotateControl.ease = 0.2;
            entity.add(rotateControl);
            entity.add(new TargetSpatial(aimTarget));
            display.displayObject = displayObject;
            display.isStatic = false;
            spatial = new Spatial(0,0);
         }
         entity.add(display);
         entity.add(weapon);
         entity.add(new EntityType(weapon.type));
         entity.add(spatial);
         entity.add(new WeaponControl());
         entity.add(new Id(weapon.type));
         EntityUtils.addParentChild(entity,enemy,true);
         var weaponSlots:WeaponSlots = enemy.get(WeaponSlots);
         if(weaponSlots == null)
         {
            weaponSlots = new WeaponSlots();
            enemy.add(weaponSlots);
         }
         weaponSlots.active = entity;
         weapon.state = "active";
         _audioGroup.addAudioToEntity(entity);
         return entity;
      }
      
      public function releaseEntity(entity:Entity, releaseToPool:Boolean = true) : void
      {
         var parent:Parent = null;
         var spawn:EnemySpawn = null;
         var sleep:Sleep = entity.get(Sleep);
         if(sleep)
         {
            sleep.sleeping = true;
            entity.ignoreGroupPause = true;
            sleep.ignoreOffscreenSleep = true;
         }
         var id:Id = entity.get(Id);
         var type:EntityType = entity.get(EntityType);
         var released:Boolean = false;
         if(releaseToPool)
         {
            if(_pool.release(entity,id.id))
            {
               released = true;
            }
         }
         else
         {
            released = true;
            _group.removeEntity(entity);
         }
         if(released)
         {
            parent = entity.get(Parent);
            if(parent)
            {
               spawn = parent.parent.get(EnemySpawn);
               if(spawn)
               {
                  spawn.totalFromThisSpawn--;
               }
            }
            _total[type.type]--;
         }
      }
      
      private function assetLoaded(clip:MovieClip, entity:Entity, container:DisplayObjectContainer) : void
      {
         if(!_group)
         {
            return;
         }
         container.addChild(clip);
         entity.add(new Display(clip));
         var follow:Boolean = true;
         if(entity.get(RotateControl))
         {
            follow = false;
         }
         if(entity.get(OverlordEnemy) && !clip.eye)
         {
            addEnemyEye(entity,clip.eye1);
            addEnemyEye(entity,clip.eye2);
            addEnemyEye(entity,clip.eye3);
         }
         else if(clip.eye)
         {
            addEnemyEye(entity,clip.eye,follow);
         }
         if(clip.legs)
         {
            TimelineUtils.convertClip(clip.legs,_group,entity);
         }
         var type:String = entity.get(EntityType).type;
         if(type == "virus" || type == "evoVirus" || type == "whiteBloodCell" || type == "bacteria")
         {
            TimelineUtils.convertClip(clip.content,_group,entity);
         }
         clip.mouseChildren = false;
         clip.mouseEnabled = false;
      }
      
      public function getTotal(type:String = null) : int
      {
         var grandTotal:int = 0;
         if(type == null)
         {
            grandTotal = 0;
            for each(var typeTotal:int in _total)
            {
               grandTotal += typeTotal;
            }
            return grandTotal;
         }
         return _total[type];
      }
      
      public function createDelayedEnemyExplosion(x:Number, y:Number, parent:Entity = null) : void
      {
         SceneUtil.addTimedEvent(_group,new TimedEvent(0.25,1,Command.create(createEnemyExplosion,x,y,parent)));
      }
      
      public function createEnemyExplosion(x:Number = 0, y:Number = 0, parent:Entity = null) : void
      {
         var spatial:Spatial = null;
         if(parent != null)
         {
            spatial = parent.get(Spatial);
            x = spatial.x;
            y = spatial.y;
         }
         var emitter:Burst = new Burst();
         emitter.init(2,872401920,4294927872);
         var entity:Entity = EmitterCreator.create(_group,_container,emitter);
         entity.get(Spatial).x = x;
         entity.get(Spatial).y = y;
         var parentAudio:Audio = parent.get(Audio);
         var audio:Audio = new Audio();
         audio.allEventAudio = parentAudio.allEventAudio;
         _group.shellApi.setupEventTrigger(audio);
         entity.add(audio);
         var sleep:Sleep = new Sleep();
         sleep.ignoreOffscreenSleep = true;
         entity.add(sleep);
         Emitter(entity.get(Emitter)).remove = true;
         if(parent != null)
         {
            playAudio(entity);
         }
         if(parent.get(EnemyGroup))
         {
         }
      }
      
      public function createRandomPickup(x:Number, y:Number, arcade:Boolean = true) : void
      {
         var playerDamageTarget:DamageTarget = _group.shellApi.player.get(DamageTarget);
         var weaponSlots:WeaponSlots = _group.shellApi.player.get(WeaponSlots);
         var gun:Weapon = Entity(weaponSlots.slots["basicGun"]).get(Weapon);
         var pickupType:String = "upgrade";
         var chance:Number = 0.7;
         if(!arcade)
         {
            if(gun.level == gun.maxLevel && playerDamageTarget.damage == 0)
            {
               return;
            }
            chance = 0.7;
         }
         if(Math.random() > chance || playerDamageTarget.damage > playerDamageTarget.maxDamage * 0.5)
         {
            if(playerDamageTarget.damage > playerDamageTarget.maxDamage * 0.5)
            {
               pickupType = "health";
            }
            else if((gun.level == gun.maxLevel || Math.random() > 0.85) && arcade)
            {
               pickupType = "bomb";
            }
            _pickupCreator.create(x,y,pickupType,arcade);
         }
      }
      
      private function playAudio(entity:Entity) : void
      {
         var actions:Dictionary = null;
         var soundData:SoundData = null;
         var audio:Audio = entity.get(Audio);
         if(audio)
         {
            actions = audio.currentActions;
            soundData = actions["die"];
            if(soundData != null)
            {
               audio.play(soundData.asset,false,["effects","position","fade"]);
            }
         }
      }
   }
}

