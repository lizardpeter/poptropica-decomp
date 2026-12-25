class Action extends ClueObject
{
   static var ADD_CLUE = 1;
   static var REMOVE_CLUE = 2;
   static var ADD_ITEM = 3;
   static var REMOVE_ITEM = 4;
   static var CALL_FUNC = 5;
   static var LOAD_SCENE = 6;
   static var COMPLETE_EVT = 7;
   static var WAIT_CONTINUE = 8;
   function Action(actType, actData)
   {
      super();
      this.actionType = Action.GetActionCode(actType);
      this.actionData = actData;
   }
   static function GetActionCode(actStr)
   {
      switch(actStr)
      {
         case "addClue":
            return Action.ADD_CLUE;
         case "removeClue":
            return Action.REMOVE_CLUE;
         case "addItem":
            return Action.ADD_ITEM;
         case "removeItem":
            return Action.REMOVE_ITEM;
         case "callFunc":
            return Action.CALL_FUNC;
         case "loadScene":
            return Action.LOAD_SCENE;
         case "completeEvent":
            return Action.COMPLETE_EVT;
         case "waitContinue":
            return Action.WAIT_CONTINUE;
      }
      return 0;
   }
   function exec()
   {
      switch(this.actionType)
      {
         case Action.ADD_CLUE:
            this.doAddClue();
            break;
         case Action.REMOVE_CLUE:
            this.doRemoveClue();
            break;
         case Action.ADD_ITEM:
            this.doAddItem();
            break;
         case Action.REMOVE_ITEM:
            this.doRemoveItem();
            break;
         case Action.CALL_FUNC:
            this.doCallFunc();
            break;
         case Action.COMPLETE_EVT:
            this.doCompleteEvt();
            break;
         default:
            break;
      }
   }
   function doAddClue()
   {
      ClueObject.Manager.addClue(Number(this.actionData));
   }
   function doRemoveClue()
   {
      ClueObject.Manager.removeClue(Number(this.actionData));
   }
   function doCallFunc()
   {
      ClueObject.CurScene[this.actionData]();
   }
   function doLoadScene()
   {
      ClueObject.Char.loadScene(this.actionData);
   }
   function doAddItem()
   {
      ClueObject.Char.avatar.getItem(Number(this.actionData));
   }
   function doRemoveItem()
   {
      ClueObject.Char.avatar.removeItem(Number(this.actionData));
   }
   function doCompleteEvt()
   {
      ClueObject.Char.avatar.completeEvent(this.actionData);
   }
}
