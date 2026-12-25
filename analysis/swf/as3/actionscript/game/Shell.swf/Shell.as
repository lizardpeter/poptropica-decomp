package
{
   import ash.tick.FrameTickProvider;
   import com.poptropica.Assert;
   import com.poptropica.shellSteps.shared.ConfigureGame;
   import com.poptropica.shellSteps.shared.CreateConnection;
   import com.poptropica.shellSteps.shared.CreateCoreManagers;
   import com.poptropica.shellSteps.shared.CreateGame;
   import com.poptropica.shellSteps.shared.FileIO;
   import com.poptropica.shellSteps.shared.GetFirstScene;
   import com.poptropica.shellSteps.shared.LongTermMemoryRestore;
   import com.poptropica.shellSteps.shared.SetPlatform;
   import com.poptropica.shellSteps.shared.SetupInjection;
   import com.poptropica.shellSteps.shared.SetupManifestCheck;
   import com.poptropica.shellSteps.shared.StartGame;
   import engine.ShellApi;
   import flash.display.Sprite;
   import flash.events.Event;
   import game.util.ClassUtils;
   import org.osflash.signals.Signal;
   
   public class Shell extends Sprite
   {
      
      public var _tickProvider:FrameTickProvider;
      
      private var _state:String = "unbuilt";
      
      private var _currentStep:int = -1;
      
      private var _steps:Vector.<ShellStep> = new Vector.<ShellStep>();
      
      private var _stepChanged:Signal = new Signal(ShellStep);
      
      private var _complete:Signal = new Signal(Shell);
      
      internal var _api:ShellApi;
      
      public function Shell()
      {
         super();
         this._api = new ShellApi(this);
         addEventListener("addedToStage",onAddedToStage);
      }
      
      public function build() : void
      {
         if(this._state == "unbuilt")
         {
            this._state = "building";
            this.buildNextStep();
         }
      }
      
      public function getStepByIndex(param1:int) : ShellStep
      {
         if(param1 > -1 && param1 < this._steps.length)
         {
            return this._steps[param1];
         }
         return null;
      }
      
      public function getStepIndex(param1:ShellStep) : int
      {
         return this._steps.indexOf(param1);
      }
      
      public function getStepByClass(param1:Class) : ShellStep
      {
         for each(var _loc2_:ShellStep in this._steps)
         {
            if(_loc2_ is param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function addStep(param1:ShellStep) : ShellStep
      {
         return this.addStepAt(param1,-1);
      }
      
      public function addStepAt(param1:ShellStep, param2:int) : ShellStep
      {
         Assert.assert(this._state == "unbuilt","Shell already built");
         if(this._state != "unbuilt")
         {
            return null;
         }
         Assert.assert(param1._shell == null,"Step already added.");
         if(param1 != null && !param1._shell)
         {
            if(param2 > -1 && param2 < this._steps.length)
            {
               this._steps.splice(param2,0,param1);
            }
            else
            {
               this._steps.push(param1);
            }
            param1._shell = this;
            return param1;
         }
         Assert.assert(param1 != null,"Step is null");
         return null;
      }
      
      public function queueSteps(param1:Vector.<ShellStep>) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            addStep(param1[_loc2_]);
            _loc2_++;
         }
      }
      
      public function removeStep(param1:ShellStep) : ShellStep
      {
         if(this._state != "unbuilt")
         {
            return null;
         }
         if(param1 && param1._shell == this)
         {
            this._steps.splice(this._steps.indexOf(param1),1);
            param1._shell = null;
            return param1;
         }
         return null;
      }
      
      protected function construct() : void
      {
         this.addStep(new SetupInjection());
         this.addStep(new SetPlatform());
         this.addStep(new CreateCoreManagers());
         this.addStep(new LongTermMemoryRestore());
         this.addStep(new FileIO());
         this.addStep(new SetupManifestCheck());
         this.addStep(new CreateConnection());
         this.addStep(new ConfigureGame());
         this.addStep(new CreateGame());
         this.addStep(new GetFirstScene());
         this.addStep(new StartGame());
         this.build();
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         removeEventListener("addedToStage",onAddedToStage);
         this.construct();
      }
      
      internal function buildNextStep() : void
      {
         var _loc2_:ShellStep = null;
         var _loc1_:Array = null;
         if(++this._currentStep < this._steps.length)
         {
            _loc2_ = this._steps[this._currentStep];
            _loc1_ = ClassUtils.getNameByObject(this).split("::");
            trace(_loc1_[1] ? _loc1_[1] : _loc1_[0],"::",this._currentStep + 1,"/",this._steps.length,ClassUtils.getNameByObject(_loc2_).split("::")[1]);
            this._stepChanged.dispatch(_loc2_);
            _loc2_.buildStep();
         }
         else
         {
            this._state = "built";
            this._complete.dispatch(this);
            this._complete.removeAll();
            this._stepChanged.removeAll();
         }
      }
      
      public function get state() : String
      {
         return this._state;
      }
      
      public function get shellApi() : ShellApi
      {
         return this._api;
      }
      
      public function get stepIndex() : int
      {
         return this._currentStep;
      }
      
      public function get stepChanged() : Signal
      {
         return this._stepChanged;
      }
      
      public function get complete() : Signal
      {
         return this._complete;
      }
   }
}

