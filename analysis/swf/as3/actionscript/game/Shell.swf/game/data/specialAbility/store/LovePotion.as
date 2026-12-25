package game.data.specialAbility.store
{
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.render.FollowDisplayIndex;
   import game.creators.entity.EmitterCreator;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.entity.character.CharacterUpdateNode;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.render.FollowDisplayIndexSystem;
   import game.util.BitmapUtils;
   import game.util.DisplayAlignment;
   import game.util.EntityUtils;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.actions.Fade;
   import org.flintparticles.common.actions.ScaleImage;
   import org.flintparticles.common.counters.Random;
   import org.flintparticles.common.easing.Sine;
   import org.flintparticles.common.initializers.BitmapImage;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.twoD.actions.LinearDrag;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.LineZone;
   import org.osflash.signals.Signal;
   
   public class LovePotion extends SpecialAbility
   {
      
      private var npcs:Array = [];
      
      private var selectCharacter:MovieClip;
      
      private var heart:MovieClip;
      
      public function LovePotion()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var background:DisplayObjectContainer = null;
         var nodeList:NodeList = null;
         var characterNode:CharacterUpdateNode = null;
         var interaction:Interaction = null;
         if(!this.data.isActive)
         {
            this.shellApi.loadFile(this.shellApi.assetPrefix + "ui/elements/select_character.swf",selectCharacterLoaded);
            this.shellApi.loadFile(this.shellApi.assetPrefix + "specialAbility/objects/heart.swf",heartLoaded);
            node.entity.group.addSystem(new FollowDisplayIndexSystem());
            this.data.isActive = true;
            background = shellApi.screenManager.backgroundContainer;
            nodeList = this.shellApi.currentScene.systemManager.getNodeList(CharacterUpdateNode);
            characterNode = nodeList.head;
            while(characterNode)
            {
               if(background.hitTestObject(characterNode.display.displayObject))
               {
                  npcs.push(characterNode);
                  interaction = characterNode.entity.get(Interaction);
                  if(interaction)
                  {
                     if(!interaction.click)
                     {
                        interaction.click = new Signal();
                     }
                     interaction.click.add(this.setLovePotion);
                  }
               }
               characterNode = characterNode.next;
            }
         }
      }
      
      private function heartLoaded(clip:MovieClip) : void
      {
         heart = clip;
      }
      
      private function selectCharacterLoaded(clip:MovieClip) : void
      {
         if(this.data.isActive)
         {
            if(clip)
            {
               selectCharacter = clip;
               this.shellApi.currentScene.overlayContainer.addChildAt(clip,0);
               DisplayAlignment.alignToArea(clip,new Rectangle(0,10,this.shellApi.viewportWidth,this.shellApi.viewportHeight),null,"mid_x_min_y");
            }
         }
      }
      
      override public function update(node:SpecialAbilityNode, time:Number) : void
      {
         var motion:Motion = null;
         if(this.data.isActive)
         {
            motion = node.entity.get(Motion);
            if(motion)
            {
               if(motion.velocity.length > 20)
               {
                  this.data.isActive = false;
                  this.data.remove();
               }
            }
         }
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         var interaction:Interaction = null;
         if(selectCharacter && selectCharacter.parent)
         {
            selectCharacter.parent.removeChild(selectCharacter);
         }
         selectCharacter = null;
         heart = null;
         for each(var characterNode:CharacterUpdateNode in npcs)
         {
            if(characterNode.entity)
            {
               interaction = characterNode.entity.get(Interaction);
               if(interaction)
               {
                  interaction.click.remove(this.setLovePotion);
               }
            }
         }
         this.data.isActive = false;
         this.data.remove();
      }
      
      private function setLovePotion(entity:Entity) : void
      {
         var emitter2D:Emitter2D = null;
         var bitmapData:BitmapData = null;
         var display:DisplayObject = null;
         if(!heart)
         {
            return;
         }
         this.data.isActive = false;
         this.data.remove();
         var hearts:Entity = EntityUtils.getChildById(entity,"love_potion");
         if(hearts)
         {
            hearts.group.removeEntity(hearts);
         }
         else
         {
            emitter2D = new Emitter2D();
            emitter2D.counter = new Random(2,6);
            bitmapData = BitmapUtils.createBitmapData(heart);
            emitter2D.addInitializer(new BitmapImage(bitmapData,true));
            emitter2D.addInitializer(new Position(new LineZone(new Point(-15,0),new Point(15,0))));
            emitter2D.addInitializer(new Velocity(new LineZone(new Point(0,-300),new Point(0,-200))));
            emitter2D.addInitializer(new Lifetime(1.2));
            emitter2D.addAction(new Age(Sine.easeIn));
            emitter2D.addAction(new Move());
            emitter2D.addAction(new Fade());
            emitter2D.addAction(new LinearDrag(2));
            emitter2D.addAction(new ScaleImage(0.1,1));
            display = Display(entity.get(Display)).displayObject;
            hearts = EmitterCreator.create(this,display.parent,emitter2D,10,-40,entity,null,entity.get(Spatial),true,true);
            hearts.add(new Id("love_potion"));
            hearts.add(new FollowDisplayIndex(display,1));
         }
      }
   }
}

