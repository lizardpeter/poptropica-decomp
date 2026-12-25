package game.data.specialAbility.character
{
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.creators.InteractionCreator;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import game.components.input.Input;
   import game.creators.ui.ToolTipCreator;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.entity.character.NpcNode;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.ui.card.CharacterContentView;
   import game.util.DisplayAlignment;
   
   public class MessWithNpcPower extends SpecialAbility
   {
      
      private var selectCharacter:MovieClip;
      
      public var _messWithSelf:Boolean = false;
      
      public function MessWithNpcPower()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var nodeList:NodeList = null;
         var interaction:Interaction = null;
         var npc:NpcNode = null;
         var input:Input = null;
         if(group is CharacterContentView)
         {
            return;
         }
         if(!this.data.isActive)
         {
            this.data.isActive = true;
            this.shellApi.loadFile(this.shellApi.assetPrefix + "ui/elements/select_character.swf",selectCharacterLoaded);
            nodeList = systemManager.getNodeList(NpcNode);
            npc = nodeList.head;
            while(npc)
            {
               interaction = npc.entity.get(Interaction);
               if(!interaction.lock)
               {
                  interaction.click.addOnce(messWithNpc);
               }
               npc = npc.next;
            }
            if(_messWithSelf)
            {
               interaction = InteractionCreator.addToEntity(shellApi.player,["click"]);
               interaction.click.addOnce(messWithNpc);
               ToolTipCreator.addToEntity(shellApi.player);
            }
            input = shellApi.inputEntity.get(Input);
            input.inputDown.addOnce(inputDown);
         }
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
               }
            }
         }
      }
      
      protected function inputDown(input:Input) : void
      {
         trace("clicked nothing");
         stopMessingAround();
      }
      
      protected function messWithNpc(npc:Entity) : void
      {
         trace("clicked npc");
         stopMessingAround();
      }
      
      protected function stopMessingAround() : void
      {
         var interaction:Interaction = null;
         var npc:NpcNode = null;
         this.data.isActive = false;
         if(selectCharacter)
         {
            if(selectCharacter.parent)
            {
               selectCharacter.parent.removeChild(selectCharacter);
            }
            selectCharacter = null;
         }
         var nodeList:NodeList = systemManager.getNodeList(NpcNode);
         npc = nodeList.head;
         while(npc)
         {
            interaction = npc.entity.get(Interaction);
            interaction.click.remove(messWithNpc);
            npc = npc.next;
         }
         if(_messWithSelf)
         {
            interaction = shellApi.player.get(Interaction);
            interaction.click.remove(messWithNpc);
            ToolTipCreator.removeFromEntity(shellApi.player);
         }
         var input:Input = shellApi.inputEntity.get(Input);
         input.inputDown.remove(inputDown);
      }
   }
}

