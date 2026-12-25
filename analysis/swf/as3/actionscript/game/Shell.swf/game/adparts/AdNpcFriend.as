package game.adparts
{
   import ash.core.Entity;
   import com.poptropica.AppConfig;
   import engine.ShellApi;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.components.Tween;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.net.SharedObject;
   import flash.net.URLVariables;
   import game.components.entity.Dialog;
   import game.components.input.Input;
   import game.components.scene.SceneInteraction;
   import game.creators.ui.ButtonCreator;
   import game.data.ads.AdData;
   import game.data.character.LookConverter;
   import game.data.character.LookData;
   import game.managers.SceneManager;
   import game.managers.ads.AdManager;
   import game.proxy.Connection;
   import game.proxy.IDataStore;
   import game.scene.template.CharacterDialogGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scene.template.SceneUIGroup;
   import game.ui.costumizer.CostumizerPop;
   import game.util.PlatformUtils;
   import game.util.ProxyUtils;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   
   public class AdNpcFriend
   {
      
      private const BUTTON_SPACING:int = 30;
      
      private var _parentScene:PlatformerGameScene;
      
      private var _shellApi:ShellApi;
      
      private var _adData:AdData;
      
      private var _NPCFriendCampaign:String;
      
      private var _NPCFriendUserName:String;
      
      private var _npcCampaignType:String;
      
      private var _npcFriend:Entity;
      
      private var _adBuildingNPC:Entity;
      
      private var _mainStreetNPC:Entity;
      
      private var _bitmapNPC:Entity;
      
      private var _buttonX:Number;
      
      private var _buttonY:Number;
      
      private var _friendButton:Entity;
      
      private var _costumizeButton:Entity;
      
      private var _chatButton:Entity;
      
      public function AdNpcFriend()
      {
         super();
      }
      
      public function init(scene:PlatformerGameScene, shellApi:ShellApi) : void
      {
         _parentScene = scene;
         _shellApi = shellApi;
      }
      
      public function setup(isSupported:Boolean, npcType:String) : void
      {
         var msEntity:Entity = null;
         _npcCampaignType = npcType;
         _npcFriend = null;
         if(isSupported)
         {
            _adData = _shellApi.adManager.getAdData(_npcCampaignType,false,true);
            if(_adData == null)
            {
               trace("NPC friend not found in CMS");
            }
            else
            {
               trace("NPC friend found in CMS: " + _adData.campaign_name);
            }
         }
         else
         {
            trace("NPC friend not supported on this platform");
         }
         _adBuildingNPC = _parentScene.getEntityById("npc_friend_ad");
         if(_adBuildingNPC)
         {
            if(_adData == null)
            {
               _parentScene.removeEntity(_adBuildingNPC);
            }
            msEntity = _parentScene.getEntityById("npc_friend");
            if(msEntity)
            {
               _parentScene.removeEntity(msEntity);
            }
         }
         else
         {
            _mainStreetNPC = _parentScene.getEntityById("npc_friend");
            if(_mainStreetNPC)
            {
               if(_adData == null)
               {
                  _parentScene.removeEntity(_mainStreetNPC);
               }
            }
         }
         _bitmapNPC = _parentScene.getEntityById("npc_friend_bitmap");
         if(_bitmapNPC != null)
         {
            if(_adData == null)
            {
               _parentScene.removeEntity(_bitmapNPC);
            }
         }
         if(_adData)
         {
            _shellApi.loadFile("http://" + (_shellApi.siteProxy as IDataStore).fileHost + "/framework/npcfriends/xml/" + _adData.campaign_file1,gotNPCXML);
         }
      }
      
      private function gotNPCXML(xml:XML) : void
      {
         var buttonOffsetY:Number = NaN;
         var lookString:String = null;
         var lookConv:LookConverter = null;
         var lookData:LookData = null;
         var npcSpatial:Spatial = null;
         var characterDialogGroup:CharacterDialogGroup = null;
         var npcName:String = null;
         if(xml == null)
         {
            return;
         }
         if(SceneManager(_shellApi.getManager(SceneManager)).currentScene.sceneData.sceneType == "mainstreet" && xml.show_on_main_street == "false")
         {
            _parentScene.removeEntity(_adBuildingNPC);
            _parentScene.removeEntity(_mainStreetNPC);
            _parentScene.removeEntity(_bitmapNPC);
         }
         else
         {
            _NPCFriendCampaign = _adData.campaign_name;
            _NPCFriendUserName = xml.user_name;
            buttonOffsetY = 80;
            if(xml.bitmap == "true")
            {
               trace("NPC friend: bitmapped" + _NPCFriendUserName);
               _npcFriend = _bitmapNPC;
               _parentScene.removeEntity(_mainStreetNPC);
               _parentScene.removeEntity(_adBuildingNPC);
               _shellApi.loadFile(_shellApi.assetPrefix + "limited" + "/" + _NPCFriendCampaign + "/" + xml.bitmap_file,loadedBitmapNPC);
               buttonOffsetY = Number(xml.talk_height) + 13;
            }
            else if(_mainStreetNPC || _adBuildingNPC)
            {
               trace("NPC friend: poptropican: " + _NPCFriendUserName);
               if(_mainStreetNPC)
               {
                  _npcFriend = _mainStreetNPC;
               }
               else
               {
                  _npcFriend = _adBuildingNPC;
               }
               _parentScene.removeEntity(_bitmapNPC);
               lookString = xml.gender + "," + xml.skincolor + "," + xml.haircolor + ",x,x," + xml.eyestate + "," + xml.marks + "," + xml.pants + ",x,";
               lookString = lookString + (xml.shirt + "," + xml.hair + "," + xml.mouth + "," + xml.item + "," + xml.pack + "," + xml.facial + "," + xml.overshirt + "," + xml.overpants);
               lookConv = new LookConverter();
               lookData = lookConv.lookDataFromLookString(lookString);
               SkinUtils.applyLook(_npcFriend,lookData,true,doneLook);
               _npcFriend.get(Dialog).faceSpeaker = false;
            }
            else if(_bitmapNPC)
            {
               _parentScene.removeEntity(_bitmapNPC);
            }
         }
         if(_npcFriend)
         {
            _npcFriend.get(Display).visible = false;
            npcSpatial = _npcFriend.get(Spatial);
            _buttonX = npcSpatial.x;
            _buttonY = npcSpatial.y - buttonOffsetY;
            AdManager(_shellApi.adManager).track(_NPCFriendCampaign,"AdImpression",_npcCampaignType,xml.display_name);
            _shellApi.loadFile(_shellApi.assetPrefix + "ui/general/friendBtn.swf",loadedFriendButton);
            _shellApi.loadFile(_shellApi.assetPrefix + "ui/general/costumizeBtn.swf",loadedCostumizeButton);
            _shellApi.loadFile(_shellApi.assetPrefix + "ui/general/chatBtn.swf",loadedChatButton);
            _shellApi.inputEntity.get(Input).inputDown.add(hideButtons);
            _npcFriend.get(Interaction).click.add(npcFriendClicked);
            if(_npcFriend.get(Id).id != "npc_friend_ad")
            {
               characterDialogGroup = _parentScene.getGroupById("characterDialogGroup") as CharacterDialogGroup;
               characterDialogGroup.addAllDialog(XML(xml.dialog_main_street_as3));
            }
            if(xml.logo == "true")
            {
               npcName = _NPCFriendUserName.substr(_NPCFriendUserName.indexOf(":") + 1);
               _shellApi.loadFile(_shellApi.assetPrefix + "limited" + "/" + _NPCFriendCampaign + "/" + npcName + "_logo.swf",loadedNPCLogo);
            }
         }
      }
      
      private function doneLook(entity:Entity) : void
      {
         _npcFriend.get(Display).visible = true;
      }
      
      private function loadedNPCLogo(asset:MovieClip) : void
      {
         var npc:MovieClip = MovieClip(_npcFriend.get(Display).displayObject);
         var clip:MovieClip = MovieClip(npc.addChild(asset));
         clip.scaleX = clip.scaleY = 1 / npc.scaleY;
         clip.y = 115;
      }
      
      private function loadedBitmapNPC(asset:MovieClip) : void
      {
         var npc:MovieClip = MovieClip(_npcFriend.get(Display).displayObject);
         npc.addChild(asset);
         var npcClip:MovieClip = MovieClip(asset).npc;
         if(npcClip && npcClip.totalFrames != 1)
         {
            TimelineUtils.convertClip(npcClip,_parentScene,_npcFriend);
         }
         _npcFriend.get(SceneInteraction).offsetX = asset.width / 2 + 30;
         _npcFriend.get(Display).visible = true;
      }
      
      private function npcFriendClicked(clickedEntity:Entity) : void
      {
         AdManager(_shellApi.adManager).track(_NPCFriendCampaign,"EngagedNPCFriend",_NPCFriendUserName);
         var startY:int = 40;
         _friendButton.get(Display).displayObject.tLabel.text = "FRIEND";
         initButton(_friendButton);
         initButton(_costumizeButton);
         initButton(_chatButton);
      }
      
      private function initButton(button:Entity) : void
      {
         button.get(Spatial).y = 40;
         button.get(Spatial).scaleX = button.get(Spatial).scaleY = 0;
         button.get(Tween).to(button.get(Spatial),0.3,{
            "y":0,
            "scaleY":1,
            "scaleX":1
         });
         button.get(Display).visible = true;
      }
      
      private function hideButtons(entity:Object = null) : void
      {
         _friendButton.get(Display).visible = false;
         _costumizeButton.get(Display).visible = false;
         _chatButton.get(Display).visible = false;
      }
      
      private function createButton(clip:DisplayObjectContainer, id:String, handler:Function) : Entity
      {
         clip.visible = false;
         var button:Entity = ButtonCreator.createButtonEntity(clip,_parentScene,handler);
         button.get(Display).visible = false;
         button.get(Display).isStatic = false;
         button.add(new Tween());
         button.add(new Id(id));
         return button;
      }
      
      private function loadedFriendButton(asset:MovieClip) : void
      {
         var button:MovieClip = MovieClip(_parentScene.hitContainer.addChild(asset));
         button.x = _buttonX;
         button.y = _buttonY;
         _friendButton = createButton(button.content,"friendButton",clickFriendButton);
      }
      
      private function clickFriendButton(button:Entity) : void
      {
         var sceneUIGroup:SceneUIGroup = null;
         if(_shellApi.profileManager.active.isGuest)
         {
            sceneUIGroup = _parentScene.groupManager.getGroupById("ui") as SceneUIGroup;
            sceneUIGroup.askForConfirmation("You must save your game to make Friends on Poptropica.",sceneUIGroup.removeConfirm,sceneUIGroup.removeConfirm);
            return;
         }
         _friendButton.get(Display).displayObject.tLabel.text = "ADDING...";
         _shellApi.adManager.track(_NPCFriendCampaign,"FriendClicked",_NPCFriendUserName);
         var vars:URLVariables = new URLVariables();
         if(PlatformUtils.inBrowser || AppConfig.mobile)
         {
            vars.login = _shellApi.profileManager.active.login;
            vars.pass_hash = _shellApi.profileManager.active.pass_hash;
            vars.dbid = _shellApi.profileManager.active.dbid;
            vars.logged_in = 1;
         }
         else
         {
            vars.login = "testing";
            vars.pass_hash = "a12d01d1f7dde753302f3a052174203b";
            vars.dbid = 1;
            vars.logged_in = 0;
         }
         vars.favorite = 2;
         vars.friend_login = _NPCFriendUserName;
         vars.method = 0;
         var connection:Connection = new Connection();
         connection.connect(_shellApi.siteProxy.secureHost + "/friends/add_friend.php",vars,"POST",addFriendCallback,addFriendError);
      }
      
      private function addFriendCallback(e:Event) : void
      {
         var lso:SharedObject = null;
         var sceneUIGroup:SceneUIGroup = null;
         hideButtons();
         var return_vars:URLVariables = new URLVariables(e.target.data);
         switch(return_vars.answer)
         {
            case "ok":
               _shellApi.adManager.track(_NPCFriendCampaign,"AddFriend",_NPCFriendUserName);
               lso = ProxyUtils.as2lso;
               if(lso.data)
               {
                  if(lso.data.numFriends)
                  {
                     lso.data.numFriends++;
                  }
                  else
                  {
                     lso.data.numFriends = 1;
                  }
                  lso.flush();
               }
               break;
            case "item-already-there":
               sceneUIGroup = _parentScene.groupManager.getGroupById("ui") as SceneUIGroup;
               sceneUIGroup.askForConfirmation("You are already friends with that user.",sceneUIGroup.removeConfirm,sceneUIGroup.removeConfirm);
               break;
            default:
               trace("NPC Friend: AddFriendCallback Error: " + return_vars.answer);
         }
      }
      
      private function addFriendError(e:IOErrorEvent) : void
      {
         trace("AdManager.addFriendError: " + e.errorID);
      }
      
      private function loadedCostumizeButton(asset:MovieClip) : void
      {
         var button:MovieClip = MovieClip(_parentScene.hitContainer.addChild(asset));
         button.x = _buttonX;
         button.y = _buttonY - 30;
         _costumizeButton = createButton(button.content,"costumizeButton",clickCostumizeButton);
      }
      
      private function clickCostumizeButton(button:Entity) : void
      {
         _shellApi.adManager.track(_NPCFriendCampaign,"CostumizeClicked",_NPCFriendUserName);
         hideButtons();
         var look:LookData = SkinUtils.getLook(_npcFriend,true);
         var costumizer:CostumizerPop = new CostumizerPop(_parentScene.overlayContainer,look);
         _parentScene.addChildGroup(costumizer);
      }
      
      private function loadedChatButton(asset:MovieClip) : void
      {
         var button:MovieClip = MovieClip(_parentScene.hitContainer.addChild(asset));
         button.x = _buttonX;
         button.y = _buttonY - 2 * 30;
         _chatButton = createButton(button.content,"chatButton",clickChatButton);
      }
      
      private function clickChatButton(button:Entity) : void
      {
         _shellApi.adManager.track(_NPCFriendCampaign,"ChatClicked",_NPCFriendUserName);
         hideButtons();
         _npcFriend.get(Dialog).sayCurrent();
      }
   }
}

