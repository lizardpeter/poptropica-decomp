package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.group.Group;
   import flash.display.MovieClip;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.scene.template.SceneUIGroup;
   import game.systems.actionChain.ActionCommand;
   import game.util.TimelineUtils;
   
   public class ShowOverlayAnimAction extends ActionCommand
   {
      
      private var swfPath:String;
      
      private var _popupClip:MovieClip;
      
      private var _popupClipEntity:Entity;
      
      private var _group:Group;
      
      private var _callback:Function;
      
      private var _sceneUIGroup:SceneUIGroup;
      
      public function ShowOverlayAnimAction(param1:String)
      {
         super();
         this.swfPath = param1;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         if(swfPath)
         {
            _callback = param1;
            _group = param2;
            param2.shellApi.loadFile(param2.shellApi.assetPrefix + swfPath,loadPopupComplete);
         }
      }
      
      private function loadPopupComplete(param1:MovieClip) : void
      {
         if(param1 == null)
         {
            _callback();
            return;
         }
         _popupClip = param1;
         _sceneUIGroup = _group.getGroupById("ui") as SceneUIGroup;
         _sceneUIGroup.container.addChild(param1);
         _popupClipEntity = new Entity();
         _popupClipEntity.add(new Display(param1,_sceneUIGroup.container));
         _popupClipEntity.add(new Spatial(0,0));
         _group.addEntity(_popupClipEntity);
         var _loc2_:Entity = TimelineUtils.convertClip(param1.content,_group);
         TimelineUtils.onLabel(_loc2_,"ending",endPopupAnim);
      }
      
      private function endPopupAnim() : void
      {
         _sceneUIGroup.container.removeChild(_popupClip);
         _group.removeEntity(_popupClipEntity);
         _popupClip = null;
         _popupClipEntity = null;
         _callback();
      }
   }
}

