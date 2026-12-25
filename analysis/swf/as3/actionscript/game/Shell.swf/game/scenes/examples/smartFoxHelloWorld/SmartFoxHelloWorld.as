package game.scenes.examples.smartFoxHelloWorld
{
   import ash.core.Entity;
   import com.smartfoxserver.v2.SmartFox;
   import com.smartfoxserver.v2.core.SFSEvent;
   import com.smartfoxserver.v2.entities.SFSUser;
   import com.smartfoxserver.v2.entities.data.ISFSObject;
   import com.smartfoxserver.v2.entities.data.SFSObject;
   import com.smartfoxserver.v2.requests.ExtensionRequest;
   import com.smartfoxserver.v2.requests.LoginRequest;
   import com.smartfoxserver.v2.requests.PingPongRequest;
   import engine.components.Display;
   import engine.components.Id;
   import engine.group.Scene;
   import engine.systems.MotionSystem;
   import flash.display.DisplayObjectContainer;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.creators.ui.ButtonCreator;
   import game.data.scene.SceneParser;
   import game.scene.template.CameraGroup;
   import game.systems.input.InteractionSystem;
   import game.systems.timeline.TimelineClipSystem;
   import game.systems.timeline.TimelineControlSystem;
   
   public class SmartFoxHelloWorld extends Scene
   {
      
      private const SFS_ADDRESS:String = "proof.funbrain.com";
      
      private const SFS_PORT:int = 9933;
      
      private var _hitContainer:DisplayObjectContainer;
      
      private var _logTextField:TextField;
      
      private var _smartFox:SmartFox;
      
      public function SmartFoxHelloWorld()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/smartFoxHelloWorld/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loadAssets);
         super.loadFiles(["scene.xml","sounds.xml"]);
      }
      
      protected function loadAssets() : void
      {
         var parser:SceneParser = new SceneParser();
         var sceneXml:XML = super.getData("scene.xml");
         super.sceneData = parser.parse(sceneXml);
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(super.sceneData.assets);
      }
      
      override public function loaded() : void
      {
         super.loaded();
         addBaseSystems();
         var cameraGroup:CameraGroup = new CameraGroup();
         cameraGroup.setupScene(this,1);
         _hitContainer = Display(super.getEntityById("interactive").get(Display)).displayObject;
         setupLog();
         log("Scene loaded.");
         setupSmartFox();
         setupButtons();
      }
      
      private function setupButtons() : void
      {
         ButtonCreator.createButtonEntity(_hitContainer["buttonHello"],this,onButton);
         ButtonCreator.createButtonEntity(_hitContainer["buttonAdd"],this,onButton);
      }
      
      private function onButton(button:Entity) : void
      {
         var sfsObject:ISFSObject = null;
         switch(Id(button.get(Id)).id)
         {
            case "buttonHello":
               _smartFox.send(new ExtensionRequest("sayHello"));
               break;
            case "buttonAdd":
               sfsObject = new SFSObject();
               sfsObject.putInt("n1",Math.round(Math.random() * 100));
               sfsObject.putInt("n2",Math.round(Math.random() * 100));
               _smartFox.send(new ExtensionRequest("addNumbers",sfsObject));
               break;
            case "buttonPing":
               _smartFox.send(new PingPongRequest());
         }
      }
      
      private function setupSmartFox() : void
      {
         _smartFox = new SmartFox();
         _smartFox.addEventListener("connection",onSFSConnect);
         _smartFox.addEventListener("login",onSFSLogin);
         _smartFox.addEventListener("extensionResponse",onSFSExtension);
         _smartFox.connect("proof.funbrain.com",9933);
         log("Connecting to smartfox at: proof.funbrain.com on port: 9933");
      }
      
      protected function onSFSConnect(event:SFSEvent) : void
      {
         if(event.params.success)
         {
            log("SmartFox: Successfully connected.");
            _smartFox.send(new LoginRequest("","","HelloWorld"));
         }
         else
         {
            log("Cannot connect to Smartfox at: proof.funbrain.com:9933");
         }
      }
      
      protected function onSFSLogin(event:SFSEvent) : void
      {
         var user:SFSUser = event.params.user;
         log("SmartFox: Logged into SFS as " + user.name + ".");
      }
      
      protected function onSFSExtension(event:SFSEvent) : void
      {
         switch(event.params.cmd)
         {
            case "sayHello":
               log("SmartFox: " + ISFSObject(event.params.params).getUtfString("response"));
               break;
            case "addNumbers":
               log("SmartFox: " + ISFSObject(event.params.params).getUtfString("response"));
               break;
            default:
               log("SmartFox: " + event.params.cmd);
         }
      }
      
      protected function onPingPong(event:SFSEvent) : void
      {
         log("Smartfox: Pinging at: " + event.params.lagValue);
      }
      
      private function setupLog() : void
      {
         _logTextField = new TextField();
         _logTextField.wordWrap = true;
         _logTextField.border = true;
         _logTextField.defaultTextFormat = new TextFormat("_typewriter",16,16777215);
         _logTextField.width = 960;
         _logTextField.height = 160;
         _logTextField.y = 480;
         _hitContainer.addChild(_logTextField);
         _logTextField.mouseEnabled = false;
      }
      
      private function log($message:String) : void
      {
         if(_logTextField)
         {
            _logTextField.appendText("\n" + $message);
            _logTextField.scrollV = _logTextField.maxScrollV;
         }
      }
      
      private function addBaseSystems() : void
      {
         super.addSystem(new InteractionSystem(),2);
         super.addSystem(new MotionSystem(),10);
         super.addSystem(new TimelineControlSystem());
         super.addSystem(new TimelineClipSystem());
      }
   }
}

