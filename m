Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9690606A329
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=YSRp/gPY
Received: from list by lists.xenproject.org with outflank-mailman.1521006.1708543 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbaEo-00086j-1O; Thu, 10 Dec 2026 09:14:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521006.1708543; Thu, 10 Dec 2026 09:14:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbaEn-00086a-UP; Thu, 10 Dec 2026 09:14:53 +0000
Received: by outflank-mailman (input) for mailman id 1521006;
 Thu, 10 Dec 2026 09:14:52 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ross.lagerwall@citrix.com>) id 1xbaEm-00083q-6T
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 09:14:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbaEl-0015nv-JI
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 10:14:51 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ross.lagerwall@citrix.com>)
 id 6b1a6d89-bab6-0a2a0a5309dd-0a2a450ad63c-8
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 10:14:51 +0100
Received: from [40.107.200.57]
 (helo=CH5PR02CU005.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ross.lagerwall@citrix.com>)
 id 6b1a6d8a-f2d2-0a2a450a0019-286bc8397608-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 10:14:51 +0100
Received: from DS0PR03MB8272.namprd03.prod.outlook.com (2603:10b6:8:28f::23)
 by PH0PR03MB7020.namprd03.prod.outlook.com (2603:10b6:510:160::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 09:14:48 +0000
Received: from DS0PR03MB8272.namprd03.prod.outlook.com
 ([fe80::2e63:9a7a:3701:7654]) by DS0PR03MB8272.namprd03.prod.outlook.com
 ([fe80::2e63:9a7a:3701:7654%7]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 09:14:48 +0000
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
 b=aG3QDNnY7Ukv7Y+4/sVi+7y8iebNakkAL3XSA4JyAt3LFXrDE9tD2hwTzQJr9vXYMZgrmHdB57ZgscWDT6tRek+AMob9IaYK8jYtxQWYFyeVWHK52VOStMgoRazKtjL5f9vZYvc9tpP1kJKArBZglqkCESpJaM89FENBES9BZwmrXRb5Lhg77ZIUaiZcTAaMTF/zLsE4+aIXzObg920PiAHAEoDf+MkQulR0twnsaqaUYcE8V0CkpRgQy00N6w/lvcYV5m9iFiWDf/GcSCcNAHOD3OH6uH3nk9EaXqP9eQLM7gOkTQSqdpoSz75Hxi2A3Zv5fYQSGQ+VOANlNIvb/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xGWDcYsyE5NXnHlgh0meAmtca/QOM31TIvRXapuLyFI=;
 b=hkx2aj8gt61IMdXfaPs2W77NRBzOc8vRb7flwT1A9b83XSJwoAam4GptBMVhRHDOQrM24Lhz2FQWzlvzk2XmuhUhGWw5VVgNjmTkTOTYsRFjwz7xepstODVKqdVvUdj1uMQWwsy2nmLf70/LqnqVG4XO6s5q1PS0KfVG670Ni4RiNuKa120Mr/XVNK7N4xMY8NccOl05/zug1gKdTLZlLZdF8zlad4fUnSlM1Ec3SmGUBdyvuDunwZJ824hfmW4I8NysrCvZit4eQR6F2sklpGoqNkb8naZUvxZjm0SOP8A7RqRdXZoBKU2kTpJ39S/tNH3cZMPhLfABjJGg2WrwhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xGWDcYsyE5NXnHlgh0meAmtca/QOM31TIvRXapuLyFI=;
 b=YSRp/gPYpLbI0LJdJYAvDyp3PbQ4FzaX+HzlDdCd1XF2ucQbp2Yi9HABFl7D+0bh90x1HO1jsqeMFPeIrZnmQuhMRThyphNTahcrXu+jSR7AuCw5VJAAiKTwPFsS/0DrRvTnv4b1aYvJqCPVrOsbAmifejZ2yREJwr1rJwmoUsY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Ross Lagerwall <ross.lagerwall@citrix.com>
To: xen-devel@lists.xenproject.org
Cc: Ross Lagerwall <ross.lagerwall@citrix.com>,
	Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>,
	Jason Andryuk <jason.andryuk@amd.com>
Subject: [PATCH v2 3/6] x86/svm: Update V_TPR on APIC TPR write
Date: Thu, 10 Dec 2026 09:14:24 +0000
Message-ID: <20261210091428.1754368-4-ross.lagerwall@citrix.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210091428.1754368-1-ross.lagerwall@citrix.com>
References: <20261210091428.1754368-1-ross.lagerwall@citrix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO6P123CA0050.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:310::6) To DS0PR03MB8272.namprd03.prod.outlook.com
 (2603:10b6:8:28f::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR03MB8272:EE_|PH0PR03MB7020:EE_
X-MS-Office365-Filtering-Correlation-Id: 4cd7d24e-0ae8-468b-0f71-08df569e09c6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|18002099003|56012099006|6133799003|22082099003|261021121427099003|261021123027099003|261022075727099003|10067099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	jYCPduGkwFqPqwolNPlBLpuT3lqK7onCyp0hVpREl9NKeQBmKqHbeLjTzCaTE+YN4jxs4cjy0NZmnFLgj1hY6fwaT7mkW3VgLRuJ7FLXVq2Kb+JsZ2b0pTkb9rPZHYxSS8zEGQDhg8Y7rrNu4Q8jNd40/GLeldr2Z9laxmiBm/7UQfJh1Sd3iv571QNOqKWSBrVlC9YxgLtVobtRui+15EhzeC+4ItHoGmVUUnp2pptHeEjYMc4OUzg4DRxUsN69RU84DGq+5K6YVVszL8j+OyAP8trg9O1FIFKQeI71nj+aDF+XyvEIjJwN29SXpQEOzvJGYuqiRy30GSmYyWJvj9Cq38kXfi9JC04F6R0HDe4hOZOl46rlIK4p0+oHh6LsJ3eHZX2gcvA77twXfaTpgr+YhjyYEeE2iPqPngAgSAuaLKivAF+kvsoCFR9abdEBzeY9e4ogpYTkQUG5xOBLOHQflJ/EkPl7VSOwLNvBGHCi/L72YctJQfimN8QluWz1phb/4mPeL2E+98Rj5pjZsJWbof3E+qPR7M81Vkmq6q5NxYtfCPvkqNRhzEOSRTTfwrW8djN0rsUCW4g5ABmLi7GHHZIMOflJtC7V7kQqvJNE0lZCwZUu/Q5l3z2/Zu969xwbRHDKrOyOoLjvYS1Yy1kRbI76UXxh5/aEvz+JphY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR03MB8272.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(18002099003)(56012099006)(6133799003)(22082099003)(261021121427099003)(261021123027099003)(261022075727099003)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?f7wuPyj/HY258Rjk2TiUOZxnm5RBTh6HcGfGuxiKlJTWw5sNOvOQuCDOK/rL?=
 =?us-ascii?Q?L6Z571TE3fWkkgeOqFuw3EHYqM/tro96+nE82VPioA5ehjHq0UlLJFoE9Ip0?=
 =?us-ascii?Q?mxqoTDSbgk+TWt5SwQ+0nCxDovGuSnzZXUvXkiJvLtK6Qew++bzByJh+oPRl?=
 =?us-ascii?Q?+0k9TeNnmMpPGOSU7Wk2InyTKrX/jk8UyU4Cco2Bf12a2Ur3BmIlRqupvnQX?=
 =?us-ascii?Q?ngCm5OfhStY6KjsEP7YFA9c0Sl4aEKWi9TIAxJI+5JyJmudKcDHr1XqLBnei?=
 =?us-ascii?Q?kkj6+ELUaAbRw3i2qV0ZLEiLpYCo/G1vpL/1NDnsdUUlxHihHdjiY77WVZMD?=
 =?us-ascii?Q?POTnN/xOHZEYGywCHECe6ku8VV8VYNqdxfD2mkxRTKhlk99swSLhwZDsQzYD?=
 =?us-ascii?Q?DvI3xHjpq/UHLXcSVOaRDRnMeV8T5FTnUhf6CkBEXLLrjy0P3X8ozS/BYhl8?=
 =?us-ascii?Q?m7H2pz3up9GA00LuaM23eJhX1b0QPXZNB+vO/emWuI4NsrzSR4Lld2qndPvU?=
 =?us-ascii?Q?GfiqKK0o9uZAd5nmzxJ8mPy9yb0crLGjj6bbU6vhms6Qf4n/34PyKSKwb3UC?=
 =?us-ascii?Q?1OOElbhhhMOmsXIOIE29yKEYsJob+CtE0mT5+1MrUvfoWzBQw85VXd7TVm3I?=
 =?us-ascii?Q?HHzmDBuOR2NnVzxnCoefokyN1lR3l8Oeqz6/dLQu4/NEi3+B81uwfD6gIgWj?=
 =?us-ascii?Q?eifSXK0g7ABC5eaXZaNbuapehM5ny1zwaXihRIl7nKRMy2mEJIMAmK1HEmCz?=
 =?us-ascii?Q?2q5cPBOz+GbFjyn5g/dWAI5sdwITktkM5pN4zWf2UEr/EHmqVT/mmtdVOxAO?=
 =?us-ascii?Q?4FKMJMaCzVEmyRYbwmC0iiiglz24p4ZSrqAFybMvaIu9QcukmakcbKSzr6NJ?=
 =?us-ascii?Q?CUwUS+fz53YtZj8BqyByjLIJN6TJ5oHktVXWaKWBOIxN5BZI2GE/IRr7bYE0?=
 =?us-ascii?Q?JpA89bLo2LOkEtUkuiROEaDhbT7tVNGXTEMK3iR6IPz1LK49f1I0IFTTIzMp?=
 =?us-ascii?Q?44YdpJ2pqYFuRcXBJsoIa8NnOsXue/IiOUjoa2lj7dz59/yXl7/U8cngpYRP?=
 =?us-ascii?Q?kDbrUHJ2cF6G5G69RYsNsxtSyjfYwVy46kTWi3Kysmzg0CdPbPG4dzGwqXTj?=
 =?us-ascii?Q?Ow5SFzEKwgSkY1p8FA8ikSZv3uKo6W9fWGAPrjJv42AG3rM3m13Yv2sV1Lvn?=
 =?us-ascii?Q?6iyuyesrM6gD+THbY/dqYwr/MUHmsoGXTueeWwsnixLiaj6MZl1zBj9BqnVh?=
 =?us-ascii?Q?x321IV5t4y/0CtNYLvyz6BXcLrohLsATBb8Jryz+rrqkfcqbbD4G4S6AP8Cl?=
 =?us-ascii?Q?v8dXO1UtbHWOq1t/tHanr84TpAwVVT6FHrNappSnA7UWPvPxdRyYyfBDXQHE?=
 =?us-ascii?Q?LN8T/DSUJ8/46PFkBuodvzMZy/dFwP4FZVT2OKyh2Vak2PQPv/KfzZAslaXy?=
 =?us-ascii?Q?1i80cemvMja2oEl7G5wPGQ9jFmda5M7Hpt4dgKIn8oYEK25r1lObrLsQ4TgE?=
 =?us-ascii?Q?qBmQuYxV902tZEvnGoME0c7TbfTigv1hJOJguXm6EHMLW8aesMT4J9O1jSwV?=
 =?us-ascii?Q?9Uizo7KupRmaKUvBLa8qXXiKXwGfGy0fCIU90iuf8rSmNcEbTzT8Logqt1t9?=
 =?us-ascii?Q?M+M63OLeCPM1Z5G8dp8eMausSCBcBBOhgJxlxRHMM/DBueGwLFKOkZBVuG1G?=
 =?us-ascii?Q?E9b8XYzzkpZia4K+0n/YyTzpo3GO+lzPgkk71w4Hyr6K7qpy3nxHnX3Eqlyd?=
 =?us-ascii?Q?RslT2C7aHmGMkNtKzgtjMwKwI3T2+48=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4cd7d24e-0ae8-468b-0f71-08df569e09c6
X-MS-Exchange-CrossTenant-AuthSource: DS0PR03MB8272.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:14:47.9239
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nnZRPTyTxVCYKZQlCYf04TiiTlfRC+T4SNBCL42aGnDESunpNQS+oSE3OHyKz29K6AWAYUNDCxLN7fJ6uXvbtM6dRhZ829rYigVE46c4ZPc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB7020
X-purgate-ID: tlsNG-4011c0/1796894091-530D9CFC-583D3CB0/0/0
X-purgate-type: clean
X-purgate-size: 7535
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Writing V_TPR on every resume means that the cleanbit is cleared after
every VMEXIT. Avoid this by introducing a callback when the APIC
register is written and only updating V_TPR in this callback.

Note that only VMCB(0-1) is updated on an APIC TPR write even if it is
currently running L2. Updating L2's V_TPR in this case is L1's
responsibility.

Signed-off-by: Ross Lagerwall <ross.lagerwall@citrix.com>
---
 xen/arch/x86/hvm/emulate.c         |  1 +
 xen/arch/x86/hvm/hvm.c             |  1 +
 xen/arch/x86/hvm/svm/svm.c         | 47 +++++++++++++-----------------
 xen/arch/x86/hvm/vlapic.c          |  5 ++++
 xen/arch/x86/include/asm/hvm/hvm.h |  7 +++++
 5 files changed, 35 insertions(+), 26 deletions(-)

diff --git a/xen/arch/x86/hvm/emulate.c b/xen/arch/x86/hvm/emulate.c
index 416810620530..cb9df1283f0f 100644
--- a/xen/arch/x86/hvm/emulate.c
+++ b/xen/arch/x86/hvm/emulate.c
@@ -2376,6 +2376,7 @@ static int cf_check hvmemul_write_cr(
         }
 
         vlapic_set_reg(vcpu_vlapic(curr), APIC_TASKPRI, val << 4);
+        hvm_update_tpr(curr);
         rc = X86EMUL_OKAY;
         break;
 
diff --git a/xen/arch/x86/hvm/hvm.c b/xen/arch/x86/hvm/hvm.c
index fb4b906ea761..2f2d05817243 100644
--- a/xen/arch/x86/hvm/hvm.c
+++ b/xen/arch/x86/hvm/hvm.c
@@ -2198,6 +2198,7 @@ int hvm_mov_to_cr(unsigned int cr, unsigned int gpr)
 
     case 8:
         vlapic_set_reg(vcpu_vlapic(curr), APIC_TASKPRI, ((val & 0x0f) << 4));
+        hvm_update_tpr(curr);
         rc = X86EMUL_OKAY;
         break;
 
diff --git a/xen/arch/x86/hvm/svm/svm.c b/xen/arch/x86/hvm/svm/svm.c
index fdad33093672..aedb3f74ef40 100644
--- a/xen/arch/x86/hvm/svm/svm.c
+++ b/xen/arch/x86/hvm/svm/svm.c
@@ -104,6 +104,20 @@ static void cf_check svm_cpu_down(void)
     write_efer(read_efer() & ~EFER_SVME);
 }
 
+static void cf_check svm_update_tpr(struct vcpu *v)
+{
+    struct vlapic *vlapic = vcpu_vlapic(v);
+    struct vmcb *n1_vmcb = vcpu_nestedhvm(v).nv_n1vmcx;
+    vintr_t intr;
+
+    if ( !n1_vmcb )
+        return;
+
+    intr = vmcb_get_vintr(n1_vmcb);
+    intr.tpr = (vlapic_get_reg(vlapic, APIC_TASKPRI) & 0xFF) >> 4;
+    vmcb_set_vintr(n1_vmcb, intr);
+}
+
 static void cf_check svm_update_guest_cr(
     struct vcpu *v, unsigned int cr, unsigned int flags)
 {
@@ -975,7 +989,6 @@ static void noreturn cf_check svm_do_resume(void)
                         v->domain->arch.monitor.software_breakpoint_enabled ||
                         v->domain->arch.monitor.debug_exception_enabled);
     bool vcpu_guestmode = false;
-    struct vlapic *vlapic = vcpu_vlapic(v);
 
     if ( nestedhvm_enabled(v->domain) && nestedhvm_vcpu_in_guestmode(v) )
         vcpu_guestmode = 1;
@@ -1001,16 +1014,6 @@ static void noreturn cf_check svm_do_resume(void)
         vmcb->cleanbits.raw = 0;
     }
 
