package game.creators.entity.character
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.group.Group;
   import engine.systems.RenderSystem;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.entity.character.Character;
   import game.data.animation.AnimationSequence;
   import game.data.character.CharacterData;
   import game.data.character.CharacterSceneData;
   import game.data.character.LookData;
   import game.systems.animation.FSMSystem;
   import game.systems.entity.AnimationControlSystem;
   import game.systems.entity.AnimationEndSystem;
   import game.systems.entity.AnimationLoaderSystem;
   import game.systems.entity.AnimationSequenceSystem;
   import game.systems.entity.AnimationStateSystem;
   import game.systems.entity.ColorDisplaySystem;
   import game.systems.entity.DrawLimbSystem;
   import game.systems.entity.EyeSystem;
   import game.systems.entity.JointAnimationSystem;
   import game.systems.entity.PartLayerSystem;
   import game.systems.entity.SkinSystem;
   import game.systems.entity.character.CharacterUpdateSystem;
   import game.systems.entity.character.TalkRigSystem;
   import game.systems.entity.character.clipChar.TalkClipSystem;
   import game.systems.entity.character.part.DressSystem;
   import game.systems.entity.character.part.DripPartSystem;
   import game.systems.entity.character.part.FlipPartSystem;
   import game.systems.entity.character.part.ItemMotionSystem;
   import game.systems.entity.character.part.TribePartSystem;
   import game.systems.motion.FollowTargetSystem;
   import game.systems.motion.MotionTargetSystem;
   import game.systems.motion.SpringSystem;
   import game.systems.render.PlatformDepthCollisionSystem;
   import game.systems.specialAbility.SpecialAbilityControlSystem;
   import game.systems.timeline.TimelineClipSystem;
   import game.systems.timeline.TimelineControlSystem;
   import game.systems.timeline.TimelineRigSystem;
   
   public class CharacterCreator
   {
      
      public static const TYPE_PLAYER:String = "player";
      
      public static const TYPE_NPC:String = "npc";
      
      public static const TYPE_DUMMY:String = "dummy";
      
      public static const TYPE_PORTRAIT:String = "portrait";
      
      public static const VARIANT_MOVIECLIP:String = "movieclip";
      
      public static const VARIANT_APE:String = "ape";
      
      public static const VARIANT_BIRD:String = "bird";
      
      public static const VARIANT_BIPED:String = "biped";
      
      public static const VARIANT_HUMAN:String = "human";
      
      public static const VARIANT_CREATURE:String = "creature";
      
      public static const VARIANT_NINJA:String = "ninja";
      
      public static const VARIANT_HEAD:String = "head";
      
      public static const VARIANT_MANNEQUIN:String = "mannequin";
      
      public function CharacterCreator()
      {
         super();
      }
      
      public function create(param1:Group, param2:String, param3:LookData, param4:int, param5:int, param6:String = "right", param7:DisplayObjectContainer = null, param8:String = null, param9:String = null, param10:Number = NaN, param11:AnimationSequence = null) : Entity
      {
         var _loc12_:CharacterData = new CharacterData();
         _loc12_.type = param8 == null ? "npc" : param8;
         _loc12_.variant = param9 == null ? "human" : param9;
         _loc12_.id = param2;
         _loc12_.look = param3;
         _loc12_.position.x = param4;
         _loc12_.position.y = param5;
         _loc12_.direction = param6;
         _loc12_.scale = param10;
         _loc12_.animSequence = param11;
         return createFromCharData(param1,_loc12_,param7);
      }
      
      public function createFromCharData(param1:Group, param2:CharacterData, param3:DisplayObjectContainer = null) : Entity
      {
         var _loc4_:CharacterSceneData = new CharacterSceneData(param2.id);
         _loc4_.addCharData(param2);
         return createFromCharSceneData(param1,_loc4_,param3);
      }
      
      public function createFromCharSceneData(param1:Group, param2:CharacterSceneData, param3:DisplayObjectContainer = null) : Entity
      {
         var _loc5_:Entity = new Entity();
         var _loc4_:Character = new Character();
         _loc4_.id = param2.charId;
         _loc4_._charSceneData = param2;
         if(_loc4_.type != "dummy")
         {
            param1.shellApi.setupEventTrigger(_loc4_);
            if(_loc4_.nextCharData)
            {
               _loc4_.type = _loc4_.nextCharData.type == null ? "npc" : _loc4_.nextCharData.type;
               _loc4_.variant = _loc4_.nextCharData.variant == null ? "human" : _loc4_.nextCharData.variant;
            }
         }
         _loc5_.add(_loc4_);
         var _loc6_:Display = new Display(new MovieClip());
         _loc6_.setContainer(param3);
         _loc5_.add(_loc6_);
         var _loc7_:Spatial = new Spatial();
         _loc5_.add(_loc7_);
         _loc5_.add(new Id(_loc4_.id));
         param1.addEntity(_loc5_);
         return _loc5_;
      }
      
      public function addSystems(param1:Group) : void
      {
         param1.addSystem(new AnimationStateSystem(),2);
         param1.addSystem(new CharacterUpdateSystem(),2);
         param1.addSystem(new SpecialAbilityControlSystem(),2);
         param1.addSystem(new TalkRigSystem(),2);
         param1.addSystem(new TalkClipSystem(),2);
         param1.addSystem(new TimelineControlSystem(),4);
         param1.addSystem(new TimelineRigSystem(),5);
         param1.addSystem(new TimelineClipSystem(),5);
         param1.addSystem(new JointAnimationSystem(),6);
         param1.addSystem(new FollowTargetSystem(),10);
         param1.addSystem(new SpringSystem(),81);
         param1.addSystem(new AnimationEndSystem(),25);
         param1.addSystem(new AnimationSequenceSystem(),36);
         param1.addSystem(new AnimationControlSystem(),47);
         param1.addSystem(new FSMSystem(),58);
         param1.addSystem(new AnimationLoaderSystem(),69);
         param1.addSystem(new PartLayerSystem(),81);
         param1.addSystem(new SkinSystem(),81);
         param1.addSystem(new DrawLimbSystem(),92);
         param1.addSystem(new PlatformDepthCollisionSystem());
         param1.addSystem(new ColorDisplaySystem());
         param1.addSystem(new MotionTargetSystem());
         param1.addSystem(new RenderSystem());
         param1.addSystem(new EyeSystem(),92);
         param1.addSystem(new DressSystem(),92);
         param1.addSystem(new FlipPartSystem(),92);
         param1.addSystem(new DripPartSystem(),92);
         param1.addSystem(new ItemMotionSystem(),92);
         param1.addSystem(new TribePartSystem(),92);
      }
   }
}

