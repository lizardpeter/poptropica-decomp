function checkNPCs()
{
   if(_root.desc != "TrainMain" && !_parent.char.avatar.checkEvent("train_startedInvestigation"))
   {
      i = 0;
      while(i < NPCList.length)
      {
         npc = _parent[NPCList[i]];
         if(npc != undefined)
         {
            setNPCState(npc);
         }
         i++;
      }
   }
}
function setNPCState(npc)
{
   npc.targetFunction = function()
   {
      delete this.targetFunction;
      _parent.char.avatar.completeEvent("train_met" + this._name);
   };
   npc.interaction = "chat";
   switch(npc._name)
   {
      case "Tesla":
         npc.q3 = "This fair sounds\nunbelievable, huh?";
         npc.a3 = "Nothing is unbelievable if you\ncan imagine it. That is\nthe essence of science.";
         break;
      case "Anthony":
         npc.q3 = "Are you looking\nforward to the fair?";
         npc.a3 = "So many people will be there.\nIt\'s the perfect place\nto demonstrate for my\ncause. Have a pamphlet!";
         npc.targetFunction = function()
         {
            delete this.targetFunction;
            _root.takeClick._visible = true;
         };
         npc.chatFunction3 = function()
         {
            _root.takeClick._visible = false;
            if(!_parent.char.avatar.checkItem(_parent.suffrageNum))
            {
               _parent.char.avatar.completeEvent("train_met" + this._name);
               _parent.char.avatar.getItem(_parent.suffrageNum);
               _root.pickedItem = _parent.suffrageNum;
               _root.popup("getcard.swf");
            }
            else
            {
               _root.manualSay(_parent.char,"I already have one, thanks.");
            }
         };
         break;
      case "Twain":
         npc.q3 = "You look a little green.";
         npc.a3 = "I\'d rather be on a steamship.\nTrain travel makes me ill.\nIt\'s the coal fumes... *urk*";
         break;
      case "NyTimes":
         npc.q3 = "What are you\ngrumbling about?";
         npc.a3 = "It is a travesty that the World\'s Fair\nis being held in Chicago instead\nof New York. It\'s a second-rate city,\nand this will be a second-rate Fair!";
         break;
      case "LeMonde":
         npc.q3 = "The fair sounds\nlike a great time!";
         npc.a3 = "Perhaps, but it surely cannot\ncompare to the Paris World\'s\nFair - the greatest ever held!";
         npc.targetFunction = function()
         {
            delete this.targetFunction;
            _root.takeClick._visible = true;
         };
         npc.chatFunction3 = function()
         {
            delete this.chatFunction3;
            _root.takeClick._visible = false;
            if(!_parent.char.avatar.checkItem(_parent.lemondeNum))
            {
               _parent.char.avatar.completeEvent("train_met" + this._name);
               _parent.char.avatar.getItem(_parent.lemondeNum);
               _root.pickedItem = _parent.lemondeNum;
               _root.popup("getcard.swf");
            }
         };
         break;
      case "CoalMan":
         npc.interaction = "phrase";
         npc.talkyText = "Welcome aboard!";
         break;
      case "Weisz":
         npc.q3 = "Are you excited\nabout the fair?";
         npc.a3 = "Of course. They\'re\nsaying it\'s magical.";
         break;
      case "Eiffel":
         npc.q1 = "Excited about the fair?";
         npc.a1 = "I cannot wait! I hear there is a\ngiant wheel at this fair that will\noutdo even my tower in Paris.";
         npc.q2 = "Tower? Paris? You\'re not...";
         npc.a2 = "Gustave Eiffel?\nIndeed I am!";
         npc.q3 = "Aren\'t you afraid the\nWheel will make your\ntower look bad?";
         npc.a3 = "Non, non! All great creations\nshould inspire others to\neven greater heights!";
         break;
      case "Ferris":
         npc.q1 = "Excuse me...";
         npc.a1 = "No, no, this won\'t do.\nThis won\'t do at all!";
         npc.q2 = "What\'s the matter?";
         npc.a2 = "I\'ve built the centerpiece for\nthe Fair - a massive wheel\nthat carries hundreds of\npassengers into the sky!";
         npc.q3 = "That sounds spectacular!\nWhat are you worried about?";
         npc.a3 = "The wheel isn\'t working!";
         delete npc.targetFunction;
         npc.askFunction3 = function()
         {
            delete this.askFunction3;
            _root.takeClick._visible = true;
         };
         npc.chatFunction3 = function()
         {
            delete this.chatFunction3;
            _root.takeClick._visible = false;
            if(!_parent.char.avatar.checkItem(_parent.telegramNum))
            {
               _parent.char.avatar.completeEvent("train_met" + this._name);
               _parent.char.avatar.getItem(_parent.telegramNum);
               _root.pickedItem = _parent.telegramNum;
               _root.popup("getcard.swf");
            }
         };
         break;
      case "Porter":
         npc.q3 = "Are you the porter?";
         npc.a3 = "Yes. Let me know if I\ncan do anything for you.";
      default:
         return;
   }
}
NPCList = ["Tesla","Anthony","Twain","NyTimes","LeMonde","CoalMan","Weisz","Eiffel","Ferris","Porter"];
onEnterFrame = function()
{
   if(_parent.TrainDataClip.charsReady)
   {
      delete onEnterFrame;
      checkNPCs();
      checkMembership();
   }
};
