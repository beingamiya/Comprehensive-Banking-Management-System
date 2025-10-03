package com.banking.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.PostMapping;

import com.banking.model.Banking;
import com.banking.service.Bankimp;
import com.banking.service.OtpService;

import javax.servlet.http.HttpServletRequest;
import java.nio.charset.StandardCharsets;
import java.util.Base64;

@Controller
public class bankingcontroller {
//-------------------------------------------------------------------------------------//
	@Autowired
	private Bankimp service;
    private final OtpService otpService = new OtpService();
    
//----------------------------------------------------------------------------------------
	@RequestMapping("")
	public String dashpage() {
		return "dashboard";
	}
//----------------------------------------------------------------------------------
	@RequestMapping("/newaccount")
	public String bankreg() {
		return "reg";
	}
    @RequestMapping("/register")
    public String save(Banking banking,ModelMap model, HttpServletRequest request) {
        // Capture all registration fields in payload for OTP verification step
        String payload = encode(String.format(
                "type=register&accountno=%d&name=%s&password=%s&confirm=%s&amount=%s&address=%s&mobile=%s",
                banking.getAccountno(),
                safe(banking.getName()),
                safe(banking.getPassword()),
                safe(banking.getConfirm_Psw()),
                String.valueOf(banking.getAmount()),
                safe(banking.getAddress()),
                String.valueOf(banking.getMobile_No())
        ));
        startOtp(request, "register", payload, model);
        return "otp";
    }
//--------------------------Checking The Balance------------------------------------------------------
	@RequestMapping("/balance")
	public String showBalanceForm() {
	    return "viewbalance";
	}

	@RequestMapping("/check")
    public String showBalance(@RequestParam long accountno, @RequestParam String name, @RequestParam String password, ModelMap model, HttpServletRequest request) {
        String payload = encode(String.format("type=balance&accountno=%d&name=%s&password=%s", accountno, safe(name), safe(password)));
        startOtp(request, "balance", payload, model);
        return "otp";
    }
//-----------------------------Withdraw the balance-----------------------------------------
	@RequestMapping("/withdraw")
    public String withdrawMoneyFrom(){
        return "withdraw";
    }
	
	@RequestMapping("/with")
    public String showWithdrawSuccessPage(Banking banking, ModelMap model, HttpServletRequest request) {
        // Assuming you pass account number and amount as parameters in the form
        long accountno = banking.getAccountno();
        double amount = banking.getBalance();
        String payload = encode(String.format("type=withdraw&accountno=%d&amount=%s", accountno, String.valueOf(amount)));
        startOtp(request, "withdraw", payload, model);
        return "otp";
	}
//------------------------------Adding The Money-----------------------------------
	@RequestMapping("/deposit")
	public String addMoneyToAccountPage() {
	    return "deposit";
	}
	
	@RequestMapping("/checking")
    public String addMoney(@RequestParam long accountno, double amount,String password, ModelMap model, HttpServletRequest request) {
            String payload = encode(String.format("type=deposit&accountno=%d&amount=%s&password=%s", accountno, String.valueOf(amount), safe(password)));
            startOtp(request, "deposit", payload, model);
            return "otp";
    }
//------------------------------Transfer Money--------------------------------------
	 @RequestMapping("/transfer")
	    public String transferMoney() {
	       
	        return "transfer";
	    }
	 @RequestMapping("/checked")
     public String transferMoneyBetweenAccounts(Long fromaccountno, Long toaccountno, double amount, ModelMap model, HttpServletRequest request) {
         String payload = encode(String.format("type=transfer&from=%d&to=%d&amount=%s", fromaccountno, toaccountno, String.valueOf(amount)));
         startOtp(request, "transfer", payload, model);
         return "otp";
     }
//----------------------------------Delete Account----------------------------------
	 @RequestMapping("/closeacnt")
	    public String delete() {   
	        return "delete";
	    }
	 
