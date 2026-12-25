class TradeCom
{
   var _lastModel;
   var answer;
   var charSO;
   var httpStatus;
   var reponseTime;
   var debug = false;
   function TradeCom()
   {
      _root.navBar.btnSave.onPress = function()
      {
         _root.trc("save");
      };
      this.charSO = _root.camera.scene.char.avatar.FunBrain_so;
      this.lastModel = new TradeData();
      if(this.charSO.data.userData == null)
      {
         this.charSO.data.userData = new Object();
      }
   }
   function loadData()
   {
      var _loc3_ = this.charSO.data.userData.Skull;
      if(_loc3_ == null)
      {
         this.firstVisit();
         _global.TradeGame.dataReady(null);
      }
      else if(this.charSO.data.skullData != null)
      {
         this.lastModel = this.charSO.data.skullData.valueOf();
         _global.TradeGame.dataReady(this.lastModel);
      }
      else
      {
         this.loadFromDB();
      }
   }
   function loadFromDB()
   {
      var _loc3_ = new LoadVars();
      var _loc4_ = new LoadVars();
      var owner = this;
      _loc3_.login = this.charSO.data.login;
      _loc3_.pass_hash = this.charSO.data.password;
      _loc3_.dbid = this.charSO.data.dbid;
      _loc4_.onLoad = function(success)
      {
         owner.dataComplete(success,this);
      };
      _loc4_.onHTTPStatus = function(httpStatus)
      {
         owner.httpStatus = httpStatus;
      };
      _loc3_.sendAndLoad(_root.getPrefix() + "/get_skullduggery.php",_loc4_,"POST");
      this.reponseTime = getTimer();
   }
   function dataComplete(success, db_data)
   {
      var _loc7_ = new code.JSON();
      var _loc12_;
      var _loc10_;
      if(success == false || !db_data.port_prices)
      {
         _loc12_ = "__success_" + success;
         if(success)
         {
            _loc12_ += "__answer_" + db_data.answer;
         }
         _loc12_ += "__httpStatus_" + this.httpStatus;
         _loc10_ = new Object();
         _loc10_.reloadScope = this;
         _loc10_.resetScope = _global.TradeGame;
         _loc10_.reloadFunction = this.loadFromDB;
         _loc10_.resetFunction = _global.TradeGame.dataReady;
         _loc10_.extraErrorParams = _loc12_;
         _loc10_.errorText1String = "We temporarily couldn\'t access your \nSkullduggery Data. Please click the Try Again\nbutton below to try reloading.";
         _loc10_.errorText2String = "If you\'d like to to reset\nyour Skullduggery Island Data and \nstart from the beginning, \nclick the reset button below.  \n*This cannot be undone";
         _global.errorPopupParams = _loc10_;
         _root.popup("errorPopup.swf",true,true,true);
         _root.trc("no db - popup ");
         _root.nextFrame();
         return undefined;
      }
      var _loc5_ = new Object();
      var _loc8_;
      var _loc6_;
      for(var _loc11_ in db_data)
      {
         switch(_loc11_)
         {
            case "port_prices":
               _loc8_ = new Array();
               this.lastModel[_loc11_] = _loc7_.parse(db_data[_loc11_]);
               break;
            case "cargo":
            case "crew_roster":
            case "loc":
               _loc6_ = new Array();
               _loc5_ = _loc7_.parse(db_data[_loc11_]);
               for(var _loc9_ in _loc5_)
               {
                  _loc6_.push(_loc5_[_loc9_]);
               }
               this.lastModel[_loc11_] = _loc6_.reverse();
               break;
            case "loan":
               _root.trc("loan " + db_data[_loc11_]);
               if(db_data[_loc11_] != undefined && db_data[_loc11_] != "undefined")
               {
                  this.lastModel[_loc11_] = new Object(_loc7_.parse(db_data[_loc11_])).valueOf();
               }
               break;
            case "ship_id":
            case "current_port":
            case "last_port":
            case "voyage_days":
            case "gold":
            case "insurance":
            case "level":
               this.lastModel[_loc11_] = Number(db_data[_loc11_].valueOf());
         }
      }
      this.charSO.data.skullData = this.lastModel.valueOf();
      this.charSO.flush();
      _global.TradeGame.dataReady(this.lastModel);
   }
   function save(newModel, full)
   {
      this.charSO.data.skullData = newModel;
      this.charSO.flush();
      if(full)
      {
         this.saveToDB(newModel);
      }
   }
   function saveToDB(changes)
   {
      if(this.charSO.data.login == "" && this.charSO.data.Registred)
      {
         _root.trc("no login");
         return undefined;
      }
      var _loc6_ = new LoadVars();
      var _loc8_ = new LoadVars();
      var owner = this;
      _loc8_.onLoad = function(success)
      {
         if(success)
         {
            if(this.answer == "ok")
            {
               if(!owner.charSO.data.userData.Skull)
               {
                  owner.charSO.data.userData.Skull = new Object();
                  _root.camera.scene.char.avatar.setUserField("Skull",owner.charSO.data.userData.Skull);
               }
            }
         }
         owner._response = this.answer;
      };
      _loc6_.login = this.charSO.data.login;
      _loc6_.pass_hash = this.charSO.data.password;
      _loc6_.dbid = this.charSO.data.dbid;
      if(!changes.loan)
      {
         changes.loan = "";
      }
      var _loc9_ = new code.JSON();
      var _loc4_ = new Object();
      var _loc5_ = false;
      if(changes.gold == null || changes.gold == undefined)
      {
         changes.gold = this.charSO.data.userData.Skull.gold;
      }
      for(var _loc7_ in changes)
      {
         _loc4_[_loc7_] = changes[_loc7_];
         if(_loc7_ == "gold")
         {
            _loc5_ = true;
            this.charSO.data.userData.Skull.gold = _loc4_[_loc7_];
         }
      }
      if(_loc5_)
      {
         _root.camera.scene.char.avatar.setUserField("Skull",this.charSO.data.userData.Skull);
      }
      this.lastModel = changes.clone();
      false;
      _loc6_.data = _loc9_.stringify(_loc4_);
      _loc6_.sendAndLoad(_root.getPrefix() + "/set_skullduggery.php",_loc8_,"POST");
   }
   function firstVisit()
   {
      this.charSO.data.skullData = new Object();
      this.charSO.data.userData.Skull = new Object();
   }
   function get lastModel()
   {
      return this._lastModel;
   }
   function set lastModel(value)
   {
      this._lastModel = value;
   }
}
