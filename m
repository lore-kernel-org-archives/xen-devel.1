Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D475606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:15:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=XWf5q/1X
Received: from list by lists.xenproject.org with outflank-mailman.1521017.1708571 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbaF0-0000lS-2l; Thu, 10 Dec 2026 09:15:06 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521017.1708571; Thu, 10 Dec 2026 09:15:06 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbaEz-0000kh-Tj; Thu, 10 Dec 2026 09:15:05 +0000
Received: by outflank-mailman (input) for mailman id 1521017;
 Thu, 10 Dec 2026 09:15:04 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ross.lagerwall@citrix.com>) id 1xbaEy-0000gX-96
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 09:15:04 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbaEx-0015ws-K5
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 10:15:03 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ross.lagerwall@citrix.com>)
 id 6b1a6d94-8faa-0a2a0a5109dd-0a2a4508a22a-10
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 10:15:03 +0100
Received: from [52.101.57.55]
 (helo=BN8PR05CU002.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ross.lagerwall@citrix.com>)
 id 6b1a6d96-f659-0a2a45080019-346539373348-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 10:15:03 +0100
Received: from DS0PR03MB8272.namprd03.prod.outlook.com (2603:10b6:8:28f::23)
 by PH0PR03MB7020.namprd03.prod.outlook.com (2603:10b6:510:160::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 09:15:00 +0000
Received: from DS0PR03MB8272.namprd03.prod.outlook.com
 ([fe80::2e63:9a7a:3701:7654]) by DS0PR03MB8272.namprd03.prod.outlook.com
 ([fe80::2e63:9a7a:3701:7654%7]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 09:15:00 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=citrix.com header.i="@citrix.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h2YnnHPGM32Ew+FYJTJG8sfC21lpnuoxNmWqpN3KXfvfiCA+cDRiOZcIrBAHLoBZR/36Qf3aKm3Wu6kiTqg8WdmDd2oOJPrNk0+Gd70MaJnFs4+/MblVBYYfmSaU7ZZSa2JfKuLjQDzatkBVdiIpmkedSZx7bZQj33AvykIrnioYsgmCJoGjoUjbMHhQfwPg/xYU53AwOnsPCUUbHL9aXVCkNfy4WbouLmyQsDe4COnLoZPG7hlCbPPRluro8HuGsRtSCllQ+AJH8NT4KEG1w5TlLT5OqwwSWyCS3xEyGx2s/5tG7en8q++39BzhQDUwOc0AC+lgSsygk4iXIMv9bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Wl1i+w94mHtNwJmBR55fSshNT2DGHNFSNZGqfVxaxDg=;
 b=NQogZkQeB0exu29uns8W0EdlyRjrF4n11r34ZuxMN5XbN/dK8ZbG+6skeQ3ULpdLX5DHs6qocw1kv3rEuT4ic8DBUtNElPho2MrEwdtJy91BLEUo+C2q851WK1O0GWjzIz0B04BPPSDbn+8VLwmcodBnPlr0OmTd1OFgu53He2egURdPeHe6+tZfubLb4hgPLXN2bLn6QlSuaHVEUpJ84nAVfkoz4/H/BbIdsshrGOlf13bbAq9b458BEpwMinE390bwRebp6lMX8/BnkTdrbkmOKnSWZbiU84ugfpktAO5hjbrg5DS9fnZWhpRQ8qNb+54cUX4T6P+4xfr/1ts46g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Wl1i+w94mHtNwJmBR55fSshNT2DGHNFSNZGqfVxaxDg=;
 b=XWf5q/1XqC+R8RQzsZzBaPjOMNTJ93yr3q7lV8HZ3h3MJTZGjEOJnP0tEtgwJxXTpzig9z+TmejOxmwKOjk3nhfy+hXI1hAwOGl64sBrl8u6b1HrUafOIc3b80n/xGzM7MCVbWNGd0Gm1jW4u25SgdA/ZAqVcNSwJyIAW3GksqU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Ross Lagerwall <ross.lagerwall@citrix.com>
To: xen-devel@lists.xenproject.org
Cc: Ross Lagerwall <ross.lagerwall@citrix.com>,
	Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Jason Andryuk <jason.andryuk@amd.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH v2 6/6] x86/nestedsvm: Handle CR8 accesses correctly
Date: Thu, 10 Dec 2026 09:14:27 +0000
Message-ID: <20261210091428.1754368-7-ross.lagerwall@citrix.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210091428.1754368-1-ross.lagerwall@citrix.com>
References: <20261210091428.1754368-1-ross.lagerwall@citrix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P123CA0320.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:197::19) To DS0PR03MB8272.namprd03.prod.outlook.com
 (2603:10b6:8:28f::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR03MB8272:EE_|PH0PR03MB7020:EE_
X-MS-Office365-Filtering-Correlation-Id: dd7a59cf-031b-4ab9-45ff-08df569e112d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|18002099003|56012099006|22082099003|261021121427099003|10067099003|261028144727099003|261026140227099003|261022105027099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	bXa6ETQ6JUq2g1RENooPF8kElobi2W+4SzCkZEKuUxsB1tY87g7u/a/yH6H+tnO+0PlaCYcSOWQd3hLJJ/WOAGT/6N4olzpxzNDIlOvdjkWYOrr5McpTW+UiyRJorjkVqO6aQlXSeUJK+wXfDW5EjOF95GV9hZHsP1449VNlx/ed8piY0CziPTAPTIZ17kd6m9PzUxq2qycAGH3lX9pyDHRXHtTIf+3CB7p5x6lp89vAXGSsekdfpvY8+o21arpuS7RlhvTRC7FWleIAA0hH23S0SaXCaNa3ZemK290GO9C3Ol1WoSROBIaJ+QewDKeEt4Q49n3BlOqqlY1k4BzSK1Y0kYFRHbPNUNyljsjTI064/G4XJGu9Bxz2VwQZwZbc9lXBLc8NV3Hd0CqF3VuDisNlvaV4BRyIWf0nMX6FqSJSR5joyeIwZyZyJg8fgVjAcNvjTesor0Ks1NLhBPTmp22z22rJNZ5CWILQUGA0g9CqPLL8GWaZQ7+m0jPhVyREzfhl6VG2JGXMrUmiSyHyQkZA+S8YThS+mZEfUYOD8E6+AAZzp23UjhtciZF7tE1gfuzg8J0avTfjfrkpAm2Whg2+BOWfLJfU323iP4uuaYJuxzTPeGEjIDIg+5Hca5OikTNm3wcx06orlRJohq9ovVjQSeerZAkH0rDF/HjaE2Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR03MB8272.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(18002099003)(56012099006)(22082099003)(261021121427099003)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?2xK+aAsIsDsUklX7AlqoBvvxGtpXCxR5O5kNWtFZYIgI46FQGwnjiYhP4Le3?=
 =?us-ascii?Q?CC1zH90oEYyTo2oPhGQkP41JbZAPdtM8ti4sKXopxl9k0tps/IIeVZBmwix8?=
 =?us-ascii?Q?eQp3h63tgn6nzljir3pf8x9n0cUoi5y2rw52UAMZYGUH92iGvEq0UPum7V5h?=
 =?us-ascii?Q?xObMchAGGLPXPVAPJKw2H1GmfXKftJ3kqPKhZV7xjYwc5YtuiKYC6WDvYnIX?=
 =?us-ascii?Q?/oT+bIyuHh2qt0PeF9AP+jR8Xej3vxLl4UyGEjC693EqJ8gXUMB5XTqc1ZMs?=
 =?us-ascii?Q?5Ny/ugku7zV3ERolK6nt+WmAOg03yJ1VBXS2dzxwpaKNaaPzukvTy6JmL87u?=
 =?us-ascii?Q?qACzpA1PP95yPO6L2+3vksfRFLaSQwxyMFuuv8kC36KXi/UcLutov0UDsZd1?=
 =?us-ascii?Q?0KjvR+79qB2J8X3Dn8vrSz6Tk2YlQpqtPrATi7to+Frcv6DhIQF8mTCxUW5Z?=
 =?us-ascii?Q?3WQUkrOLUh0gHKX/QHt1NejsJbTIZhLX3hL6Lq9LojATXnW0Ws2aZzo9U9mH?=
 =?us-ascii?Q?2VBcvVnW872zeuY1ANx+y6EePX4+t/qpJypzhL8ShJ0SBjcGTZ0vv7Q4gtdM?=
 =?us-ascii?Q?gKv3hAJjMoRv6tcj7VmmJPkSVQej2ESypsxYzZDko3m2MvpXGjm9Us1ZR17H?=
 =?us-ascii?Q?VifrnxT5bE1Jpqhev9BwvrmBwpy0TKz4l1xKZcC8fd7YVl2kGMbdFAS5fgZu?=
 =?us-ascii?Q?wJEjbjodAHe6N2XW7EgepV00pX1Ot1+SX9YVRZYt7uHuTV1uhD5+EDTIQFSI?=
 =?us-ascii?Q?0ZQHgu2zMWEPXqayAFIKndL+Zn1EVgKeKCuekmiiDPT+ed5p4Lw7aJykp296?=
 =?us-ascii?Q?TJ45Jmi5NvegX4E3LU/jBw1W4ekWqxYdOY1rD5z9duA1kpKOJ8HU/NEEcXaD?=
 =?us-ascii?Q?B5soOvx+s2lY++uEy03zo+A7ssLvOpxmJmRUCG/guZ/p96NuyTQHqCOsbpTA?=
 =?us-ascii?Q?mtDNU+qEuTthpyb116C8zkoEWD8GP+Ye64KQdg6Wzg6RsvE1klxa+liWXkFR?=
 =?us-ascii?Q?Q+L6qkNklCuDJiHr/MsE71/I/t21cdv8uXnohkZyJJ6GTudV366ZRU+6YfSb?=
 =?us-ascii?Q?QD8N9yC84uraLh5o9QcUiSeUuuk2yezJfxCAygwAKQhw8k/I4lOW0A5vlKdM?=
 =?us-ascii?Q?HSzUl6+/gMiyTst3AWQ5ncO+oAJog9yzfA7Bfi2kkCZTOiWAOHdKdvjPbYf4?=
 =?us-ascii?Q?7tBK9feusE2JyMAG5LG9O110C9o6WyAH38AyzfJ3rH09OPO5X80H9v962lRn?=
 =?us-ascii?Q?Jmw01xX2m3zxbT8/I7vjgOkULcsyPIewZ/UezHvPXb0TrDqzKUVOwBh6Pcq1?=
 =?us-ascii?Q?nptLyFC4TofgfZwbqSMta7DgrIRTIs1RbKt/I0gOfQYH++8y0rMZ3yCJkMyS?=
 =?us-ascii?Q?/flmMGJz85uIt4P0YaIUEcXtUiu9sPoLf6+Yvu8E2aylcFxwtjP/mqZL1Cbs?=
 =?us-ascii?Q?po3EwcLVImQileaQCFHuaqZtsXGV64SI4h9sykHlMSaM8TRCiRirO4Wt98wj?=
 =?us-ascii?Q?zNPItaRxx66TQo5IV0Z82gvXIitvE6BcBbWiIn7mxg36HCP9SqmSQBnnKpQu?=
 =?us-ascii?Q?4hzRWkghmJqbQoE27hx/jABWqe3+k2FUv/SGxd+FprU+G8KEjWTgF5+CB43J?=
 =?us-ascii?Q?8N+eNyqoD8AhawBBbh0n00ekAySfAXcR9GOn6rQAI836eWfk+NszukfhZ3x8?=
 =?us-ascii?Q?kZELJBUP3qrfv5FdxCD4gwE1Fvq7eumSupCnVHavupec4At1Vm9uHhdk2eKT?=
 =?us-ascii?Q?u7ZLMFPZW1mxu7JoZGEiS70WkPEsMaA=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dd7a59cf-031b-4ab9-45ff-08df569e112d
X-MS-Exchange-CrossTenant-AuthSource: DS0PR03MB8272.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:15:00.3539
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: x3bIbgHHA2PEGsJJe7jhXh9wE0mmdOTJre0UWW09BueWTLmFRxGlMo3U6s0vN4jIg9ecGZTk8jjWAALHZu+CHwAgYH5zOpp/X/xM3w5I9JQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB7020
X-purgate-ID: tlsNG-c1860d/1796894103-CCB7187B-B50348C7/0/0
X-purgate-type: clean
X-purgate-size: 3078
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When V_INTR_MASKING=1, reads return the value in guest CR8 and writes
only affect the value in the guest CR8 so handle this correctly when
these operations are emulated.

When V_INTR_MASKING=0, reads return the value in the APIC TPR and writes
update the value in the APIC TPR and the V_TPR.

To implement this for Nested SVM, intercept reads and writes of CR8 when
V_INTR_MASKING=0. For reads, simply return the value in Xen's emulated
APIC. For writes, update the value in the emulated APIC as well as
VMCB(0-1)'s V_TPR and VMCB(0-2)'s V_TPR. The overhead from intercepting
CR8 is acceptable since it is necessary to be correct and it is unlikely
that V_INTR_MASKING=0 is ever used.

Signed-off-by: Ross Lagerwall <ross.lagerwall@citrix.com>
---
 xen/arch/x86/hvm/svm/nestedsvm.c |  3 +++
 xen/arch/x86/hvm/svm/svm.c       | 26 ++++++++++++++++++++++++++
 2 files changed, 29 insertions(+)

diff --git a/xen/arch/x86/hvm/svm/nestedsvm.c b/xen/arch/x86/hvm/svm/nestedsvm.c
index b2166fc59470..b56d7483e749 100644
--- a/xen/arch/x86/hvm/svm/nestedsvm.c
+++ b/xen/arch/x86/hvm/svm/nestedsvm.c
@@ -392,6 +392,9 @@ static int nsvm_vmcb_prepare4vmrun(struct vcpu *v, struct cpu_user_regs *regs)
 
     n2vmcb->_cr_intercepts =
         n1vmcb->_cr_intercepts | ns_vmcb->_cr_intercepts;
+    if ( !svm->ns_hostflags.vintrmask )
+        n2vmcb->_cr_intercepts |=
+            CR_INTERCEPT_CR8_READ | CR_INTERCEPT_CR8_WRITE;
     n2vmcb->_dr_intercepts =
         n1vmcb->_dr_intercepts | ns_vmcb->_dr_intercepts;
     n2vmcb->_exception_intercepts =
diff --git a/xen/arch/x86/hvm/svm/svm.c b/xen/arch/x86/hvm/svm/svm.c
index 894286d54010..50db60058582 100644
--- a/xen/arch/x86/hvm/svm/svm.c
+++ b/xen/arch/x86/hvm/svm/svm.c
@@ -193,6 +193,17 @@ static void cf_check svm_update_guest_cr(
 
 static unsigned int cf_check svm_get_guest_cr8(const struct vcpu *v)
 {
+    const struct nestedsvm *svm = &vcpu_nestedsvm(v);
+
+    if ( nestedhvm_vcpu_in_guestmode(v) && svm->ns_hostflags.vintrmask )
+    {
+        struct vmcb *vmcb = v->arch.hvm.svm.vmcb;
+        vintr_t intr;
+
+        intr = vmcb_get_vintr(vmcb);
+        return intr.tpr & 0xf;
+    }
+
     return (vlapic_get_reg(vcpu_vlapic(v), APIC_TASKPRI) & 0xf0) >> 4;
 }
 
@@ -200,6 +211,21 @@ static void cf_check svm_set_guest_cr8(struct vcpu *v, unsigned int val)
 {
     struct vlapic *vlapic = vcpu_vlapic(v);
 
+    if ( nestedhvm_vcpu_in_guestmode(v) )
+    {
+        /* Reflect CR8 change in L2 */
+        struct nestedsvm *svm = &vcpu_nestedsvm(v);
+        struct vmcb *vmcb = v->arch.hvm.svm.vmcb;
+        vintr_t intr = vmcb_get_vintr(vmcb);
+
+        intr.tpr = val;
+        vmcb_set_vintr(vmcb, intr);
+
+        /* L2 CR8 writes only change the APIC TPR if V_INTR_MASKING = 0 */
+        if ( svm->ns_hostflags.vintrmask )
+            return;
+    }
+
     if ( (vlapic_get_reg(vlapic, APIC_TASKPRI) & 0xf0) !=
          ((val & 0x0f) << 4) )
         vlapic_set_reg(vlapic, APIC_TASKPRI, (val & 0x0f) << 4);
-- 
2.56.0


