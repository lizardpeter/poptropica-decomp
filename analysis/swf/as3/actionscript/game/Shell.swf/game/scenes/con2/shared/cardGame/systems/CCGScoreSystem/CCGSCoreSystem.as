package game.scenes.con2.shared.cardGame.systems.CCGScoreSystem
{
   import ash.core.Entity;
   import game.components.timeline.Timeline;
   import game.systems.GameSystem;
   import game.util.AudioUtils;
   import org.osflash.signals.Signal;
   
   public class CCGSCoreSystem extends GameSystem
   {
      
      private static const GET_GEM:String = "getGem";
      
      private static const LOOSE_GEM:String = "looseGem";
      
      public var scoreDetermined:Signal;
      
      private const PINGS:uint = 9;
      
      private const MP3:String = ".mp3";
      
      private const ADD_GEM:String = "get_gem_";
      
      private const REMOVE_GEM:String = "gem_break_01.mp3";
      
      private const TOO_MANY_GEMS:String = "access_denied.mp3";
      
      public function CCGSCoreSystem()
      {
         super(ScoreDisplayNode,updateNode);
         scoreDetermined = new Signal();
      }
      
      public function updateNode(node:ScoreDisplayNode, time:Number) : void
      {
         if(node.display.user.score.score != node.display.score)
         {
            node.display.time += time * node.display.visualSpeed;
            if(node.display.time < 1)
            {
               return;
            }
            node.display.scoreDifference = node.display.user.score.score - node.display.score;
            if(node.display.scoreDifference > 0)
            {
               addPoints(node);
            }
            else
            {
               removePoints(node);
            }
            if(node.display.score == node.display.user.score.score)
            {
               node.display.original = node.display.score;
               if(!node.display.user.stolenFrom)
               {
                  scoreDetermined.dispatch();
               }
               else
               {
                  node.display.user.stolenFrom = false;
               }
            }
            node.display.time = 0;
         }
      }
      
      private function removePoints(node:ScoreDisplayNode) : void
      {
         var slot:Entity = null;
         --node.display.score;
         if(node.display.score >= 0)
         {
            slot = node.children.children[node.display.score];
            Timeline(slot.get(Timeline)).gotoAndPlay("looseGem");
            playSound("gem_break_01.mp3");
         }
         else
         {
            node.display.score = node.display.user.score.score = 0;
         }
      }
      
      private function addPoints(node:ScoreDisplayNode) : void
      {
         var prefix:String = null;
         var slot:Entity = null;
         ++node.display.score;
         if(node.display.score <= 13)
         {
            prefix = "get_gem_";
            if(node.display.score < 10)
            {
               prefix += "0";
            }
            playSound(prefix,node.display.score);
            slot = node.children.children[node.display.score - 1];
            Timeline(slot.get(Timeline)).gotoAndPlay("getGem");
         }
         else
         {
            playSound("access_denied.mp3");
            node.display.user.score.score = node.display.original;
            node.display.score = 13;
         }
      }
      
      private function playSound(prefix:String, num:int = 0) : void
      {
         if(num == 0)
         {
            AudioUtils.play(group,"effects/" + prefix);
         }
         else
         {
            AudioUtils.play(group,"effects/" + prefix + num + ".mp3");
         }
      }
   }
}

