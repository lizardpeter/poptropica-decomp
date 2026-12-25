package game.scene.template
{
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.MotionBounds;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.group.DisplayGroup;
   import engine.group.Group;
   import engine.group.Scene;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.components.Viewport;
   import game.components.animation.FSMControl;
   import game.components.animation.FSMMaster;
   import game.components.audio.HitAudio;
   import game.components.entity.character.BitmapCharacter;
   import game.components.entity.character.Character;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.entity.character.CharacterMovement;
   import game.components.entity.character.CharacterProximity;
   import game.components.entity.character.Creature;
   import game.components.entity.character.JumpTargetIndicator;
   import game.components.entity.character.Player;
   import game.components.entity.character.Profile;
   import game.components.entity.collider.BitmapCollider;
   import game.components.entity.collider.BounceWireCollider;
   import game.components.entity.collider.ClimbCollider;
   import game.components.entity.collider.EmitterCollider;
   import game.components.entity.collider.HazardCollider;
   import game.components.entity.collider.PlatformCollider;
   import game.components.entity.collider.SceneCollider;
   import game.components.entity.collider.WallCollider;
   import game.components.entity.collider.WaterCollider;
   import game.components.entity.collider.ZoneCollider;
   import game.components.hit.CurrentHit;
   import game.components.motion.MotionControl;
   import game.components.motion.MotionTarget;
   import game.components.render.PlatformDepthCollider;
   import game.creators.animation.FSMStateCreator;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.entity.character.BitmapCharacterCreator;
   import game.creators.entity.character.CharacterCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.animation.AnimationSequence;
   import game.data.animation.entity.character.Climb;
   import game.data.animation.entity.character.ClimbDown;
   import game.data.animation.entity.character.DuckDown;
   import game.data.animation.entity.character.DuckSpin;
   import game.data.animation.entity.character.DuckSpinUp;
   import game.data.animation.entity.character.DuckUp;
   import game.data.animation.entity.character.Fall;
   import game.data.animation.entity.character.Hurt;
   import game.data.animation.entity.character.Jump;
   import game.data.animation.entity.character.JumpSpin;
   import game.data.animation.entity.character.Land;
   import game.data.animation.entity.character.LandSpin;
   import game.data.animation.entity.character.Run;
   import game.data.animation.entity.character.Skid;
   import game.data.animation.entity.character.Spin;
   import game.data.animation.entity.character.Stand;
   import game.data.animation.entity.character.Swim;
   import game.data.animation.entity.character.SwimLand;
   import game.data.animation.entity.character.SwimLandSpin;
   import game.data.animation.entity.character.SwimTread;
   import game.data.animation.entity.character.Walk;
   import game.data.character.CharacterData;
   import game.data.character.CharacterSceneData;
   import game.data.character.LookConverter;
   import game.data.character.LookData;
   import game.data.character.NpcParser;
   import game.managers.ProfileManager;
   import game.nodes.entity.character.CharacterUpdateNode;
   import game.nodes.entity.character.clipChar.MovieclipStateNode;
   import game.systems.entity.AnimationLoaderSystem;
   import game.systems.entity.character.CharacterJumpAssistSystem;
   import game.systems.entity.character.CharacterMotionControlSystem;
   import game.systems.entity.character.CharacterMovementSystem;
   import game.systems.entity.character.CharacterUpdateSystem;
   import game.systems.entity.character.CharacterWanderSystem;
   import game.systems.entity.character.states.ClimbState;
   import game.systems.entity.character.states.DiveState;
   import game.systems.entity.character.states.DuckState;
   import game.systems.entity.character.states.FallState;
   import game.systems.entity.character.states.HurtState;
   import game.systems.entity.character.states.JumpState;
   import game.systems.entity.character.states.LandState;
   import game.systems.entity.character.states.PushState;
   import game.systems.entity.character.states.RunState;
   import game.systems.entity.character.states.SkidState;
   import game.systems.entity.character.states.StandState;
   import game.systems.entity.character.states.SwimState;
   import game.systems.entity.character.states.WalkState;
   import game.systems.entity.character.states.movieClip.MCDiveState;
   import game.systems.entity.character.states.movieClip.MCDuckState;
   import game.systems.entity.character.states.movieClip.MCFallState;
   import game.systems.entity.character.states.movieClip.MCHurtState;
   import game.systems.entity.character.states.movieClip.MCJumpState;
   import game.systems.entity.character.states.movieClip.MCLandState;
   import game.systems.entity.character.states.movieClip.MCRunState;
   import game.systems.entity.character.states.movieClip.MCStandState;
   import game.systems.entity.character.states.movieClip.MCStateNode;
   import game.systems.entity.character.states.movieClip.MCSwimState;
   import game.systems.entity.character.states.movieClip.MCWalkState;
   import game.systems.entity.character.states.touch.DiveState;
   import game.systems.entity.character.states.touch.JumpState;
   import game.systems.entity.character.states.touch.SkidState;
   import game.systems.entity.character.states.touch.StandState;
   import game.systems.entity.character.states.touch.SwimState;
   import game.ui.hud.Hud;
   import game.util.CharUtils;
   import game.util.DataUtils;
   import game.util.PlatformUtils;
   import game.util.SkinUtils;
   import game.util.TribeUtils;
   import org.osflash.signals.Signal;
   
   public class CharacterGroup extends Group
   {
      
      public static const GROUP_ID:String = "characterGroup";
      
      public static const ADD_PLAYER:Boolean = true;
      
      public static const DONT_ADD_PLAYER:Boolean = false;
      
      public static const ADD_NPCS:Boolean = true;
      
      public static const DONT_ADD_NPCS:Boolean = false;
      
      public var addToolTips:Boolean = true;
      
      public const ALL:String = "ALL";
      
      public const NPCS:String = "NPCS";
      
      public const FACING:String = "FACING";
      
      private var charStateSet:Vector.<Class> = new <Class>[ClimbState,game.systems.entity.character.states.DiveState,DuckState,FallState,HurtState,game.systems.entity.character.states.touch.JumpState,LandState,PushState,RunState,game.systems.entity.character.states.touch.SkidState,game.systems.entity.character.states.touch.StandState,game.systems.entity.character.states.SwimState,WalkState];
      
      private var charTouchStateSet:Vector.<Class> = new <Class>[ClimbState,game.systems.entity.character.states.touch.DiveState,DuckState,FallState,HurtState,game.systems.entity.character.states.touch.JumpState,LandState,PushState,RunState,game.systems.entity.character.states.touch.SkidState,game.systems.entity.character.states.touch.StandState,game.systems.entity.character.states.touch.SwimState,WalkState];
      
      private var creatureStateSet:Vector.<Class> = new <Class>[ClimbState,game.systems.entity.character.states.DiveState,FallState,HurtState,game.systems.entity.character.states.JumpState,LandState,PushState,RunState,game.systems.entity.character.states.SkidState,game.systems.entity.character.states.StandState,game.systems.entity.character.states.SwimState,WalkState];
      
      private var movieClipStateSet:Vector.<Class> = new <Class>[MCDiveState,MCDuckState,MCFallState,MCHurtState,MCJumpState,MCLandState,MCRunState,MCStandState,MCSwimState,MCWalkState];
      
      private var _defaultAnims:Vector.<Class> = new <Class>[Stand,Skid,Walk,Run,Jump,JumpSpin,Fall,Land,LandSpin,Spin,DuckDown,DuckUp,DuckSpin,DuckSpinUp,Climb,ClimbDown,Hurt,Swim,SwimTread,SwimLand,SwimLandSpin];
      
      private var _charactersLoaded:Signal;
      
      private var _targetGroup:Group;
      
      private var _charsLoadingById:Vector.<String>;
      
      private var _bitmapCharacterCreator:BitmapCharacterCreator;
      
      private var _characterCreator:CharacterCreator;
      
      private var _lookConverter:LookConverter;
      
      private var _stateCreator:FSMStateCreator;
      
      private var _characterContainer:DisplayObjectContainer;
      
      private var _npcParser:NpcParser;
      
      public function CharacterGroup()
      {
         super();
         this.id = "characterGroup";
      }
      
      override public function destroy() : void
      {
         _charsLoadingById = null;
         _characterContainer = null;
         if(_charactersLoaded != null)
         {
            _charactersLoaded.removeAll();
            _charactersLoaded = null;
         }
         super.destroy();
      }
      
      public function preloadAnimations(param1:Vector.<Class>, param2:Group = null, param3:String = "character") : void
      {
         var _loc4_:AnimationLoaderSystem = null;
         var _loc5_:int = 0;
         if(!param2)
         {
            param2 = _targetGroup;
         }
         if(param2)
         {
            _loc4_ = param2.getSystem(AnimationLoaderSystem) as AnimationLoaderSystem;
            if(!_loc4_)
            {
               param2.addSystem(new AnimationLoaderSystem());
            }
            _loc5_ = 0;
            while(_loc5_ < param1.length)
            {
               _loc4_.animationLibrary.add(param1[_loc5_],param3);
               _loc5_++;
            }
         }
         else
         {
            trace("Error :: CharacterGroup : A group muct be specified.");
         }
      }
      
      public function setupScene(param1:Scene, param2:DisplayObjectContainer, param3:XML = null, param4:Function = null, param5:Boolean = true, param6:Boolean = true) : void
      {
         _targetGroup = param1;
         _characterContainer = param2;
         param1.addChildGroup(this);
         setup(param1);
         if(param1.sceneData)
         {
            (param1.getSystem(CharacterUpdateSystem) as CharacterUpdateSystem).sceneBounds = param1.sceneData.bounds;
         }
         if(param4 != null)
         {
            _charactersLoaded.addOnce(param4);
         }
         param1.addSystem(new CharacterMotionControlSystem());
         param1.addSystem(new CharacterMovementSystem());
         param1.addSystem(new CharacterJumpAssistSystem());
         if(param6 && param3 != null)
         {
            createNpcsFromXML(param3);
            super.systemManager.addSystem(new CharacterWanderSystem(),15);
         }
         if(param5)
         {
            createPlayer();
            if(param1 is PlatformerGameScene)
            {
               createJumpIndicator(PlatformerGameScene(param1).uiLayer);
            }
         }
      }
      
      public function setupGroup(param1:DisplayGroup, param2:DisplayObjectContainer = null, param3:XML = null, param4:Function = null, param5:Boolean = false) : void
      {
         _targetGroup = param1;
         _characterContainer = param2;
         param1.addChildGroup(this);
         setup(param1);
         if(param4 != null)
         {
            _charactersLoaded.addOnce(param4);
         }
         if(param3 != null)
         {
            createNpcsFromXML(param3);
         }
         if(param5)
         {
            createPlayer();
         }
      }
      
      private function setup(param1:Group) : void
      {
         _charsLoadingById = new Vector.<String>();
         _charactersLoaded = new Signal();
         _characterCreator = new CharacterCreator();
         _characterCreator.addSystems(param1);
         _lookConverter = new LookConverter();
         _bitmapCharacterCreator = new BitmapCharacterCreator();
         _stateCreator = new FSMStateCreator();
         preloadAnimations(_defaultAnims);
      }
      
      public function createPlayer(param1:CharacterData = null, param2:Function = null) : Entity
      {
         if(param1 == null)
         {
            param1 = createPlayerData();
         }
         var _loc3_:Entity = _characterCreator.createFromCharData(_targetGroup,param1,_characterContainer);
         addLoadCheck(_loc3_,param2);
         var _loc4_:Profile = new Profile(super.shellApi.profileManager,super.shellApi.profileManager.active);
         _loc3_.add(_loc4_);
         super.shellApi.player = _loc3_;
         _loc4_.save();
         return _loc3_;
      }
      
      public function createPlayerData() : CharacterData
      {
         var _loc5_:LookData = null;
         var _loc1_:* = undefined;
         var _loc3_:Number = NaN;
         var _loc4_:CharacterData = new CharacterData();
         _loc4_.id = "player";
         _loc4_.type = "player";
         _loc4_.variant = "human";
         _loc4_.dynamicParts = true;
         if(shellApi.profileManager.active.look)
         {
            _loc5_ = _lookConverter.lookDataFromPlayerLook(shellApi.profileManager.active.look);
            _loc4_.look = _loc5_;
         }
         else
         {
            _loc4_.look = new LookData();
         }
         var _loc2_:ProfileManager = shellApi.getManager(ProfileManager) as ProfileManager;
         if(_loc2_.active.tribeData == null)
         {
            _loc1_ = shellApi.getUserField("Tribe");
            trace("Value from userfield for TRIBE: " + _loc1_);
            if(DataUtils.isValidStringOrNumber(_loc1_))
            {
               _loc2_.active.tribeData = TribeUtils.getTribeDataByIndex(_loc1_ as int);
            }
         }
         _loc4_.position.x = _loc2_.active.lastX;
         _loc4_.position.y = _loc2_.active.lastY;
         _loc4_.direction = _loc2_.active.lastDirection;
         _loc4_.event = "default";
         if(_targetGroup != null)
         {
            if(_targetGroup is Scene)
            {
               _loc3_ = Number(Scene(_targetGroup).sceneData.playerScale);
               if(!isNaN(_loc3_))
               {
                  _loc4_.scale = _loc3_;
               }
            }
         }
         return _loc4_;
      }
      
      public function createNpcsFromData(param1:Vector.<CharacterData>, param2:Function = null) : void
      {
         var _loc3_:int = 0;
         if(param1.length > 0)
         {
            if(param2 != null)
            {
               _charactersLoaded.addOnce(param2);
            }
            _loc3_ = 0;
            while(_loc3_ < param1.length)
            {
               createNpcFromData(param1[_loc3_]);
               _loc3_++;
            }
         }
         else if(param2 != null)
         {
            param2();
         }
      }
      
      public function createNpcPlayer(param1:Function = null, param2:AnimationSequence = null, param3:Point = null, param4:String = "npc") : Entity
      {
         var _loc7_:LookData = null;
         var _loc5_:* = undefined;
         var _loc6_:CharacterData = new CharacterData();
         _loc6_.id = "player";
         _loc6_.type = param4;
         _loc6_.variant = "human";
         _loc6_.dynamicParts = false;
         _loc6_.animSequence = param2;
         if(shellApi.profileManager.active.look)
         {
            _loc7_ = _lookConverter.lookDataFromPlayerLook(shellApi.profileManager.active.look);
            _loc6_.look = _loc7_;
         }
         else
         {
            _loc6_.look = new LookData();
         }
         if(shellApi.profileManager.active.tribeData == null)
         {
            _loc5_ = shellApi.getUserField("Tribe");
            if(DataUtils.isValidStringOrNumber(_loc5_))
            {
               shellApi.profileManager.active.tribeData = TribeUtils.getTribeDataByIndex(_loc5_ as int);
            }
         }
         if(param3 == null)
         {
            _loc6_.position.x = super.shellApi.profileManager.active.lastX;
            _loc6_.position.y = super.shellApi.profileManager.active.lastY;
         }
         else
         {
            _loc6_.position.x = param3.x;
            _loc6_.position.y = param3.y;
         }
         _loc6_.direction = super.shellApi.profileManager.active.lastDirection;
         _loc6_.event = "default";
         if(_loc6_.type == "npc")
         {
            return createNpcFromData(_loc6_,param1);
         }
         if(_loc6_.type == "dummy" || _loc6_.type == "portrait")
         {
            return createDummyFromData(_loc6_,_characterContainer,null,param1);
         }
         trace(this,"createNpcPlayer : invalid type: " + _loc6_.type);
         return null;
      }
      
      private function createNpcsFromXML(param1:XML) : void
      {
         var _loc6_:Dictionary = null;
         var _loc4_:Entity = null;
         var _loc7_:* = null;
         var _loc2_:CharacterData = null;
         var _loc5_:CharacterProximity = null;
         if(param1 != null)
         {
            if(!_npcParser)
            {
               _npcParser = new NpcParser();
            }
            _loc6_ = _npcParser.parse(param1);
            for each(var _loc3_:CharacterSceneData in _loc6_)
            {
               _loc3_.addToolTip = this.addToolTips;
               _loc2_ = _loc3_.getCharData("default");
               if(_loc2_ != null && _loc2_.bitmap != null)
               {
                  _loc4_ = _bitmapCharacterCreator.createFromCharSceneData(_targetGroup,_loc3_,_characterContainer);
                  addLoadCheck(_loc4_);
               }
               else
               {
                  _loc4_ = _characterCreator.createFromCharSceneData(_targetGroup,_loc3_,_characterContainer);
                  addLoadCheck(_loc4_);
               }
               if(_loc2_ != null && _loc2_.proximity > -1)
               {
                  _loc5_ = new CharacterProximity();
                  _loc5_.proximity = _loc2_.proximity;
                  _loc4_.add(_loc5_);
               }
            }
         }
      }
      
      public function createNpc(param1:String, param2:LookData, param3:int = 0, param4:int = 0, param5:String = "right", param6:String = "", param7:AnimationSequence = null, param8:Function = null) : Entity
      {
         var _loc9_:CharacterData = new CharacterData();
         _loc9_.id = param1;
         _loc9_.type = "npc";
         _loc9_.variant = param6 == "" ? "human" : param6;
         _loc9_.look = param2;
         _loc9_.position.x = param3;
         _loc9_.position.y = param4;
         _loc9_.direction = param5;
         _loc9_.animSequence = param7;
         _loc9_.event = "default";
         return createNpcFromData(_loc9_,param8);
      }
      
      public function createNpcFromData(param1:CharacterData, param2:Function = null) : Entity
      {
         param1.addToolTip = this.addToolTips;
         var _loc3_:Entity = _characterCreator.createFromCharData(_targetGroup,param1,_characterContainer);
         addLoadCheck(_loc3_,param2);
         return _loc3_;
      }
      
      public function createDummy(param1:String, param2:LookData, param3:String = "right", param4:String = "", param5:DisplayObjectContainer = null, param6:Group = null, param7:Function = null, param8:Boolean = false, param9:Number = NaN, param10:String = "dummy", param11:Point = null) : Entity
      {
         var _loc12_:CharacterData = new CharacterData();
         _loc12_.id = param1;
         _loc12_.type = param10;
         _loc12_.variant = param4 == "" ? "human" : param4;
         _loc12_.dynamicParts = param8;
         _loc12_.scale = param9;
         _loc12_.look = param2;
         _loc12_.direction = param3;
         _loc12_.event = "default";
         if(param11 != null)
         {
            _loc12_.position = param11;
         }
         return createDummyFromData(_loc12_,param5,param6,param7);
      }
      
      public function createDummyFromData(param1:CharacterData, param2:DisplayObjectContainer = null, param3:Group = null, param4:Function = null) : Entity
      {
         param2 = param2 != null ? param2 : _characterContainer;
         param3 = param3 != null ? param3 : _targetGroup;
         if(_characterCreator == null)
         {
            _characterCreator = new CharacterCreator();
         }
         var _loc6_:Entity = _characterCreator.createFromCharData(param3,param1,param2);
         var _loc5_:Character = _loc6_.get(Character);
         if(_loc5_)
         {
            if(param4 != null)
            {
               _loc5_.loadComplete.addOnce(Command.create(param4,_loc6_));
            }
         }
         return _loc6_;
      }
      
      public function configureCostumizerMannequin(param1:Entity) : void
      {
         var _loc3_:int = 250;
         var _loc4_:int = 300;
         var _loc2_:MovieClip = param1.get(Display).displayObject as MovieClip;
         _loc2_.graphics.beginFill(16777215,0);
         _loc2_.graphics.drawRect(-_loc3_ / 2,-_loc4_ / 1.7,_loc3_,_loc4_);
         _loc2_.graphics.endFill();
         ToolTipCreator.addToEntity(param1);
         var _loc5_:Interaction = InteractionCreator.addToEntity(param1,["click"]);
         _loc5_.click.add(this.openCostumizer);
      }
      
      private function openCostumizer(param1:Entity) : void
      {
         var _loc3_:LookData = SkinUtils.getLook(param1);
         _loc3_.variant = param1.get(Character).variant;
         var _loc2_:Hud = this.getGroupById("hud") as Hud;
         _loc2_.openHud();
         _loc2_.openCostumizer(_loc3_);
      }
      
      public function addFSM(param1:Entity, param2:Boolean = true, param3:Vector.<Class> = null, param4:String = "", param5:Boolean = false) : FSMControl
      {
         if(!param1.get(MotionControl))
         {
            param1.add(new MotionControl());
         }
         if(!param1.get(MotionTarget))
         {
            param1.add(new MotionTarget());
         }
         if(!param1.get(CharacterMovement))
         {
            param1.add(new CharacterMovement());
         }
         if(!param1.get(EmitterCollider))
         {
            param1.add(new EmitterCollider());
         }
         var _loc8_:CharacterMotionControl = param1.get(CharacterMotionControl);
         if(!_loc8_)
         {
            _loc8_ = new CharacterMotionControl();
            param1.add(_loc8_);
         }
         if(PlatformUtils.isMobileOS)
         {
            _loc8_.allowAutoTarget = false;
         }
         var _loc7_:Viewport = param1.get(Viewport);
         if(!_loc7_)
         {
            _loc7_ = new Viewport();
            param1.add(_loc7_);
            _loc7_.changed.add(_loc8_.viewportChanged);
         }
         var _loc6_:Motion = param1.get(Motion);
         if(!_loc6_)
         {
            _loc6_ = new Motion();
            param1.add(_loc6_);
         }
         _loc6_.friction = new Point(0,0);
         _loc6_.maxVelocity = new Point(_loc8_.maxVelocityX,_loc8_.maxVelocityY);
         _loc6_.minVelocity = new Point(0,0);
         addColliders(param1);
         var _loc9_:FSMControl = param1.get(FSMControl);
         if(!_loc9_)
         {
            _loc9_ = new FSMControl();
            param1.add(_loc9_);
            param1.add(new FSMMaster());
            if(!param3)
            {
               if(Character(param1.get(Character)).variant == "movieclip")
               {
                  param3 = movieClipStateSet;
               }
               else if(param1.get(Creature))
               {
                  param3 = creatureStateSet;
               }
               else if(PlatformUtils.isMobileOS)
               {
                  param3 = charTouchStateSet;
               }
               else
               {
                  param3 = charStateSet;
               }
            }
            if(Character(param1.get(Character)).variant == "movieclip")
            {
               _stateCreator.createStateSet(param3,param1,MCStateNode);
            }
            else
            {
               _stateCreator.createCharacterStateSet(param3,param1);
            }
            param4 = DataUtils.validString(param4) ? param4 : "stand";
            _loc9_.setState(param4);
            param1.add(_loc9_);
         }
         _loc7_.setDimensions(super.shellApi.viewportWidth,super.shellApi.viewportHeight);
         if(param2)
         {
            CharUtils.stateDrivenOn(param1);
         }
         else
         {
            CharUtils.stateDrivenOff(param1);
         }
         if(param5)
         {
            addAudio(param1);
         }
         return _loc9_;
      }
      
      public function addTimelineFSM(param1:Entity, param2:Boolean, param3:Vector.<Class>, param4:String = "", param5:Boolean = true, param6:Boolean = false) : FSMControl
      {
         if(!param1.get(MotionControl))
         {
            param1.add(new MotionControl());
         }
         if(!param1.get(MotionTarget))
         {
            param1.add(new MotionTarget());
         }
         var _loc7_:Motion = param1.get(Motion);
         if(!_loc7_)
         {
            _loc7_ = new Motion();
            param1.add(_loc7_);
         }
         _loc7_.friction = new Point(0,0);
         if(param5)
         {
            addColliders(param1);
         }
         var _loc8_:FSMControl = param1.get(FSMControl);
         if(!_loc8_)
         {
            _loc8_ = new FSMControl();
            param1.add(_loc8_);
            param1.add(new FSMMaster());
            _stateCreator.createStateSet(param3,param1,MovieclipStateNode);
            param4 = DataUtils.validString(param4) ? param4 : "stand";
            _loc8_.setState(param4);
            param1.add(_loc8_);
         }
         if(param2)
         {
            CharUtils.stateDrivenOn(param1);
         }
         else
         {
            CharUtils.stateDrivenOff(param1);
         }
         if(param6)
         {
            addAudio(param1);
         }
         return _loc8_;
      }
      
      public function removeFSM(param1:Entity) : void
      {
         param1.remove(CharacterMotionControl);
         param1.remove(Viewport);
         removeCollliders(param1);
         param1.remove(FSMControl);
      }
      
      public function addAudio(param1:Entity) : void
      {
         if(!param1.get(Audio))
         {
            param1.add(new Audio());
         }
         if(!param1.get(HitAudio))
         {
            param1.add(new HitAudio());
         }
         if(!param1.get(CurrentHit))
         {
            param1.add(new CurrentHit());
         }
      }
      
      public function addColliders(param1:Entity, param2:Vector.<Class> = null) : void
      {
         var _loc7_:Class = null;
         var _loc4_:* = undefined;
         var _loc8_:int = 0;
         var _loc5_:Character = null;
         var _loc3_:String = null;
         var _loc6_:MotionBounds = null;
         if(param2 == null)
         {
            param2 = new <Class>[SceneCollider,PlatformCollider,ClimbCollider,BitmapCollider,ZoneCollider,CurrentHit,HazardCollider,WaterCollider,BounceWireCollider,WallCollider,PlatformDepthCollider];
         }
         _loc8_ = 0;
         while(_loc8_ < param2.length)
         {
            _loc7_ = param2[_loc8_];
            _loc4_ = param1.get(_loc7_);
            if(!_loc4_)
            {
               _loc4_ = new _loc7_();
               param1.add(_loc4_);
               if(_loc7_ == WaterCollider)
               {
                  WaterCollider(_loc4_).density = 0.8;
                  WaterCollider(_loc4_).surfaceResistance = 0.18;
                  WaterCollider(_loc4_).floatAtSurface = true;
                  _loc5_ = param1.get(Character);
                  if(_loc5_)
                  {
                     _loc3_ = (param1.get(Character) as Character).variant;
                     if(_loc3_ == "human")
                     {
                        WaterCollider(_loc4_).surfaceOffset = -10;
                     }
                     else if(_loc3_ == "creature")
                     {
                        WaterCollider(_loc4_).surfaceOffset = 16;
                     }
                     else if(_loc3_ == "ape")
                     {
                        WaterCollider(_loc4_).surfaceOffset = 6;
                     }
                  }
               }
            }
            _loc8_++;
         }
         if(_targetGroup is Scene)
         {
            _loc6_ = param1.get(MotionBounds);
            if(!_loc6_)
            {
               _loc6_ = new MotionBounds();
               param1.add(_loc6_);
            }
            _loc6_.box = Scene(_targetGroup).sceneData.bounds;
         }
      }
      
      public function removeCollliders(param1:Entity, param2:Vector.<Class> = null) : void
      {
         var _loc4_:Class = null;
         var _loc3_:* = undefined;
         var _loc5_:int = 0;
         if(param2 == null)
         {
            param2 = new <Class>[SceneCollider,PlatformCollider,ClimbCollider,BitmapCollider,ZoneCollider,CurrentHit,HazardCollider,WaterCollider,BounceWireCollider,MotionBounds];
         }
         _loc5_ = 0;
         while(_loc5_ < param2.length)
         {
            _loc4_ = param2[_loc5_];
            param1.remove(_loc4_);
            _loc5_++;
         }
      }
      
      public function getCharactersInView(param1:Boolean = true) : Vector.<Entity>
      {
         var _loc3_:Vector.<Entity> = undefined;
         var _loc2_:CharacterUpdateNode = null;
         var _loc4_:NodeList = super.systemManager.getNodeList(CharacterUpdateNode);
         _loc2_ = _loc4_.head;
         while(_loc2_)
         {
            if(!(param1 && _loc2_.entity.get(Player)))
            {
               if(super.shellApi.camera.viewport.contains(_loc2_.spatial.x,_loc2_.spatial.y))
               {
                  if(!_loc3_)
                  {
                     _loc3_ = new Vector.<Entity>();
                  }
                  _loc3_.push(_loc2_.entity);
               }
            }
            _loc2_ = _loc2_.next;
         }
         return _loc3_;
      }
      
      public function getNPCs(param1:String, param2:Number = 520, param3:* = 48) : Vector.<Entity>
      {
         var _loc10_:CharacterUpdateNode = null;
         var _loc4_:Entity = null;
         var _loc12_:Id = null;
         var _loc7_:Spatial = null;
         var _loc6_:Number = NaN;
         var _loc5_:Vector.<Entity> = new Vector.<Entity>();
         var _loc13_:Entity = shellApi.player;
         var _loc11_:Spatial = _loc13_.get(Spatial);
         var _loc8_:Number = 1;
         if(_loc11_.scaleX > 0)
         {
            _loc8_ = -1;
         }
         var _loc9_:NodeList = super.systemManager.getNodeList(CharacterUpdateNode);
         _loc10_ = _loc9_.head;
         while(_loc10_)
         {
            _loc4_ = _loc10_.entity;
            if(SkinUtils.getLook(_loc4_,false) != null)
            {
               if(!(param1 != "ALL" && _loc4_ == _loc13_))
               {
                  _loc12_ = _loc4_.get(Id);
                  if(!(_loc12_ && _loc12_.id == "popFollower"))
                  {
                     if(param1 == "FACING")
                     {
                        _loc7_ = _loc4_.get(Spatial);
                        _loc6_ = _loc8_ * (_loc7_.x - _loc11_.x);
                        if(_loc6_ > 0 && _loc6_ < param2 && Math.abs(_loc11_.y - _loc7_.y) < param3)
                        {
                           _loc5_.push(_loc4_);
                        }
                     }
                     else
                     {
                        _loc5_.push(_loc4_);
                     }
                  }
               }
            }
            _loc10_ = _loc10_.next;
         }
         return _loc5_;
      }
      
      public function getCharactersInScene(param1:Boolean = true) : Vector.<Entity>
      {
         var _loc3_:Vector.<Entity> = undefined;
         var _loc2_:CharacterUpdateNode = null;
         var _loc4_:NodeList = super.systemManager.getNodeList(CharacterUpdateNode);
         _loc2_ = _loc4_.head;
         while(_loc2_)
         {
            if(!(param1 && _loc2_.entity.get(Player)))
            {
               if(!_loc3_)
               {
                  _loc3_ = new Vector.<Entity>();
               }
               _loc3_.push(_loc2_.entity);
            }
            _loc2_ = _loc2_.next;
         }
         return _loc3_;
      }
      
      public function addHandlerForCharactersUpdatedByEvent(param1:String, param2:Function) : void
      {
         var _loc4_:Character = null;
         var _loc3_:CharacterUpdateNode = null;
         _charsLoadingById.length = 0;
         var _loc5_:NodeList = systemManager.getNodeList(CharacterUpdateNode);
         _loc3_ = _loc5_.head;
         while(_loc3_)
         {
            _loc4_ = _loc3_.character;
            if(_loc4_.hasDormantEvent(param1))
            {
               _loc3_.character.loadComplete.addOnce(Command.create(characterLoadedByEvent,_loc3_.id.id,_loc4_,param1,param2));
               _charsLoadingById.push(_loc3_.id.id);
            }
            _loc3_ = _loc3_.next;
         }
      }
      
      private function characterLoadedByEvent(param1:String, param2:Character, param3:String, param4:Function = null) : void
      {
         var _loc5_:uint = 0;
         _loc5_ = 0;
         while(_loc5_ < _charsLoadingById.length)
         {
            if(_charsLoadingById[_loc5_] == param1)
            {
               if(param2.event == param3)
               {
                  _charsLoadingById.splice(_loc5_,1);
                  break;
               }
               param2.loadComplete.addOnce(Command.create(characterLoadedByEvent,param1,param2,param3));
            }
            _loc5_++;
         }
         if(_charsLoadingById.length == 0)
         {
            if(param4 != null)
            {
               param4();
            }
         }
      }
      
      public function addLoadCheck(param1:Entity, param2:Function = null) : void
      {
         var _loc5_:BitmapCharacter = null;
         var _loc3_:Boolean = false;
         var _loc4_:Character = param1.get(Character);
         if(_loc4_)
         {
            if(_loc4_.nextCharData)
            {
               _loc4_.loadComplete.addOnce(Command.create(characterLoaded,param1.get(Id).id));
               _charsLoadingById.push(param1.get(Id).id);
               if(param1.get(Id).id == "npc_friend")
               {
                  param1.get(Display).visible = false;
               }
               if(param2 != null)
               {
                  _loc4_.loadComplete.addOnce(Command.create(param2,param1));
               }
            }
         }
         else
         {
            _loc5_ = param1.get(BitmapCharacter);
            if(_loc5_)
            {
               if(_loc5_.nextCharData)
               {
                  _loc5_.loadComplete.addOnce(Command.create(characterLoaded,param1.get(Id).id));
                  _charsLoadingById.push(param1.get(Id).id);
                  _loc3_ = param1.get(Id).id == "npc_friend_bitmap";
                  if(_loc3_)
                  {
                     _loc5_.loadComplete.dispatch();
                  }
                  if(param2 != null)
                  {
                     _loc4_.loadComplete.addOnce(Command.create(param2,param1));
                     if(_loc3_)
                     {
                        _loc4_.loadComplete.dispatch();
                     }
                  }
               }
            }
         }
      }
      
      private function characterLoaded(param1:String) : void
      {
         var _loc2_:uint = 0;
         _loc2_ = 0;
         while(_loc2_ < _charsLoadingById.length)
         {
            if(_charsLoadingById[_loc2_] == param1)
            {
               _charsLoadingById.splice(_loc2_,1);
               break;
            }
            _loc2_++;
         }
         if(_charsLoadingById.length == 0 && param1 != "npc_friend_bitmap")
         {
            _charactersLoaded.dispatch();
         }
         else if(param1 != "npc_friend")
         {
         }
      }
      
      private function createJumpIndicator(param1:DisplayObjectContainer) : void
      {
         var _loc2_:Entity = new Entity();
         _loc2_.add(new Spatial());
         _loc2_.add(new JumpTargetIndicator());
         _loc2_.add(new Id("jumpTargetIndicator"));
         super.shellApi.loadFile(super.shellApi.assetPrefix + "ui/toolTip/jumpTargetIndicator.swf",Command.create(addJumpIndicator,_loc2_,param1));
      }
      
      private function addJumpIndicator(param1:DisplayObjectContainer, param2:Entity, param3:DisplayObjectContainer) : void
      {
         param3.addChild(param1);
         param2.add(new Display(param1));
         param1.mouseChildren = false;
         param1.mouseEnabled = false;
         BitmapTimelineCreator.convertToBitmapTimeline(param2);
         super.addEntity(param2);
      }
      
      public function addCompleteListener(param1:Function, param2:Boolean = false) : void
      {
         if(param2)
         {
            this._charactersLoaded.addOnce(param1);
         }
         else
         {
            this._charactersLoaded.add(param1);
         }
      }
      
      public function get characterCreator() : CharacterCreator
      {
         return _characterCreator;
      }
   }
}

