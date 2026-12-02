Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 632A8606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:26:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xenproject.org header.i=@xenproject.org header.a=rsa-sha256 header.s=20200302mail header.b=DVPZTFPa
Received: from list by lists.xenproject.org with outflank-mailman.1510038.1702801 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYiTs-0000iu-HE; Wed, 02 Dec 2026 11:26:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510038.1702801; Wed, 02 Dec 2026 11:26:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYiTp-0000Ze-RV; Wed, 02 Dec 2026 11:26:33 +0000
Received: by outflank-mailman (input) for mailman id 1510038;
 Wed, 02 Dec 2026 11:26:11 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gwd@xenproject.org>) id 1xYiTS-0004Du-Vw
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 11:26:10 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xYiTS-00000006szn-3ZwZ;
 Wed, 02 Dec 2026 11:26:10 +0000
Received: from [217.155.165.12]
 (helo=0d551c38-7d31-4f5b-9244-acc6d616ddeb.fritz.box.net)
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305_SHA256 (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xYiMt-0000000HXHL-1FrG;
 Wed, 02 Dec 2026 11:19:23 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=xenproject.org; s=20200302mail; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From;
	bh=n2yrDPClAIOGT6+aSW08elajU3n68w0ww0QnsvMvnUo=; b=DVPZTFPa0IE37loUC1Rqi5m9Jy
	0drG5wCV8JRBiC30x37bzF7qNzf6h/iEQciaMaQPEP/+3gTLVGid2GBzC0A5aM2NIAv0quCiTYEoG
	eatB4GTPJMc3No/jjSoLpqmMgHH9DEuZZHWWvoVjdpluQFtGnKZacCy5Fjum4oIUSLD0=;
From: George Dunlap <gwd@xenproject.org>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@citrix.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH v8 54/65] x86/spec-ctrl: add the cpu-stack sub-option of asi=
Date: Wed,  2 Dec 2026 11:18:10 +0000
Message-ID: <20261201-asi-hvm-v8-54-ccdab7ae3032@xenproject.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201-asi-hvm-v8-0-ccdab7ae3032@xenproject.org>
References: <20261201-asi-hvm-v8-0-ccdab7ae3032@xenproject.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Roger Pau Monne <roger.pau@citrix.com>

A pCPU's hypervisor stack holds the register frame, and working copies
of data, of the vCPU running there.  Every context maps every stack
today: stacks are xenheap pages, reached at their directmap address.
Under Address Space Isolation, a vCPU of a vCPU-PT domain is to have
page-tables which map the stack of the pCPU it runs on, and no other.

Introduce the option for that, cpu-stack, ahead of the mechanism, as
the asi= option itself was introduced ahead of vCPU-PT.  It is set by
the whole-feature forms, and by hvm= and dom0=, wherever they set
vcpu-pt, and on its own by cpu-stack=<bool> and cpu-stack=hvm=<bool>.
Like vcpu-pt it applies to HVM domains, a PVH hardware domain included,
and never to PV ones: a PV domain's per-domain area is shared by all
its vCPUs, which run on several pCPUs at once, so it cannot map the
stack of one pCPU only.

The stack mapping is to live in the vCPU's own per-domain area, so
cpu-stack relies on vcpu-pt.  Enabling cpu-stack enables vcpu-pt as
well, and disabling vcpu-pt disables cpu-stack, the later setting
winning, so that the existing forms keep their meaning: asi=1,vcpu-pt=0
still leaves HVM domains without vCPU-PT.  The boot log lists CPU-STACK
beside vCPU-PT.

The existing forms keep their effect, and nothing but the boot log reads
the new knobs yet.

Signed-off-by: Roger Pau Monné <roger.pau@citrix.com>
Assisted-by: Claude Code:claude-fable-5, Claude Code:claude-opus-4-8, Claude Code:claude-opus-5-5
Signed-off-by: George Dunlap <gwd@xenproject.org>
---
Changes in v8:
- New in this version.

Changes since previously posted version ("x86: adventures in Address Space Isolation", v2):
- Split out of "x86/mm: switch to a per-CPU mapped stack when using
  ASI": the option on its own, ahead of the mechanism.
- HVM only: knobs for HVM guests and the hardware domain (used for a
  PVH one); no pv= effect, no PV knob, no XPTI interaction here.
- Plain static booleans, without the late -1 resolution.
- vcpu-pt and cpu-stack imply each other as each is parsed, rather
  than cpu-stack re-enabling vcpu-pt after the whole command line, so
  that a later vcpu-pt=0 is not overridden.
