class Action extends ClueObject
{
   var actionData;
   var actionType;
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
      this.actionType = GetActionCode(actType);
      this.actionData = actData;
   }
   static function GetActionCode(actStr)
   {
      switch(actStr)
      {
         case "addClue":
            return ADD_CLUE;
         case "removeClue":
            return REMOVE_CLUE;
         case "addItem":
            return ADD_ITEM;
         case "removeItem":
            return REMOVE_ITEM;
         case "callFunc":
            return CALL_FUNC;
         case "loadScene":
            return LOAD_SCENE;
         case "completeEvent":
            return COMPLETE_EVT;
         case "waitContinue":
            return WAIT_CONTINUE;
         default:
            return 0;
      }
   }
   function exec()
   {
      switch(this.actionType)
      {
         case ADD_CLUE:
            this.doAddClue();
            return;
         case REMOVE_CLUE:
            this.doRemoveClue();
            return;
         case ADD_ITEM:
            this.doAddItem();
            return;
         case REMOVE_ITEM:
            this.doRemoveItem();
            return;
         case CALL_FUNC:
            this.doCallFunc();
            return;
         case COMPLETE_EVT:
            this.doCompleteEvt();
            return;
         default:
            return;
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
