Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 388EB606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:55:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Lq7NAPvi
Received: from list by lists.xenproject.org with outflank-mailman.1538121.1717361 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZa-0007Qo-Gi; Thu, 17 Dec 2026 19:55:30 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538121.1717361; Thu, 17 Dec 2026 19:55:30 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZa-0007Pl-91; Thu, 17 Dec 2026 19:55:30 +0000
Received: by outflank-mailman (input) for mailman id 1538121;
 Thu, 17 Dec 2026 19:55:29 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHZZ-0007Lc-Ej
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:55:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHZY-008Yrs-Rl
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:55:28 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e08-bab6-0a2a0a5309dd-0a2a450bbb0c-26
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:28 +0100
Received: from [40.107.201.45]
 (helo=CH4PR04CU002.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e2f-b7e8-0a2a450b0019-286bc92db069-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:28 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV9PR12MB9831.namprd12.prod.outlook.com
 (2603:10b6:408:2e7::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 19:55:25 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:55:25 +0000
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
 b=J35RitzgMlSUI8DKuyIEWGffOHTlTyLhrnZjKyfaH4mH6v7aeXdE4e/mRbPKPnedVATX+g52do3DV2kcQ7w8JSWvPe/95uQ7pRxl8tghgdvkCADmradwAjcZS/EdcgiTawnmWvkWiPdbPCqodzoqrQN0/I09HrnJ520bhjBfiRUBClXdRTNOOyXB6gT5Ws3Wn6Nepi//rFui8PJjRDnD4nhF1t/tD3iHQj7HgsedSvVzQWIzvzAdedASawknz5qi+XLOvT/ZWaE11b4u1p4ibck0EmImDDT7XTd+tC4Xqlbt6YTXvDQs00C5yuRmgVv7caGbKY+bWJq9bJRZtGix3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hoOAKG458R9fAgaPOadz4PkiFi2bdgbuW120eVH8j2w=;
 b=DepTI4LjwE1IP+tB1NZzHADqDlahzC/kVuZCFsvp9opIsOGukwHcX6lfWr9iVvoKS7Qf9GeJCG0XUKi9JBNWjyooPJ1TLriYJBK3VmN/e4i+3ApmYWUQtP63wbdt+T4UqHNRHyNZybg2uD8cXNprcooSG680Gj/Xs3WRESVptxxg33SL9IYPlVl0aVLG0AJD7jDqRCIXMsK/0JM57Wbzs2r2OA8r2J89cl04dYSeTYSXMpjhdEvKWDoUgnpnquh/yPQtVYCL8upMYHEOdO/8CUSkBC6PhaCyrkMZPX9YGE9Kla300tc0H9WHkAGkwPYyhBOJ+zWKA5G4PhL25b/lfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hoOAKG458R9fAgaPOadz4PkiFi2bdgbuW120eVH8j2w=;
 b=Lq7NAPviptXo9avvx7w6R/ObZZjdlIlK4FcvOdNExE7GAO66qP1oX/vEfW/0RUMRhq3yDF/xmtO1KEMx3CW1wavX73+bJExtyjOpd7pPFuNTMkh9VyLIm88Dbpn6koRcd+E8sjvfWBXeJoNog7NYnN/yyQjm5uwBD7zC1yuto0E=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 13/39] x86/p2m-ept: use the spurious re-calculation flag of struct hvm_vcpu
Date: Thu, 17 Dec 2026 20:50:35 +0100
Message-ID: <20261217195101.15369-14-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MR1P264CA0136.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:51::9) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV9PR12MB9831:EE_
X-MS-Office365-Filtering-Correlation-Id: a47903c6-6cb6-4e9f-1a41-08df5c77b11d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|5023799004|6133799003|18002099003|22082099003|261028144727099003|261026140227099003|261022075727099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	kvUEOz2undss26NFD2/dCaYAepyGKJPFNUEB8as/3LWyZQlDjiGeyg8pn0M65gRlxymqBPksyNYAzUxt1KKYH8NNvrEIru44oPr3dnJuJtsaBl/u65kD78+xnTGALWr5JeAwuYyZV8CNj5HQUiaZ9l+KjmYxY5rQUUkhVZ64O/OlI2wnijAD0bufxLiFklpQgHiEU0R6Og23ZmUFq+tyo+/pSYs05GD13NWBbO34M1138ytjAsnz2uVy/UOSuNpYodNq79pyITTeQXMAhAa/uUgWFgA+hQPBIGOJgwslY0BcZ9upO9VfFkrGGk2yjFyHKJce4ZSA/JETHc5p56YMlQa10V9aQ+Gf/b9RjfLyWkYdB3xiQVu4k05W5dfivr/c/lpR3Tt3bVk0mpe6KzK0tUOuywLyMmSYre/hgANCRG96ZXrgbNIAfD+QFZT4ohnuVnUpSQO8wA7+Z5mR45+2v8mAxlWUZ7NdXA1OSpSaMNBWExTLrOj/ngmfuaKtA8oBRcfrHHkHWpknvdCuJd5K6BGHaGQpyS7c6FitQnLvbPbZbxC02DegSiiLJErbglUCSsA0EO9pD533WSGm8yZCjeZwZZlpwpCSi8ZS/jHA4TL2ohRu42a3sezzNyEkQun2HZw/yAcoTp0BFDUYZC+y6yQKy68DCsYNSabLwrnYIhk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(5023799004)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261022075727099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?qlGPpaFcazgG5MvYf+ufvl2PhZvWs5Wf4JPYMLsY1BaR1rMUJmZ3lRoZlOoL?=
 =?us-ascii?Q?6gXsznjcnji2BY37rQ5oOrKOWm6pPO/w3tG1zMeX/ZALYIqECdTtVoMtxI2k?=
 =?us-ascii?Q?ECVmwymzEcjIto5gwV8sbjofvq7Fha/WRs4/4j2Fu6nNSjFi8jPT6brXQsN1?=
 =?us-ascii?Q?ifyxTxpTbk8CmlhqAVyu/Tdu5wZlIwI4ww93qUALccOfbKx7QSDtAVUBge3g?=
 =?us-ascii?Q?jYmglvNPA6iGCqp9yFHT4ztPIWW8oD0xpKMBDeCD2zZ0TkzGL1snxdfJ/eep?=
 =?us-ascii?Q?RasdLZX6O625Dtih/RtrfJIQPMM4rMmtV0c8lmn4GCIHs78sMSvC1fryV3ey?=
 =?us-ascii?Q?791TqHaX0cI+jXiCTD3d27Wz8PVPSbPVODRlZu9wfy3G93gLPNoSRc+i2C3w?=
 =?us-ascii?Q?7tkfc4JEbn71d2C3wmKlQqYQLoT2VLXDQMUP7L7NlvVanb+S+CDKQqI8O+j0?=
 =?us-ascii?Q?Pdil25Hd7lARTHNpLZv8JBkI6BV9WiPK0YDRn0BuDOQ9DSrcfaOS0Cf9qdac?=
 =?us-ascii?Q?ei+pMzZ+Xn7ieFJ8xL7wX0av4iBOej0kY7pTY2PDoHEWvYx8kfpPu23PDCM9?=
 =?us-ascii?Q?C0fTyoHmyRv4vHegd0dzrJELgkDvG52VGmmUDOKiMwSzaSyGElvs76KyvJwo?=
 =?us-ascii?Q?toms+5s6lEpFw7kqBOca1Z9T4ntk9zmyDUe5ztHNduS4e6xtLEUTrfxgSseO?=
 =?us-ascii?Q?7EByTnFyj0EmdM4cQsrLXGTz4D3I7kRTRdpSkLest71Czb3QPsUgRCYSAaSW?=
 =?us-ascii?Q?PfjkQTJAPy3gfHyy5a123LIKe7RHuVwyNaxeIrJTzxiHsZyBmdnkcpuHWnhi?=
 =?us-ascii?Q?qSjMQcmwFlJ5gPbOYXQE+Kjgmm37CYbinjzxsYu44DccVJg6A8KKd9wDfxps?=
 =?us-ascii?Q?46CgIWeZNNp3O0XnGW3N5yDoqOh6ulTc7KHATzSBVT2ACca6UdBX0gtrH/zq?=
 =?us-ascii?Q?2wwVk53vksa8di8RlL/Fc2/7uXLvperf0cjS36FbR/40yaqC/zNZpDizwZ92?=
 =?us-ascii?Q?uSzm088u9Uu0xTGykGtolsGLb7HhUcFnKMq/5QvgpIA91qnYVsoaD/oGJKgy?=
 =?us-ascii?Q?VJeXYg4prqyL9eAHKrvjerk8uViZu48IzRLq8ApmUa6W8R79NsEchWawoot2?=
 =?us-ascii?Q?2ZGNpB+fRhleM0YhJFrROkwgwP8tT6jrTM0f62mYYEp3bp38UI+s5f0edMsG?=
 =?us-ascii?Q?RoyO4AaRcjv9rREM5SqFq0hZYhlvuZXSofR520vGv7NSMvcKvtm5nMEBrLDi?=
 =?us-ascii?Q?SFYMknUcoFU6NGx9cLviKb04aiLZC9kUtIKHD3zzYqI62NqZ62+/5X1K4XMI?=
 =?us-ascii?Q?xr0FdynqeGv5sH7jWw9ayFhhrJP1qdletHzz74Kv01JsqKhWxsEvE6FvmoZN?=
 =?us-ascii?Q?OestOkNZl5TRsM+ctWHPdssyGUx+sadGLG7mWRSpT2f9/Hj/bGKWD/sftcYm?=
 =?us-ascii?Q?/a+O+Av8FVU+cXK3fbGm1RROPx9hu1PaMZxcOpEt2Bg2kh3tdw2mgk9MWY3I?=
 =?us-ascii?Q?4hGy5RuRNAxpgldAkMC8U0ohRjB0e7TlYrOGLk7q1jxCSWMUO9BZvjVKhgCJ?=
 =?us-ascii?Q?7rEjqYt54Eh4zVkXdnVe5WSxC8wh8M+hZPSuc08v/hfl1cLFw3mxj8LL73/V?=
 =?us-ascii?Q?vDGH4vz+ozKK8+ndjwkrZMHRAwqlAwjJ5eIoBnOzAXFyaJ/W5lt22srvNBT/?=
 =?us-ascii?Q?ScSpRs8Y8eAFxwyS21W2WkGkGyaqdZepafpzkozvh7MlHisf?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a47903c6-6cb6-4e9f-1a41-08df5c77b11d
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:55:25.3944
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tiWMXA3hfEa1JXVOFd+vjLeu1Ya3NeHapB0SN4TJk4tkQCZLkPK/0eeHadG2KhC1gELqFslQ4bRZdgZfS9WwfQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR12MB9831
X-purgate-ID: tlsNG-42698a/1797537328-184CB9EA-A3167019/0/0
X-purgate-type: clean
X-purgate-size: 2183
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A re-calculation of EPT entries tells every vcpu of the domain that its
next misconfiguration exit may find nothing to do, because another vcpu
may have resolved the entry in the meantime.  The flag for that,
ept_spurious_misconfig, is in struct vmx_vcpu.

