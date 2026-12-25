package game.scenes.timmy.shared
{
   import ash.core.Entity;
   import engine.components.Id;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import game.data.specialAbility.character.objects.ImpactResponse;
   import game.util.SkinUtils;
   
   public class TotalImpactResponse extends ImpactResponse
   {
      
      private var _parent:Group;
      
      public function TotalImpactResponse()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer, parent:Group) : void
      {
         this._parent = parent;
      }
      
      override public function activate(hitObject:Entity, projectile:Entity, callback:Function = null) : void
      {
         var id:Id = null;
         var player:Entity = null;
         var item:* = undefined;
         if(hitObject)
         {
            id = hitObject.get(Id);
            if(id && id.id == "total")
            {
               player = this._parent.getEntityById("player");
               item = SkinUtils.getSkinPart(player,"item").value;
               if(item == "crispy_rice_treats")
               {
                  this._parent.shellApi.triggerEvent("use_treats");
               }
               else if(item == "bonbons")
               {
                  this._parent.shellApi.triggerEvent("use_bonbons");
               }
            }
         }
         if(callback != null)
         {
            callback();
         }
      }
   }
}

