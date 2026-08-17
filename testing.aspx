<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Skrine - File Opening Form</title>
<meta name="viewport" content="width=device-width, initial-scale=1" />
<link rel="icon" type="image/svg+xml" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'%3E%3Crect width='64' height='64' rx='14' fill='%23c51f34'/%3E%3Cpath d='M20 14h16l8 8v28a2 2 0 0 1-2 2H20a2 2 0 0 1-2-2V16a2 2 0 0 1 2-2z' fill='white'/%3E%3Cpath d='M36 14v8h8' fill='none' stroke='%23c51f34' stroke-width='2'/%3E%3Crect x='24' y='30' width='16' height='2.5' rx='1' fill='%23c51f34'/%3E%3Crect x='24' y='36' width='16' height='2.5' rx='1' fill='%23c51f34'/%3E%3Crect x='24' y='42' width='10' height='2.5' rx='1' fill='%23c51f34'/%3E%3C/svg%3E">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Plus+Jakarta+Sans:wght@700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
<style>
  :root{
    --red:#c51f34;
    --red-wash:#fbeaec;
    --page:#f6f5f3;
    --card:#ffffff;
    --ink:#191817;
    --muted:#78756f;
    --faint:#a8a49c;
    --line:#eae8e3;
    --amber:#c9861a;
    --amber-wash:#fbf1e2;
    --green:#2f7a4f;
    --green-wash:#e9f5ee;
    --font-display:'Plus Jakarta Sans',sans-serif;
    --dot-color:rgba(25,24,23,0.05);
    --glow-color:rgba(197,31,52,0.12);
  }
  @media (prefers-color-scheme: dark) {
    :root:where(:not([data-theme="light"])) {
      --page:#141311; --card:#1e1c19; --ink:#f3f1ed; --muted:#b4afa5; --faint:#7d786f; --line:#332f2a;
      --red-wash:rgba(197,31,52,0.16); --amber-wash:rgba(201,134,26,0.16); --green-wash:rgba(47,122,79,0.16);
      --dot-color:rgba(255,255,255,0.045); --glow-color:rgba(197,31,52,0.16);
    }
  }
  :root[data-theme="dark"] {
    --page:#141311; --card:#1e1c19; --ink:#f3f1ed; --muted:#b4afa5; --faint:#7d786f; --line:#332f2a;
    --red-wash:rgba(197,31,52,0.16); --amber-wash:rgba(201,134,26,0.16); --green-wash:rgba(47,122,79,0.16);
    --dot-color:rgba(255,255,255,0.045); --glow-color:rgba(197,31,52,0.16);
  }
  *{box-sizing:border-box;}
  body{
    margin:0;
    background-color:var(--page);
    background-image:radial-gradient(circle at 8% 6%, var(--glow-color), transparent 38%), radial-gradient(var(--dot-color) 1px, transparent 1.5px);
    background-size:100% 100%, 22px 22px;
    background-repeat:no-repeat, repeat;
    background-attachment:fixed, fixed;
    font-family:'Inter',sans-serif;color:var(--ink);-webkit-font-smoothing:antialiased;
  }
  .hidden{display:none !important;}
  button,input,select,textarea{font-family:inherit;}
  button:focus-visible,input:focus-visible,select:focus-visible,textarea:focus-visible,a:focus-visible{outline:2px solid var(--red);outline-offset:2px;}

  html{scroll-behavior:smooth;scroll-padding-top:76px;}
  .navbar{background:var(--card);border-bottom:2px solid var(--red);box-shadow:0 4px 18px rgba(197,31,52,0.09);padding:13px 36px;display:flex;justify-content:space-between;align-items:center;position:sticky;top:0;z-index:30;}
  .navbar-brand{display:flex;align-items:center;gap:14px;}
  .brand-divider{width:1px;height:22px;background:var(--line);}
  .brand-tag{font-family:var(--font-display);font-weight:800;font-size:16px;letter-spacing:-0.01em;color:var(--ink);}
  .logo{height:26px;width:auto;display:block;}

  .navbar-right{display:flex;align-items:center;gap:16px;}
  .navbar-user{position:relative;display:flex;align-items:center;}
  .user-trigger{display:flex;align-items:center;gap:11px;background:none;border:none;padding:5px;border-radius:12px;cursor:pointer;transition:background .15s ease;}
  .user-trigger:hover{background:var(--page);}
  .user-trigger:hover .avatar,.user-trigger[aria-expanded="true"] .avatar{box-shadow:0 0 0 3px var(--red-wash);}
  .navbar-user-text{display:flex;flex-direction:column;align-items:flex-end;line-height:1.35;}
  .navbar-user-name{font-size:13px;font-weight:600;color:var(--ink);}
  .navbar-user-email{font-size:11.5px;color:var(--muted);}
  .avatar{width:34px;height:34px;border-radius:50%;background:var(--line);display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:600;color:var(--muted);border:1px solid var(--line);overflow:hidden;flex:0 0 auto;transition:box-shadow .15s ease;}
  .avatar img{width:100%;height:100%;object-fit:cover;display:block;}
  .user-menu{position:absolute;top:calc(100% + 10px);right:0;background:var(--card);border:1px solid var(--line);border-radius:12px;box-shadow:0 14px 32px rgba(20,18,15,0.14);padding:6px;min-width:170px;z-index:20;}
  .user-menu.hidden{display:none;}
  .user-menu-item{display:flex;align-items:center;gap:9px;width:100%;background:none;border:none;padding:9px 11px;border-radius:8px;font-size:13px;color:var(--ink);cursor:pointer;text-align:left;}
  .user-menu-item i{width:14px;text-align:center;color:var(--muted);}
  .user-menu-item:hover{background:var(--red-wash);color:var(--red);}
  .user-menu-item:hover i{color:var(--red);}

  .layout{display:block;}
  .side-nav{display:none;flex-direction:column;z-index:25;width:230px;background:var(--card);border:1px solid var(--line);border-radius:18px;padding:22px 24px;box-shadow:0 10px 28px rgba(20,18,15,0.07);}
  @media (min-width:1200px){
    .layout{display:grid;grid-template-columns:230px minmax(0,880px);justify-content:center;align-items:start;gap:32px;padding:0 24px;}
    .side-nav{display:flex;position:sticky;top:88px;}
  }
  .side-nav-heading{font-family:var(--font-display);font-size:11.5px;font-weight:800;letter-spacing:0.08em;text-transform:uppercase;color:var(--faint);margin:0 0 16px;}
  .side-nav-inner{position:relative;}
  .side-track{position:absolute;left:6px;top:16px;bottom:16px;width:3px;background:var(--line);border-radius:3px;}
  .side-track-fill{position:absolute;top:0;left:0;width:100%;background:var(--red);border-radius:3px;height:0%;transition:height .2s ease;}
  .side-nav-link{position:relative;display:flex;align-items:center;gap:16px;padding:12px 0;font-size:14px;font-weight:600;color:var(--muted);text-decoration:none;white-space:nowrap;transition:color .15s ease;}
  .side-nav-link:hover{color:var(--ink);}
  .side-dot{width:15px;height:15px;border-radius:50%;background:var(--card);border:2.5px solid var(--faint);flex:0 0 auto;z-index:1;transition:border-color .15s ease,background .15s ease;}
  .side-nav-link.completed .side-dot{border-color:var(--red);background:var(--red);}
  .side-nav-link.active{color:var(--red);font-weight:700;}
  .side-nav-link.active .side-dot{border-color:var(--red);background:var(--red);box-shadow:0 0 0 4px var(--red-wash);}

  .back-to-top{position:fixed;right:24px;bottom:24px;width:40px;height:40px;border-radius:50%;background:var(--card);border:1px solid var(--line);color:var(--muted);display:flex;align-items:center;justify-content:center;box-shadow:0 10px 24px rgba(20,18,15,0.14);cursor:pointer;opacity:0;pointer-events:none;transform:translateY(8px);transition:opacity .2s ease,transform .2s ease,border-color .15s ease,color .15s ease;z-index:90;}
  .back-to-top.show{opacity:1;pointer-events:auto;transform:translateY(0);}
  .back-to-top:hover{border-color:var(--red);color:var(--red);}

  .page{max-width:880px;margin:0 auto;padding:32px 36px 60px;position:relative;}
  .page-head{margin-bottom:28px;}
  .eyebrow{display:flex;align-items:center;gap:8px;font-family:var(--font-display);font-size:11.5px;font-weight:800;letter-spacing:0.14em;text-transform:uppercase;color:var(--red);margin:0 0 10px;}
  .eyebrow-bar{width:18px;height:3px;border-radius:2px;background:var(--red);display:inline-block;flex:0 0 auto;}
  .page-head h1{font-family:var(--font-display);font-size:27px;font-weight:800;margin:0 0 6px;letter-spacing:-0.01em;}
  .page-head p{font-size:13.5px;color:var(--muted);margin:0;}
  .required-note{font-size:12px;color:var(--muted);margin-top:10px;}
  .required-note b{color:var(--red);font-weight:700;}

  .card{background:var(--card);border:1px solid var(--line);border-radius:18px;padding:22px 24px;margin-bottom:18px;box-shadow:0 2px 10px rgba(20,18,15,0.03);}
  .card-top{display:flex;align-items:center;gap:10px;margin-bottom:4px;}
  .card-icon{width:30px;height:30px;border-radius:9px;background:var(--red-wash);color:var(--red);display:flex;align-items:center;justify-content:center;font-size:13px;flex:0 0 auto;}
  .card-title{font-family:var(--font-display);font-size:15.5px;font-weight:800;letter-spacing:-0.01em;}
  .card-sub{font-size:12px;color:var(--muted);margin:2px 0 18px;padding-left:40px;}
  .card + .subcard{margin-top:-6px;}
  .subhead{font-family:var(--font-display);font-size:13px;font-weight:800;letter-spacing:0.02em;text-transform:uppercase;color:var(--muted);margin:22px 0 14px;padding-top:18px;border-top:1px dashed var(--line);}
  .subhead:first-child{margin-top:0;padding-top:0;border-top:none;}

  .grid{display:grid;grid-template-columns:1fr 1fr;gap:14px 16px;}
  .field{display:flex;flex-direction:column;gap:6px;min-width:0;}
  .field.full{grid-column:1 / -1;}
  .field label{font-size:12.5px;font-weight:600;color:var(--ink);}
  .field label .req{color:var(--red);margin-left:2px;}
  .field .hint{font-size:11px;color:var(--faint);}
  .field input[type="text"],.field input[type="email"],.field input[type="tel"],.field input[type="date"],.field select,.field textarea{
    border:1px solid var(--line);background:var(--page);color:var(--ink);font-size:13.5px;padding:9px 12px;border-radius:10px;width:100%;
  }
  .field textarea{resize:vertical;min-height:64px;}
  .field textarea.textarea-autogrow{resize:none;overflow:hidden;}
  .field select{appearance:none;background-image:url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%2378756f' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3e%3cpolyline points='6 9 12 15 18 9'%3e%3c/polyline%3e%3c/svg%3e");background-repeat:no-repeat;background-position:right 10px center;background-size:16px;padding-right:32px;}
  .field input:focus,.field select:focus,.field textarea:focus{border-color:var(--red);}
  .field input::placeholder,.field textarea::placeholder{color:var(--faint);}
  .field input:disabled,.field select:disabled,.field textarea:disabled{opacity:0.5;cursor:not-allowed;background:var(--line);}

  .toggle-row{display:flex;gap:8px;flex-wrap:wrap;}
  .toggle-chip{display:flex;align-items:center;gap:8px;border:1px solid var(--line);background:var(--page);padding:9px 16px;border-radius:999px;cursor:pointer;font-size:13px;font-weight:600;color:var(--muted);transition:border-color .15s ease,color .15s ease,background .15s ease;}
  .toggle-chip .box{width:15px;height:15px;border-radius:4px;border:1.5px solid var(--faint);display:flex;align-items:center;justify-content:center;flex:0 0 auto;font-size:10px;color:transparent;}
  .toggle-chip input{position:absolute;opacity:0;pointer-events:none;}
  .toggle-chip.on{border-color:var(--red);background:var(--red-wash);color:var(--red);}
  .toggle-chip.on .box{background:var(--red);border-color:var(--red);color:#fff;}

  .check-line{display:flex;align-items:flex-start;gap:10px;padding:10px 0;border-bottom:1px solid var(--line);}
  .check-line:last-child{border-bottom:none;}
  .check-line .box{width:16px;height:16px;border-radius:4px;border:1.5px solid var(--faint);display:flex;align-items:center;justify-content:center;flex:0 0 auto;margin-top:1px;font-size:10px;color:transparent;cursor:pointer;}
  .check-line.on .box{background:var(--red);border-color:var(--red);color:#fff;}
  .check-line label{font-size:13px;line-height:1.5;cursor:pointer;}
  .check-line input{position:absolute;opacity:0;pointer-events:none;}
  .check-line .muted-link{color:var(--red);font-weight:600;text-decoration:none;}
  .check-line .muted-link:hover{text-decoration:underline;}

  .radio-line{display:flex;align-items:flex-start;gap:10px;padding:9px 0;}
  .radio-line .dot-outer{width:16px;height:16px;border-radius:50%;border:1.5px solid var(--faint);display:flex;align-items:center;justify-content:center;flex:0 0 auto;margin-top:1px;cursor:pointer;}
  .radio-line.on .dot-outer{border-color:var(--red);}
  .radio-line.on .dot-outer::after{content:'';width:8px;height:8px;border-radius:50%;background:var(--red);}
  .radio-line label{font-size:13px;line-height:1.5;cursor:pointer;}
  .radio-line input{position:absolute;opacity:0;pointer-events:none;}

  .skip-banner{display:flex;align-items:center;justify-content:space-between;gap:12px;background:var(--green-wash);color:var(--green);border-radius:12px;padding:12px 16px;font-size:12.5px;font-weight:600;margin-bottom:16px;}
  .skip-banner button{background:none;border:none;color:var(--green);font-weight:700;text-decoration:underline;cursor:pointer;font-size:12.5px;padding:0;}
  .skip-banner i{margin-right:6px;}
  .notice-banner{display:flex;align-items:center;justify-content:space-between;gap:12px;background:var(--amber-wash);color:var(--amber);border-radius:12px;padding:12px 16px;font-size:12.5px;font-weight:600;margin-bottom:16px;}
  .notice-banner button{background:none;border:none;color:var(--amber);font-weight:700;text-decoration:underline;cursor:pointer;font-size:12.5px;padding:0;}
  .notice-banner i{margin-right:6px;}

  .note-box{background:var(--page);border:1px solid var(--line);border-radius:12px;padding:10px 14px;font-size:12px;color:var(--muted);margin-bottom:16px;}
  .note-box a{color:var(--red);text-decoration:none;font-weight:600;}
  .note-box a:hover{text-decoration:underline;}

  .fol-block{border:1px dashed var(--line);border-radius:12px;padding:14px;margin-bottom:12px;}
  .fol-block-title{font-size:11.5px;font-weight:700;text-transform:uppercase;letter-spacing:0.06em;color:var(--muted);margin-bottom:8px;}

  .conflict-block{border:1px solid var(--line);border-radius:14px;padding:16px;margin-top:14px;background:var(--page);}

  .actionbar{display:flex;justify-content:center;margin-top:32px;padding-top:24px;border-top:1px solid var(--line);}
  .btn{border:1px solid var(--line);background:var(--card);font-size:13px;font-weight:700;padding:10px 22px;border-radius:999px;cursor:pointer;color:var(--ink);transition:border-color .15s ease,transform .15s ease;}
  .btn.primary{background:var(--red);border-color:var(--red);color:#fff;}
  .btn:hover{border-color:var(--red);transform:translateY(-1px);}

  .toast{position:fixed;bottom:30px;left:50%;transform:translateX(-50%) translateY(20px);background:var(--ink);color:var(--page);font-size:13px;font-weight:600;padding:12px 20px;border-radius:999px;box-shadow:0 14px 32px rgba(20,18,15,0.25);opacity:0;pointer-events:none;transition:opacity .25s ease,transform .25s ease;z-index:100;}
  .toast.show{opacity:1;transform:translateX(-50%) translateY(0);}
  .toast.success{background:var(--green);}
  .toast.error{background:var(--red);}

  @media (max-width:640px){
    .grid{grid-template-columns:1fr;}
    .card-sub{padding-left:0;}
    .page{padding:24px 20px 60px;}
    .back-to-top{right:16px;bottom:16px;}
  }
</style>
</head>
<body>
<div class="navbar">
  <div class="navbar-brand">
    <img class="logo" src="https://raw.githubusercontent.com/skrineapps/skr-background-assets/main/logo.png" alt="Skrine">
    <div class="brand-divider"></div>
    <div class="brand-tag">File Opening Form</div>
  </div>
  <div class="navbar-right">
    <button type="button" class="btn" id="btn-fill-sample" style="padding:8px 16px;font-size:12px;" title="Fill every field with sample data (testing only)">
      <i class="fa-solid fa-wand-magic-sparkles"></i> Fill Sample Data
    </button>
  </div>
</div>

<div class="layout">
<nav class="side-nav" id="side-nav">
  <div class="side-nav-heading">Jump to section</div>
  <div class="side-nav-inner">
    <div class="side-track"><div class="side-track-fill" id="side-track-fill"></div></div>
    <a class="side-nav-link" href="#sec-client-type" data-target="sec-client-type"><span class="side-dot"></span>Client Type</a>
    <a class="side-nav-link" href="#section-client-creation" data-target="section-client-creation"><span class="side-dot"></span>Client Creation</a>
    <a class="side-nav-link" href="#sec-matter-creation" data-target="sec-matter-creation"><span class="side-dot"></span>Matter Creation</a>
    <a class="side-nav-link" href="#sec-matter-contact" data-target="sec-matter-contact"><span class="side-dot"></span>Matter Contact</a>
    <a class="side-nav-link" href="#sec-debtor-contact" data-target="sec-debtor-contact"><span class="side-dot"></span>Debtor Contact</a>
    <a class="side-nav-link" href="#sec-conflict-search" data-target="sec-conflict-search"><span class="side-dot"></span>Conflict Search</a>
  </div>
</nav>

<div class="page">
  <div class="page-head">
    <div class="eyebrow"><span class="eyebrow-bar"></span>SKRINEAPPS</div>
    <h1>File Opening Form</h1>
    <p>Digitized from FILE OPENING FORM - Ver 1.7. Fields adapt as you fill in the form, same as the paper/Word version.</p>
    <div class="required-note">Fields marked <b>*</b> are required.</div>
  </div>

  <form id="fo-form">

    <!-- CLIENT TYPE -->
    <div class="card" id="sec-client-type">
      <div class="card-top"><div class="card-icon"><i class="fa-solid fa-id-card"></i></div><div class="card-title">Client Type</div></div>
      <div class="card-sub">Tell us if this is a new or existing client before continuing.</div>
      <div class="grid">
        <div class="field">
          <label>Client Type <span class="req">*</span></label>
          <select id="client_type" required>
            <option value="">Choose an item.</option>
            <option value="NEW CLIENT">NEW CLIENT</option>
            <option value="EXISTING CLIENT">EXISTING CLIENT</option>
          </select>
        </div>
        <div class="field">
          <label>Client Code</label>
          <input type="text" id="clientcode" placeholder="Enter Client Code">
          <span class="hint">If you select "Existing Client" and provide a Client Code, you can skip the Client Creation section below.</span>
        </div>
      </div>
      <div style="margin-top:16px;">
        <div class="check-line" data-check="amla_done">
          <div class="box"><i class="fa-solid fa-check"></i></div>
          <input type="checkbox">
          <label>Have you done your AMLA 1 form? (<a class="muted-link" href="https://skrineonline.sharepoint.com/Anti%20Money%20Laundering/Forms/AllItems.aspx?slrid=97209b9e%2D50f1%2D0000%2D14d5%2Dfc1b3bbbf1b9&amp;FolderCTID=0x012000D467A2646568EC47B2118641D682B72F&amp;id=%2FAnti%20Money%20Laundering%2FAMLA%20Checklists%20for%20Individuals" target="_blank" rel="noopener">Individual</a> / <a class="muted-link" href="https://skrineonline.sharepoint.com/Anti%20Money%20Laundering/Forms/AllItems.aspx?slrid=9f209b9e%2Dd018%2D0000%2D1508%2D486fdb9e2f24&amp;FolderCTID=0x012000D467A2646568EC47B2118641D682B72F&amp;id=%2FAnti%20Money%20Laundering%2FAMLA%20Checklists%20for%20Organisations" target="_blank" rel="noopener">Company</a>)</label>
        </div>
        <div class="check-line" data-check="conflict_done">
          <div class="box"><i class="fa-solid fa-check"></i></div>
          <input type="checkbox">
          <label>Have you done your Conflict Check?</label>
        </div>
      </div>
    </div>

    <!-- CLIENT CREATION -->
    <div id="section-client-creation">
      <div id="client-skip-banner" class="skip-banner hidden">
        <span><i class="fa-solid fa-circle-check"></i> Existing client detected - Client Creation section skipped.</span>
      </div>
      <div id="client-disabled-note" class="notice-banner hidden">
        <span><i class="fa-solid fa-lock"></i> Existing client selected - fields below are disabled.</span>
      </div>

      <div id="client-creation-fields">
        <div class="card">
          <div class="card-top"><div class="card-icon"><i class="fa-solid fa-building"></i></div><div class="card-title">Client Creation</div></div>
          <div class="card-sub">Details about the client being onboarded.</div>

          <div class="grid">
            <div class="field full">
              <label>Tax Identification Number (TIN) <span class="req">*</span></label>
              <input type="text" id="client_TIN" list="tin-options" placeholder="Enter TIN No, if not select from the dropdown" required>
            </div>
            <div class="field">
              <label>SST Registration Number <span class="req">*</span></label>
              <input type="text" id="client_SST" placeholder="Enter 'NA' if not available" required>
            </div>
            <div class="field">
              <label>Tourism Tax Registration Number <span class="req">*</span></label>
              <input type="text" id="client_tourismtax" placeholder="Enter 'NA' if not available" required>
            </div>
            <div class="field">
              <label>Malaysia Standard Industrial Classification (MSIC) Code</label>
              <input type="text" id="client_MSIC" placeholder="Enter '00000' if not applicable">
            </div>
            <div class="field">
              <label>Business Activity Description</label>
              <input type="text" id="client_description" placeholder="Enter 'NOT APPLICABLE' if '00000' was entered above">
            </div>
            <div class="field full">
              <label>Client Name <span class="req">*</span></label>
              <input type="text" id="clientname" placeholder="Name of Company or Individual" required>
            </div>
            <div class="field">
              <label>Referred By <span class="req">*</span></label>
              <input type="text" id="referredby" placeholder="Partner/Lawyer's Initial/Client Name" required>
            </div>
            <div class="field">
              <label>Company No/NRIC <span class="req">*</span></label>
              <input type="text" id="companyNRIC" placeholder="COMPANY NO. / NRIC" required>
            </div>
            <div class="field full">
              <label>Address Line 1 <span class="req">*</span></label>
              <input type="text" id="client_address1" placeholder="Lot No./Unit/Block No./Floor/Level/Building Name" required>
            </div>
            <div class="field full">
              <label>Address Line 2</label>
              <input type="text" id="client_address2" placeholder="Street No./Street Name/Area">
            </div>
            <div class="field">
              <label>Town <span class="req">*</span></label>
              <input type="text" id="client_town" placeholder="Town" required>
            </div>
            <div class="field">
              <label>Postcode <span class="req">*</span></label>
              <input type="text" id="client_postcode" placeholder="Postcode" required>
            </div>
            <div class="field">
              <label>State <span class="req">*</span></label>
              <select class="state-select" id="client_State" required></select>
            </div>
            <div class="field">
              <label>Country <span class="req">*</span></label>
              <select class="country-select" id="client_CountryList" required></select>
            </div>
            <div class="field">
              <label>Phone No <span class="req">*</span></label>
              <input type="tel" id="client_phone" placeholder="+602 345 6789 / +810 12 345 6789" required>
            </div>
            <div class="field">
              <label>Fax No</label>
              <input type="tel" id="client_fax" placeholder="+602 345 6789 or +810 12 345 6789">
            </div>
            <div class="field">
              <label>Email <span class="req">*</span></label>
              <input type="email" id="clientemail" placeholder="no@email.com" required>
            </div>
            <div class="field">
              <label>Mobile No</label>
              <input type="tel" id="client_mobile" placeholder="+6012 345 6789">
            </div>
            <div class="field full">
              <label>Business Source <span class="req">*</span></label>
              <select id="client_Business" required></select>
            </div>
            <div class="field full">
              <label>Industry Classification <span class="req">*</span></label>
              <select id="client_Industry" required></select>
            </div>
            <div class="field">
              <label>Relationship Partner <span class="req">*</span></label>
              <input type="text" id="client_relationship" placeholder="Partner's Initials" required>
            </div>
            <div class="field">
              <label>Introducer <span class="req">*</span></label>
              <input type="text" id="client_introducer" placeholder="Partner/Lawyer's Initials" required>
            </div>
            <div class="field">
              <label>Date Introduced <span class="req">*</span></label>
              <input type="date" id="client_date" required>
            </div>
          </div>

          <div class="subhead">Client Contact / Relationship Contact</div>
          <div class="grid">
            <div class="field">
              <label>Salutation <span class="req">*</span></label>
              <input type="text" id="client_salutation" placeholder="Tan Sri, Datuk, Dato', Sir, Dr, Mr, Mrs, Ms, Miss, Madam, etc." required>
            </div>
            <div class="field">
              <label>Date Instructed <span class="req">*</span></label>
              <input type="date" id="date_instructed" required>
            </div>
            <div class="field">
              <label>First Name <span class="req">*</span></label>
              <input type="text" id="client_firstname" placeholder="Enter First Name" required>
            </div>
            <div class="field">
              <label>Last Name</label>
              <input type="text" id="client_lastname" placeholder="Enter Last Name">
            </div>
            <div class="field full">
              <label>Address Line 1 <span class="req">*</span></label>
              <input type="text" id="relationship_address1" placeholder="Lot No./Unit/Block No./Floor/Level/Building Name" required>
            </div>
            <div class="field full">
              <label>Address Line 2</label>
              <input type="text" id="relationship_address2" placeholder="Street No./Street Name/Area">
            </div>
            <div class="field">
              <label>Town <span class="req">*</span></label>
              <input type="text" id="relationship_town" placeholder="Town" required>
            </div>
            <div class="field">
              <label>Postcode <span class="req">*</span></label>
              <input type="text" id="relationship_postcode" placeholder="Postcode" required>
            </div>
            <div class="field">
              <label>State <span class="req">*</span></label>
              <select class="state-select" id="relationship_State" required></select>
            </div>
            <div class="field">
              <label>Country <span class="req">*</span></label>
              <select class="country-select" id="relationship_CountryList" required></select>
            </div>
            <div class="field">
              <label>Phone No</label>
              <input type="tel" id="relationship_phone" placeholder="+602 345 6789 or +810 12 345 6789">
            </div>
            <div class="field">
              <label>Fax No</label>
              <input type="tel" id="relationship_fax" placeholder="+602 345 6789 or +810 12 345 6789">
            </div>
            <div class="field">
              <label>Email <span class="req">*</span></label>
              <input type="email" id="relationshipemail" placeholder="no@email.com" required>
            </div>
            <div class="field">
              <label>Mobile No</label>
              <input type="tel" id="relationship_mobile" placeholder="+6012 345 6789">
            </div>
          </div>

          <div style="margin-top:16px;">
            <div class="hint" style="margin-bottom:8px;">This contact is also a:</div>
            <div class="check-line" data-check="also_matter_contact">
              <div class="box"><i class="fa-solid fa-check"></i></div>
              <input type="checkbox">
              <label>Matter Contact <span class="hint">- copies these details into the Matter Contact section below</span></label>
            </div>
            <div class="check-line" data-check="also_debtor_contact">
              <div class="box"><i class="fa-solid fa-check"></i></div>
              <input type="checkbox">
              <label>Debtor Contact <span class="hint">- copies these details into the Debtor Contact section below</span></label>
            </div>
            <div class="check-line" data-check="also_ebilling">
              <div class="box"><i class="fa-solid fa-check"></i></div>
              <input type="checkbox">
              <label>E-Billing Option</label>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- MATTER CREATION -->
    <div class="card" id="sec-matter-creation">
      <div class="card-top"><div class="card-icon"><i class="fa-solid fa-folder-open"></i></div><div class="card-title">Matter Creation</div></div>
      <div class="card-sub">Details about the matter being opened.</div>

      <div class="field full" style="margin-bottom:14px;">
        <label>Department <span class="req">*</span></label>
        <div class="toggle-row">
          <label class="toggle-chip" data-dept="dr"><input type="radio" name="department" required><span class="box"><i class="fa-solid fa-check"></i></span> Dispute Resolution</label>
          <label class="toggle-chip" data-dept="corp"><input type="radio" name="department" required><span class="box"><i class="fa-solid fa-check"></i></span> Corporate</label>
          <label class="toggle-chip" data-dept="ip"><input type="radio" name="department" required><span class="box"><i class="fa-solid fa-check"></i></span> IP</label>
        </div>
      </div>

      <div id="fol-corp" class="fol-block hidden">
        <div class="fol-block-title">Field of Law - Corporate</div>
        <select id="corp_fieldLaw"></select>
      </div>
      <div id="fol-dr" class="fol-block hidden">
        <div class="fol-block-title">Field of Law - Dispute Resolution</div>
        <select id="dr_fieldLaw"></select>
      </div>
      <div id="fol-ip" class="fol-block hidden">
        <div class="fol-block-title">Field of Law - IP</div>
        <select id="ip_fieldLaw"></select>
      </div>

      <div class="grid" style="margin-top:6px;">
        <div class="field">
          <label>EP <span class="req">*</span></label>
          <input type="text" id="matter_ep" placeholder="Equity Partner Initials" required>
        </div>
        <div class="field">
          <label>NEP <span class="req">*</span></label>
          <input type="text" id="matter_nep" placeholder="If none, duplicate EP's initials" required>
        </div>
        <div class="field">
          <label>SA/Associate <span class="req">*</span></label>
          <input type="text" id="matter_sa" placeholder="If none, duplicate EP's/NEP's initials" required>
        </div>
        <div class="field">
          <label>Referred By <span class="req">*</span></label>
          <input type="text" id="matter_referred" placeholder="Partner/Lawyer's Initials/Client Name" required>
        </div>
        <div class="field">
          <label>Date Instructed <span class="req">*</span></label>
          <input type="date" id="matter_date" required>
        </div>
        <div class="field">
          <label>Client's Reference</label>
          <input type="text" id="matter_reference">
        </div>
        <div class="field full">
          <label>Matter Description <span class="req">*</span></label>
          <textarea id="matter_description" class="textarea-autogrow" required></textarea>
        </div>
        <div class="field full">
          <label>Additional iManage Access Rights</label>
          <textarea id="matter_iManage"></textarea>
        </div>
      </div>

      <div style="margin-top:16px;">
        <div class="hint" style="margin-bottom:8px;">Please tick the relevant box or boxes (you may select more than 1):</div>
        <div class="check-line" data-check="abc_aware">
          <div class="box"><i class="fa-solid fa-check"></i></div>
          <input type="checkbox">
          <label>I confirm that I am aware of and have read our Firm's Anti-Bribery and Corruption Policy.</label>
        </div>
        <div class="check-line" data-check="abc_client_policy">
          <div class="box"><i class="fa-solid fa-check"></i></div>
          <input type="checkbox">
          <label>I confirm that the client has made available to me the client's Anti-Bribery and Corruption Policy, and I have read such Policy and will abide with the terms and conditions applicable to our services. A copy of the client's (latest and updated) Anti-Bribery and Corruption Policy or parts thereof is filed in our matter file, or the link to the Policy is readily referenced in our matter file.</label>
        </div>
      </div>
    </div>

    <!-- MATTER CONTACT -->
    <div id="sec-matter-contact">
    <div id="matter-contact-banner" class="skip-banner hidden">
      <span><i class="fa-solid fa-circle-check"></i> Pre-filled from the Client Contact details above - feel free to edit below if this Matter Contact differs.</span>
    </div>
    <div id="matter-contact-fields" class="card">
      <div class="card-top"><div class="card-icon"><i class="fa-solid fa-address-book"></i></div><div class="card-title">Matter Contact</div></div>
      <div class="grid">
        <div class="field full">
          <label>Salutation <span class="req">*</span></label>
          <input type="text" id="matter_salutation" placeholder="Tan Sri, Datuk, Dato', Sir, Dr, Mr, Mrs, Ms, Miss, Madam, etc." required>
        </div>
        <div class="field">
          <label>First Name <span class="req">*</span></label>
          <input type="text" id="matter_firstname" placeholder="Enter First Name" required>
        </div>
        <div class="field">
          <label>Last Name <span class="req">*</span></label>
          <input type="text" id="matter_lastname" placeholder="Enter Last Name" required>
        </div>
        <div class="field">
          <label>Phone No</label>
          <input type="tel" id="matter_phone" placeholder="+602 345 6789 / +810 12 345 6789">
        </div>
        <div class="field">
          <label>Email <span class="req">*</span></label>
          <input type="email" id="matter_email" placeholder="no@email.com" required>
        </div>
        <div class="field full">
          <label>Address Line 1 <span class="req">*</span></label>
          <input type="text" id="matter_address1" placeholder="Lot No./Unit/Block No./Floor/Level/Building Name" required>
        </div>
        <div class="field full">
          <label>Address Line 2</label>
          <input type="text" id="matter_address2" placeholder="Street No./Street Name/Area">
        </div>
        <div class="field">
          <label>Town <span class="req">*</span></label>
          <input type="text" id="matter_town" placeholder="Town" required>
        </div>
        <div class="field">
          <label>State <span class="req">*</span></label>
          <select class="state-select" id="matter_State" required></select>
        </div>
        <div class="field">
          <label>Postcode <span class="req">*</span></label>
          <input type="text" id="matter_postcode" placeholder="Postcode" required>
        </div>
        <div class="field">
          <label>Country <span class="req">*</span></label>
          <select class="country-select" id="matter_CountryList" required></select>
        </div>
      </div>
    </div>
    </div>

    <!-- DEBTOR CONTACT -->
    <div id="sec-debtor-contact">
    <div id="debtor-contact-banner" class="skip-banner hidden">
      <span><i class="fa-solid fa-circle-check"></i> Pre-filled from the Client Contact / Client Creation details above - feel free to edit below if this Debtor Contact differs.</span>
    </div>
    <div id="debtor-contact-fields" class="card">
      <div class="card-top"><div class="card-icon"><i class="fa-solid fa-file-invoice-dollar"></i></div><div class="card-title">Debtor Contact</div></div>
      <div class="card-sub">Contact details of whoever handles payments (typically accounts department).</div>
      <div class="grid">
        <div class="field full">
          <label>Company Name</label>
          <input type="text" id="debtor_compayname" placeholder="Name of Company">
        </div>
        <div class="field">
          <label>Company No/NRIC <span class="req">*</span></label>
          <input type="text" id="debtor_companyNo" placeholder="COMPANY NO. / NRIC" required>
        </div>
        <div class="field">
          <label>Tax Identification Number (TIN) <span class="req">*</span></label>
          <input type="text" id="debtor_TIN" list="tin-options" placeholder="Enter TIN No, if not select from the dropdown" required>
        </div>
        <div class="field">
          <label>SST Registration Number <span class="req">*</span></label>
          <input type="text" id="debtor_SST" placeholder="Enter 'NA' if not available" required>
        </div>
        <div class="field">
          <label>Tourism Tax Registration Number <span class="req">*</span></label>
          <input type="text" id="debtor_tourismtax" placeholder="Enter 'NA' if not available" required>
        </div>
        <div class="field">
          <label>MSIC Code</label>
          <input type="text" id="debtor_MSIC" placeholder="Enter '00000' if not applicable">
        </div>
        <div class="field">
          <label>Business Activity Description</label>
          <input type="text" id="debtor_description" placeholder="Enter 'NOT APPLICABLE' if '00000' was entered above">
        </div>
        <div class="field full">
          <label>Salutation <span class="req">*</span></label>
          <input type="text" id="debtor_salutation" placeholder="Tan Sri, Datuk, Dato', Sir, Dr, Mr, Mrs, Ms, Miss, Madam, etc." required>
        </div>
        <div class="field">
          <label>First Name <span class="req">*</span></label>
          <input type="text" id="debtor_firstname" placeholder="Enter First Name" required>
        </div>
        <div class="field">
          <label>Last Name <span class="req">*</span></label>
          <input type="text" id="debtor_lastname" placeholder="Enter Last Name" required>
        </div>
        <div class="field full">
          <label>Address Line 1 <span class="req">*</span></label>
          <input type="text" id="debtor_address1" placeholder="Lot No./Unit/Block No./Floor/Level/Building Name" required>
        </div>
        <div class="field full">
          <label>Address Line 2</label>
          <input type="text" id="debtor_address2" placeholder="Street No./Street Name/Area">
        </div>
        <div class="field">
          <label>Town <span class="req">*</span></label>
          <input type="text" id="debtor_town" placeholder="Town" required>
        </div>
        <div class="field">
          <label>State <span class="req">*</span></label>
          <select class="state-select" id="debtor_State" required></select>
        </div>
        <div class="field">
          <label>Postcode <span class="req">*</span></label>
          <input type="text" id="debtor_postcode" placeholder="Postcode" required>
        </div>
        <div class="field">
          <label>Country <span class="req">*</span></label>
          <select class="country-select" id="debtor_CountryList" required></select>
        </div>
        <div class="field">
          <label>Phone No</label>
          <input type="tel" id="debtor_phone" placeholder="+602 345 6789 or +810 12 345 6789">
        </div>
        <div class="field">
          <label>Fax No</label>
          <input type="tel" id="debtor_fax" placeholder="+602 345 6789 or +810 12 345 6789">
        </div>
        <div class="field">
          <label>Mobile No</label>
          <input type="tel" id="debtor_mobile" placeholder="+6012 345 6789">
        </div>
        <div class="field">
          <label>Email <span class="req">*</span></label>
          <input type="email" id="debtor_email" placeholder="no@email.com" required>
        </div>
      </div>
      <div class="check-line" data-check="debtor_ebilling" style="margin-top:10px;">
        <div class="box"><i class="fa-solid fa-check"></i></div>
        <input type="checkbox">
        <label>E-Billing Option <span class="hint">- tick if required</span></label>
      </div>
    </div>
    </div>

    <!-- CONFLICT SEARCH -->
    <div class="card" id="sec-conflict-search">
      <div class="card-top"><div class="card-icon"><i class="fa-solid fa-magnifying-glass-chart"></i></div><div class="card-title">Additional Information for Conflict Search Purposes</div></div>
      <div class="card-sub">Select whichever applies to this matter.</div>

      <div class="radio-line" data-radio="conflict-type" data-value="corporate">
        <div class="dot-outer"></div>
        <input type="radio" name="conflict-type">
        <label>Corporate / Conveyancing, Probate and Non-Contested Intellectual Property Matter</label>
      </div>
      <div class="radio-line" data-radio="conflict-type" data-value="litigation">
        <div class="dot-outer"></div>
        <input type="radio" name="conflict-type">
        <label>Litigation (including Probate & Intellectual Property Litigation matter) or Contested Intellectual Property Matter</label>
      </div>

      <div id="conflict-corporate" class="conflict-block hidden">
        <div class="grid">
          <div class="field full">
            <label>1. Name of Other Parties to the Proposed Transaction</label>
            <textarea id="corporate_name"></textarea>
          </div>
          <div class="field full">
            <label>2. Particulars of Related Transaction & Names of All Parties Involved</label>
            <span class="hint">e.g. involving some or related subject matter or one or more of the parties named in paragraph 1</span>
            <textarea id="corporate_particulars"></textarea>
          </div>
        </div>
      </div>

      <div id="conflict-litigation" class="conflict-block hidden">
        <div class="radio-line" data-radio="litigation-side" data-value="plaintiff">
          <div class="dot-outer"></div>
          <input type="radio" name="litigation-side">
          <label>1(a). We act for the Plaintiff(s) - enter name of Proposed Defendant(s)</label>
        </div>
        <div class="radio-line" data-radio="litigation-side" data-value="defendant">
          <div class="dot-outer"></div>
          <input type="radio" name="litigation-side">
          <label>1(b). We act for the Defendant(s) - enter name of Plaintiff(s) suing client</label>
        </div>

        <div class="grid" style="margin-top:10px;">
          <div id="field-defendant" class="field full hidden">
            <label>Name of Proposed Defendant(s)</label>
            <textarea id="defendant_name"></textarea>
          </div>
          <div id="field-plaintiffs" class="field full hidden">
            <label>Name of Plaintiff(s) Suing Client</label>
            <textarea id="plaintiffs_name"></textarea>
          </div>
          <div class="field full">
            <label>2. Particulars of Related Claim / Litigation & Names of All Parties Involved</label>
            <span class="hint">e.g. involving some or related subject matter or one or more of the parties named above</span>
            <textarea id="particulars_name"></textarea>
          </div>
          <div class="field full">
            <label>3. Services Required by Client</label>
            <textarea id="services_required"></textarea>
          </div>
          <div class="field full">
            <label>4. Any New Services <span class="hint">(to be inserted after file opening, if relevant)</span></label>
            <textarea id="new_services"></textarea>
          </div>
          <div class="field">
            <label>Suit No. <span class="hint">(if any)</span></label>
            <input type="text" id="suit_no">
          </div>
        </div>
      </div>
    </div>

    <div class="actionbar">
      <button type="button" class="btn primary" id="btn-submit">Submit</button>
    </div>
  </form>
</div>
</div>

<datalist id="tin-options"></datalist>
<div class="toast" id="toast"></div>
<button type="button" class="back-to-top" id="back-to-top" title="Back to top" aria-label="Back to top"><i class="fa-solid fa-arrow-up"></i></button>

<script>
  // No sign-in required - fill in your own submission endpoint here.
  var SUBMIT_FLOW_URL = "";

  var STATES = ["01-JOHOR","02-KEDAH","03-KELANTAN","04-MELAKA","05-NEGERI SEMBILAN","06-PAHANG","07-PULAU PINANG","08-PERAK","09-PERLIS","10-SELANGOR","11-TERENGGANU","12-SABAH","13-SARAWAK","14-WILAYAH PERSEKUTUAN KUALA LUMPUR","15-WILAYAH PERSEKUTUAN LABUAN","16-WILAYAH PERSEKUTUAN PUTRAJAYA","17-NOT APPLICABLE"];

  var COUNTRIES = ["ARUBA","AFGHANISTAN","ANGOLA","ANGUILLA","ALAND ISLANDS","ALBANIA","ANDORA","NETHERLANDS ANTILLES","UNITED ARAB EMIRATES","ARGENTINA","ARMENIA","AMERICAN SAMOA","ANTARCTICA","FRENCH SOUTHERN TERRITORIES","ANTIGUA AND BARBUDA","AUSTRALIA","AUSTRIA","AZERBAIDJAN","BURUNDI","BELGIUM","BENIN","BONAIRE, SINT EUSTATIUS AND SABA","BURKINA FASO","BANGLADESH","BULGARIA","BAHRAIN","BAHAMAS","BOSNIA AND HERZEGOVINA","SAINT BARTHELEMY","BELARUS","BELIZE","BERMUDA","BOLIVIA","BRAZIL","BARBADOS","BRUNEI DARUSSALAM","BHUTAN","BOUVET ISLAND","BOTSWANA","CENTRAL AFRICAN REPUBLIC","CANADA","COCOS ISLAND","SWITZERLAND","CHILE","CHINA","COTE D'IVOIRE","CAMEROON","CONGO, THE DEMOCRATIC REPUBLIC","CONGO","COOK ISLANDS","COLOMBIA","COMOROS","CAPE VERDE","COSTA RICA","CUBA","CURACAO","CHRISTMAS ISLANDS","CAYMAN ISLANDS","CYPRUS","CZECH REPUBLIC","GERMANY","DJIBOUTI","DOMINICA","DENMARK","DOMINICAN REPUBLIC","ALGERIA","ECUADOR","EGYPT","ERITREA","WESTERN SAHARA","SPAIN","ESTONIA","ETHIOPIA","FINLAND","FIJI","FALKLAND ISLANDS (MALVINAS)","FRANCE","FAEROE ISLANDS","MICRONESIA, FEDERATED STATES OF","GABON","UNITED KINGDOM","GEORGIA","GUERNSEY","GHANA","GIBRALTAR","GUINEA","GUADELOUPE","GAMBIA","GUINEA-BISSAU","EQUATORIAL GUINEA","GREECE","GRENADA","GREENLAND","GUATEMALA","FRENCH GUIANA","GUAM","GUYANA","HONG KONG","HEARD AND MCDONALD ISLANDS","HONDURAS","CROATIA","HAITI","HUNGARY","INDONESIA","ISLE OF MAN","INDIA","BRITISH INDIAN OCEAN TERRITORY","IRELAND","IRAN","IRAQ","ICELAND","ISRAEL","ITALY","JAMAICA","JERSEY (CHANNEL ISLANDS)","JORDAN","JAPAN","KAZAKHSTAN","KENYA","KYRGYZSTAN","CAMBODIA","KIRIBATI","ST.KITTS AND NEVIS","THE REPUBLIC OF KOREA","KUWAIT","LAOS","LEBANON","LIBERIA","LIBYAN ARAB JAMAHIRIYA","SAINT LUCIA","LIECHTENSTEIN","SRI LANKA","LESOTHO","LITHUANIA","LUXEMBOURG","LATVIA","MACAO","SAINT MARTIN (FRENCH PART)","MOROCCO","MONACO","MOLDOVA, REPUBLIC OF","MADAGASCAR","MALDIVES","MEXICO","MARSHALL ISLANDS","MACEDONIA, THE FORMER YUGOSLAV REPUBLIC OF","MALI","MALTA","MYANMAR","MONTENEGRO","MONGOLIA","NORTHERN MARIANA ISLANDS","MOZAMBIQUE","MAURITANIA","MONTSERRAT","MARTINIQUE","MAURITIUS","MALAWI","MALAYSIA","MAYOTTE","NAMIBIA","NEW CALEDONIA","NIGER","NORFOLK ISLAND","NIGERIA","NICARAGUA","NIUE","NETHERLANDS","NORWAY","NEPAL","NAURU","NEW ZEALAND","OMAN","PAKISTAN","PANAMA","PITCAIRN","PERU","PHILIPPINES","PALAU","PAPUA NEW GUINEA","POLAND","PUERTO RICO","DEMOC.PEOPLES REP.OF KOREA","PORTUGAL","PARAGUAY","PALESTINIAN TERRITORY, OCCUPIED","FRENCH POLYNESIA","QATAR","REUNION","ROMANIA","RUSSIAN FEDERATION (USSR)","RWANDA","SAUDI ARABIA","SUDAN","SENEGAL","SINGAPORE","SOUTH GEORGIA AND THE SOUTH SANDWICH ISLAND","ST. HELENA","SVALBARD AND JAN MAYEN ISLANDS","SOLOMON ISLANDS","SIERRA LEONE","EL SALVADOR","SAN MARINO","SOMALIA","ST. PIERRE AND MIQUELON","SERBIA & MONTENEGRO","SOUTH SUDAN","SAO TOME AND PRINCIPE","SURINAME","SLOVAK REPUBLIC","SLOVENIA","SWEDEN","ESWATINI, KINGDOM OF (SWAZILAND)","SINT MAARTEN (DUTCH PART)","SEYCHELLES","SYRIAN ARAB REPUBLIC","TURKS AND CAICOS ISLANDS","CHAD","TOGO","THAILAND","TAJIKISTAN","TOKELAU","TURKMENISTAN","TIMOR-LESTE","TONGA","TRINIDAD AND TOBAGO","TUNISIA","TURKIYE","TUVALU","TAIWAN","TANZANIA UNITED REPUBLIC","UGANDA","UKRAINE","UNITED STATES MINOR OUTLYING ISLANDS","URUGUAY","UNITED STATES OF AMERICA","UZBEKISTAN","VATICAN CITY STATE (HOLY SEE)","SAINT VINCENT AND GRENADINES","VENEZUELA","VIRGIN ISLANDS(BRITISH)","VIRGIN ISLANDS(US)","VIETNAM","VANUATU","WALLIS AND FUTUNA ISLANDS","SAMOA","KOSOVO","YEMEN","SOUTH AFRICA","ZAMBIA","ZIMBABWE"];

  var BUSINESS_SOURCES = ["BAR COUNCIL","BUSINESS / TRADE ASSOCIATIONS","BUSINESS CONTACT","CHAMBERS OF COMMERCE","CLUBS & SOCIETIES","FEDERATIONS OF MALAYSIAN MANUFACTURES","GOVERNMENT/AGENCIES (MALAYSIA)","GOVERNMENT/AGENCIES (OVERSEAS)","HIGH COMMISIONS/EMBASSIES","INTELLECTUAL PROPERTY AGENTS","INTERNET","IP DIRECTORIES","LAW ASSOCIATIONS","LAW FIRMS - LEX MUNDI","LAW FIRMS - PRAC","LAW FIRMS  (MALAYSIA)","LAW FIRMS NON LEX MUNDI/PRAC (OVERSEAS)","LAW FIRMS NON LEX MUNDI/PRAC (SINGAPORE)","LAWYER'S PUBLICATIONS/ARTICLES","MALAYSIAN EMPLOYERS FEDERATION","OTHER PROFESSIONAL SERVICE PROVIDERS","PUBLICATIONS/JOURNALS","SOCIAL MEDIA","SEMINARS/CONFERENCES","SKRINE'S NEWSLETTER","SKRINE'S WEBSITE","SKRINE'S ALUMNI/EX STAFF","STAFF MEMBER/FRIENDS/RELATIVES/UNIVERSITY ALUMNI","WALK IN/CALL INQUIRY","YELLOW PAGES"];

  var INDUSTRIES = ["ACCOUNTANCY - 1","ADVERTISING -2","ALCOHOL & TOBACCO - 3","ARCHITECTS, INTERIOR DESIGNERS, LANDSCAPE - 4","ASSOCIATIONS & CHAMBERS OF COMMERCE - 5","AUTOMOBILE - 6","AVIATION & AEROSPACE - 7","CHEMICAL/CHEMICAL PRODUCTS - 8","COMPUTER/IT-9","EDUCATION INDUSTRY - 10","ELECTRICAL & ELCTRONICS - 11","ENERGY & UTILITIES - 12","ENGINEERING, CONTRUCTION & INFRASTRUCTURE - 13","FINANCIAL INSTITUTIONS - 14","FISHERY/LIVESTOCK - 15","FOOD & BEVERAGE - 16","FURNITURE INDUSTRY - 17","GOVERNMENT, REGULATORY AUTHORITIES & PUBLIC SERVICES - 18","HEALTHCARE & BIOTECHNOLGY - 19","HOTELS & RESTAURANTS - 20","INDIVIDUALS-21","INSURANCE - 22","INVESTMENT HOLDING - 23","LEGAL SERVICES-24","LOCOMOTIVE - 25","MACHINERY & EQUIPMENT - 26","MANUFACTURING (OF OTHER PRODUCT NOT LISTED) - 27","MEDIA & ENTERTAINMENT - 28","MINING & METALS INDUSTRY - 29","NON-METALLIC INDUSTRY - 30","OIL & GAS - 31","OTHER/MISCELLANEOUS - 32","PATENT & TRADEMARK AGENTS-33","PHARMACEUTICAL & MEDICINAL INDUSTRY-34","PLANTATION/AGRICULTURE-35","PROPERTY & REAL ESTATE - 36","RUBBER & PLASTIC INDUSTRY - 37","SHIPPING -38","STOCKBROKING & SECURITIES - 39","TELECOMMUNICATION - 40","TEXTILE & APPAREL - 41","TOURISM & LEISURE - 42","TRADING & RETAIL (CONSUMER GOODS) - 43","TRANSPORTATION & WAREHOUSING - 44","WOOD & PAPER INDUSTRY - 45","ASSOCIATIONS, CLUBS & CHARITABLE ORGANISATIONS - 46","TAX-47"];

  var TIN_OPTIONS = ["EI00000000010-MALAYSIAN INDIVIDUAL","EI00000000020-NON-MALAYSIAN BUYER","EI00000000030-FOREIGN SUPPLIER","EI00000000040-GOVERNMENT AND AUTHORITY"];

  var CORP_FIELD_LAW = ["001 - INSOLVENCY/LIQUIDATION/CORPORATE RESCUE - CORP","002 - AUTOMOTIVE - CORP","007 - ACQUISITION, MERGER, TAKEOVER - CORP","008 - CORPORATE RESTRUCTURING - CORP","009 - SECRETARIAL SERVICES - CORP","012 - PROJECT FINANCE - CORP","015 - HALAL LAW - CORP","024 - HIRE PURCHASE & LEASING - CORP","028 - MINING & MINERAL RESOURCES - CORP","029 - CORPORATE ADVISORY - CORP","033 - AVIATION & AIRCRAFT - CORP","036 - DEBT RESTRUCTURING - CORP","037 - DERIVATIVES/STRUCTURED FINANCE - CORP","041 - REAL ESTATE - CORP","044 - SECURITIES - CORP","048 - WEALTH MANAGEMENT (TRUSTS, WILLS) FOR INDIVIDUALS/FIRMS - CORP","049 - JOINT VENTURES - CORP","050 - CAPITAL MARKETS - CORP","057 - BANKING (CORPORATE) - CORP","060 - ASSET-BASED FINANCE - CORP","062 - HOSPITALITY & TOURISM - CORP","063 - HEALTHCARE - CORP","064 - FOREIGN INVESTMENT MANAGEMENT - CORP","065 - ENVIRONMENT - CORP","066 - FUNDS & VENTURE CAPITAL - CORP","067 - PRIVATISATION - CORP","070 - OIL, GAS & NATURAL RESOURCES - CORP","071 - ENERGY & UTILITIES - CORP","080 - ISLAMIC FINANCE SYSTEMS - CORP","083 - INSURANCE (CORPORATE) - CORP","084 - COMPETITION - CORP","085 - SHIPPING & SHIP FINANCE - CORP","086 - SPORTS (CORPORATE) - CORP","087 - TAX ADVISORY - CORP","097 - CHARITIES - CORP","100 - COMPLIANCE - CORP","101 - CORPORATE FINANCE - CORP","102 - EDUCATION - CORP","103 - INFRASTRUCTURE - CORP","104 - INTERNATIONAL TRADE - CORP","105 - LOCOMOTIVE - CORP","106 - MEDIA & ENTERTAINMENT (CORPORATE) - CORP","107 - PRIVATE EQUITY - CORP","108 - PROJECT DEVELOPMENT - CORP","109 - PROPERTY MANAGEMENT - CORP","110 - PUBLIC OFFERINGS - CORP","111 - TELECOMMUNICATIONS - CORP","112 - PROBATE/LETTERS OF ADMINISTRATION - CORP","113 - TRUST (CORPORATIONS) - CORP","114 - DUE DILIGENCE - CORP","120 - OFFICE ADMIN - CORP","128 - FINTECH - CORP","134 - CORPORATE GOVERNANCE - CORP","137 - COSEC - CORP","140 - ESG COMPLIANCE - CORP","143 - DATA CENTERS AND IT INFRASTRUCTURE - CORP","146 - ENERGY TRANSITION - CORP","147 - CONSUMER CREDIT ADVISORY","148 - AVIATION ADVISORY"];

  var DR_FIELD_LAW = ["001 - INSOLVENCY/LIQUIDATION/CORP. RESCUE - DR","003 - MEDICAL NEGLIGENCE - DR","004 - CORPORATE/SHAREHOLDERS' DISPUTES - DR","005 - BANKING-CONVENTIONAL - DR","006 - CONSTRUCTION - ARBITRATION/LITIGATION - DR","010 - EMPLOYMENT & INDUSTRIAL RELATIONS - DR","011 - MOTOR ACCIDENTS - DR","013 - COMMERCIAL/WHITE COLLAR CRIME - DR","014 - DEFAMATION - DR","018 - HIRE PURCHASE & LEASING - DR","019 - ENVIRONMENTAL LAW - DR","021 - INSURANCE - DR","022 - INTERNATIONAL LAW - DR","023 - LAND ACQUISITION - DR","025 - PROFESSIONAL LIABILITY/NEGLIGENCE - DR","026 - INTERNATIONAL TRADE - DR","027 - FAMILY LAW - DR","031 - SPORTS LAW - DR","032 - TORT - DR","034 - PARTNERSHIPS - DR","040 - LAND/REAL ESTATE DISPUTES - DR","042 - SECURITIES & SHARES/REGULATORY - DR","043 - SHIPPING & MARITIME - DR","045 - TAX (INCLUDING GST) - DR","046 - LANDLORD & TENANT DISPUTES - DR","047 - TRUSTS, WILLS, ESTATES & CHARITIES DISPUTE - DR","059 - PRODUCT LIABILITY - DR","062 - INSURANCE - EMPLOYEE (SOCSO) - DR","069 - AVIATION - DR","072 - CONTRACTUAL & COMMERCIAL DISPUTES - DR","073 - BAR COUNCIL - DR","074 - COMPETITION LAW - DR","076 - EMPLOYMENT-IMMIGRATION - DR","078 - CONSTITUTIONAL, PUBLIC & ADMINISTRATIVE LAW - DR","079 - CLUBS/SOCIETIES - DR","082 - BANKING-ISLAMIC - DR","088 - ARBITRATION - DR","091 - TRADE REMEDIES - DR","092 - ADJUDICATOR - DR","096 - CUSTOMS & EXCISE - DR","098 - INSURANCE - REINSURANCE - DR","099 - DATA PROTECTION - DR","100 - COMPLIANCE - DR","104 - INTERNATIONAL TRADE - DR","115 - ARBITRATION-INTERNATIONAL - DR","118 - OFFICE ADMIN - DR","121 - COMPLIANCE - DR","122- CONSTRUCTION CONTRACTS - DR","123 - FRAUD/ASSET RECOVERY - DR","124 - INSURANCE - EMPLOYEE (SOCSO) - DR","125 - OCCUPATIONAL SAFETY & HEALTH - DR","126 - PRO BONO - DR","138 - CRISIS MANAGEMENT - WHITE COLLAR CRIME - DR","139 - ESG COMPLIANCE - DR","141 - SANCTIONS & EXPORT CONTROL - DR","149 - AVIATION ADVISORY"];

  var IP_FIELD_LAW = ["016 - COPYRIGHT DISPUTES - IP","017 - MEDIA & ENTERTAINMENT - IP","020 - CHARACTER MERCHANDISING - IP","030 - TRADEMARK DISPUTES - IP","035 - TRADE SECRETS/CONFIDENTIAL INFORMATION - IP","038 - PATENTS ADVISORY - IP","039 - TRADEMARK ADVISORY - IP","051 - DESIGN ADVISORY - IP","052 - COPYRIGHT ADVISORY - IP","053 - FRANCHISING & LICENSING - IP","054 - BIOTECHNOLOGY - IP","055 - TRADE DESCRIPTIONS - IP","056 - INFORMATION TECHNOLOGY - IP","058 - TECHNOLOGY TRANSFER - IP","068 - TELECOMMUNICATIONS - IP","075 - DESIGN DISPUTES - IP","077 - PATENTS DISPUTES - IP","089 - COPYRIGHT REGISTRATION - IP","093 - PATENT FROM CHINA - IP","094 - DATA PROTECTION - IP","095 - INTERNATIONAL ARBITRATION - IP","116 - MEDIA & ENTERTAINMENT - IP","117 - ANTI-COUNTERFEITING - IP","119 - OFFICE ADMIN - IP","127 - DOMAIN NAMES DISPUTES - IP","129 - FOOD LAWS - IP","130 - GAMBLING/GAMING/CONTESTS - IP","131 - MEDICAL DEVICE LAWS - IP","132 - PHARMA/LIFE SCIENCES - IP","133 - PRODUCT LIABILITY/PRODUCT RECALL - IP","135 - PRODUCT COMPLIANCE & REGULATORY ACTION - IP","136 - FRANCHISE DISPUTES - IP","142 - SANCTIONS & EXPORT CONTROL - IP","144 - FINANCIAL SERVICES & INSURANCE - IP","145 - OTHER DISPUTES - IP"];

  function fillSelect(select, items, placeholder) {
    if (placeholder) {
      var ph = document.createElement('option');
      ph.value = '';
      ph.textContent = placeholder;
      select.appendChild(ph);
    }
    items.forEach(function (item) {
      var opt = document.createElement('option');
      opt.value = item;
      opt.textContent = item;
      select.appendChild(opt);
    });
  }

  document.querySelectorAll('.state-select').forEach(function (el) { fillSelect(el, STATES, 'Select a State'); });
  document.querySelectorAll('.country-select').forEach(function (el) { fillSelect(el, COUNTRIES, 'Select a Country'); });
  fillSelect(document.getElementById('client_Business'), BUSINESS_SOURCES, 'Choose a business source.');
  fillSelect(document.getElementById('client_Industry'), INDUSTRIES, 'Choose an industry classification.');
  fillSelect(document.getElementById('corp_fieldLaw'), CORP_FIELD_LAW, 'Choose Corp field of law.');
  fillSelect(document.getElementById('dr_fieldLaw'), DR_FIELD_LAW, 'Choose DR field of law.');
  fillSelect(document.getElementById('ip_fieldLaw'), IP_FIELD_LAW, 'Choose IP field of law.');
  fillSelect(document.getElementById('tin-options'), TIN_OPTIONS, null);

  document.querySelectorAll('.check-line').forEach(function (row) {
    var input = row.querySelector('input[type="checkbox"]');
    row.addEventListener('click', function (e) {
      if (e.target.tagName === 'A') return;
      input.checked = !input.checked;
      row.classList.toggle('on', input.checked);
      row.dispatchEvent(new CustomEvent('checkchange', { bubbles: true }));
    });
  });

  document.querySelectorAll('.toggle-chip[data-dept]').forEach(function (chip) {
    var input = chip.querySelector('input[type="radio"]');
    chip.addEventListener('click', function (e) {
      e.preventDefault();
      document.querySelectorAll('.toggle-chip[data-dept]').forEach(function (c) {
        c.classList.remove('on');
        c.querySelector('input[type="radio"]').checked = false;
      });
      input.checked = true;
      chip.classList.add('on');
      updateDepartments();
    });
  });

  function updateDepartments() {
    var deptEls = document.querySelectorAll('.toggle-chip[data-dept]');
    deptEls.forEach(function (chip) {
      var dept = chip.getAttribute('data-dept');
      var on = chip.classList.contains('on');
      var block = document.getElementById('fol-' + dept);
      block.classList.toggle('hidden', !on);
    });
  }

  document.querySelectorAll('.radio-line').forEach(function (row) {
    var input = row.querySelector('input[type="radio"]');
    row.addEventListener('click', function () {
      var group = row.getAttribute('data-radio');
      document.querySelectorAll('.radio-line[data-radio="' + group + '"]').forEach(function (r) {
        r.classList.remove('on');
        r.querySelector('input').checked = false;
      });
      row.classList.add('on');
      input.checked = true;
      row.dispatchEvent(new CustomEvent('radiochange', { bubbles: true, detail: { group: group, value: row.getAttribute('data-value') } }));
    });
  });

  document.addEventListener('radiochange', function (e) {
    if (e.detail.group === 'conflict-type') {
      document.getElementById('conflict-corporate').classList.toggle('hidden', e.detail.value !== 'corporate');
      document.getElementById('conflict-litigation').classList.toggle('hidden', e.detail.value !== 'litigation');
    }
    if (e.detail.group === 'litigation-side') {
      document.getElementById('field-defendant').classList.toggle('hidden', e.detail.value !== 'plaintiff');
      document.getElementById('field-plaintiffs').classList.toggle('hidden', e.detail.value !== 'defendant');
    }
  });

  function isChecked(name) {
    var row = document.querySelector('.check-line[data-check="' + name + '"]');
    return row && row.querySelector('input').checked;
  }

  function setClientCreationFieldsDisabled(disabled) {
    document.querySelectorAll('#client-creation-fields input, #client-creation-fields select, #client-creation-fields textarea').forEach(function (el) {
      el.disabled = disabled;
    });
  }

  function updateClientCreationVisibility() {
    var type = document.getElementById('client_type').value;
    var clientCodeEl = document.getElementById('clientcode');
    var isExisting = type === 'EXISTING CLIENT';
    if (!isExisting) clientCodeEl.value = '';
    clientCodeEl.disabled = !isExisting;
    var code = clientCodeEl.value.trim();
    var shouldSkip = isExisting && code.length > 0;
    document.getElementById('client-skip-banner').classList.toggle('hidden', !shouldSkip);
    document.getElementById('client-disabled-note').classList.toggle('hidden', !(isExisting && !shouldSkip));
    document.getElementById('client-creation-fields').classList.toggle('hidden', shouldSkip);
    setClientCreationFieldsDisabled(isExisting);
  }
  document.getElementById('client_type').addEventListener('change', updateClientCreationVisibility);
  document.getElementById('clientcode').addEventListener('input', updateClientCreationVisibility);

  function updateContactVisibility() {
    var matterAlso = isChecked('also_matter_contact');
    var debtorAlso = isChecked('also_debtor_contact');
    document.getElementById('matter-contact-banner').classList.toggle('hidden', !matterAlso);
    document.getElementById('debtor-contact-banner').classList.toggle('hidden', !debtorAlso);
  }
  document.addEventListener('checkchange', updateContactVisibility);

  function setVal(id, value) {
    var el = document.getElementById(id);
    if (el) el.value = value;
  }

  function copyClientContactToMatterContact() {
    setVal('matter_salutation', val('client_salutation'));
    setVal('matter_firstname', val('client_firstname'));
    setVal('matter_lastname', val('client_lastname'));
    setVal('matter_phone', val('relationship_phone'));
    setVal('matter_email', val('relationshipemail'));
    setVal('matter_address1', val('relationship_address1'));
    setVal('matter_address2', val('relationship_address2'));
    setVal('matter_town', val('relationship_town'));
    setVal('matter_State', val('relationship_State'));
    setVal('matter_postcode', val('relationship_postcode'));
    setVal('matter_CountryList', val('relationship_CountryList'));
  }

  function copyToDebtorContact() {
    setVal('debtor_compayname', val('clientname'));
    setVal('debtor_companyNo', val('companyNRIC'));
    setVal('debtor_TIN', val('client_TIN'));
    setVal('debtor_SST', val('client_SST'));
    setVal('debtor_tourismtax', val('client_tourismtax'));
    setVal('debtor_MSIC', val('client_MSIC'));
    setVal('debtor_description', val('client_description'));
    setVal('debtor_salutation', val('client_salutation'));
    setVal('debtor_firstname', val('client_firstname'));
    setVal('debtor_lastname', val('client_lastname'));
    setVal('debtor_address1', val('relationship_address1'));
    setVal('debtor_address2', val('relationship_address2'));
    setVal('debtor_town', val('relationship_town'));
    setVal('debtor_State', val('relationship_State'));
    setVal('debtor_postcode', val('relationship_postcode'));
    setVal('debtor_CountryList', val('relationship_CountryList'));
    setVal('debtor_phone', val('relationship_phone'));
    setVal('debtor_fax', val('relationship_fax'));
    setVal('debtor_mobile', val('relationship_mobile'));
    setVal('debtor_email', val('relationshipemail'));
  }

  function clearMatterContactFields() {
    ['matter_salutation', 'matter_firstname', 'matter_lastname', 'matter_phone', 'matter_email', 'matter_address1',
      'matter_address2', 'matter_town', 'matter_State', 'matter_postcode', 'matter_CountryList'].forEach(function (id) {
        setVal(id, '');
      });
  }

  function clearDebtorContactFields() {
    ['debtor_compayname', 'debtor_companyNo', 'debtor_TIN', 'debtor_SST', 'debtor_tourismtax', 'debtor_MSIC',
      'debtor_description', 'debtor_salutation', 'debtor_firstname', 'debtor_lastname', 'debtor_address1', 'debtor_address2',
      'debtor_town', 'debtor_State', 'debtor_postcode', 'debtor_CountryList', 'debtor_phone', 'debtor_fax', 'debtor_mobile',
      'debtor_email'].forEach(function (id) {
        setVal(id, '');
      });
  }

  document.addEventListener('checkchange', function (e) {
    var check = e.target && e.target.getAttribute && e.target.getAttribute('data-check');
    if (check === 'also_matter_contact') {
      if (isChecked('also_matter_contact')) copyClientContactToMatterContact();
      else clearMatterContactFields();
    }
    if (check === 'also_debtor_contact') {
      if (isChecked('also_debtor_contact')) copyToDebtorContact();
      else clearDebtorContactFields();
    }
  });

  function selectFirstRealOption(id) {
    var el = document.getElementById(id);
    if (el && el.options.length > 1) el.selectedIndex = 1;
  }

  function clickIfNotOn(selector) {
    var row = document.querySelector(selector);
    if (row && !row.classList.contains('on')) row.click();
  }

  function fillSampleData() {
    setVal('client_type', 'NEW CLIENT');
    updateClientCreationVisibility();

    setVal('client_TIN', 'C1234567890');
    setVal('client_SST', 'NA');
    setVal('client_tourismtax', 'NA');
    setVal('client_MSIC', '69100');
    setVal('client_description', 'Legal activities');
    setVal('clientname', 'ABC Sdn Bhd');
    setVal('referredby', 'JD');
    setVal('companyNRIC', '202601012345');
    setVal('client_address1', 'Level 8, Menara Skrine');
    setVal('client_address2', 'Jalan Sultan Ismail');
    setVal('client_town', 'Kuala Lumpur');
    setVal('client_postcode', '50250');
    selectFirstRealOption('client_State');
    selectFirstRealOption('client_CountryList');
    setVal('client_phone', '+603 2081 3999');
    setVal('client_fax', '+603 2094 3211');
    setVal('clientemail', 'info@abcsdnbhd.com.my');
    setVal('client_mobile', '+6012 345 6789');
    selectFirstRealOption('client_Business');
    selectFirstRealOption('client_Industry');
    setVal('client_relationship', 'JD');
    setVal('client_introducer', 'JD');
    setVal('client_date', '2026-08-06');

    setVal('client_salutation', 'Mr');
    setVal('date_instructed', '2026-08-06');
    setVal('client_firstname', 'John');
    setVal('client_lastname', 'Doe');
    setVal('relationship_address1', 'Level 8, Menara Skrine');
    setVal('relationship_address2', 'Jalan Sultan Ismail');
    setVal('relationship_town', 'Kuala Lumpur');
    setVal('relationship_postcode', '50250');
    selectFirstRealOption('relationship_State');
    selectFirstRealOption('relationship_CountryList');
    setVal('relationship_phone', '+603 2081 3999');
    setVal('relationship_fax', '+603 2094 3211');
    setVal('relationshipemail', 'john.doe@abcsdnbhd.com.my');
    setVal('relationship_mobile', '+6012 345 6789');

    clickIfNotOn('.check-line[data-check="amla_done"]');
    clickIfNotOn('.check-line[data-check="conflict_done"]');
    clickIfNotOn('.check-line[data-check="also_ebilling"]');

    clickIfNotOn('.toggle-chip[data-dept="corp"]');
    selectFirstRealOption('corp_fieldLaw');

    setVal('matter_ep', 'ABC');
    setVal('matter_nep', 'ABC');
    setVal('matter_sa', 'XYZ');
    setVal('matter_referred', 'JD');
    setVal('matter_date', '2026-08-06');
    setVal('matter_reference', 'REF-2026-001');
    setVal('matter_description', 'Advising on the proposed acquisition of shares in XYZ Sdn Bhd.');
    setVal('matter_iManage', '');
    autoGrowTextarea(document.getElementById('matter_description'));

    clickIfNotOn('.check-line[data-check="abc_aware"]');
    clickIfNotOn('.check-line[data-check="abc_client_policy"]');

    setVal('matter_salutation', 'Mr');
    setVal('matter_firstname', 'Peter');
    setVal('matter_lastname', 'Tan');
    setVal('matter_phone', '+603 2081 3999');
    setVal('matter_email', 'peter.tan@abcsdnbhd.com.my');
    setVal('matter_address1', 'Level 8, Menara Skrine');
    setVal('matter_address2', 'Jalan Sultan Ismail');
    setVal('matter_town', 'Kuala Lumpur');
    selectFirstRealOption('matter_State');
    setVal('matter_postcode', '50250');
    selectFirstRealOption('matter_CountryList');

    setVal('debtor_compayname', 'XYZ Sdn Bhd');
    setVal('debtor_companyNo', '202601098765');
    setVal('debtor_TIN', 'C9876543210');
    setVal('debtor_SST', 'NA');
    setVal('debtor_tourismtax', 'NA');
    setVal('debtor_MSIC', '00000');
    setVal('debtor_description', 'NOT APPLICABLE');
    setVal('debtor_salutation', 'Ms');
    setVal('debtor_firstname', 'Alice');
    setVal('debtor_lastname', 'Wong');
    setVal('debtor_address1', 'Level 12, Menara XYZ');
    setVal('debtor_address2', 'Jalan Ampang');
    setVal('debtor_town', 'Kuala Lumpur');
    selectFirstRealOption('debtor_State');
    setVal('debtor_postcode', '50450');
    selectFirstRealOption('debtor_CountryList');
    setVal('debtor_phone', '+603 2166 8888');
    setVal('debtor_fax', '+603 2166 8899');
    setVal('debtor_mobile', '+6012 987 6543');
    setVal('debtor_email', 'alice.wong@xyzsdnbhd.com.my');

    clickIfNotOn('.radio-line[data-radio="conflict-type"][data-value="corporate"]');
    setVal('corporate_name', 'XYZ Sdn Bhd, DEF Holdings Sdn Bhd');
    setVal('corporate_particulars', 'Proposed acquisition of 60% equity interest in XYZ Sdn Bhd by ABC Sdn Bhd.');

    showToast('Sample data filled in.', 'success');
  }

  document.getElementById('btn-fill-sample').addEventListener('click', fillSampleData);

  function showToast(msg, type) {
    var toast = document.getElementById('toast');
    toast.textContent = msg;
    toast.classList.remove('success', 'error');
    if (type) toast.classList.add(type);
    toast.classList.add('show');
    setTimeout(function () { toast.classList.remove('show'); }, 3200);
  }

  function val(id) {
    var el = document.getElementById(id);
    return el ? el.value : '';
  }

  function getDepartment() {
    var chip = document.querySelector('.toggle-chip[data-dept].on');
    if (!chip) return '';
    var labels = { dr: 'Dispute Resolution', corp: 'Corporate', ip: 'IP' };
    return labels[chip.getAttribute('data-dept')] || '';
  }

  function getFieldOfLaw() {
    var chip = document.querySelector('.toggle-chip[data-dept].on');
    if (!chip) return '';
    var dept = chip.getAttribute('data-dept');
    var selectId = dept === 'dr' ? 'dr_fieldLaw' : dept === 'corp' ? 'corp_fieldLaw' : dept === 'ip' ? 'ip_fieldLaw' : null;
    return selectId ? val(selectId) : '';
  }

  function getConflictType() {
    var row = document.querySelector('.radio-line[data-radio="conflict-type"].on');
    return row ? row.getAttribute('data-value') : '';
  }

  function getLitigationSide() {
    var row = document.querySelector('.radio-line[data-radio="litigation-side"].on');
    return row ? row.getAttribute('data-value') : '';
  }

  function getOtherParties() {
    var type = getConflictType();
    if (type === 'corporate') return val('corporate_name');
    if (type === 'litigation') {
      var side = getLitigationSide();
      if (side === 'plaintiff') return val('defendant_name');
      if (side === 'defendant') return val('plaintiffs_name');
    }
    return '';
  }

  function getParticulars() {
    var type = getConflictType();
    if (type === 'corporate') return val('corporate_particulars');
    if (type === 'litigation') return val('particulars_name');
    return '';
  }

  var CLIENT_CREATION_TEXT_KEYS = ['client_TIN', 'client_SST', 'client_tourismtax', 'client_MSIC', 'client_description',
    'clientname', 'referredby', 'companyNRIC', 'client_address1', 'client_address2', 'client_town', 'client_postcode',
    'client_State', 'client_CountryList', 'client_phone', 'client_fax', 'clientemail', 'client_mobile', 'client_Business',
    'client_Industry', 'client_relationship', 'client_introducer', 'client_date', 'client_salutation', 'date_instructed',
    'client_firstname', 'client_lastname', 'relationship_address1', 'relationship_address2', 'relationship_town',
    'relationship_postcode', 'relationship_State', 'relationship_CountryList', 'relationship_phone', 'relationship_fax',
    'relationshipemail', 'relationship_mobile'];

  function blankKeys(data, keys) {
    keys.forEach(function (k) { data[k] = ''; });
  }

  function applySkipRules(data) {
    if (val('client_type') === 'EXISTING CLIENT') {
      blankKeys(data, CLIENT_CREATION_TEXT_KEYS);
      data.also_matter_contact = false;
      data.also_debtor_contact = false;
      data.also_ebilling = false;
    }
    return data;
  }

  function collectFormData() {
    return applySkipRules({
      client_type: val('client_type'),
      clientcode: val('clientcode'),
      amla_done: isChecked('amla_done'),
      conflict_done: isChecked('conflict_done'),
      client_TIN: val('client_TIN'),
      client_SST: val('client_SST'),
      client_tourismtax: val('client_tourismtax'),
      client_MSIC: val('client_MSIC'),
      client_description: val('client_description'),
      clientname: val('clientname'),
      referredby: val('referredby'),
      companyNRIC: val('companyNRIC'),
      client_address1: val('client_address1'),
      client_address2: val('client_address2'),
      client_town: val('client_town'),
      client_postcode: val('client_postcode'),
      client_State: val('client_State'),
      client_CountryList: val('client_CountryList'),
      client_phone: val('client_phone'),
      client_fax: val('client_fax'),
      clientemail: val('clientemail'),
      client_mobile: val('client_mobile'),
      client_Business: val('client_Business'),
      client_Industry: val('client_Industry'),
      client_relationship: val('client_relationship'),
      client_introducer: val('client_introducer'),
      client_date: val('client_date'),
      client_salutation: val('client_salutation'),
      date_instructed: val('date_instructed'),
      client_firstname: val('client_firstname'),
      client_lastname: val('client_lastname'),
      relationship_address1: val('relationship_address1'),
      relationship_address2: val('relationship_address2'),
      relationship_town: val('relationship_town'),
      relationship_postcode: val('relationship_postcode'),
      relationship_State: val('relationship_State'),
      relationship_CountryList: val('relationship_CountryList'),
      relationship_phone: val('relationship_phone'),
      relationship_fax: val('relationship_fax'),
      relationshipemail: val('relationshipemail'),
      relationship_mobile: val('relationship_mobile'),
      also_matter_contact: isChecked('also_matter_contact'),
      also_debtor_contact: isChecked('also_debtor_contact'),
      also_ebilling: isChecked('also_ebilling'),
      department: getDepartment(),
      field_of_law: getFieldOfLaw(),
      matter_ep: val('matter_ep'),
      matter_nep: val('matter_nep'),
      matter_sa: val('matter_sa'),
      matter_referred: val('matter_referred'),
      matter_date: val('matter_date'),
      matter_reference: val('matter_reference'),
      matter_description: val('matter_description'),
      matter_iManage: val('matter_iManage'),
      abc_aware: isChecked('abc_aware'),
      abc_client_policy: isChecked('abc_client_policy'),
      matter_salutation: val('matter_salutation'),
      matter_firstname: val('matter_firstname'),
      matter_lastname: val('matter_lastname'),
      matter_phone: val('matter_phone'),
      matter_email: val('matter_email'),
      matter_address1: val('matter_address1'),
      matter_address2: val('matter_address2'),
      matter_town: val('matter_town'),
      matter_State: val('matter_State'),
      matter_postcode: val('matter_postcode'),
      matter_CountryList: val('matter_CountryList'),
      debtor_compayname: val('debtor_compayname'),
      debtor_companyNo: val('debtor_companyNo'),
      debtor_TIN: val('debtor_TIN'),
      debtor_SST: val('debtor_SST'),
      debtor_tourismtax: val('debtor_tourismtax'),
      debtor_MSIC: val('debtor_MSIC'),
      debtor_description: val('debtor_description'),
      debtor_salutation: val('debtor_salutation'),
      debtor_firstname: val('debtor_firstname'),
      debtor_lastname: val('debtor_lastname'),
      debtor_address1: val('debtor_address1'),
      debtor_address2: val('debtor_address2'),
      debtor_town: val('debtor_town'),
      debtor_State: val('debtor_State'),
      debtor_postcode: val('debtor_postcode'),
      debtor_CountryList: val('debtor_CountryList'),
      debtor_phone: val('debtor_phone'),
      debtor_fax: val('debtor_fax'),
      debtor_mobile: val('debtor_mobile'),
      debtor_email: val('debtor_email'),
      debtor_ebilling: isChecked('debtor_ebilling'),
      conflict_type: getConflictType(),
      other_parties: getOtherParties(),
      particulars: getParticulars(),
      services_required: val('services_required'),
      new_services: val('new_services'),
      suit_no: val('suit_no')
    });
  }

  function resetFormAfterSubmit() {
    var form = document.getElementById('fo-form');
    form.reset();

    document.querySelectorAll('.toggle-chip.on, .check-line.on, .radio-line.on').forEach(function (el) {
      el.classList.remove('on');
    });

    document.getElementById('fol-corp').classList.add('hidden');
    document.getElementById('fol-dr').classList.add('hidden');
    document.getElementById('fol-ip').classList.add('hidden');
    document.getElementById('conflict-corporate').classList.add('hidden');
    document.getElementById('conflict-litigation').classList.add('hidden');
    document.getElementById('field-defendant').classList.add('hidden');
    document.getElementById('field-plaintiffs').classList.add('hidden');

    updateClientCreationVisibility();
    updateContactVisibility();

    document.querySelectorAll('.textarea-autogrow').forEach(function (el) {
      autoGrowTextarea(el);
    });

    window.scrollTo({ top: 0, behavior: 'smooth' });

    var btn = document.getElementById('btn-submit');
    btn.disabled = false;
    btn.textContent = 'Submit';
  }

  document.getElementById('btn-submit').addEventListener('click', function () {
    var form = document.getElementById('fo-form');
    if (!form.reportValidity()) {
      showToast('Please fill in all required (*) fields.', 'error');
      return;
    }

    var btn = document.getElementById('btn-submit');
    var originalLabel = btn.textContent;

    if (!SUBMIT_FLOW_URL) {
      showToast('No submission endpoint configured yet.', 'error');
      return;
    }

    btn.disabled = true;
    btn.textContent = 'Submitting...';

    fetch(SUBMIT_FLOW_URL, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(collectFormData())
    }).then(function (response) {
      if (!response.ok) throw new Error('Flow returned ' + response.status);
      btn.textContent = 'Submitted';
      showToast('Success - your submission has been recorded.', 'success');
      setTimeout(resetFormAfterSubmit, 1400);
    }).catch(function (err) {
      btn.disabled = false;
      btn.textContent = originalLabel;
      showToast('Submission failed - please try again.', 'error');
    });
  });

  function autoGrowTextarea(el) {
    el.style.height = 'auto';
    el.style.height = el.scrollHeight + 'px';
  }
  document.querySelectorAll('.textarea-autogrow').forEach(function (el) {
    autoGrowTextarea(el);
    el.addEventListener('input', function () { autoGrowTextarea(el); });
  });

  updateDepartments();
  updateClientCreationVisibility();
  updateContactVisibility();

  var sideLinks = Array.prototype.slice.call(document.querySelectorAll('.side-nav-link'));
  var sectionEls = sideLinks.map(function (link) {
    return document.getElementById(link.getAttribute('data-target'));
  });
  var navbarEl = document.querySelector('.navbar');

  function setActiveLink(id) {
    var activeIndex = sideLinks.findIndex(function (link) { return link.getAttribute('data-target') === id; });
    sideLinks.forEach(function (link, i) {
      link.classList.toggle('active', i === activeIndex);
      link.classList.toggle('completed', activeIndex > -1 && i < activeIndex);
    });
  }

  var trackFill = document.getElementById('side-track-fill');
  var backToTop = document.getElementById('back-to-top');

  // A shrinking-band IntersectionObserver can leave the last (short) section
  // never counted as "seen" once you're scrolled to the bottom, so this walks
  // sections directly against scroll position instead - simpler and it always
  // resolves to a section, including snapping to the last one at page-bottom.
  function updateOnScroll() {
    var referenceY = (navbarEl ? navbarEl.offsetHeight : 60) + 40;
    var atBottom = window.innerHeight + window.scrollY >= document.documentElement.scrollHeight - 2;
    var currentId = null;
    if (atBottom) {
      var lastEl = sectionEls[sectionEls.length - 1];
      currentId = lastEl ? lastEl.id : null;
    } else {
      sectionEls.forEach(function (el) {
        if (el && el.getBoundingClientRect().top <= referenceY) currentId = el.id;
      });
      if (!currentId && sectionEls[0]) currentId = sectionEls[0].id;
    }
    if (currentId) setActiveLink(currentId);

    var scrollable = document.documentElement.scrollHeight - window.innerHeight;
    var fraction = scrollable > 0 ? Math.min(1, Math.max(0, window.scrollY / scrollable)) : 0;
    if (trackFill) trackFill.style.height = (fraction * 100) + '%';
    backToTop.classList.toggle('show', window.scrollY > 400);
  }
  window.addEventListener('scroll', updateOnScroll);
  window.addEventListener('resize', updateOnScroll);
  updateOnScroll();
  backToTop.addEventListener('click', function () {
    window.scrollTo({ top: 0, behavior: 'smooth' });
  });
</script>
</body>
</html>
