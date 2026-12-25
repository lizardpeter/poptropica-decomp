class ChatPane2 extends MovieClip
{
   var animation;
   var btnCont;
   var charClip;
   var cluePane;
   var curSayIndex;
   var curSayObj;
   var npcClip;
   var onEnterFrame;
   var sayDone;
   var sayLines;
   var talker;
   var waitInput;
   var writer;
   static var WRITER_MARGIN = 10;
   static var WRITER_WIDTH = 450;
   static var Punctuation = ".!?:;";
   static var npcName = "Cleveland";
   function ChatPane2()
   {
      super();
      this.waitInput = false;
      this.initSayLines();
   }
   function initSayLines()
   {
      this.sayLines = [new SayText("npc","*When the lights went out, Nikola Tesla was peeping through Edison\'s door while holding |a glass of prune juice|.* When he heard Edison coming back, he ran, sloshing the juice over the sides of his glass."),new SayText("char","So he didn\'t steal the device. He was only curious about it."),new SayText("npc","The thief *snuck into the coal car and hit the brakes, causing a distraction. The thief then took the device to the luggage car - hence the |coal smudges| on the trunk."),new SayText("char","Wait. how did the thief get into Tesla\'s trunk? The key was still in his cabin!"),new SayText("npc","Or was it? *Perhaps the thief switched nametags between his own trunk and Tesla\'s. When the train stopped, the thief could have snuck outside and thrown the |key|* into Tesla\'s cabin. The trunk you thought was Tesla\'s was the thief\'s all along!"),new SayText("char","Why go to all this trouble for something the thief didn\'t even want?"),new SayText("npc","That\'s just it! It was easy enough for the thief to access Tesla\'s cabin. *Much harder to get at the thing Tesla never let out of his sight, not even when he went to the bathroom: his |briefcase.|"),new SayText("char","So the thief *took Edison\'s motion capture device as a distraction."),new SayText("npc","Precisely. The thief\'s real goal, all along, was |Tesla\'s transformer.|"),new SayText("char","And if the thief switched the nametags on the trunks in the luggage car..."),new SayText("npc","Yes! It means that if you take a closer look at the trunk and identify its owner, you will find the true identity of the thief.")];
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
      var _loc2_ = [0,0,0,0,"specific"];
      this.npcClip.createNPC.apply(this.npcClip,_loc2_.concat(TrainChars[npcName]));
      this.npcClip.avatar.nextFrame();
      this.npcClip.interaction = "none";
      this.charClip._visible = false;
      this.writer._x = WRITER_MARGIN;
      this.charClip.avatar.loadPartsFromSO();
      this.charClip.avatar.nextFrame();
      this.charClip._xscale *= -1;
      this.onEnterFrame = this.waitOne;
   }
   function waitOne()
   {
      this.charClip.avatar.gotoAndPlay("stand");
      if(npcName != "char")
      {
         this.npcClip.avatar.gotoAndPlay("stand");
      }
      this._parent.nextFrame();
      delete this.onEnterFrame;
      this.showClues();
   }
   function showClues()
   {
      this.cluePane.doDisable();
      this.cluePane.showClues(this.sayLines);
      this.curSayIndex = 0;
      this.doSequence();
   }
   function doSayObj(sayObj)
   {
      if(sayObj == this.curSayObj)
      {
         this.waitInput = false;
         this.writer.doUnpause();
         this.cluePane.doDisable();
      }
   }
   function doSequence()
   {
      this.btnCont._visible = false;
      this.sayDone = false;
      if(this.curSayIndex >= this.sayLines.length)
      {
         _root.camera.scene.char.avatar.completeEvent("train_talkedToCleveland");
         _root.camera.scene.removeClue(14);
         _root.camera.scene.setFinal();
         _root.closePopup();
         return undefined;
      }
      this.btnCont._visible = false;
      this.curSayObj = this.sayLines[this.curSayIndex];
      this.doSay(SayText(this.curSayObj));
   }
   function doSay(sayItem)
   {
      var _loc3_ = sayItem.getType();
      if(_loc3_ == SayText.NPC_SAY)
      {
         this.charClip._visible = false;
         this.talker = this.npcClip;
         this.writer.chatBox.gotoAndStop(1);
         this.writer._x = WRITER_MARGIN;
      }
      else if(_loc3_ == SayText.CHAR_SAY)
      {
         this.npcClip._visible = false;
         this.talker = this.charClip;
         this.writer.chatBox.gotoAndStop(2);
         this.writer._x = 640 - WRITER_WIDTH - WRITER_MARGIN;
      }
      else
      {
         _root.trc("error: unexpected sayType in NpcChatPane");
      }
      this.talker._visible = true;
      this.writer.beginText(sayItem.getText());
   }
   function doContinue()
   {
      this.doSequence();
   }
   function onTokenStart()
   {
      this.talker.avatar.gotoAndPlay("stand");
      this.writer.doPause();
      if(this.animation.playing == false)
      {
         this.cluePane.doEnable();
      }
      else
      {
         this.waitInput = true;
      }
   }
   function startAnimation()
   {
      this.talker.avatar.gotoAndPlay("stand");
      this.animation.doStart();
   }
   function animationDone()
   {
      if(this.waitInput == true)
      {
         this.cluePane.doEnable();
      }
      else if(this.sayDone == true)
      {
         this.btnCont._visible = true;
      }
      else
      {
         this.writer.doUnpause();
      }
   }
   function onTokenEnd(token, tokenChar)
   {
   }
   function doText(nextChar)
   {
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
         this.talker.avatar.gotoAndPlay("stand");
         delete this.onEnterFrame;
         this.writer.doUnpause();
      }
   }
   function onTextDone()
   {
      this.curSayIndex++;
      this.talker.avatar.gotoAndPlay("stand");
      this.sayDone = true;
      if(this.animation.playing == false)
      {
         this.btnCont._visible = true;
      }
   }
}