	 @RequestMapping("/click")
     public String deleteBanking(@RequestParam("accountno")long accountno, ModelMap model, HttpServletRequest request) {
         String payload = encode(String.format("type=close&accountno=%d", accountno));
         startOtp(request, "close", payload, model);
         return "otp";
     }

//----------------------------------- OTP Flow ----------------------------------
     @PostMapping("/otp/verify")
     public String verifyOtp(@RequestParam String action, @RequestParam String otp, @RequestParam String payload, ModelMap model, HttpServletRequest request) {
         String sessionId = request.getSession(true).getId();
         if (!otpService.validateOtp(sessionId, action, otp)) {
             model.addAttribute("action", action);
             model.addAttribute("payload", payload);
             model.addAttribute("errorMessage", "Invalid or expired OTP. Please try again.");
             return "otp";
         }
         String decoded = decode(payload);
         // Dispatch based on action after OTP success
         switch (action) {
             case "register": {
                 Params p = Params.parse(decoded);
                 Banking b = new Banking();
                 b.setAccountno(Long.parseLong(p.get("accountno")));
                 b.setName(p.get("name"));
                 b.setPassword(p.get("password"));
                 b.setConfirm_Psw(p.get("confirm"));
                 try { b.setAmount(Double.parseDouble(p.get("amount"))); } catch (Exception ignored) {}
                 b.setAddress(p.get("address"));
                 try { b.setMobile_No(Long.parseLong(p.get("mobile"))); } catch (Exception ignored) {}
                 service.saveBanking(b);
                 return "success";
             }
             case "balance": {
                 Params p = Params.parse(decoded);
                 long accountno = Long.parseLong(p.get("accountno"));
                 String name = p.get("name");
                 String password = p.get("password");
                 double balance = service.checkBalance(accountno, name, password);
                 if (balance > 0) {
                     model.addAttribute("AccountNo", accountno);
                     model.addAttribute("Balance", balance);
                     return "success2";
                 }
                 return "authentication-failed";
             }
             case "withdraw": {
                 Params p = Params.parse(decoded);
                 long accountno = Long.parseLong(p.get("accountno"));
                 double amount = Double.parseDouble(p.get("amount"));
                 service.withdrawMoney(accountno, amount);
                 model.addAttribute("balance", service.checkbalance(accountno));
                 return "Success3";
             }
             case "deposit": {
                 Params p = Params.parse(decoded);
                 long accountno = Long.parseLong(p.get("accountno"));
                 double amount = Double.parseDouble(p.get("amount"));
                 String password = p.get("password");
                 service.addMoney(accountno, amount, password);
                 model.addAttribute("accountno", accountno);
                 model.addAttribute("password", password);
                 model.addAttribute("balance", service.checkamnt(accountno));
                 return "Success4";
             }
             case "transfer": {
                 Params p = Params.parse(decoded);
                 long from = Long.parseLong(p.get("from"));
                 long to = Long.parseLong(p.get("to"));
                 double amount = Double.parseDouble(p.get("amount"));
                 boolean transferSuccess = service.transferMoney(from, to, amount);
                 if (transferSuccess) {
                     model.addAttribute("fromAccount", from);
                     model.addAttribute("toAccount", to);
                     model.addAttribute("amount", amount);
                     model.addAttribute("balance", service.checkamount(from));
                     return "scs";
                 } else {
                     model.addAttribute("errorMessage", "Transfer failed. Please check account numbers and balance.");
                     return "authentication-failed";
                 }
             }
             case "close": {
                 Params p = Params.parse(decoded);
                 long accountno = Long.parseLong(p.get("accountno"));
                 service.deleteBanking(accountno);
                 return "sc";
             }
         }
         return "authentication-failed";
     }

     @PostMapping("/otp/resend")
     public String resendOtp(@RequestParam String action, @RequestParam String payload, ModelMap model, HttpServletRequest request) {
         startOtp(request, action, payload, model);
         model.addAttribute("infoMessage", "A new OTP has been sent.");
         return "otp";
     }

     private void startOtp(HttpServletRequest request, String action, String payload, ModelMap model) {
         String sessionId = request.getSession(true).getId();
         String otp = otpService.generateOtp(sessionId, action);
         // SMS removed: OTP shown on page only
         model.addAttribute("action", action);
         model.addAttribute("payload", payload);
         model.addAttribute("otpDemo", otp);
     }

     private static String encode(String s) {
         return Base64.getUrlEncoder().encodeToString(s.getBytes(StandardCharsets.UTF_8));
     }

     private static String decode(String s) {
         return new String(Base64.getUrlDecoder().decode(s), StandardCharsets.UTF_8);
     }

     private static String safe(String s) {
         return s == null ? "" : s.replace("&", "%26").replace("=", "%3D");
     }

     private static class Params {
         private final java.util.Map<String, String> map = new java.util.HashMap<>();

         static Params parse(String query) {
             Params p = new Params();
             if (query == null || query.isEmpty()) return p;
             String[] parts = query.split("&");
             for (String part : parts) {
                 int idx = part.indexOf('=');
                 if (idx > 0) {
                     p.map.put(part.substring(0, idx), part.substring(idx + 1));
                 }
             }
             return p;
         }

         String get(String key) { return map.get(key); }
     }

//-----------------------------------About The Banking Application--------------------
	 @RequestMapping("/about")
		public String aboutpage() {
		    return "about";
	 }
}