- Docs, and the knobs' comment: the selected vCPUs' page-tables map no
  other CPU's stack at the per-CPU addresses.  v2's bullet said there
  were no such mappings at all, which is untrue wherever the full
  directmap is loaded.
---
 docs/misc/xen-command-line.pandoc | 21 +++++++----
 xen/arch/x86/spec_ctrl.c          | 59 ++++++++++++++++++++++++++++---
 2 files changed, 69 insertions(+), 11 deletions(-)

diff --git a/docs/misc/xen-command-line.pandoc b/docs/misc/xen-command-line.pandoc
index 52e10eb393..4404d70661 100644
--- a/docs/misc/xen-command-line.pandoc
+++ b/docs/misc/xen-command-line.pandoc
@@ -204,7 +204,7 @@ to appropriate auditing by Xen.  Argo is disabled by default.
 
 ### asi (x86)
 > `= List of [ <bool>, {pv,hvm,dom0}=<bool>, {directmap,vmap-strict}=<bool>,
->              vcpu-pt=<bool> | vcpu-pt=hvm=<bool> ]`
+>              {vcpu-pt,cpu-stack}=<bool> | {vcpu-pt,cpu-stack}=hvm=<bool> ]`
 
 > Default: `false`
 
@@ -215,16 +215,16 @@ mitigations for certain speculative related attacks, at the cost of mapping
 sensitive information on-demand.  It might also offer some protection against
 unmitigated speculation-related attacks.
 
-The mechanisms currently implemented are `vcpu-pt`, for HVM domains including
-a PVH hardware domain, and `directmap`, for all domains including the hardware
-domain, PV or PVH.  The plain boolean enables or disables both, wherever they
-apply.
+The mechanisms currently implemented are `vcpu-pt` and `cpu-stack`, for HVM
+domains including a PVH hardware domain, and `directmap`, for all domains
+including the hardware domain, PV or PVH.  The plain boolean enables or
+disables all three, wherever they apply.
 
 * `pv=`, `hvm=` and `dom0=` enable the features for PV domains or HVM domains
   other than the hardware domain, or for the hardware domain, PV or PVH.  The
   plain boolean does all three: `asi=1,dom0=0` leaves the hardware domain
-  out.  The forms naming no domain type (an un-suffixed `vcpu-pt=<bool>`, and
-  `directmap=<bool>`) cover the hardware domain too.
+  out.  The forms naming no domain type (un-suffixed `vcpu-pt=<bool>` and
+  `cpu-stack=<bool>`, and `directmap=<bool>`) cover the hardware domain too.
 
 **WARNING: manual de-selection of enabled options will invalidate any
 protection offered by the feature.  The fine grained options provided below
@@ -233,6 +233,13 @@ are meant to be used for debugging purposes only.**
 * `vcpu-pt` gives each vCPU its own per-domain area: the per-domain slot of
   each vCPU's monitor table maps a region private to that vCPU.
 
+* `cpu-stack` runs every CPU on a stack at an address of its own, and
+  gives each vCPU of the selected domains page-tables which map, at those
+  addresses, the stack of the CPU it runs on and no other; the page-tables
+  of all other contexts map every CPU's stack there.  `cpu-stack` relies
+  on `vcpu-pt`: enabling the former enables the latter, and disabling the
+  latter disables the former, whichever comes last.
+
 * `directmap` (only available when Xen is built with
   `CONFIG_SPARSE_DIRECTMAP`) runs guest contexts on a sparse view of the
   directmap, which maps the memory Xen needs to reach at all times (the Xen
diff --git a/xen/arch/x86/spec_ctrl.c b/xen/arch/x86/spec_ctrl.c
index 3a1755aba4..474ce8b026 100644
--- a/xen/arch/x86/spec_ctrl.c
+++ b/xen/arch/x86/spec_ctrl.c
@@ -93,6 +93,15 @@ bool __ro_after_init opt_vmap_strict;
 bool __ro_after_init opt_vcpu_pt_hvm;
 bool __ro_after_init opt_vcpu_pt_hwdom;
 
+/*
+ * Run every CPU on a stack at an address of its own, and give the vCPUs of a
+ * vCPU-PT domain page-tables which map, at those addresses, only the stack of
+ * the CPU they run on (cpu-stack), for HVM domains and a PVH hardware domain.
+ * Implies vCPU-PT.
+ */
+static bool __ro_after_init opt_cpu_stack_hvm;
+static bool __ro_after_init opt_pvh_cpu_stack_hwdom;
+
 static int __init cf_check parse_spec_ctrl(const char *s)
 {
     const char *ss;
@@ -553,6 +562,7 @@ static int __init cf_check parse_asi(const char *s)
     if ( *s == '\0' )
     {
         opt_vcpu_pt_hwdom = opt_vcpu_pt_hvm = true;
+        opt_pvh_cpu_stack_hwdom = opt_cpu_stack_hvm = true;
         set_sparse_dmap(true, true, true, true);
     }
 
@@ -567,6 +577,7 @@ static int __init cf_check parse_asi(const char *s)
         case 0:
         case 1:
             opt_vcpu_pt_hwdom = opt_vcpu_pt_hvm = val;
+            opt_pvh_cpu_stack_hwdom = opt_cpu_stack_hvm = val;
             set_sparse_dmap(true, true, true, val);
             break;
 
@@ -575,12 +586,12 @@ static int __init cf_check parse_asi(const char *s)
                 set_sparse_dmap(true, false, false, val);
             else if ( (val = parse_boolean("hvm", s, ss)) >= 0 )
             {
-                opt_vcpu_pt_hvm = val;
+                opt_vcpu_pt_hvm = opt_cpu_stack_hvm = val;
                 set_sparse_dmap(false, true, false, val);
             }
             else if ( (val = parse_boolean("dom0", s, ss)) >= 0 )
             {
-                opt_vcpu_pt_hwdom = val;
+                opt_vcpu_pt_hwdom = opt_pvh_cpu_stack_hwdom = val;
                 set_sparse_dmap(false, false, true, val);
             }
             else if ( (val = parse_boolean("directmap", s, ss)) >= 0 )
@@ -603,6 +614,9 @@ static int __init cf_check parse_asi(const char *s)
                 case 1:
                 case 0:
                     opt_vcpu_pt_hwdom = opt_vcpu_pt_hvm = val;
+                    /* No per-CPU stacks without vCPU-PT. */
+                    if ( !val )
+                        opt_pvh_cpu_stack_hwdom = opt_cpu_stack_hvm = false;
                     break;
 
                 case -2:
@@ -610,6 +624,39 @@ static int __init cf_check parse_asi(const char *s)
                     if ( (val = parse_boolean("hvm", s, ss)) >= 0 )
                     {
                         opt_vcpu_pt_hvm = val;
+                        if ( !val )
+                            opt_cpu_stack_hvm = false;
+                        break;
+                    }
+                    fallthrough;
+                default:
+                    rc = -EINVAL;
+                    break;
+                }
+            }
+            else if ( (val = parse_boolean("cpu-stack", s, ss)) != -1 )
+            {
+                /*
+                 * Per-CPU stacks rely on per-vCPU page-tables: enabling
+                 * cpu-stack enables vcpu-pt as well, as disabling vcpu-pt
+                 * (above) disables cpu-stack.  The later setting wins.
+                 */
+                switch ( val )
+                {
+                case 1:
+                    opt_vcpu_pt_hwdom = opt_vcpu_pt_hvm = true;
+                    fallthrough;
+                case 0:
+                    opt_pvh_cpu_stack_hwdom = opt_cpu_stack_hvm = val;
+                    break;
+
+                case -2:
+                    s += strlen("cpu-stack=");
+                    if ( (val = parse_boolean("hvm", s, ss)) >= 0 )
+                    {
+                        opt_cpu_stack_hvm = val;
+                        if ( val )
+                            opt_vcpu_pt_hvm = true;
                         break;
                     }
                     fallthrough;
@@ -832,14 +879,18 @@ static void __init print_details(enum ind_thunk thunk)
 
         printk("  ASI directmap mode: %s\n",
                sparse_dmap_configured()   ? "sparse"            : "full");
-        printk("  ASI features for Dom0:%s%s%s\n",
+        printk("  ASI features for Dom0:%s%s%s%s\n",
                hwdom_pt || hwdom_sd       ? ""                  : " None",
                hwdom_pt                   ? " vCPU-PT"          : "",
+               hwdom_pt && opt_pvh_cpu_stack_hwdom
+                                          ? " CPU-STACK"        : "",
                hwdom_sd                   ? " sparse-directmap" : "");
         if ( IS_ENABLED(CONFIG_HVM) )
-            printk("  ASI features for HVM VMs:%s%s%s\n",
+            printk("  ASI features for HVM VMs:%s%s%s%s\n",
                    opt_vcpu_pt_hvm        ? ""                  : " None",
                    opt_vcpu_pt_hvm        ? " vCPU-PT"          : "",
+                   opt_vcpu_pt_hvm && opt_cpu_stack_hvm
+                                          ? " CPU-STACK"        : "",
                    opt_vcpu_pt_hvm && sparse_dmap_hvm()
                                           ? " sparse-directmap" : "");
         if ( IS_ENABLED(CONFIG_PV) )
-- 
2.56.0


