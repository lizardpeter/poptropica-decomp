package game.adparts.systems
{
   import ash.core.Engine;
   import game.adparts.nodes.AdVideoNode;
   import game.systems.GameSystem;
   
   public class AdVideoSystem extends GameSystem
   {
      
      private var _playing:AdVideoNode;
      
      public function AdVideoSystem()
      {
         super(AdVideoNode,updateNode,null,nodeRemoved);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(AdVideoNode);
         super.removeFromEngine(systemManager);
      }
      
      private function updateNode(node:AdVideoNode, time:Number) : void
      {
         var vStatus:String = node.adVideo.pStatus;
         switch(vStatus)
         {
            case "start":
               node.adVideo.fnPlay();
               _playing = node;
               break;
            case "playing":
               node.adVideo.checkProgressForVAST();
               if(_playing != node)
               {
                  node.adVideo.fnStop();
               }
               break;
            case "replay":
               node.adVideo.fnReplay();
               _playing = node;
         }
      }
      
      private function nodeRemoved(node:AdVideoNode) : void
      {
         node.adVideo.fnDispose();
      }
   }
}

