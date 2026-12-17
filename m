Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66EA7606A336
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:57:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FLQWtFQz
Received: from list by lists.xenproject.org with outflank-mailman.1538283.1717567 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHao-0001jA-JJ; Thu, 17 Dec 2026 19:56:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538283.1717567; Thu, 17 Dec 2026 19:56:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHao-0001iN-7X; Thu, 17 Dec 2026 19:56:46 +0000
Received: by outflank-mailman (input) for mailman id 1538283;
 Thu, 17 Dec 2026 19:56:44 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHam-0001MP-Ad
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:56:44 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHal-00ARBJ-Nf
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:56:43 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e6e-2eae-0a2a0a5409dd-0a2a4508baf8-10
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:42 +0100
Received: from [40.93.194.51]
 (helo=SN4PR0501CU005.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e78-f659-0a2a45080019-285dc2331222-5
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:42 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV3PR12MB9233.namprd12.prod.outlook.com
 (2603:10b6:408:194::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 19:56:30 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:56:28 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=amd.com header.i="@amd.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hFp4jK5dBqtj7RFCZBoXOW58GANBA6ujz5nyiHbjjxgAD7ZkSlt/enSI/6FI5HGcJzJC/ZDJuuhfH9zo6RsPHbLyqTKMlJ8al/Ler4dRctKrQxifB9cfIrJVVEjCkAUN2m2UIlhnFN0+yWK5PwsvvafveSGkqvL+WMiPHrzuCTAWlc9LpiMVP7mJS60tYikfuD6uhuGcL/T6MSsaYArEnSIig30JAqcoD8/ZgqvEWsVSYMJdH2cyaagyH0Pnr1xSVI1lz4CoOkRe/eNaMLkpzRtyeZtrQaw3pArcgX5p2igZ9qaQVOHVxZpGgs1EZKauMew0Zo6R/j/8jzbLuRgomw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9WnpMYj5YWXbvxs/UBgNAONvQHHOQPAymky1dcfe0jc=;
 b=KJnzWaxqeygS5WeSe2LEux8VhcInxOQJyAAjkzh+mFKwIkUWM/i7L1U3KrBB+s/SocXI8J9FvlJGuMqTJLCCYcKIFq/rY/MPZ5UFbzRzT4KibI0TYEI2jVT5j1GCVecdbHU6RmNaw4ZPtxhyiJslpwE8wwskRvQjE2gk4Q9ReggzkItRe0d7bVI5NQByOXIVE10ecEdgrsBqSxmlf9WsUPMCoPxlaV6bx7YAU115hhlX1RSY4ctmSLTGc0Vk9dBuRn4ZLXsp/kbBp/kDZk4jbdf8kSjFbtS4xW7rNqoEaucWII9nHUlEHWGb919grogCP8vZCKtu1mYpTaMzXuyOlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9WnpMYj5YWXbvxs/UBgNAONvQHHOQPAymky1dcfe0jc=;
 b=FLQWtFQzqsTuBzVkFsmupk+V9vjInxlqXllkZ4KFj9BQgF7w/Nk7BdRw8zFZicedwbyzV/RBKhODoH/HPZCPNxepeYVVEfBerqpUOMDnRfCZXE9cCOcWY/lRZMxvFh7F8giDfgPg08Kx09kVM7grnjFjwi4TAjunh5wK80yU1UA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Jason Andryuk <jason.andryuk@amd.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 35/39] x86/p2m: handle a re-calculation fault in the shared code
Date: Thu, 17 Dec 2026 20:50:57 +0100
Message-ID: <20261217195101.15369-36-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MA3P292CA0064.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:49::16) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV3PR12MB9233:EE_
X-MS-Office365-Filtering-Correlation-Id: 31ad54ec-f31b-4cc1-1ed4-08df5c77d66d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|5023799004|56012099006|11063799006|18002099003|22082099003|260925022911599003|260925021311599003|260925021911599003|261026140227099003|261028144727099003|261026121527099003|261021123027099003|261102123227099003|261021121427099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Ybh0nRSma/cLMcdr77Dn0F7FkbWgzTyTBJ/5Jn18q5tKCsicOaLlMwXJPvFe4VGPRzfhNYuPW4mmVf2mc9I1mvg8k0FcCGCBzUkRWzvniGprfWfK8Oo3TIBUPgzoLdYW1rNNxLl2DKwrizZjRJocCRYZBuc9u581qnK4Jtv8ovIiJpURAuTpHUJs1hCU5bQpZquWtea4oXXf9T/bNIR85N1r7+m3rAhNEL1oFuxclXEGNbcSBLoILwRshcbwKvzdIek4dV9TWIRKKP7oRfCnvz1zebZrXXlTqvltugA3X2G+t80ReC7SiRPGZ6I9PvRk26RIqrDQtvfQoyyiw4HswxtEu7qRRTKsfngKQGTV9yrHuT8HVIEIMCi51beZaqaTe9Rlx75yhfXP5CTAXmnRp+sFuofug2d0OWpqgLKKUAIyZoPKVF7H5tLfSr9+PLjD9/632dET2mDBa5iihlr70u5nt/LSdwiqptANLh9JSUkroU03PEBwEF3F1o05zoGt/eACvF1HJ84w8w+/dMEngyNykakDC3gS9OgZJQo8WDTj7D8U45GIFRkF8JmrhVasf3FpqsbuWC22wT4w9/Wvg5kGZFU7nmfbfxmyD4pZuEq0o+WQTKkaWafX9KGxWa0LwZLucKsg4LrKZfCUIAEq4WtvLXltzUD/BYcnpVjVJks=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(5023799004)(56012099006)(11063799006)(18002099003)(22082099003)(260925022911599003)(260925021311599003)(260925021911599003)(261026140227099003)(261028144727099003)(261026121527099003)(261021123027099003)(261102123227099003)(261021121427099003)(261009223027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?JIssfaNSiABhBSS7nK4EFjSVgRc6gDe/pf0I3i9sYthswYUecJiFAZypewDe?=
 =?us-ascii?Q?qmTLmigpJHH671mBi3aIEUu8a2yqddXpqN6fRP8CW9FzwgpkibBsIfzD4/80?=
 =?us-ascii?Q?hZSxUFusgZELlH3qOAj2owFpPndjXJWQH/y0eWNeOBcY3cY119B4NhiQ21uP?=
 =?us-ascii?Q?rja9LyoPI8zsHlLLu1s50RlQqqUrtpWhyFNDxsfN+O9Yp+D6IiMNSp/2Whqv?=
 =?us-ascii?Q?11V+MG0lKozbDEpQE+JN3uq45X3kTZM1B6qMfIgDi3naecUKKUPU1NbyAldk?=
 =?us-ascii?Q?k65FsLHea4OIaNj2Ad/vNKLKYpNyjYDox5u49n3LU7a+LJlfrdC/IYZMAgwf?=
 =?us-ascii?Q?WrLQdVOuO6Eu3lZjVGOelrO/jij9tl4EqDk4wO1nWYTPSmzDakUP+cPHKk3M?=
 =?us-ascii?Q?kJJ+/l1ndqI127bcP4zzMWrY9vYCmwztL1OJdjxbkEiz8PlWukM1cmb7AMli?=
 =?us-ascii?Q?jsUzY0sKjl6WeW4hdQBQPy0AgvC2C2H+p2kziYR0tw6tjZ8x6QLdTpk5ewR9?=
 =?us-ascii?Q?D2qKdc5egnZrimb7BC17d2O8tqNxU/RNoYjOlS1wFGgnWC5uLkhp0XrV3uix?=
 =?us-ascii?Q?uWqTQH8k4u0+cII5IGD3esaZ9sM1YpHoULvwSC4WcA4YEiasQfAldpMtC72q?=
 =?us-ascii?Q?koKwxsXskGQgkLFBGtBWd4gHs5FJ1I4SEu6xqMkuf+J9BMh1WvoryK0SWEQ7?=
 =?us-ascii?Q?0eBk1Gvkt7nFQXdiIegjmjuExEwFPQeUouIuXlcll++7hKtJpMwLklNoE+oG?=
 =?us-ascii?Q?5IBEHbndpovIiDkDK55gdVLs1wq9U1J4JkwnqRARAlWPWwmTiBv6GIq8m/gH?=
 =?us-ascii?Q?b3AlwLe7QMFKbB7ZSWw1o3WogYArAqImV86q+evcKMouZSjMUNjHijk1uLw7?=
 =?us-ascii?Q?GDQ5z2DR7jvql/Og411xyZ5lBMp4VXEf3nza2TR/3fkrRdI4piRZTwPYM91A?=
 =?us-ascii?Q?zQyE6YlJD85vD0shv6Ar76M5mJU+ZLTW5fsrTlF0n9h659w/H9wphJyWOWhb?=
 =?us-ascii?Q?BtoANHgOWSa1GzaAuQULFJKOruFDZs+r/dmAUstZ2VFFXHAUlkNZjrLOQDGx?=
 =?us-ascii?Q?cQCDQGqsfM+zc6i+YTwL+9R20VenTRPcPhDaFLnm0ZtdYQbXW/bX7vSmL8oE?=
 =?us-ascii?Q?UBkqzokQEpGkTmLSOo8IVTkyYT1qUJSYoiguQMN+LZTO50YFGfBhEdZbMCBG?=
 =?us-ascii?Q?5kTbbDk4hU3C4hGHlvIPdE4MFDitc4PXnaYwhjQdF4qlVsWLSCBcm2eVtML2?=
 =?us-ascii?Q?zRUWQ6W+VHfkcx3357b4yNdODz0bdnavVVK7Hy7GYVUEElQVyHu5J9k7Bktw?=
 =?us-ascii?Q?T41wrjL9uCjXVVnzUaqURNyCitcfd2Z+6OqGPg6CtuKjgW0jQzaigg/ec+3X?=
 =?us-ascii?Q?wGKZ4KZpmgP8ARMc8WxXDx0u87ojs0drKocwkEjnZpwv9adkmYSxIRbognmh?=
 =?us-ascii?Q?NtwC1Hbu/jf8EVAiBO7R10w0hbOXIvkRn+Nq5xwGxREpGU4r8ZD+/02t6/4q?=
 =?us-ascii?Q?2ry5l9VIrSATUQgr0mdwQq0iRqlHI7Qk8/+funRYkTwfUrO88SAWPkeJg+zv?=
 =?us-ascii?Q?J3ksytMZ6daXYBNUeEuEZv5ix3/fg/9QHvOLb37opjAebiteK7uzJQrF0t9/?=
 =?us-ascii?Q?Cw9KwQZDv0AClh+hrcUen5eRP1Mp79xeZqTz1Vq8dLdj2L27OorUD60aAhp8?=
 =?us-ascii?Q?tC/tIo8Dc5dkryHyz31EkqysRoKf+q+/TxG+DlKWaLv1/tzY?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 31ad54ec-f31b-4cc1-1ed4-08df5c77d66d
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:56:28.0222
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IwVKx7mipw9fFtjSuuHwit8UdA7kzfp6F2fy3BjNNhe446671FNTC28ZOegSETZh+BzM0zJf8zqpjCif9+U/8Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9233
X-purgate-ID: tlsNG-c1860d/1797537402-CD54C87B-59833D65/0/0
X-purgate-type: clean
X-purgate-size: 7413
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ept_handle_misconfig() and p2m_pt_handle_deferred_changes() do the
same: lock the p2m, read the spurious flag of the vcpu, re-calculate,
clear the flag, and report a fault that found nothing pending after
another vcpu's re-calculation as handled.

Add p2m_tbl_recalc_fault() to do that for either, and call it from the
exit handlers.  It uses the active alternate p2m, as EPT did.  NPT has
none, and asserted so.

No functional change intended.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/hvm/svm/svm.c             |  2 +-
 xen/arch/x86/hvm/vmx/vmx.c             |  2 +-
 xen/arch/x86/include/asm/hvm/vmx/vmx.h |  1 -
 xen/arch/x86/include/asm/p2m.h         |  3 +--
 xen/arch/x86/mm/p2m-ept.c              | 23 +--------------------
 xen/arch/x86/mm/p2m-pt.c               | 28 --------------------------
 xen/arch/x86/mm/p2m-tables.c           | 25 +++++++++++++++++++++++
 7 files changed, 29 insertions(+), 55 deletions(-)

diff --git a/xen/arch/x86/hvm/svm/svm.c b/xen/arch/x86/hvm/svm/svm.c
index b15de1b2d7a8..a53bf7292854 100644
--- a/xen/arch/x86/hvm/svm/svm.c
+++ b/xen/arch/x86/hvm/svm/svm.c
@@ -3054,7 +3054,7 @@ void asmlinkage svm_vmexit_handler(void)
         if ( cpu_has_svm_decode )
             v->arch.hvm.svm.cached_insn_len = vmcb->guest_ins_len & 0xf;
         rc = vmcb->ei.npf.ec & PFEC_page_present
-             ? p2m_pt_handle_deferred_changes(vmcb->ei.npf.gpa) : 0;
+             ? p2m_tbl_recalc_fault(vmcb->ei.npf.gpa) : 0;
         if ( rc == 0 )
             /* If no recal adjustments were being made - handle this fault */
             svm_do_nested_pgfault(v, regs, vmcb->ei.npf.ec, vmcb->ei.npf.gpa);
diff --git a/xen/arch/x86/hvm/vmx/vmx.c b/xen/arch/x86/hvm/vmx/vmx.c
index 6d2bddc3f8b7..2fac81c87b77 100644
--- a/xen/arch/x86/hvm/vmx/vmx.c
+++ b/xen/arch/x86/hvm/vmx/vmx.c
@@ -4764,7 +4764,7 @@ void asmlinkage vmx_vmexit_handler(struct cpu_user_regs *regs)
         paddr_t gpa;
 
         __vmread(GUEST_PHYSICAL_ADDRESS, &gpa);
-        if ( !ept_handle_misconfig(gpa) )
+        if ( p2m_tbl_recalc_fault(gpa) <= 0 )
             goto exit_and_crash;
         break;
     }