-    if ( !vcpu_guestmode )
-    {
-        vintr_t intr;
-
-        /* Reflect the vlapic's TPR in the hardware vtpr */
-        intr = vmcb_get_vintr(vmcb);
-        intr.tpr = (vlapic_get_reg(vlapic, APIC_TASKPRI) & 0xFF) >> 4;
-        vmcb_set_vintr(vmcb, intr);
-    }
-
     hvm_do_resume(v);
 
     reset_stack_and_jump(svm_asm_do_resume);
@@ -2473,6 +2476,7 @@ static struct hvm_function_table __initdata_cf_clobber svm_function_table = {
 #endif
     .set_rdtsc_exiting    = svm_set_rdtsc_exiting,
     .get_insn_bytes       = svm_get_insn_bytes,
+    .update_tpr           = svm_update_tpr,
 
     .nhvm_vcpu_initialise = nsvm_vcpu_initialise,
     .nhvm_vcpu_destroy = nsvm_vcpu_destroy,
@@ -2657,11 +2661,11 @@ void asmlinkage svm_vmexit_handler(void)
             case NESTEDHVM_VMEXIT_DONE:
                 /* defer VMEXIT injection */
                 nestedsvm_vmexit_defer(v, exit_reason, exitinfo1, exitinfo2);
-                goto out;
+                return;
             case NESTEDHVM_VMEXIT_FATALERROR:
                 gdprintk(XENLOG_ERR, "unexpected nestedsvm_vmexit() error\n");
                 domain_crash(v->domain);
-                goto out;
+                return;
             default:
                 BUG();
             case NESTEDHVM_VMEXIT_ERROR:
@@ -2671,17 +2675,17 @@ void asmlinkage svm_vmexit_handler(void)
         case NESTEDHVM_VMEXIT_ERROR:
             gdprintk(XENLOG_ERR,
                 "nestedsvm_check_intercepts() returned NESTEDHVM_VMEXIT_ERROR\n");
-            goto out;
+            return;
         case NESTEDHVM_VMEXIT_FATALERROR:
             gdprintk(XENLOG_ERR,
                 "unexpected nestedsvm_check_intercepts() error\n");
             domain_crash(v->domain);
-            goto out;
+            return;
         default:
             gdprintk(XENLOG_INFO, "nestedsvm_check_intercepts() returned %i\n",
                 nsret);
             domain_crash(v->domain);
-            goto out;
+            return;
         }
     }
 
