package game.data.specialAbility.islands.poptropicon
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.Graphics;
   import flash.display.MovieClip;
   import game.components.entity.character.Rig;
   import game.components.entity.character.part.MetaPart;
   import game.components.entity.character.part.PartLayer;
   import game.components.entity.character.part.item.ItemMotion;
   import game.components.hit.EntityIdList;
   import game.components.input.Input;
   import game.components.timeline.Timeline;
   import game.components.ui.Button;
   import game.data.animation.entity.character.Shield;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.scenes.con3.shared.rayReflect.ReflectToRayCollision;
   import game.util.CharUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   
   public class HoldShield extends SpecialAbility
   {
      
      public function HoldShield()
      {
         super();
      }
      
      override public function init(node:SpecialAbilityNode) : void
      {
         var charged:Boolean = false;
         var shieldButton:Entity = null;
         var button:Button = null;
         super.init(node);
         var rig:Rig = node.entity.get(Rig);
         var item:Entity = rig.getPart("item");
         var partLayer:PartLayer = item.get(PartLayer);
         partLayer.setInsert("arm1");
         var clip:MovieClip = Display(item.get(Display)).displayObject;
         if(item.get(MetaPart).currentData.asset == "poptropicon_worldguy")
         {
            charged = super.shellApi.checkEvent("weapons_powered_up","con3");
            if(charged)
            {
               clip.removeChild(clip["normal"]);
            }
            else
            {
               clip.removeChild(clip["powered"]);
            }
         }
         if(super.shellApi.island == "con3")
         {
            shieldButton = super.group.getEntityById("shieldButton");
            if(shieldButton)
            {
               button = shieldButton.get(Button);
               button.isSelected = true;
            }
         }
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var timeline:Timeline = null;
         if(!super.data.isActive)
         {
            if(CharUtils.getStateType(node.entity) == "stand")
            {
               CharUtils.setAnim(node.entity,Shield);
               timeline = node.entity.get(Timeline);
               timeline.handleLabel("loop",addShieldDeflection);
               node.entity.group.shellApi.triggerEvent("shield_activated");
               SceneUtil.getInput(node.entity.group).inputDown.add(onDown);
               this.setActive(true);
            }
         }
      }
      
      private function addShieldDeflection() : void
      {
         var item:Entity = null;
         var itemMotion:ItemMotion = null;
         var reflect:ReflectToRayCollision = null;
         var graphics:Graphics = null;
         if(super.data.isActive)
         {
            item = SkinUtils.getSkinPartEntity(super.entity,"item");
            item.add(new EntityIdList());
            itemMotion = item.get(ItemMotion);
            itemMotion.state = "";
            item.get(Spatial).rotation = 135;
            reflect = new ReflectToRayCollision();
            graphics = reflect.shape.graphics;
            graphics.clear();
            graphics.beginFill(255);
            graphics.drawRect(-75,-5,150,10);
            graphics.endFill();
            item.add(reflect);
         }
      }
      
      private function onDown(input:Input) : void
      {
         if(super.data.isActive)
         {
            this.stopShield();
            SceneUtil.getInput(super.group).inputDown.remove(onDown);
            this.setActive(false);
         }
      }
      
      private function stopShield() : void
      {
         var item:Entity = SkinUtils.getSkinPartEntity(super.entity,"item");
         item.remove(ReflectToRayCollision);
         var itemMotion:ItemMotion = item.get(ItemMotion);
         if(itemMotion)
         {
            itemMotion.state = "shoulder";
         }
         CharUtils.stateDrivenOn(super.entity);
         super.shellApi.triggerEvent("shield_deactivated");
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         var shieldButton:Entity = null;
         var button:Button = null;
         this.stopShield();
         var item:Entity = SkinUtils.getSkinPartEntity(node.entity,"item");
         var partLayer:PartLayer = item.get(PartLayer);
         if(partLayer)
         {
            partLayer.setInsert("arm1",false);
         }
         if(super.shellApi.island == "con3")
         {
            shieldButton = super.group.getEntityById("shieldButton");
            if(shieldButton)
            {
               button = shieldButton.get(Button);
               button.isSelected = false;
            }
         }
      }
   }
}

