Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6219606A320
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:36:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=igG4qG5e
Received: from list by lists.xenproject.org with outflank-mailman.1507431.1700426 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXwru-0004i8-W9; Mon, 30 Nov 2026 08:36:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507431.1700426; Mon, 30 Nov 2026 08:36:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXwru-0004i1-TO; Mon, 30 Nov 2026 08:36:14 +0000
Received: by outflank-mailman (input) for mailman id 1507431;
 Mon, 30 Nov 2026 08:36:13 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <chunjie.zhu@citrix.com>) id 1xXwrt-0004hv-6z
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 08:36:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXwrs-009b6l-JU
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 09:36:12 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b0d3579-bab6-0a2a0a5309dd-0a2a45058c06-8
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 09:36:12 +0100
Received: from [40.93.198.47]
 (helo=CY7PR03CU001.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b0d357a-4cb1-0a2a45050019-285dc62f365e-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 09:36:12 +0100
Received: from DSWPR03MB989140.namprd03.prod.outlook.com (2603:10b6:8:362::8)
 by DM4PR03MB6126.namprd03.prod.outlook.com (2603:10b6:5:395::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 08:36:08 +0000
Received: from DSWPR03MB989140.namprd03.prod.outlook.com
 ([fe80::ffb:8708:b9c5:4f81]) by DSWPR03MB989140.namprd03.prod.outlook.com
 ([fe80::ffb:8708:b9c5:4f81%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 08:36:08 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=citrix.com header.i="@citrix.com" header.h="From:Date:Subject:Message-Id:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Bq0Ox32v+I5XbgoXYcpuo4xUrpOo1umLN8cCRtJ5tDqeSPAhKD6gE4pcwUSxyKup4EQ6OCtRvs8lPFHtbVIS3LR2JfYbDrxYjeUme7u+1I/9tFXr4RFWoFSeR7GWlMZTfiz0s3C9rMDXKJMKA2lkArMu38mBM4PXgPUKf2X+8PxK/Ohg2g9gQ3sDfIc7dZWbMaujb1EP1GxYu1NmD5PlpHdr9Zt12xmXgud7kSnRPyAevcBsrZpJU/4fRoqyy10wmvk+Ri3MoboNduJ23EWB54TjSedAcpl1JqDwGXsF50VBwTMyA3KNapPhZFUavvGK++0R3XPtCoHWCNwsfx2ZDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wfm14gBgBFPmaOoKKPF3qFHuwKSlBme6eTt6HNXyoZE=;
 b=UiIqH4ZxvaK7JqAmEdct4yZmiY3kcEJw7qTuA63HtXk9o1mLFjCrtX7UWP+ZG+ttsBtmAolrPh5czH6/caZP4oL49cZu09hQs0qxJfxV9N0v8/56Xx7vX1Me14kDyGHlGtzIRYMOW14nVXnQw4+thGvNToM8vAHmzbPeKGIWGib7IvKxT6Be1Oy+XfeKDHas2QT6lsAdlXT5g2YC6DwdNa3E4qR78/68fx9fgROrtWrj+zr1BdWsX0Yu599OL73PaDbbZs1d6uytaFMw5bjsMTVGavMn29KvLBiQHK3AW+LTu0Q52inhI1bhlUQey5I62JyLTd4SQze44tZBuNQlyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wfm14gBgBFPmaOoKKPF3qFHuwKSlBme6eTt6HNXyoZE=;
 b=igG4qG5e1EP68pETkgTkIqR9YRzwKd9/JbFjlFcrLBC2nolzH15bTCINOybtqMbWoErVgdPVFS8w5jBZDQxQkG3lKegXoKoRddDpAV4QZrpdPfPBCn+KJU/mhUOufsmxANo0Ev+HiDMo06QKO8fkgBx4PaJqZVyzCbwLudQkvb8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: chunjie.zhu@citrix.com
To: xen-devel@lists.xenproject.org
Cc: jbeulich@suse.com,
	andrew.cooper3@citrix.com,
	roger@xenproject.org,
	teddy.astie@vates.tech,
	paul@xen.org,
	Chunjie Zhu <chunjie.zhu@citrix.com>
Subject: [PATCH] x86/nested-vmx: Report capabilities required by Hyper-V as L1
Date: Mon, 30 Nov 2026 16:35:56 +0800
Message-Id: <20261130083556.25391-1-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: JN3P275CA0102.ZAFP275.PROD.OUTLOOK.COM (2603:1086:0:cf::13)
 To DSWPR03MB989140.namprd03.prod.outlook.com (2603:10b6:8:362::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSWPR03MB989140:EE_|DM4PR03MB6126:EE_
X-MS-Office365-Filtering-Correlation-Id: b5c68809-b491-471d-647c-08df4ebcfb64
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10067099003|56012099006|11063799006|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|261028144727099003|261102123227099003|18002099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	efheotV7arB9h5oDaqqK3p3AvqUPk5rqp56H7kucALQ8OA4UcPEaPCrPMve66MYm+lyRNA2O58tW/gns3g1ARlqvdUolVMG8AE1ttNkMlIJGMrGkaz4Rqn+e+6vPMN7Ah+3NN8CHasf4ohwCMChEPVCGQw1FNy0tkmdfpAUkmq5gNnLKi64U/nQb38zH4hnzqovzekL7buYWh9ktGmiLgQ84KIFHtMDzOEaOPSBbrr8lRcIs1stvAaQAyijVBHfdXIk/ZwtXHWyafzbTiCxRAQOBNNAAGge8RMI8pFVYFTFuRfYCG3yY4x1ePREI2CxwthcOZeZiGo7bkk0GucGYCrXk0p3MEScgnu+0j+gIl6OuAfuPWLdUtwnz7RBWn2VUryYeXlcSAhssTVzEoL+oKYjpQACT2FcT5oD2JYSi+fU76QJDq2VH2sruLFthM3/nlHdLLxtKESHqFkIng6gk1P6DSbpbMxaqCU5lxlnCIAmOBoV6Z3HDAhdrZfwDSYb7Qc1rjfEzUcvLkhd2X0C3MZ3uW9xpQDh8SD0B5ERe+eoWfAxnQ96iOTcJvBun/izaNiKEV3ChDDUtqC7AUX9HYLdVzAb39p7/xkX+c2sMPR9t8TDxPsK9YDLPKXOGJe+ODcWc3JOEKEIuD3o051u1x1bb6/3lk43lm+yJ8h9z/6I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSWPR03MB989140.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(56012099006)(11063799006)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(261028144727099003)(261102123227099003)(18002099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?bzO3lNLomUMnesCrP87CXO1YNqo0228Akoouqfx7B0bgC7aM77AGnx7MpdFx?=
 =?us-ascii?Q?xGiJaLnhWwEevzCHoS+I9UuG9EJQcEkBXiy+Ppb/L08Jvljrn6g82vEszu/A?=
 =?us-ascii?Q?/JfPPBTKZKf04TumI1KKqjACV+1LCIvlgSlH1InxVK3dJma+Wm19Af/LSUBb?=
 =?us-ascii?Q?5uIS7Ch3gkxwGn/Fgi/aAEDZ5D2WtY+EsQeU29Eu+iVoV06dR+VqrdqH+v8I?=
 =?us-ascii?Q?CXKgt9iDmgYuaXSv2ao11CK8sqF6BZzowwOpQFU2ZMUBR2Y0TAW7kPAb0xpl?=
 =?us-ascii?Q?WaQDVWBgz7ZfUNW686i1fA+At2iIK8eS638Qc3zR7AOzeqeuzXcV3Dp0/T3R?=
 =?us-ascii?Q?6pSK8KXjpZ3YLQSTQmSdLMr9QMCUIVWgm7cg1IbonD5awEDMshe4QI3aWWs8?=
 =?us-ascii?Q?rHqZttej5JFmTIYph9ih5S++XVpAkcLC5cHCosDPAwYBYQVliE2pilyQ6fEa?=
 =?us-ascii?Q?jpn5CgqcDzhX59Pv2hnumU6aBP2jKvs8qffSpA17vYrVV+HR+g+KpyBWJcKH?=
 =?us-ascii?Q?Z0WRSlTs+osB9ut2hB355/7QvkZ3SQPLphUGgywa5Tz1Aa8nrB+coiNikXbl?=
 =?us-ascii?Q?I0mMLdNPHnykh5kxzojvH+1OFThAZlCjvaMBAsH6gRxiPjQB5Vuo6nXfLFRM?=
 =?us-ascii?Q?AsYyJWhFEish3TsFKhznYcHS+D2yNGp9MY0ztTqbwJ6wxxo/vbcgB2uEbsy4?=
 =?us-ascii?Q?gMDiaaNCkB7tFWVugak1JZL6aUtwBFByt9gN2/gVrtY4rIA8jgBMuilBQJO2?=
 =?us-ascii?Q?gRCTnOvPxF0hlaHW81zipPmIdVF05Odu55CSH3aCkoQwAHGDqE21d66ZNWej?=
 =?us-ascii?Q?cLpdQQdIKrTZse0hQN/JDNZLYGiRIRN+EThdyWUZNtoeVMGbx6jAv6G76qIQ?=
 =?us-ascii?Q?QUt57vz2psXEH56T0nbkKSLvk7ve03g0/m1/sw6D+Oa4Q42bXFaZB2AS05wp?=
 =?us-ascii?Q?IyBo2U9k0Nla5OONZGr3/nsyo0sMi/8AZqbiR6YdJkyHzmKTPusA1EeSlPdB?=
 =?us-ascii?Q?vX+OUtDX8lnc+1GzeEM7Tklc9JiuxxjmOZrmKF4sPQ56jgBL6QMyf6jj5Mv8?=
 =?us-ascii?Q?2EnmjZZwYn7rFgLblyhU0NMUo0bg6UvlmrWPBjPPP29H2+YdlOEEibavJq6z?=
 =?us-ascii?Q?piewvc5KYanhUkOhSfjF0nsjNq99Q1tGM48qXbPsXgxZZTUWgZgx+XA+TrJ4?=
 =?us-ascii?Q?KmET3vPAptnlBlPK70v72mIPiiRruDIxiqdJqm4uZzpRf5mZOhFSwL4hKz6b?=
 =?us-ascii?Q?pJPecyN2+TYFH8BeuAx5pRAzd4NjTi4QVwPpMkEQzPgeMkKTWx5qX8RE5sFP?=
 =?us-ascii?Q?JjflUn58UcggBsxK3VhRADlm7tDvX2sxVLQJVmXqKC92wrNmZbvT4tbCLnTm?=
 =?us-ascii?Q?DxPT/1CsrU1Ctd0xzmJtcR+xqeHFAIci8Jw+WucVFntxNX+7h74nSpnEGMJD?=
 =?us-ascii?Q?K4hdT4J2lANGqYKX8NiGds3vT/Zezf2RD22o7pK9keIDWow2XYyPkV0TIs2X?=
 =?us-ascii?Q?l01YujdhQl7iqfDO3FdU2votr2Twf5jZ63CKg2BeUrOrQQJMoWBkQzGWZY3f?=
 =?us-ascii?Q?55LxxG4Rfdu4FS9IPZid8RAlS/rUFMs7HlnmPmtL7eKjjDqo+S3QkTSwPr3K?=
 =?us-ascii?Q?r2S5hkUtpSgw0Q4V7cs++C87mK2byPHrK/RzZVL3fqkyBhxi/mDXZ9mZ/zfD?=
 =?us-ascii?Q?Pa0HvsYlTV4lLWpARkbXh+c0VGgaHySZqXy0nTLUAQDZeTSR/qKDlmF6qT8P?=
 =?us-ascii?Q?MXNJvohHug=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b5c68809-b491-471d-647c-08df4ebcfb64
X-MS-Exchange-CrossTenant-AuthSource: DSWPR03MB989140.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:36:08.9141
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: enYGltVn9Ck6hZPfYVvgZ/ASgH4IHcGbKkCm3qrTvd7PhYKJcUMXZxwIdueED9FGCI+An4x+qiVWCLKcWsRoHw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR03MB6126
X-purgate-ID: tlsNG-c201ff/1796027772-F429B2A1-8504C407/0/0
X-purgate-type: clean
X-purgate-size: 9463
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chunjie Zhu <chunjie.zhu@citrix.com>

Hyper-V validates the VMX capability MSRs and CPUID of its host before
launching, and aborts when they are not consistent or lack features it
expects.  Adjust what nested VMX reports to an L1 guest:

    * VMX_BASIC: always report a 4k VMCS region and clear dual-monitor
      treatment, not only when VMCS shadowing is unavailable.
    * Secondary controls: advertise RDTSCP, WBINVD exiting and INVPCID, and
      forward WBINVD exits to L1 when it requests them.
    * TRUE_EXIT/ENTRY_CTLS: treat SAVE_DEBUG_CNTRLS as a free control
      rather than default1.
    * CR0_FIXED0: require CR0.NE in VMX operation.
    * MISC: advertise HLT and wait-for-SIPI activity states.
    * CPUID: report ARAT in leaf 6.
    * MCG_CAP: report MCG_CTL_P and MCG_SER_P to nested VMX guests.
    * Viridian: do not offer APIC register virtualisation or APIC
      virtualisation to a nested VMX guest.

Signed-off-by: Chunjie Zhu <chunjie.zhu@citrix.com>
Assisted-by: Claude:claude-sonnet-5
---
 xen/arch/x86/cpu/mcheck/vmce.c       | 14 ++++++--
 xen/arch/x86/cpuid.c                 |  5 +++
 xen/arch/x86/hvm/viridian/viridian.c |  7 ++--
 xen/arch/x86/hvm/vmx/vvmx.c          | 49 +++++++++++++++++++++-------
 4 files changed, 60 insertions(+), 15 deletions(-)

diff --git a/xen/arch/x86/cpu/mcheck/vmce.c b/xen/arch/x86/cpu/mcheck/vmce.c
index 2b7ec6737d20..77f5ff5ff729 100644
--- a/xen/arch/x86/cpu/mcheck/vmce.c
+++ b/xen/arch/x86/cpu/mcheck/vmce.c
@@ -14,6 +14,7 @@
 #include <xen/delay.h>
 #include <xen/smp.h>
 #include <xen/mm.h>
+#include <asm/hvm/nestedhvm.h>
 #include <asm/hvm/save.h>
 #include <asm/processor.h>
 #include <public/hvm/params.h>
@@ -40,6 +41,15 @@
 
 #define AMD_GUEST_MCG_CAP GUEST_MC_BANK_NUM
 
+static uint64_t guest_mcg_cap(const struct vcpu *v)
+{
+    if ( nestedhvm_enabled(v->domain) && v->domain->arch.cpuid->basic.vmx )
+        return (v->arch.vmce.mcg_cap & MCG_CAP_COUNT) |
+               MCG_CTL_P | MCG_SER_P;
+
+    return v->arch.vmce.mcg_cap;
+}
+
 void vmce_init_vcpu(struct vcpu *v)
 {
     int i;
@@ -187,12 +197,12 @@ int vmce_rdmsr(uint32_t msr, uint64_t *val)
         break;
 
     case MSR_IA32_MCG_CAP:
-        *val = cur->arch.vmce.mcg_cap;
+        *val = guest_mcg_cap(cur);
         mce_printk(MCE_VERBOSE, "MCE: %pv: rd MCG_CAP %#"PRIx64"\n", cur, *val);
         break;
 
     case MSR_IA32_MCG_CTL:
-        if ( cur->arch.vmce.mcg_cap & MCG_CTL_P )
+        if ( guest_mcg_cap(cur) & MCG_CTL_P )
             *val = ~0ULL;
         mce_printk(MCE_VERBOSE, "MCE: %pv: rd MCG_CTL %#"PRIx64"\n", cur, *val);
         break;
diff --git a/xen/arch/x86/cpuid.c b/xen/arch/x86/cpuid.c
index a9aeb2d268ad..7e4d39a82d1c 100644
--- a/xen/arch/x86/cpuid.c
+++ b/xen/arch/x86/cpuid.c
@@ -274,6 +274,11 @@ void guest_cpuid(const struct vcpu *v, uint32_t leaf,
     {
         const struct cpu_user_regs *regs;
 
+    case 0x6:
+        if ( is_hvm_domain(d) && nestedhvm_enabled(d) && p->basic.vmx )
+            res->a |= 1u << 2; /* ARAT */
+        break;
+
     case 0x1:
         /* TODO: Rework topology logic. */
         res->b &= 0x00ffffffu;
diff --git a/xen/arch/x86/hvm/viridian/viridian.c b/xen/arch/x86/hvm/viridian/viridian.c
index 90be5842b995..bb80c7ac4ccf 100644
--- a/xen/arch/x86/hvm/viridian/viridian.c
+++ b/xen/arch/x86/hvm/viridian/viridian.c
@@ -13,6 +13,7 @@
 #include <xen/param.h>
 #include <xen/softirq.h>
 #include <asm/guest/hyperv-tlfs.h>
+#include <asm/hvm/nestedhvm.h>
 #include <asm/paging.h>
 #include <asm/p2m.h>
 #include <asm/apic.h>
@@ -115,6 +116,7 @@ void cpuid_viridian_leaves(const struct vcpu *v, uint32_t leaf,
 {
     const struct domain *d = v->domain;
     const struct viridian_domain *vd = d->arch.hvm.viridian;
+    const bool nested_vmx = nestedhvm_enabled(d) && d->arch.cpuid->basic.vmx;
 
     ASSERT(is_viridian_domain(d));
     ASSERT(leaf >= 0x40000000 && leaf < 0x40000100);
@@ -199,7 +201,7 @@ void cpuid_viridian_leaves(const struct vcpu *v, uint32_t leaf,
         res->a = CPUID4A_RELAX_TIMER_INT;
         if ( viridian_feature_mask(d) & HVMPV_hcall_remote_tlb_flush )
             res->a |= CPUID4A_HCALL_REMOTE_TLB_FLUSH;
-        if ( !cpu_has_vmx_apic_reg_virt )
+        if ( nested_vmx || !cpu_has_vmx_apic_reg_virt )
             res->a |= CPUID4A_MSR_BASED_APIC;
         if ( viridian_feature_mask(d) & HVMPV_hcall_ipi )
             res->a |= CPUID4A_SYNTHETIC_CLUSTER_IPI;
@@ -239,7 +241,7 @@ void cpuid_viridian_leaves(const struct vcpu *v, uint32_t leaf,
 
     case 6:
         /* Detected and in use hardware features. */
-        if ( cpu_has_vmx_virtualize_apic_accesses )
+        if ( !nested_vmx && cpu_has_vmx_virtualize_apic_accesses )
             res->a |= CPUID6A_APIC_OVERLAY;
         if ( cpu_has_vmx_msr_bitmap || (read_efer() & EFER_SVME) )
             res->a |= CPUID6A_MSR_BITMAPS;
@@ -452,6 +454,7 @@ int guest_rdmsr_viridian(const struct vcpu *v, uint32_t idx, uint64_t *val)
         };
 
         *val = ctl.AsUINT64;
+
         break;
     }
 
diff --git a/xen/arch/x86/hvm/vmx/vvmx.c b/xen/arch/x86/hvm/vmx/vvmx.c
index 29e48387a110..51d823f324d9 100644
--- a/xen/arch/x86/hvm/vmx/vvmx.c
+++ b/xen/arch/x86/hvm/vmx/vvmx.c
@@ -2217,12 +2217,8 @@ int nvmx_msr_read_intercept(unsigned int msr, u64 *msr_content)
                (vmcs->revision_id & 0x7fffffff);
         unmap_domain_page(vmcs);
 
-        if ( !cpu_has_vmx_vmcs_shadowing )
-        {
-            /* Report vmcs_region_size as 4096 */
-            data &= ~VMX_BASIC_VMCS_SIZE_MASK;
-            data |= 1ULL << 44;
-        }
+        data &= ~(VMX_BASIC_VMCS_SIZE_MASK | VMX_BASIC_DUAL_MONITOR);
+        data |= 1ULL << 44; /* Report vmcs_region_size as 4096. */
 
         break;
     }
@@ -2273,13 +2269,19 @@ int nvmx_msr_read_intercept(unsigned int msr, u64 *msr_content)
         /* 1-settings */
         data = SECONDARY_EXEC_DESCRIPTOR_TABLE_EXITING |
                SECONDARY_EXEC_VIRTUALIZE_APIC_ACCESSES |
+               SECONDARY_EXEC_ENABLE_RDTSCP |
+               SECONDARY_EXEC_WBINVD_EXITING |
                SECONDARY_EXEC_ENABLE_VPID |
+               SECONDARY_EXEC_ENABLE_INVPCID |
                SECONDARY_EXEC_UNRESTRICTED_GUEST |
                SECONDARY_EXEC_ENABLE_EPT;
         data = gen_vmx_msr(data, 0, host_data);
         break;
     case MSR_IA32_VMX_EXIT_CTLS:
     case MSR_IA32_VMX_TRUE_EXIT_CTLS:
+    {
+        u32 default1_bits = VMX_EXIT_CTLS_DEFAULT1;
+
         /* 1-settings */
         data = VM_EXIT_ACK_INTR_ON_EXIT |
                VM_EXIT_IA32E_MODE |
@@ -2289,25 +2291,44 @@ int nvmx_msr_read_intercept(unsigned int msr, u64 *msr_content)
                VM_EXIT_SAVE_GUEST_EFER |
                VM_EXIT_LOAD_HOST_EFER |
                VM_EXIT_LOAD_PERF_GLOBAL_CTRL;
-        data = gen_vmx_msr(data, VMX_EXIT_CTLS_DEFAULT1, host_data);
+
+        if ( msr == MSR_IA32_VMX_TRUE_EXIT_CTLS )
+        {
+            default1_bits &= ~VM_EXIT_SAVE_DEBUG_CNTRLS;
+            data |= VM_EXIT_SAVE_DEBUG_CNTRLS;
+        }
+
+        data = gen_vmx_msr(data, default1_bits, host_data);
         break;
+    }
     case MSR_IA32_VMX_ENTRY_CTLS:
     case MSR_IA32_VMX_TRUE_ENTRY_CTLS:
+    {
+        u32 default1_bits = VMX_ENTRY_CTLS_DEFAULT1;
+
         /* 1-settings */
         data = VM_ENTRY_LOAD_GUEST_PAT |
                VM_ENTRY_LOAD_GUEST_EFER |
                VM_ENTRY_LOAD_PERF_GLOBAL_CTRL |
                VM_ENTRY_IA32E_MODE;
-        data = gen_vmx_msr(data, VMX_ENTRY_CTLS_DEFAULT1, host_data);
+
+        if ( msr == MSR_IA32_VMX_TRUE_ENTRY_CTLS )
+        {
+            default1_bits &= ~VM_EXIT_SAVE_DEBUG_CNTRLS;
+            data |= VM_EXIT_SAVE_DEBUG_CNTRLS;
+        }
+
+        data = gen_vmx_msr(data, default1_bits, host_data);
         break;
+    }
 
     case MSR_IA32_VMX_VMCS_ENUM:
         /* The max index of VVMCS encoding is 0x1f. */
         data = 0x1f << 1;
         break;
     case MSR_IA32_VMX_CR0_FIXED0:
-        /* PG, PE bits must be 1 in VMX operation */
-        data = X86_CR0_PE | X86_CR0_PG;
+        /* PG, PE and NE bits must be 1 in VMX operation. */
+        data = X86_CR0_PE | X86_CR0_PG | X86_CR0_NE;
         break;
     case MSR_IA32_VMX_CR0_FIXED1:
         /* allow 0-settings for all bits */
@@ -2321,8 +2342,9 @@ int nvmx_msr_read_intercept(unsigned int msr, u64 *msr_content)
         data = hvm_cr4_guest_valid_bits(d);
         break;
     case MSR_IA32_VMX_MISC:
-        /* Do not support CR3-targets or activity states. */
+        /* Do not support CR3-targets. */
         data = host_data & ~(VMX_MISC_CR3_TARGET | VMX_MISC_ACTIVITY_MASK);
+        data |= (1u << 6) | (1u << 8); /* HLT and wait-for-SIPI. */
         break;
     case MSR_IA32_VMX_EPT_VPID_CAP:
         data = nept_get_ept_vpid_cap();
@@ -2472,6 +2494,11 @@ int nvmx_n2_vmexit_handler(struct cpu_user_regs *regs,
         break;
     }
     case EXIT_REASON_WBINVD:
+        if ( get_vvmcs(v, SECONDARY_VM_EXEC_CONTROL) &
+             SECONDARY_EXEC_WBINVD_EXITING )
+            nvcpu->nv_vmexit_pending = 1;
+        break;
+
     case EXIT_REASON_EPT_VIOLATION:
     case EXIT_REASON_EPT_MISCONFIG:
     case EXIT_REASON_EXTERNAL_INTERRUPT:
-- 
2.34.1


