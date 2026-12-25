package game.scenes.myth.mountOlympus3.bossStates
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import engine.components.Spatial;
   import engine.group.Group;
   import game.data.animation.entity.character.Hurt;
   import game.data.animation.entity.character.Soar;
   import game.scenes.myth.mountOlympus3.nodes.CloudCharacterStateNode;
   import game.scenes.myth.mountOlympus3.nodes.ZeusStateNode;
   import game.systems.animation.FSMState;
   import game.util.ClassUtils;
   import game.util.PlatformUtils;
   import game.util.SkinUtils;
   import game.util.TweenUtils;
   
   public class ZeusState extends FSMState
   {
      
      private static const GLOW:String = "glow";
      
      public static const MOVE:String = "move";
      
      public static const GUST:String = "gust";
      
      public static const BOLT:String = "bolt";
      
      public static const ORBS:String = "orbs";
      
      public static const CHARGE:String = "charge";
      
      public static const DEFEAT:String = "defeat";
      
      private static const EFFECTS:String = "effects";
      
      private static const END:String = "end";
      
      private static const SOAR:String = "soar";
      
      private static const STOP:String = "stop";
      
      private static const RAISED:String = "raised";
      
      private var _playerNode:CloudCharacterStateNode;
      
      public function ZeusState()
      {
         super();
      }
      
      public function get node() : ZeusStateNode
      {
         return ZeusStateNode(super._node);
      }
      
      override public function start() : void
      {
         setSoar();
         var target:Spatial = node.targetSpatial.target;
         if(target.x > node.spatial.x && node.spatial.scaleX > 0 || target.x < node.spatial.x && node.spatial.scaleX < 0)
         {
            node.spatial.scaleX *= -1;
         }
      }
      
      public function get playerNode() : CloudCharacterStateNode
      {
         var group:Group = null;
         var systemManager:Engine = null;
         var cloudPlayerNodeList:NodeList = null;
         if(!_playerNode)
         {
            group = node.owningGroup.group;
            systemManager = node.owningGroup.group.shellApi.groupManager.systemManager;
            cloudPlayerNodeList = systemManager.getNodeList(CloudCharacterStateNode);
            _playerNode = cloudPlayerNodeList.head as CloudCharacterStateNode;
         }
         return _playerNode;
      }
      
      public function moveToNext() : void
      {
         if(node.fsmControl.state.type != "defeat")
         {
            node.fsmControl.setState("move");
         }
      }
      
      public function setInvincible(active:Boolean = true) : void
      {
         var i:int = 0;
         node.boss.invincible = active;
         node.electric.on = active;
         if(active)
         {
            node.audio.playCurrentAction("glow");
            if(!PlatformUtils.isMobileOS)
            {
               node.display.displayObject.filters = new Array(node.boss.colorFill,node.boss.whiteOutline,node.boss.colorGlow);
            }
            TweenUtils.globalTo(node.entity.group,node.display,0.5,{"alpha":0.9});
         }
         else
         {
            node.audio.stopAll("effects");
            if(!PlatformUtils.isMobileOS)
            {
               node.display.displayObject.filters = [];
            }
            for(i = 0; i < node.electric.sparks.length; )
            {
               node.electric.sparks[i].graphics.clear();
               i++;
            }
            TweenUtils.globalTo(node.entity.group,node.display,0.4,{"alpha":1});
         }
      }
      
      public function hurt(damage:int = 1) : void
      {
         node.boss.health -= damage;
         if(node.boss.health <= 0)
         {
            node.motion.zeroMotion();
            node.owningGroup.group.shellApi.triggerEvent("zeus_downed");
            node.fsmControl.setState("defeat");
         }
         else
         {
            node.boss.showHealthBar();
            if(ClassUtils.getClassByObject(node.primary.current) == Hurt)
            {
               node.timeline.gotoAndPlay(1);
            }
            else
            {
               node.primary.next = Hurt;
               node.timeline.lock = true;
            }
            node.timeline.handleLabel("ending",setSoar);
            if(node.boss.sequenceLevels.length > 0)
            {
               checkSequenceAdvance();
            }
         }
      }
      
      private function checkSequenceAdvance() : void
      {
         if(node.boss.health < node.boss.sequenceLevels[0])
         {
            node.boss.sequenceLevels.shift();
            node.boss.currentAttackSequence = node.boss.attackSequences.shift();
            node.boss.currentAttackIndex = 0;
         }
      }
      
      private function setSoar(... args) : void
      {
         if(ClassUtils.getClassByObject(node.primary.current) != Soar)
         {
            node.primary.next = Soar;
            node.timeline.lock = true;
            node.timeline.handleLabel("beginning",setFace);
         }
         else
         {
            setFace();
         }
      }
      
      private function setFace() : void
      {
         node.timeline.gotoAndPlay(3);
         SkinUtils.setEyeStates(node.entity,"mean");
         SkinUtils.setSkinPart(node.entity,"mouth","shadyCop");
      }
   }
}

