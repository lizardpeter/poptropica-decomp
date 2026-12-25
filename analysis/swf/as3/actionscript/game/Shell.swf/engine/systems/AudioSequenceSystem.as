package engine.systems
{
   import ash.core.Engine;
   import ash.tools.ListIteratingSystem;
   import engine.components.AudioSequence;
   import engine.data.AudioWrapper;
   import engine.nodes.AudioSequenceNode;
   import game.data.sound.SoundData;
   
   public class AudioSequenceSystem extends ListIteratingSystem
   {
      
      public function AudioSequenceSystem()
      {
         super(AudioSequenceNode,updateNode,null,nodeRemoved);
      }
      
      private function updateNode(param1:AudioSequenceNode, param2:Number) : void
      {
         var _loc3_:AudioSequence = param1.audioSequence;
         var _loc4_:AudioWrapper = param1.audioSequence.playing;
         if(_loc3_.play)
         {
            if(_loc3_._stopped)
            {
               _loc3_._stopped = false;
            }
            if(_loc4_ == null)
            {
               playNextSound(param1);
            }
            else if(_loc4_.playbackComplete)
            {
               playNextSound(param1);
            }
         }
         else if(!_loc3_._stopped)
         {
            if(_loc4_)
            {
               param1.audio.stop(_loc4_.url);
            }
            _loc3_._stopped = true;
            _loc3_.playing = null;
         }
      }
      
      private function playNextSound(param1:AudioSequenceNode) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:AudioSequence = param1.audioSequence;
         if(_loc2_._index < _loc2_.sequence.length || _loc2_.loop)
         {
            if(_loc2_._index == _loc2_.sequence.length)
            {
               _loc2_._index = 0;
            }
            _loc3_ = _loc2_.sequence[_loc2_._index];
            _loc2_._index++;
            if(_loc3_ is SoundData)
            {
               _loc2_.playing = param1.audio.playFromSoundData(_loc3_);
            }
            else
            {
               _loc2_.playing = param1.audio.play(_loc3_);
            }
         }
         else
         {
            _loc2_.play = false;
            _loc2_.playing = null;
            _loc2_.playbackComplete.dispatch();
         }
      }
      
      private function nodeRemoved(param1:AudioSequenceNode) : void
      {
         var _loc2_:AudioSequence = param1.audioSequence;
         _loc2_.sequence = null;
         _loc2_.playbackComplete.removeAll();
         _loc2_.playing = null;
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(AudioSequenceNode);
         super.removeFromEngine(param1);
      }
   }
}

