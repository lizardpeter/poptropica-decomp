class NpcChatPane extends MovieClip
{
   var btnCont;
   var charClip;
   var cluePane;
   var curClue;
   var isThought;
   var nameClip;
   var npcClip;
   var npcName;
   var onEnterFrame;
   var responseSequence;
   var sequenceIndex;
   var talker;
   var writer;
   static var WRITER_MARGIN = 10;
   static var WRITER_WIDTH = 450;
   static var Punctuation = ".!?:;";
   function NpcChatPane()
   {
      super();
   }
   function init()
   {
      this.npcClip.loadMovie("char.swf");
      this.charClip.loadMovie("char.swf");
      this.onEnterFrame = this.waitNpcLoad;
      this.writer.init(this);
      this.btnCont.onRollOver = _root.useArrow;
      this.btnCont.onRelease = function()
      {
         this._parent.doContinue();
      };
      this.btnCont.onRollOut = this.btnCont.onReleaseOutside = function()
      {
         _root.pointer.gotoAndStop("arrow");
      };
      this.btnCont._visible = false;
      _root.pointer.gotoAndStop("arrow");
   }
   function waitNpcLoad()
   {
      if((this.npcClip.loadingFinished && this.charClip.loadingFinished) != true)
      {
         return undefined;
      }
      var _loc3_ = _root.trainChatChar;
      this.npcName = _loc3_._name;
      var _loc4_;
      if(_loc3_ != null && this.npcName != "char")
      {
         _loc4_ = [0,0,0,0,"specific"];
         this.npcClip.createNPC.apply(this.npcClip,_loc4_.concat(TrainChars[this.npcName]));
         this.npcClip.avatar.nextFrame();
         this.npcClip.interaction = "none";
         this.charClip._visible = false;
         this.writer._x = WRITER_MARGIN;
      }
      else
      {
         this.npcClip._visible = false;
         this.npcName = "player";
         this.writer._x = 640 - WRITER_WIDTH - WRITER_MARGIN;
      }
      this.charClip.avatar.loadPartsFromSO();
      this.charClip.avatar.nextFrame();
      this.charClip._xscale *= -1;
      this.onEnterFrame = this.waitOne;
   }
   function waitOne()
   {
      this.charClip.avatar.gotoAndPlay("stand");
      if(this.npcName != "char")
      {
         this.npcClip.avatar.gotoAndPlay("stand");
         this.showName(this.npcName);
      }
      else
      {
         this.nameClip._visible = false;
      }
      this._parent.nextFrame();
      delete this.onEnterFrame;
      this.showClues();
   }
   function showClues()
   {
      ClueObject.Manager.addClueListener(this);
      this.cluePane.showClues(ClueObject.Manager.getActiveClues());
   }
   function doClue(clue)
   {
      this.curClue = clue;
      this.responseSequence = clue.getResponse(this.npcName).getSequence();
      this.sequenceIndex = 0;
      this.doSequence();
   }
   function endClue()
   {
      this.curClue = null;
   }
   function doSequence()
   {
      this.btnCont._visible = false;
      if(this.sequenceIndex >= this.responseSequence.length)
      {
         this.endClue();
         return undefined;
      }
      var _loc3_ = this.responseSequence[this.sequenceIndex++];
      if(_loc3_ instanceof SayText)
      {
         this.doSay(SayText(_loc3_));
      }
      else if(_loc3_ instanceof Action)
      {
         if(_loc3_.actionType == Action.WAIT_CONTINUE)
         {
            this.showContinue();
         }
         else
         {
            _loc3_.exec();
            this.doSequence();
         }
      }
      else
      {
         _root.trc("error: unexpected sequence item in NpcChatPane");
      }
   }
   function doSay(sayItem)
   {
      this.writer._visible = true;
      var _loc3_ = sayItem.getType();
      if(_loc3_ == SayText.NPC_SAY)
      {
         this.charClip._visible = false;
         this.talker = this.npcClip;
         this.isThought = false;
         this.writer._x = WRITER_MARGIN;
         this.writer.chatBox.gotoAndStop(1);
      }
      else if(_loc3_ == SayText.CHAR_SAY)
      {
         this.npcClip._visible = false;
         this.talker = this.charClip;
         this.isThought = false;
         this.writer._x = 640 - WRITER_WIDTH - WRITER_MARGIN;
         this.writer.chatBox.gotoAndStop(2);
      }
      else if(_loc3_ == SayText.THINK_SAY)
      {
         this.npcClip._visible = false;
         this.talker = this.charClip;
         this.isThought = true;
         this.talker.avatar.gotoAndPlay("think");
         this.writer._x = 640 - WRITER_WIDTH - WRITER_MARGIN;
         this.writer.chatBox.gotoAndStop(3);
      }
      else
      {
         _root.trc("error: unexpected sayType in NpcChatPane");
      }
      this.talker._visible = true;
      this.writer.beginText(sayItem.getText());
   }
   function onAddClue(clue)
   {
      this.cluePane.addClue(clue);
   }
   function onRemoveClue(clue)
   {
      this.cluePane.removeClue(clue);
   }
   function doContinue()
   {
      this.doSequence();
   }
   function onToken(token, tokenChar)
   {
      if(tokenChar == TextWriter.ClueChar)
      {
         this.doSequence();
      }
      else
      {
         this.talker.action(token);
         this.onEnterFrame = this.waitEmote;
         this.writer.doPause();
      }
   }
   function doText(nextChar)
   {
      if(this.isThought == true)
      {
         return undefined;
      }
      this.talker.avatar.head.mouth.gotoAndStop("talk");
      if(Punctuation.indexOf(nextChar) != -1)
      {
         this.talker.avatar.head.mouth.gotoAndStop(this.talker.avatar.mouthFrame);
      }
   }
   function waitEmote()
   {
      if(this.talker.charState == null)
      {
         if(this.isThought == true)
         {
            this.talker.avatar.gotoAndPlay("think");
         }
         else
         {
            this.talker.avatar.gotoAndPlay("stand");
         }
         delete this.onEnterFrame;
         this.writer.doUnpause();
      }
   }
   function onTextDone()
   {
      this.talker.avatar.gotoAndPlay("stand");
      var _loc2_ = this.sequenceIndex;
      while(_loc2_ < this.responseSequence.length)
      {
         if(this.responseSequence[_loc2_] instanceof SayText)
         {
            this.showContinue();
            return undefined;
         }
         _loc2_ = _loc2_ + 1;
      }
      this.doSequence();
   }
   function showContinue()
   {
      this.btnCont._visible = true;
   }
   function showName(s)
   {
      var _loc2_;
      if(s == "Anthony")
      {
         _loc2_ = "Susan B. Anthony";
      }
      else if(s == "Twain")
      {
         _loc2_ = "Mark Twain";
      }
      else if(s == "Edison")
      {
         _loc2_ = "Thomas Edison";
      }
      else if(s == "Tesla")
      {
         _loc2_ = "Nikola Tesla";
      }
      else if(s == "NyTimes")
      {
         _loc2_ = "NY Times Reporter";
      }
      else if(s == "LeMonde")
      {
         _loc2_ = "Le Monde Reporter";
      }
      else if(s == "CoalMan")
      {
         _loc2_ = "Coal Man";
      }
      else if(s == "Weisz")
      {
         _loc2_ = "Erik Weisz";
      }
      else if(s == "Eiffel")
      {
         _loc2_ = "Gustave Eiffel";
      }
      else if(s == "Ferris")
      {
         _loc2_ = "George Ferris";
      }
      else if(s == "Porter")
      {
         _loc2_ = "Porter";
      }
      else
      {
         if(s != "Cleveland")
         {
            this.nameClip._visible = false;
            return undefined;
         }
         _loc2_ = "Grover Cleveland";
      }
      this.nameClip.fldName.autoSize = "right";
      this.nameClip.fldName.text = _loc2_;
   }
}