diff --git a/xen/arch/x86/include/asm/hvm/vmx/vmx.h b/xen/arch/x86/include/asm/hvm/vmx/vmx.h
index b7b8bc0c8480..a9589478655b 100644
--- a/xen/arch/x86/include/asm/hvm/vmx/vmx.h
+++ b/xen/arch/x86/include/asm/hvm/vmx/vmx.h
@@ -490,7 +490,6 @@ void vmx_inject_intr(int trap, uint8_t source);
 void vmx_inject_nmi(void);
 
 void ept_walk_table(struct domain *d, unsigned long gfn);
-bool ept_handle_misconfig(uint64_t gpa);
 int epte_get_entry_emt(struct domain *d, gfn_t gfn, mfn_t mfn,
                        unsigned int order, bool *ipat, p2m_type_t type);
 void ept_vcpu_flush_pml_buffer(struct vcpu *v);
diff --git a/xen/arch/x86/include/asm/p2m.h b/xen/arch/x86/include/asm/p2m.h
index eb1b64a3181d..411b88a35e5b 100644
--- a/xen/arch/x86/include/asm/p2m.h
+++ b/xen/arch/x86/include/asm/p2m.h
@@ -961,10 +961,9 @@ int p2m_tbl_change_entry_type_range(struct p2m_domain *p2m,
                                     unsigned long last_gfn);
 void p2m_tbl_memory_type_changed(struct p2m_domain *p2m);
 int p2m_tbl_recalc(struct p2m_domain *p2m, unsigned long gfn);
