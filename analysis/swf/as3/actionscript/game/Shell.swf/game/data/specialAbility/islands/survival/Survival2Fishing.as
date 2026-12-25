package game.data.specialAbility.islands.survival
{
   import flash.display.MovieClip;
   import game.components.entity.Dialog;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.scenes.survival2.Survival2Events;
   
   public class Survival2Fishing extends Fishing
   {
      
      private var _events:Survival2Events = new Survival2Events();
      
      public function Survival2Fishing()
      {
         super();
      }
      
      override public function init(node:SpecialAbilityNode) : void
      {
         super.init(node);
         if(scene != null)
         {
            determineShowLine(partDisplay);
         }
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         determineShowLine(partDisplay);
         if(!super.shellApi.checkItemUsedUp("hook"))
         {
            Dialog(node.entity.get(Dialog)).sayById("no_hook");
            return;
         }
         var shoelace1:Boolean = super.shellApi.checkItemUsedUp("shoelace1");
         var shoelace2:Boolean = super.shellApi.checkItemUsedUp("shoelace2");
         if(shoelace1 && shoelace2)
         {
            _defaultLineLength = 425;
         }
         else if(shoelace1 || shoelace2)
         {
            _defaultLineLength = 265;
         }
         super.bait = super.shellApi.getUserField("bait",super.shellApi.island) as String;
         if(!super.bait)
         {
            super.bait = "none";
         }
         super.activate(node);
      }
      
      private function determineShowLine(partDisplay:MovieClip) : Boolean
      {
         if(super.shellApi.checkItemUsedUp("shoelace2") || super.shellApi.checkItemUsedUp("shoelace1") || super.shellApi.checkItemUsedUp("hook"))
         {
            partDisplay.noLine.visible = false;
            partDisplay.hasLine.visible = true;
            return true;
         }
         partDisplay.noLine.visible = true;
         partDisplay.hasLine.visible = false;
         return false;
      }
   }
}