@@ -2690,7 +2694,7 @@ void asmlinkage svm_vmexit_handler(void)
         gdprintk(XENLOG_ERR, "invalid VMCB state:\n");
         svm_vmcb_dump(__func__, vmcb);
         domain_crash(v->domain);
-        goto out;
+        return;
     }
 
     perfc_incra(vmexits,
@@ -3129,15 +3133,6 @@ void asmlinkage svm_vmexit_handler(void)
         svm_crash_or_fault(v);
         break;
     }
-
-  out:
-    if ( vcpu_guestmode )
-        return;
-
-    /* The exit may have updated the TPR: reflect this in the hardware vtpr */
-    intr = vmcb_get_vintr(vmcb);
-    intr.tpr = (vlapic_get_reg(vlapic, APIC_TASKPRI) & 0xFF) >> 4;
-    vmcb_set_vintr(vmcb, intr);
 }
 
 /*
diff --git a/xen/arch/x86/hvm/vlapic.c b/xen/arch/x86/hvm/vlapic.c
index ae4aa0949432..7151bd5e61a0 100644
--- a/xen/arch/x86/hvm/vlapic.c
+++ b/xen/arch/x86/hvm/vlapic.c
@@ -808,6 +808,7 @@ void vlapic_reg_write(struct vcpu *v, unsigned int reg, uint32_t val)
 
     case APIC_TASKPRI:
         vlapic_set_reg(vlapic, APIC_TASKPRI, val & 0xff);
+        hvm_update_tpr(v);
         break;
 
     case APIC_EOI:
@@ -1459,6 +1460,8 @@ static void vlapic_do_init(struct vlapic *vlapic)
 
     TRACE_TIME(TRC_HVM_EMUL_LAPIC_STOP_TIMER);
     destroy_periodic_time(&vlapic->pt);
+
+    hvm_update_tpr(vlapic_vcpu(vlapic));
 }
 
 /* Reset the VLAPIC back to its power-on/reset state. */
