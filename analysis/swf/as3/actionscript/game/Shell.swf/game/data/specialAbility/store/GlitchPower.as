package game.data.specialAbility.store
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.group.Scene;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.data.TimedEvent;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.scenes.mocktropica.mockLoadingScreen.components.PixelCollapseComponent;
   import game.scenes.mocktropica.mockLoadingScreen.systems.PixelCollapseSystem;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   
   public class GlitchPower extends SpecialAbility
   {
      
      private var effectEntity:Entity;
      
      public function GlitchPower()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var container:DisplayObjectContainer = null;
         var pixelCollapseClip:MovieClip = null;
         if(!super.data.isActive)
         {
            container = node.entity.get(Display).container;
            SceneUtil.lockInput(super.group);
            super.group.addSystem(new PixelCollapseSystem(),10);
            pixelCollapseClip = new MovieClip();
            pixelCollapseClip.x = 0;
            pixelCollapseClip.y = 0;
            Scene(super.group).overlayContainer.addChild(pixelCollapseClip);
            effectEntity = EntityUtils.createSpatialEntity(super.group,pixelCollapseClip);
            effectEntity.add(new Id("pixelCollapseEntity"));
            effectEntity.add(new PixelCollapseComponent(Display(effectEntity.get(Display)),super.shellApi.viewportWidth,super.shellApi.viewportHeight,20));
            SceneUtil.addTimedEvent(super.group,new TimedEvent(7.5,1,Command.create(deactivate,node)));
         }
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         SceneUtil.lockInput(group,false);
         if(effectEntity)
         {
            group.removeEntity(effectEntity);
         }
         super.setActive(false);
         group.shellApi.log("deactivate glitch power, random id: " + Math.round(Math.random() * 1000));
      }
   }
}

