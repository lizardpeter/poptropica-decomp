package game.scenes.myth.shared.abilities
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.group.Group;
   import engine.util.Command;
   import flash.display.Sprite;
   import flash.filters.GlowFilter;
   import game.components.motion.WaveMotion;
   import game.data.WaveMotionData;
   import game.data.animation.entity.character.Salute;
   import game.data.character.LookData;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.scene.template.AudioGroup;
   import game.scenes.myth.shared.components.ElectrifyComponent;
   import game.scenes.myth.shared.systems.ElectrifySystem;
   import game.util.CharUtils;
   import game.util.MotionUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   
   public class Electrify extends SpecialAbility
   {
      
      private var group:Group;
      
      public function Electrify()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var motion:Motion = null;
         group = node.owning.group;
         var entity:Entity = node.entity;
         var sequence:Vector.<Class> = new Vector.<Class>();
         if(!group.shellApi.checkEvent("zeus_appears_throne"))
         {
            group.shellApi.triggerEvent("cannot_use_poseidon");
         }
         else
         {
            motion = group.shellApi.player.get(Motion);
            if(motion.velocity.x == 0 && motion.velocity.y == 0)
            {
               MotionUtils.zeroMotion(node.entity);
               SceneUtil.lockInput(node.owning.group);
               CharUtils.setAnim(node.entity,Salute);
               if(!super.data.isActive)
               {
                  super.setActive(true);
                  CharUtils.getTimeline(entity).handleLabel("raised",Command.create(setLook,node));
               }
               else
               {
                  CharUtils.getTimeline(entity).handleLabel("raised",Command.create(removeLook,node));
               }
               CharUtils.getTimeline(entity).handleLabel("ending",Command.create(unlock,node));
            }
         }
      }
      
      private function setLook(node:SpecialAbilityNode) : void
      {
         var sprite:Sprite = null;
         var startX:Number = NaN;
         var startY:Number = NaN;
         var colorFill:GlowFilter = null;
         var colorGlow:GlowFilter = null;
         var whiteOutline:GlowFilter = null;
         var filters:Array = null;
         var number:int = 0;
         var entity:Entity = node.entity;
         var lookData:LookData = new LookData();
         var display:Display = entity.get(Display);
         var electrify:ElectrifyComponent = new ElectrifyComponent();
         if(!PlatformUtils.isMobileOS)
         {
            colorFill = new GlowFilter(16777215,1,100,100,1,1,true);
            colorGlow = new GlowFilter(16777215,1,20,20,1,1);
            whiteOutline = new GlowFilter(16777215,1,8,8,1,1,true);
            filters = new Array(colorFill,whiteOutline,colorGlow);
            display.displayObject.filters = filters;
         }
         var waveMotion:WaveMotion = new WaveMotion();
         var waveMotionData:WaveMotionData = new WaveMotionData("y",10,0.02);
         waveMotion.add(waveMotionData);
         for(number = 0; number < 10; )
         {
            sprite = new Sprite();
            startX = Math.random() * 120 - 60;
            startY = Math.random() * 280 - 140;
            sprite.graphics.lineStyle(1,16777215);
            sprite.graphics.moveTo(startX,startY);
            electrify.sparks.push(sprite);
            electrify.lastX.push(startX);
            electrify.lastY.push(startY);
            electrify.childNum.push(display.displayObject.numChildren);
            display.displayObject.addChildAt(sprite,display.displayObject.numChildren);
            number++;
         }
         entity.add(electrify);
         var audioGroup:AudioGroup = node.owning.group.getGroupById("audioGroup") as AudioGroup;
         audioGroup.addAudioToEntity(entity);
         group.shellApi.triggerEvent("electrify_player");
         group.addSystem(new ElectrifySystem());
      }
      
      private function unlock(node:SpecialAbilityNode) : void
      {
         var entity:Entity = node.entity;
         SceneUtil.lockInput(node.owning.group,false);
      }
      
      private function removeLook(node:SpecialAbilityNode) : void
      {
         var number:int = 0;
         var entity:Entity = node.entity;
         var display:Display = entity.get(Display);
         display.displayObject.filters = [];
         for(number = 0; number < 10; )
         {
            display.displayObject.removeChildAt(display.displayObject.numChildren - 1);
            number++;
         }
         entity.remove(ElectrifyComponent);
         group.shellApi.triggerEvent("delectrify_player");
         super.setActive(false);
      }
   }
}

