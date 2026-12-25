class RandScreen extends MovieClip
{
   static var actions = ["stand", "walk", "run", "falling", "skid", "push", "laugh", "cry", "angry", "roll", "proud", "stomp", "grief", "wave", "think", "drink2", "hurt", "duck", "throw", "score", "sit", "hammer", "soar", "dizzy", "focus", "hurl", "salute", "sing", "attack", "guitar", "sword", "tossup", "twirl", "type"];
   function RandScreen()
   {
      super();
      this.bg.stop();
      this._visible = false;
   }
   function init(bounds)
   {
      this.npc.loadMovie("char.swf");
      this.onEnterFrame = this.waitLoad;
   }
   function waitLoad()
   {
      if(this.npc.loadingFinished == true)
      {
         delete this.onEnterFrame;
         this.initNpc();
         this.onEnterFrame = this.doUpdate;
      }
   }
   function initNpc()
   {
      this.npc.createNPC(0, 0, 0, 0, "random", undefined, "both");
      this.npc.avatar.nextFrame();
      delete this.npc.onRollOver;
      delete this.npc.onPress;
      this.randScene();
      this._visible = true;
   }
   function turnOff()
   {
      this.npc.enterSave = this.npc.onEnterFrame;
      delete this.npc.onEnterFrame;
      delete this.onEnterFrame;
      this._visible = false;
   }
   function turnOn()
   {
      if(this.npc.enterSave != null)
      {
         this.npc.onEnterFrame = this.npc.enterSave;
      }
      this._visible = true;
      this.onEnterFrame = this.doUpdate;
   }
   function randScene()
   {
      this.npc._x = Math.random() * 60 - 30;
      this.npc._xscale = 100 * (2 * Math.round(Math.random()) - 1);
      this.npc.avatar.head._yscale = this.npc.avatar.hair._yscale = 100;
      this.npc.avatar.createRandomParts(undefined, "both");
      if(Math.random() < 0.5)
      {
         this.npc.avatar.itemFrame = Math.ceil(Math.random() * this.npc.avatar.item._totalframes);
      }
      else
      {
         this.npc.avatar.itemFrame = 1;
      }
      this.npc.avatar.setParts();
      this.npc.avatar.head.mouth.gotoAndStop("talk");
      this._xscale = this._yscale = 80 + 200 * Math.random();
      this.bg.gotoAndStop(Math.ceil(Math.random() * this.bg._totalframes));
      this.bg._x = (this._xscale - 100) * (Math.random() - 0.5);
   }
   function doUpdate()
   {
      if(Math.random() * 30 < 1)
      {
         this.randScene();
         this.npc.avatar.gotoAndPlay(RandScreen.actions[Math.floor(Math.random() * RandScreen.actions.length)]);
      }
   }
}