+int p2m_tbl_recalc_fault(paddr_t gpa);
 unsigned long p2m_tbl_audit(struct p2m_domain *p2m);
 
-int p2m_pt_handle_deferred_changes(uint64_t gpa);
-
 /*
  * Nested p2m: shadow p2m tables used for nested HVM virtualization
  */
diff --git a/xen/arch/x86/mm/p2m-ept.c b/xen/arch/x86/mm/p2m-ept.c
index 2790d6575a9b..9ca78577c9f4 100644
--- a/xen/arch/x86/mm/p2m-ept.c
+++ b/xen/arch/x86/mm/p2m-ept.c
@@ -588,27 +588,6 @@ static int cf_check resolve_misconfig(struct p2m_domain *p2m, unsigned long gfn)
     return p2m_tbl_recalc(p2m, gfn);
 }
 
-bool ept_handle_misconfig(uint64_t gpa)
-{
-    struct vcpu *curr = current;
-    struct p2m_domain *p2m = p2m_get_hostp2m(curr->domain);
-    bool spurious;
-    int rc;
-
-    if ( altp2m_active(curr->domain) )
-        p2m = p2m_get_altp2m(curr);
-
-    p2m_lock(p2m);
-
-    spurious = curr->arch.hvm.p2m_spurious_recalc;
-    rc = p2m_tbl_recalc(p2m, PFN_DOWN(gpa));
-    curr->arch.hvm.p2m_spurious_recalc = false;
-
-    p2m_unlock(p2m);
-
-    return spurious ? (rc >= 0) : (rc > 0);
-}
-
 /*
  * ept_set_entry() computes 'need_modify_vtd_table' for itself,
  * by observing whether any gfn->mfn translations are modified.
@@ -767,7 +746,7 @@ ept_set_entry(struct p2m_domain *p2m, gfn_t gfn_, mfn_t mfn,
 
             if ( emt >= 0 )
                 new_entry.emt = emt;
-            else /* ept_handle_misconfig() will need to take care of this. */
+            else /* p2m_tbl_recalc_fault() will need to take care of this. */
                 new_entry.emt = MTRR_NUM_TYPES;
             new_entry.ipat = ipat;
         }
