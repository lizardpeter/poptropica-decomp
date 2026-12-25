package game.systems.entity.character
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.tools.ListIteratingSystem;
   import engine.ShellApi;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.animation.FSMControl;
   import game.components.entity.DepthChecker;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.entity.character.BitmapCharacter;
   import game.components.entity.character.Character;
   import game.components.entity.character.CharacterWander;
   import game.components.entity.character.Creature;
   import game.components.entity.character.DrawLimb;
   import game.components.entity.character.Npc;
   import game.components.entity.character.Player;
   import game.components.entity.character.Rig;
   import game.components.entity.character.Skin;
   import game.components.entity.character.Talk;
   import game.components.entity.character.animation.AnimationControl;
   import game.components.entity.character.animation.AnimationSequencer;
   import game.components.entity.character.part.SkinPart;
   import game.components.entity.collider.ItemCollider;
   import game.components.input.MotionControlInputMap;
   import game.components.motion.Edge;
   import game.components.motion.EdgeState;
   import game.components.motion.FollowTarget;
   import game.components.motion.MotionControl;
   import game.components.motion.MotionTarget;
   import game.components.motion.Navigation;
   import game.components.motion.Spring;
   import game.components.render.Line;
   import game.components.render.PlatformDepthCollider;
   import game.components.scene.SceneInteraction;
   import game.creators.entity.AnimationSlotCreator;
   import game.creators.entity.RigCreator;
   import game.creators.entity.SkinCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.animation.entity.character.Stand;
   import game.data.character.CharacterData;
   import game.data.character.DrawLimbData;
   import game.data.character.DrawLimbParser;
   import game.data.character.DrawLimbSet;
   import game.data.character.EdgeData;
   import game.data.character.LookData;
   import game.data.character.SizeData;
   import game.data.character.SizeParser;
   import game.data.character.VariantData;
   import game.data.character.VariantLibrary;
   import game.data.motion.spring.SpringData;
   import game.data.motion.spring.SpringParser;
   import game.data.motion.spring.SpringSet;
   import game.data.scene.labels.LabelData;
   import game.nodes.entity.character.CharacterUpdateNode;
   import game.scene.template.CharacterGroup;
   import game.util.CharUtils;
   import game.util.PlatformUtils;
   import game.util.TimelineUtils;
   import org.osflash.signals.Signal;
   
   public class CharacterUpdateSystem extends ListIteratingSystem
   {
      
      [Inject]
      public var _variantLibrary:VariantLibrary;
      
      [Inject]
      public var _shellApi:ShellApi;
      
      private const HIT_AREA_WIDTH:int = 250;
      
      private const HIT_AREA_HEIGHT:int = 300;
      
      public var loadComplete:Signal;
      
      public var sceneBounds:Rectangle;
      
      private var _springParser:SpringParser;
      
      private var _limbParser:DrawLimbParser;
      
      private var _rigCreator:RigCreator;
      
      private var _skinCreator:SkinCreator;
      
      private var _sizeParser:SizeParser;
      
      private var _charGroup:CharacterGroup;
      
      public function CharacterUpdateSystem()
      {
         super(CharacterUpdateNode,updateNode);
         super._defaultPriority = 2;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         super.addToEngine(param1);
         _rigCreator = new RigCreator();
         _skinCreator = new SkinCreator();
         _springParser = new SpringParser();
         _limbParser = new DrawLimbParser();
         _sizeParser = new SizeParser();
         _charGroup = super.group.getGroupById("characterGroup") as CharacterGroup;
         loadComplete = new Signal();
      }
      
      private function updateNode(param1:CharacterUpdateNode, param2:Number) : void
      {
         var _loc3_:Character = param1.character;
         if(_loc3_.nextCharData != null)
         {
            if(_loc3_.nextCharData != _loc3_.currentCharData)
            {
               if(_loc3_.currentCharData == null)
               {
                  createCharacter(param1);
               }
               else
               {
                  updateFromCharData(param1);
               }
            }
         }
      }
      
      private function updateFromCharData(param1:CharacterUpdateNode) : void
      {
         var _loc12_:MotionTarget = null;
         var _loc2_:Npc = null;
         var _loc8_:CharacterWander = null;
         var _loc6_:Motion = null;
         var _loc7_:AnimationSequencer = null;
         var _loc5_:SkinPart = null;
         var _loc3_:CharacterData = param1.character.nextCharData;
         var _loc9_:Skin = param1.entity.get(Skin);
         if(_loc9_)
         {
            _loc9_.applyLook(_loc3_.look);
         }
         this.setSpatialFromEdge(param1);
         if(!isNaN(_loc3_.scale))
         {
            CharUtils.setScale(param1.entity,_loc3_.scale);
         }
         if(param1.character.type == "npc")
         {
            _loc12_ = param1.entity.get(MotionTarget);
            _loc12_.targetX = param1.spatial.x;
            _loc12_.targetY = param1.spatial.y;
            _loc2_ = param1.entity.get(Npc);
            _loc2_.ignoreDepth = _loc3_.ignoreDepth;
            param1.character.costumizable = _loc3_.costumizable;
            if(_loc3_.range != null)
            {
               if(_loc3_.range.length > 0)
               {
                  _loc8_ = param1.entity.get(CharacterWander);
                  if(_loc8_ == null)
                  {
                     _loc8_ = new CharacterWander();
                     param1.entity.add(_loc8_);
                  }
                  _loc8_.rangeX = _loc3_.range.x;
                  _loc8_.rangeY = _loc3_.range.y;
                  _loc6_ = param1.entity.get(Motion);
                  if(_loc6_ == null)
                  {
                     _loc6_ = new Motion();
                     _loc6_.maxVelocity = new Point(200,200);
                     param1.entity.add(_loc6_);
                  }
               }
            }
            if(_loc3_.addToolTip || param1.character._charSceneData.addToolTip)
            {
               addToolTip(param1.entity,_loc3_);
            }
         }
         if(_loc3_.animSequence != null)
         {
            _loc7_ = AnimationControl(param1.entity.get(AnimationControl)).getEntityAt(0).get(AnimationSequencer);
            _loc7_.defaultSequence = _loc3_.animSequence;
            _loc7_.start = true;
         }
         param1.character.currentCharData = param1.character.nextCharData;
         var _loc10_:AnimationControl = param1.entity.get(AnimationControl);
         if(_loc10_)
         {
            _loc10_.sleeping(true);
         }
         var _loc4_:Rig = param1.entity.get(Rig);
         if(_loc4_)
         {
            _loc4_.jointsSleeping(true);
         }
         if(_loc9_)
         {
            _loc9_.partsLoading.length = 0;
            _loc9_.lookLoadComplete.addOnce(Command.create(partsComplete,param1.entity));
            for each(var _loc11_:Entity in _loc4_.parts)
            {
               _loc5_ = _loc11_.get(SkinPart);
               if(_loc5_)
               {
                  if(_loc5_._invalidate)
                  {
                     _loc9_.partsLoading.push(_loc5_.id);
                     _loc5_.loaded.addOnce(_loc9_.partLoaded);
                  }
               }
            }
         }
         else if(param1.character.currentCharData.movieClip)
         {
            param1.entity.group.shellApi.loadFile(param1.entity.group.shellApi.assetPrefix + param1.character.currentCharData.movieClip,Command.create(movieClipLoaded,param1));
         }
      }
      
      public function addToolTip(param1:Entity, param2:CharacterData) : void
      {
         var _loc3_:LabelData = param2.label;
         if(_loc3_ == null)
         {
            _loc3_ = new LabelData();
            _loc3_.type = "click";
         }
         ToolTipCreator.addToEntity(param1,_loc3_.type,_loc3_.text,_loc3_.offset,true,1);
      }
      
      private function movieClipLoaded(param1:MovieClip, param2:CharacterUpdateNode) : void
      {
         var _loc3_:Edge = null;
         var _loc4_:DisplayObject = null;
         var _loc5_:Talk = null;
         if(param1)
         {
            param1.gotoAndStop(1);
            _loc3_ = new Edge();
            _loc4_ = param1.getChildByName("edge");
            if(_loc4_)
            {
               _loc3_.unscaled = _loc4_.getBounds(_loc4_.parent);
            }
            this.addDialog(param2.entity,param2.character.nextCharData,null);
            param2.entity.add(_loc3_);
            this.setSpatialFromEdge(param2);
            param2.display.swapDisplayObject(param1);
            this.addSceneInteraction(param2);
            TimelineUtils.convertAllClips(param1,null,param2.entity.group,true,32,param2.entity);
            _loc5_ = param2.entity.get(Talk);
            _loc5_.instances.push(param2.character.nextCharData.talkMouth);
            param2.entity.add(new BitmapCharacter());
         }
         param2.character.loadComplete.dispatch();
      }
      
      private function partsComplete(param1:Entity) : void
      {
         var _loc3_:AnimationControl = param1.get(AnimationControl);
         _loc3_.removeSleep();
         Rig(param1.get(Rig)).removeSleep();
         var _loc4_:FSMControl = param1.get(FSMControl);
         if(_loc4_)
         {
            CharUtils.stateDrivenOn(param1);
         }
         var _loc2_:Character = param1.get(Character);
         if(_loc2_.type != "player")
         {
            Sleep(param1.get(Sleep)).ignoreOffscreenSleep = false;
         }
         _loc2_.loadComplete.dispatch();
      }
      
      private function createCharacter(param1:CharacterUpdateNode) : void
      {
         var _loc2_:VariantData = getVariantData(param1.character.variant);
         if(_loc2_)
         {
            initChar(param1,_loc2_);
            updateFromCharData(param1);
         }
      }
      
      private function getVariantData(param1:String) : VariantData
      {
         var _loc2_:VariantData = _variantLibrary.getVariantData(param1);
         if(!_loc2_)
         {
            if(param1 == "movieclip")
            {
               _loc2_ = _variantLibrary.createVariantData(param1);
               _variantLibrary.onXMLLoaded(_loc2_);
            }
            else
            {
               _variantLibrary.add(param1);
            }
         }
         return _loc2_;
      }
      
      private function initChar(param1:CharacterUpdateNode, param2:VariantData) : void
      {
         var _loc16_:SizeData = null;
         var _loc10_:Edge = null;
         var _loc6_:EdgeState = null;
         var _loc14_:AnimationControl = null;
         var _loc9_:Rig = null;
         var _loc7_:LookData = null;
         var _loc15_:* = null;
         var _loc5_:MotionControl = null;
         var _loc18_:MotionTarget = null;
         var _loc13_:Entity = param1.entity;
         var _loc3_:Display = param1.display;
         var _loc4_:CharacterData = param1.character.nextCharData;
         var _loc8_:Sleep = param1.entity.get(Sleep);
         if(_loc8_ == null)
         {
            _loc8_ = new Sleep();
         }
         _loc8_.sleeping = false;
         _loc8_.ignoreOffscreenSleep = true;
         _loc13_.add(_loc8_);
         switch(param1.character.variant)
         {
            case "creature":
               _loc4_.costumizable = false;
               _loc13_.add(new Creature());
               break;
            case "ape":
               _loc4_.costumizable = false;
               _loc13_.add(new Creature("ape"));
               break;
            case "movieclip":
               _loc4_.costumizable = false;
         }
         if(param1.character.variant != "movieclip")
         {
            _loc16_ = _sizeParser.parse(param2.sizeXml);
            param1.spatial.scale = param1.character.scaleDefault = isNaN(_loc4_.scale) ? _loc16_.scale : _loc4_.scale;
            _loc10_ = new Edge();
            _loc6_ = new EdgeState();
            for each(var _loc17_:EdgeData in _loc16_.edgeDatas)
            {
               _loc6_.add(_loc17_);
               _loc10_.unscaled.left = _loc17_.left;
               _loc10_.unscaled.top = _loc17_.top;
               _loc10_.unscaled.right = _loc17_.right;
               _loc10_.unscaled.bottom = _loc17_.bottom;
            }
            _loc13_.add(_loc10_);
            _loc14_ = new AnimationControl();
            _loc13_.add(_loc14_);
            if(_loc4_.dynamicParts || PlatformUtils.isDesktop)
            {
               _loc9_ = _rigCreator.create(param1.owningGroup.group,_loc13_,param2.rigXml);
               _loc13_.add(_loc9_);
               _skinCreator.create(param1.owningGroup.group,_loc13_,_loc9_,param2.skinXml);
            }
            else
            {
               _loc7_ = _skinCreator.parseLookData(param2.skinXml);
               _loc7_.merge(_loc4_.look);
               _loc9_ = new Rig();
               _loc9_.data = _rigCreator.rigParser.parseWithLook(param2.rigXml,_loc7_);
               _rigCreator.createJointsParts(param1.owningGroup.group,_loc13_,_loc9_);
               _loc13_.add(_loc9_);
               _skinCreator.create(param1.owningGroup.group,_loc13_,_loc9_,param2.skinXml);
            }
            if(param2.springXml)
            {
               if(param1.character.type == "portrait")
               {
                  createFollowTargets(_loc13_,_loc9_,param2.springXml);
               }
               else
               {
                  createSprings(_loc13_,_loc9_,param2.springXml);
               }
            }
            if(param1.character.variant != "head" && param1.character.variant != "mannequin")
            {
               createDrawLimbs(_loc13_,_loc9_,param1.character.variant,param2.limbXml);
            }
            AnimationSlotCreator.create(_loc13_,null,0);
         }
         var _loc11_:int = 250;
         var _loc12_:int = 300;
         switch(param1.character.type)
         {
            case "player":
               _loc13_.add(new Player());
               _loc13_.add(new PlatformDepthCollider(1));
               addDialog(_loc13_,_loc4_,_loc16_);
               _charGroup.addFSM(_loc13_,false);
               _charGroup.addAudio(_loc13_);
               _loc13_.add(new MotionControlInputMap());
               _loc13_.add(new Navigation());
               MotionControl(_loc13_.get(MotionControl)).moveToTarget = false;
               _loc13_.add(new ItemCollider());
               _loc13_.add(new DepthChecker());
               InteractionCreator.addToEntity(_loc13_,["keyDown","keyUp"]);
               _loc3_.displayObject.mouseChildren = false;
               break;
            case "npc":
               _loc13_.add(new Npc());
               _loc13_.add(new Audio());
               _loc5_ = new MotionControl();
               _loc5_.lockInput = true;
               _loc13_.add(_loc5_);
               _loc18_ = new MotionTarget();
               _loc13_.add(_loc18_);
               if(param1.character.variant != "movieclip")
               {
                  this.addDialog(_loc13_,_loc4_,_loc16_);
                  this.addHitArea(param1);
                  this.addSceneInteraction(param1);
                  CharUtils.setAnim(_loc13_,Stand);
               }
               break;
            case "dummy":
               CharUtils.setAnim(_loc13_,Stand);
               break;
            case "portrait":
               CharUtils.setAnim(_loc13_,Stand);
               CharUtils.getTimeline(_loc13_).stop();
         }
      }
      
      private function setSpatialFromEdge(param1:CharacterUpdateNode) : void
      {
         var _loc2_:CharacterData = param1.character.nextCharData;
         if(param1.character.nextCharData.position != null)
         {
            param1.spatial.x = _loc2_.position.x;
            param1.spatial.y = _loc2_.position.y;
         }
         else
         {
            param1.spatial.x = 0;
            param1.spatial.y = 0;
         }
         var _loc3_:Edge = param1.entity.get(Edge);
         if(_loc3_)
         {
            param1.spatial.y -= _loc3_.unscaled.bottom * param1.spatial.scaleY;
         }
         if(param1.spatial.scaleX >= 0 && _loc2_.direction == "right")
         {
            param1.spatial.scaleX *= -1;
         }
         else if(param1.spatial.scaleX < 0 && _loc2_.direction == "left")
         {
            param1.spatial.scaleX *= -1;
         }
      }
      
      private function addSceneInteraction(param1:CharacterUpdateNode) : void
      {
         var _loc3_:SceneInteraction = new SceneInteraction();
         _loc3_.offsetX = 120;
         _loc3_.offsetY = 0;
         _loc3_.minTargetDelta.x = 25;
         _loc3_.minTargetDelta.y = 100;
         param1.entity.add(_loc3_);
         var _loc2_:Interaction = InteractionCreator.addToEntity(param1.entity,["click"]);
      }
      
      private function addHitArea(param1:CharacterUpdateNode, param2:Number = 1) : void
      {
         var _loc4_:Edge = param1.entity.get(Edge);
         var _loc5_:Display = param1.display;
         var _loc3_:MovieClip = _loc5_.displayObject as MovieClip;
         _loc3_.graphics.beginFill(16777215,0);
         _loc3_.graphics.drawRect(-125,-176.47058823529412,250,300);
         _loc3_.graphics.endFill();
      }
      
      private function addDialog(param1:Entity, param2:CharacterData, param3:SizeData) : void
      {
         var _loc4_:Dialog = param1.get(Dialog);
         if(_loc4_ == null)
         {
            _loc4_ = new Dialog();
            param1.add(_loc4_);
         }
         _loc4_.faceSpeaker = param2.faceSpeaker;
         if(param3 && param3.dialogPositionPercent)
         {
            _loc4_.dialogPositionPercents = param3.dialogPositionPercent;
         }
         else
         {
            _loc4_.dialogPositionPercents = new Point(0,1);
         }
         var _loc5_:Talk = new Talk();
         if(param2.talkMouth)
         {
            _loc5_.talkPart = param2.talkMouth;
         }
         param1.add(_loc5_);
      }
      
      private function createSprings(param1:Entity, param2:Rig, param3:XML) : void
      {
         var _loc4_:Spring = null;
         var _loc6_:SpringData = null;
         var _loc7_:SpringSet = null;
         var _loc5_:Entity = null;
         var _loc9_:* = null;
         var _loc8_:int = 0;
         _loc7_ = _springParser.parseSet(param3);
         _loc8_ = 0;
         while(_loc8_ < _loc7_.springs.length)
         {
            _loc6_ = _loc7_.springs[_loc8_];
            _loc5_ = param2.getJoint(_loc6_.joint);
            if(_loc5_ != null)
            {
               if(_loc6_.rotateByVelocity)
               {
                  _loc6_.rotateRatio = 0.5;
               }
               else if(_loc6_.rotateByLeader)
               {
                  _loc6_.rotateRatio = 0.8;
               }
               _loc4_ = new Spring();
               _loc4_.applyData(_loc6_);
               _loc4_.startPositioned = true;
               _loc4_.leader = param2.getJoint(_loc6_.leader).get(Spatial);
               _loc5_.add(_loc4_);
            }
            _loc8_++;
         }
      }
      
      private function createFollowTargets(param1:Entity, param2:Rig, param3:XML) : void
      {
         var _loc5_:FollowTarget = null;
         var _loc4_:SpringData = null;
         var _loc9_:Entity = null;
         var _loc8_:Entity = null;
         var _loc7_:int = 0;
         var _loc6_:SpringSet = _springParser.parseSet(param3);
         _loc7_ = 0;
         while(_loc7_ < _loc6_.springs.length)
         {
            _loc4_ = _loc6_.springs[_loc7_];
            _loc9_ = param2.getJoint(_loc4_.joint);
            _loc8_ = param2.getJoint(_loc4_.leader);
            if(!(_loc9_ == null || _loc8_ == null))
            {
               _loc5_ = new FollowTarget();
               _loc5_.target = _loc8_.get(Spatial);
               _loc5_.offset = new Point(_loc4_.offsetX,_loc4_.offsetY);
               _loc9_.add(_loc5_);
            }
            _loc7_++;
         }
      }
      
      private function createDrawLimbs(param1:Entity, param2:Rig, param3:String, param4:XML = null) : void
      {
         var _loc10_:Line = null;
         var _loc6_:Number = NaN;
         var _loc8_:int = 0;
         var _loc9_:DrawLimb = null;
         var _loc7_:Entity = null;
         var _loc12_:DrawLimbData = null;
         var _loc11_:DrawLimbSet = null;
         var _loc5_:int = 0;
         _loc11_ = _limbParser.parseSet(param4);
         _loc5_ = 0;
         while(_loc5_ < _loc11_.limbs.length)
         {
            _loc12_ = _loc11_.limbs[_loc5_];
            _loc10_ = new Line();
            _loc7_ = CharUtils.getPart(param1,_loc12_.joint);
            if(_loc7_ != null)
            {
               _loc9_ = new DrawLimb();
               _loc9_.leader = param2.getJoint(_loc12_.leader).get(Spatial);
               _loc9_.applyData(_loc12_);
               _loc10_.lineWidth = _loc9_.lineWidth;
               _loc7_.add(_loc9_);
               _loc7_.add(_loc10_);
            }
            _loc5_++;
         }
      }
   }
}

