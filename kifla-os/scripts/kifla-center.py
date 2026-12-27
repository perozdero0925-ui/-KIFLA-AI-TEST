#!/usr/bin/python3
import json, subprocess, sys, tkinter as tk, threading
from pathlib import Path
from tkinter import messagebox, simpledialog
from urllib.request import Request, urlopen
from urllib.error import URLError, HTTPError

CFG=Path.home()/".config/kifla/os.json"
DEFAULT="https://kifla-test.pages.dev"
def config():
    try: return json.loads(CFG.read_text())
    except Exception: return {"cloud_url":DEFAULT,"api_url":"","model":""}
def save(c):
    CFG.parent.mkdir(parents=True,exist_ok=True); CFG.write_text(json.dumps(c,indent=2)); CFG.chmod(0o600)
class App:
    def __init__(self,mode):
        self.c=config(); self.root=tk.Tk(); self.root.title("KIFLA OS"); self.root.geometry("900x600"); self.root.configure(bg="#081321")
        self.fg="#e8f4ff"; self.muted="#91a9c0"; self.cyan="#55dce9"
        self.root.after(20, self.fade_in)
        if mode=="ai": self.ai()
        elif mode=="cloud": self.root.after(100,lambda:(self.cloud(),self.root.destroy()))
        elif mode=="browser": self.root.after(100,lambda:(self.launch("firefox-esr"),self.root.destroy()))
        elif mode=="terminal": self.root.after(100,lambda:(self.launch("qterminal"),self.root.destroy()))
        else: self.home()
    def fade_in(self, step=0):
        # A gentle window fade; fall back cleanly if the window manager lacks alpha support.
        try:
            self.root.attributes("-alpha", min(1.0, 0.15 + step * 0.085))
            if step < 10: self.root.after(22, lambda: self.fade_in(step + 1))
        except tk.TclError:
            pass
    def btn(self,p,t,fn):
        b=tk.Button(p,text=t,command=fn,bg="#173b55",fg=self.fg,activebackground="#20536b",activeforeground="#ffffff",relief="flat",bd=0,padx=15,pady=10,cursor="hand2")
        b.bind("<Enter>",lambda _e:b.configure(bg="#21617a",fg="#ffffff"))
        b.bind("<Leave>",lambda _e:b.configure(bg="#173b55",fg=self.fg))
        return b
    def home(self):
        f=tk.Frame(self.root,bg="#081321",padx=34,pady=30); f.pack(fill="both",expand=True)
        tk.Label(f,text="KIFLA",font=("DejaVu Sans",30,"bold"),fg=self.cyan,bg="#081321").pack(anchor="w")
        tk.Label(f,text="YOUR DESKTOP. YOUR CLOUD. YOUR AI.",font=("DejaVu Sans",10,"bold"),fg=self.muted,bg="#081321").pack(anchor="w",pady=(0,24))
        tk.Label(f,text="Welcome to KIFLA OS",font=("DejaVu Sans",22,"bold"),fg=self.fg,bg="#081321").pack(anchor="w")
        g=tk.Frame(f,bg="#081321"); g.pack(fill="both",expand=True,pady=20)
        cards=[("KIFLA CLOUD","Open your KIFLA workspace",self.cloud),("KIFLA BROWSER","Browse with Firefox ESR",lambda:self.launch("firefox-esr")),("KIFLA TERMINAL","Open the Linux terminal",lambda:self.launch("qterminal")),("KIFLA AI TERMINAL","AI assistant with command suggestions",lambda:self.launch("/usr/bin/python3","/usr/lib/kifla/kifla-center.py","ai"))]
        self.cards=[]
        for i,(name,desc,fn) in enumerate(cards):
            c=tk.Frame(g,bg="#102238",padx=18,pady=18,highlightthickness=1,highlightbackground="#1d3d56"); c.grid(row=i//2,column=i%2,sticky="nsew",padx=7,pady=7)
            c.grid_remove(); self.cards.append(c)
            self.root.after(130 + i*115, lambda card=c: self.reveal_card(card))
            tk.Label(c,text=name,font=("DejaVu Sans",13,"bold"),fg=self.cyan,bg="#102238").pack(anchor="w")
            tk.Label(c,text=desc,fg=self.muted,bg="#102238").pack(anchor="w",pady=12); self.btn(c,"OPEN  →",fn).pack(anchor="w")
        g.columnconfigure(0,weight=1);g.columnconfigure(1,weight=1);g.rowconfigure(0,weight=1);g.rowconfigure(1,weight=1)
        self.btn(f,"SETTINGS",self.settings).pack(anchor="e")
        self.root.after(120, lambda: self.reveal_card(f, first=True))
    def reveal_card(self, card, first=False):
        if first:
            # Header container is already visible; fade-in handles the main entrance.
            return
        try: card.grid()
        except tk.TclError: pass
    def launch(self,*a):
        try: subprocess.Popen(a,start_new_session=True)
        except FileNotFoundError: messagebox.showerror("KIFLA OS","Missing application: "+a[0])
    def cloud(self):
        import webbrowser; webbrowser.open(self.c.get("cloud_url") or DEFAULT)
    def settings(self):
        u=simpledialog.askstring("KIFLA Settings","KIFLA Cloud URL:",initialvalue=self.c.get("cloud_url",DEFAULT),parent=self.root)
        if u is None:return
        a=simpledialog.askstring("KIFLA AI","OpenAI-compatible API base URL (optional):",initialvalue=self.c.get("api_url",""),parent=self.root)
        if a is None:return
        m=simpledialog.askstring("KIFLA AI","Model name (optional):",initialvalue=self.c.get("model",""),parent=self.root)
        if m is None:return
        self.c.update(cloud_url=u.strip() or DEFAULT,api_url=a.strip().rstrip("/"),model=m.strip());save(self.c)
        messagebox.showinfo("KIFLA OS","Saved. API keys are never stored.")
    def ai(self):
        f=tk.Frame(self.root,bg="#081321",padx=20,pady=18);f.pack(fill="both",expand=True)
        tk.Label(f,text="KIFLA AI TERMINAL",font=("DejaVu Sans",20,"bold"),fg=self.cyan,bg="#081321").pack(anchor="w")
        tk.Label(f,text="AI-assisted Linux terminal companion • suggestions are never auto-executed",fg=self.muted,bg="#081321").pack(anchor="w",pady=8)
        self.out=tk.Text(f,bg="#050d17",fg="#d9f4ff",insertbackground="white",relief="flat",wrap="word",font=("DejaVu Sans Mono",10),padx=12,pady=12)
        self.out.pack(fill="both",expand=True)
        row=tk.Frame(f,bg="#081321");row.pack(fill="x",pady=10)
        self.entry=tk.Entry(row,bg="#102238",fg=self.fg,insertbackground="white",relief="flat",font=("DejaVu Sans Mono",11));self.entry.pack(side="left",fill="x",expand=True,ipady=10);self.entry.bind("<Return>",lambda e:self.ask())
        self.btn(row,"SEND",self.ask).pack(side="left",padx=8);self.btn(row,"SETTINGS",self.settings).pack(side="right")
        self.out.insert("end","KIFLA AI TERMINAL 0.1\nConfigure an OpenAI-compatible /chat/completions endpoint and model in Settings.\nAPI key is requested per session and not saved. Commands are never executed automatically.\n\n")
    def ask(self):
        q=self.entry.get().strip()
        if not q:return
        if not self.c.get("api_url") or not self.c.get("model"):
            messagebox.showinfo("Configure AI","Set API base URL and model in Settings first.");return
        key=simpledialog.askstring("KIFLA AI","API key for this session (not saved):",show="•",parent=self.root)
        if not key:return
        self.entry.delete(0,"end");self.entry.configure(state="disabled");self.out.insert("end","\n$ "+q+"\n");self.out.see("end")
        threading.Thread(target=self.request,args=(q,key),daemon=True).start()
    def request(self,q,key):
        try:
            u=self.c["api_url"].rstrip("/")
            if not u.endswith("/chat/completions"):u+="/chat/completions"
            body={"model":self.c["model"],"messages":[{"role":"system","content":"You are KIFLA AI Terminal, a helpful Linux desktop assistant. Explain commands. Never claim to execute commands. Put optional shell commands in fenced bash blocks and warn about destructive or privileged operations."},{"role":"user","content":q}]}
            req=Request(u,data=json.dumps(body).encode(),headers={"Content-Type":"application/json","Authorization":"Bearer "+key})
            with urlopen(req,timeout=90) as r: ans=json.loads(r.read().decode())["choices"][0]["message"]["content"]
        except Exception as e: ans="Request failed: "+str(e)
        self.root.after(0,lambda:self.finish(ans))
    def finish(self,s):
        self.out.insert("end",s+"\n\n");self.out.see("end");self.entry.configure(state="normal")
    def run(self):self.root.mainloop()
if __name__=="__main__":App(sys.argv[1] if len(sys.argv)>1 else "home").run()