diff --git a/xen/arch/x86/mm/p2m-pt.c b/xen/arch/x86/mm/p2m-pt.c
index 58b3abc094a3..9b902c147b0d 100644
--- a/xen/arch/x86/mm/p2m-pt.c
+++ b/xen/arch/x86/mm/p2m-pt.c
@@ -312,34 +312,6 @@ static int cf_check do_recalc(struct p2m_domain *p2m, unsigned long gfn)
     return p2m_tbl_recalc(p2m, gfn);
 }
 
-#ifdef CONFIG_AMD_SVM
-int p2m_pt_handle_deferred_changes(uint64_t gpa)
-{
-    struct vcpu *curr = current;
-    struct p2m_domain *p2m = p2m_get_hostp2m(curr->domain);
-    bool spurious;
-    int rc;
-
-#ifdef CONFIG_ALTP2M
-    /*
-     * Should altp2m ever be enabled for NPT use, this code
-     * should be updated to make use of the active altp2m, like
-     * ept_handle_misconfig().
-     */
-    ASSERT(!altp2m_active(curr->domain));
-#endif
-
-    p2m_lock(p2m);
-    spurious = curr->arch.hvm.p2m_spurious_recalc;
-    rc = p2m_tbl_recalc(p2m, PFN_DOWN(gpa));
-    curr->arch.hvm.p2m_spurious_recalc = false;
-    p2m_unlock(p2m);
-
-    /* Another vcpu may have done the re-calculation. */
-    return (spurious && !rc) ? 1 : rc;
-}
-#endif /* CONFIG_AMD_SVM */
-
 /* Reconstruct a fake p2m_access_t from stored PTE flags. */
 static p2m_access_t p2m_flags_to_access(unsigned int flags)
 {
diff --git a/xen/arch/x86/mm/p2m-tables.c b/xen/arch/x86/mm/p2m-tables.c
index 3fb3b5b3a96a..46a74a539990 100644
--- a/xen/arch/x86/mm/p2m-tables.c
+++ b/xen/arch/x86/mm/p2m-tables.c
@@ -10,6 +10,7 @@
 
 #include <public/hvm/dm_op.h>
 
+#include <asm/altp2m.h>
 #include <asm/hvm/nestedhvm.h>
 #include <asm/p2m.h>
 #include <asm/paging.h>
@@ -928,6 +929,30 @@ int p2m_tbl_recalc(struct p2m_domain *p2m, unsigned long gfn)
     return rc ?: changed;
 }
 
+/*
+ * Re-calculate for a fault of the current vcpu at 'gpa'.  Returns 0 if the
+ * fault wasn't for a re-calculation, a positive value if it was, or -errno.
+ */
+int p2m_tbl_recalc_fault(paddr_t gpa)
+{
+    struct vcpu *curr = current;
+    struct p2m_domain *p2m = p2m_get_hostp2m(curr->domain);
+    bool spurious;
+    int rc;
+
+    if ( altp2m_active(curr->domain) )
+        p2m = p2m_get_altp2m(curr);
+
+    p2m_lock(p2m);
+    spurious = curr->arch.hvm.p2m_spurious_recalc;
+    rc = p2m_tbl_recalc(p2m, PFN_DOWN(gpa));
+    curr->arch.hvm.p2m_spurious_recalc = false;
+    p2m_unlock(p2m);
+
+    /* Another vcpu may have done the re-calculation. */
+    return (spurious && !rc) ? 1 : rc;
+}
+
 /*
  * Local variables:
  * mode: C
-- 
2.56.1