@@ -1664,6 +1667,8 @@ static int cf_check lapic_load_regs(struct domain *d, hvm_domain_context_t *h)
 
     vlapic_adjust_i8259_target(d);
     lapic_rearm(s);
+    hvm_update_tpr(v);
+
     return 0;
 }
 
diff --git a/xen/arch/x86/include/asm/hvm/hvm.h b/xen/arch/x86/include/asm/hvm/hvm.h
index 9f844f32571c..09b6bba73896 100644
--- a/xen/arch/x86/include/asm/hvm/hvm.h
+++ b/xen/arch/x86/include/asm/hvm/hvm.h
@@ -222,6 +222,7 @@ struct hvm_function_table {
     void (*handle_eoi)(uint8_t vector, int isr);
     int (*pi_update_irte)(const struct vcpu *v, const struct pirq *pirq);
     void (*update_vlapic_mode)(struct vcpu *v);
+    void (*update_tpr)(struct vcpu *v);
 
     /*Walk nested p2m  */
     int (*nhvm_hap_walk_L1_p2m)(struct vcpu *v, paddr_t L2_gpa,
@@ -853,6 +854,12 @@ static inline void hvm_update_vlapic_mode(struct vcpu *v)
         alternative_vcall(hvm_funcs.update_vlapic_mode, v);
 }
 
+static inline void hvm_update_tpr(struct vcpu *v)
+{
+    if ( hvm_funcs.update_tpr )
+        alternative_vcall(hvm_funcs.update_tpr, v);
+}
+
 static inline void hvm_sync_pir_to_irr(struct vcpu *v)
 {
     if ( hvm_funcs.sync_pir_to_irr )
-- 
2.56.0