NPT has the same flag in struct hvm_vcpu, as p2m_spurious_recalc.  Use
that one for EPT too, and drop ept_spurious_misconfig.  Store true and
false in it rather than 1 and 0.

No functional change.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/include/asm/hvm/vmx/vmcs.h | 3 ---
 xen/arch/x86/mm/p2m-ept.c               | 6 +++---
 2 files changed, 3 insertions(+), 6 deletions(-)

diff --git a/xen/arch/x86/include/asm/hvm/vmx/vmcs.h b/xen/arch/x86/include/asm/hvm/vmx/vmcs.h
index 0bf97733cdb6..22dcc44b823d 100644
--- a/xen/arch/x86/include/asm/hvm/vmx/vmcs.h
+++ b/xen/arch/x86/include/asm/hvm/vmx/vmcs.h
@@ -151,9 +151,6 @@ struct vmx_vcpu {
     DECLARE_BITMAP(eoi_exit_bitmap, X86_IDT_VECTORS);
     struct pi_desc       pi_desc;
 
-    /* Do we need to tolerate a spurious EPT_MISCONFIG VM exit? */
-    bool                 ept_spurious_misconfig;
-
 #ifdef CONFIG_VMTRACE
     /* Processor Trace configured and enabled for the vcpu. */
     bool                 ipt_active;
diff --git a/xen/arch/x86/mm/p2m-ept.c b/xen/arch/x86/mm/p2m-ept.c
index f57e5cb9171f..beb6a13a4e33 100644
--- a/xen/arch/x86/mm/p2m-ept.c
+++ b/xen/arch/x86/mm/p2m-ept.c
@@ -773,7 +773,7 @@ static int cf_check resolve_misconfig(struct p2m_domain *p2m, unsigned long gfn)
         struct vcpu *v;
 
         for_each_vcpu ( p2m->domain, v )
-            v->arch.hvm.vmx.ept_spurious_misconfig = 1;
+            v->arch.hvm.p2m_spurious_recalc = true;
     }
 
     return rc;
@@ -791,9 +791,9 @@ bool ept_handle_misconfig(uint64_t gpa)
 
     p2m_lock(p2m);
 
-    spurious = curr->arch.hvm.vmx.ept_spurious_misconfig;
+    spurious = curr->arch.hvm.p2m_spurious_recalc;
     rc = resolve_misconfig(p2m, PFN_DOWN(gpa));
-    curr->arch.hvm.vmx.ept_spurious_misconfig = 0;
+    curr->arch.hvm.p2m_spurious_recalc = false;
 
     p2m_unlock(p2m);
 
-- 
2.56.1


