Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 191AE606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:15:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=AcyBfohp
Received: from list by lists.xenproject.org with outflank-mailman.1521010.1708561 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbaEt-0000FG-Nf; Thu, 10 Dec 2026 09:14:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521010.1708561; Thu, 10 Dec 2026 09:14:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbaEt-0000F4-Jh; Thu, 10 Dec 2026 09:14:59 +0000
Received: by outflank-mailman (input) for mailman id 1521010;
 Thu, 10 Dec 2026 09:14:58 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ross.lagerwall@citrix.com>) id 1xbaEs-0000D1-Jm
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 09:14:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbaEs-004xK1-0X
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 10:14:58 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ross.lagerwall@citrix.com>)
 id 6b1a6d89-2eae-0a2a0a5409dd-0a2a45049f16-20
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 10:14:57 +0100
Received: from [40.107.200.46]
 (helo=CH5PR02CU005.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ross.lagerwall@citrix.com>)
 id 6b1a6d90-b57f-0a2a45040019-286bc82e102e-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 10:14:57 +0100
Received: from DS0PR03MB8272.namprd03.prod.outlook.com (2603:10b6:8:28f::23)
 by PH0PR03MB7020.namprd03.prod.outlook.com (2603:10b6:510:160::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 09:14:55 +0000
Received: from DS0PR03MB8272.namprd03.prod.outlook.com
 ([fe80::2e63:9a7a:3701:7654]) by DS0PR03MB8272.namprd03.prod.outlook.com
 ([fe80::2e63:9a7a:3701:7654%7]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 09:14:55 +0000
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
 b=ltQX4xDZ3JXl9jRlHZR0uu7P7uHVXIY5cS2z6wDOg4WZ5XbuhLfk4Vfoj0bo9fCJCaZWzWs5UGgHjnBGSg/R7svEJbdp81OtfMuduYuWknkCXoYGTZ9qOpT4/eQLzFdWDyqiS2OoYIW3kdCc9kcuZQY6CDeMvUoH3OhWXTDc/x9+Vtr1g/H8lQiDWmv3FWgWVaZNRkxTR6wVp2siDAGIP15eaB8IP/aCzbLppngBpcPnI80D2skCHnAaEZSuGzgdnriGTT0SPRmwa4wKqWYMpgRzmkKs3ug1VjDbA+5tZDJnfs5oGsl1Ux6QHjzKzrp947/bNjKkjJA25zxkh9lCMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OQX8SOqc1wtdIP/CJLxVebqVm9OHHwD+VkQTDMRawF0=;
 b=A3AmFZaTY7cTagfT9PADvIIFY1GdsUnQ+0E/ubO0OEwGJGlZbFMIunI7rIaPuh5XF9N8r18hFYpffj65G/TMKA8VJoQWze+EZtA1VeGl3UKqVsc18oJwQnOSiM0KvyhsK+x12YqES2lQ2QWzwGyZ1JYK7rHWCqyOeodxZLtqED118ru+TSIIh/Y6vyZ/HN4Nrn5VoEgAl7mQd9rWxdxC3gvr0w/mrdVk5KCL2X+lic61T1cJsPGzT0PawUMWChIzSoyKRqBBu3YbSRm8+V6xB7gwuWfRS4z6Pl4dcyd1Yleufes5z7YvHex47zfi/YUiEM1AYimgKZ51jkCbYpk4WA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OQX8SOqc1wtdIP/CJLxVebqVm9OHHwD+VkQTDMRawF0=;
 b=AcyBfohpZW9xI1GqW+neOMSu8oD94skUmYaLkI6loaTut9sl3zqQMQT5VHYgRlyqtzZvcT8SEINiAvQwEPf671hwKrKBVeAbHEM0TX+phD+Cwm8fhBu2BZgrN9cl1DP/WsqIZVTaPXXyN7Mm/VUZc7eXHMK9jvY4ww5C/xAuQWY=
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
Subject: [PATCH v2 5/6] x86/svm: Fix TPR subclass behaviour
Date: Thu, 10 Dec 2026 09:14:26 +0000
Message-ID: <20261210091428.1754368-6-ross.lagerwall@citrix.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210091428.1754368-1-ross.lagerwall@citrix.com>
References: <20261210091428.1754368-1-ross.lagerwall@citrix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P123CA0252.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1a7::23) To DS0PR03MB8272.namprd03.prod.outlook.com
 (2603:10b6:8:28f::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR03MB8272:EE_|PH0PR03MB7020:EE_
X-MS-Office365-Filtering-Correlation-Id: 19a9cfef-3402-4289-00de-08df569e0e23
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|18002099003|56012099006|3023799007|22082099003|261021121427099003|261021123027099003|261022075727099003|10067099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	mrTYopkZ276pSNBnHQvxeWKkMMeiczlrzwJmZ4LIi5STsQCzdhsogjLyFa5x9Sysypd9xKfGETbPhMRodlsj7X/RaRorkmiyNSWep7BmNXBkyL3juJsEI9zvemJboi4VjWc35ilaDbPc/TMzxKRG3tBtcJEfMtHkCY7xnlmLnZZS6W01I5oHlvDUPVNOJhftoszIz8l4lNfU4ogK7d33xvZC87KPB2oKAhFcQ8azJqJGxyDgi7M2N84v0C2fUb4h85rkg8eTHSrgL9kD2Aq1vUkfRjVLZNL49nkVGUShA3Vk+tQZ7TsT5MauiCjoSYQ7xpUShaNTjCtDykl4wem9VvNOKbI7ZFPfNb55sP9MDfFcgnV5pnb/Z5FeAIx1y7TEc9KcJ8pkbqTeVlbQP7GhjxFDjwYmEUzL/cCONC8KA2ygNKKd3nbkKwV7fBi5+n3Nd5QA6acwkrwTMUtcyqTkwdbXYzY1CP35fMTCoptgLFb1guDYPtuKbplAz7LPuomu7m1QvC/i8AO9FqfNxN4EHjs5zspEKQaubSibnGUG+PASMtAm85bt+vH9jpAq8YLDE6pYWkIZROwUCbAG01jYcjgLEAFjZ8xt8e0NBPNcBWee+zKtwALw7u+swgR6no4VccebgrI611x3G+ZaNaF7Myqbq2TorC444HzJ/pccYv0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR03MB8272.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(18002099003)(56012099006)(3023799007)(22082099003)(261021121427099003)(261021123027099003)(261022075727099003)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?73bmQS6Dtbxwg61k6rPWICFizvcArQET61zlPj07OswK6wlB53+iad05P/Qr?=
 =?us-ascii?Q?/mzB1xbXdBd3vfDsfmMB6DD8zroIBQWzs5wYh8cnttOVnTFMfJsfCBLyKvjJ?=
 =?us-ascii?Q?AVDy2CGn9rTaX/ct+hilHWbavaJyabmxX69mAn/B8+u3L0PdC8X2pFEEjLhy?=
 =?us-ascii?Q?ePWtnyUk5xorm1IQZTl1FpJEouor2xWs+Y/Po5PlYShCX1SangabEK1NBWVJ?=
 =?us-ascii?Q?5b8YsMfolfegusM7nz3siBCkU3AcXZG3VQhDw2tf5DG3sKCkqss3o8uVkTqf?=
 =?us-ascii?Q?1YItU3uz8IUtt0RFR3BUk3atVj7k43l7ZtSKu7K1W2c7DSNdjSzk3Z+whg5F?=
 =?us-ascii?Q?jb2efsvNRiQlhvmnK6+iUQ3ZUFs87E/ppCUeAIwyp3GYXJwBIcoizLdpKJVU?=
 =?us-ascii?Q?ne1ahASi7LEpb23wf7Y9nTJarZvwutd4LZb75K+WioVrUJsIOJEsKTvGIjrf?=
 =?us-ascii?Q?XvcsJfAVgqWktQvQAkDHerrCd9g/9P9Fu+/LZo/NHItUkygBvEOGOXBeb/iX?=
 =?us-ascii?Q?/FWxTG71U8P2DrJdJ7eU3X4X74IKee5Pq3jHiBC9m6LQcv298JUg/yKddvyp?=
 =?us-ascii?Q?sX8JBh03ZAQTsgkvm19kzAL+g1RefWZnPQ4iCy4dDR7oN3dWFxFj0Yav3Bhm?=
 =?us-ascii?Q?oCbdP9CNzsLlCp1GOe50G1S90uM6+SrsdtFiMlezeHE6wDe8YYYgsXb42v2x?=
 =?us-ascii?Q?uzMGuMdbEAb+x+kJwSG4uJ3nJk9OFx65vXKH4k7HmbgQ783YpXg6aUpUJy6S?=
 =?us-ascii?Q?WRK0MuJg1Bq4rdxfDX2zwEoeetWxmVEJiUvqiiGOBL+/l2gBbXEx2qF6pRsc?=
 =?us-ascii?Q?tfGrnVhB1nKFsrJRTpaCzpWhzUBghfgmmPgrxT7YZNlHN7lJK73GfU74+FEa?=
 =?us-ascii?Q?hv86eg61hX3M/42nTlbqSN6vhUTfSuU0yLqZ/mOzXT3jliuRcymkIcvkLi/M?=
 =?us-ascii?Q?QDqWodjfARN1u+ZuBYhjZBhxKU0y5g6Bx3CBweHMypYmKfbqlYjDLLOOMBhz?=
 =?us-ascii?Q?NG+tfpuXxVr4nv9BUXvuuZZuxozo+M4g+JUJh2my3rXQSv+uuuZ7GWiOLCW1?=
 =?us-ascii?Q?59OT8NIwwXwY9zf2R/879k0cgWhbe9p8RWI8zXqG54gjq3HkCS5QDRDN/P1B?=
 =?us-ascii?Q?TrXQaJSx0TLJdDqpcOcEO3TsjxkV+s5aOGGYdLo1BS3yNAMW2BaognOc3MTH?=
 =?us-ascii?Q?bSgnjKV6F9zNB9wESaTzJVwS/JAqqFWE6whW97XvnfBkU0hSBKdr7VwgsIDt?=
 =?us-ascii?Q?NMnLGCMt1mnY7Ar20iXVkZ3HYlvKAUVtp86M6TDBquAKA1wMHETi5QYE/lh/?=
 =?us-ascii?Q?Y/py+TaFXBm5GNXOwqPhORAOFkaob3tg/JxoI6MAB+pg4e2rnsgbo3fUj+bM?=
 =?us-ascii?Q?H9oNDtHLB/sfEsUTcIID1xvr7xPvHHSvKWeXkxpqXdDKG0H8tb15TzOdD6EY?=
 =?us-ascii?Q?NtepbBYPWiB6KYtynhe7ymMmQVOaM6cRRn/vKNKUbZEwzgVLUXm7/2wbsTks?=
 =?us-ascii?Q?Kq0pq/ceHxDCMp1LLCigvyBtmtyxHohN8XsSRDGSzkp7XD9Ym5ycvhP2CGGG?=
 =?us-ascii?Q?/+yJOHixLpqDIAE9iX35yWfmrx4QGzvweT8ROZeJqurIysHlyYz66xdgkfuP?=
 =?us-ascii?Q?/WC1NE+8KBvTXfgvVGzMnsId6t9wszT6c3hv9umre2HRX88pGxrntSP9KKno?=
 =?us-ascii?Q?OCqVHWB5QS/UaSFUxzIRYW8bpFwtqfvICZIQvFnUBW6KfuK2gNwsUNiHUVeO?=
 =?us-ascii?Q?vshq8qs6+8hKf+ZiRulu0Zo20Ob1AMM=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 19a9cfef-3402-4289-00de-08df569e0e23
X-MS-Exchange-CrossTenant-AuthSource: DS0PR03MB8272.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:14:55.2373
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: efLwoHx3FVIrX9ZJ2bXKgRJSkQ2a64dKBh+HS6Pa97/dUZTWZVEEZxNRXLDkoJd4Ub7gA8hP8qzIv7KxMtaXtE8BApX3Qf+ZZNAuljrWOak=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB7020
X-purgate-ID: tlsNG-ebf023/1796894097-508D9B50-E3F07491/0/0
X-purgate-type: clean
X-purgate-size: 2788
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

As observed on real AMD hardware, the subclass is cleared when writing
CR8 iff CR8 changes. Previously, Xen's behaviour was inconsistent. It
would clear the subclass only if the instruction was emulated. This
fixes it so that it behaves like real hardware for emulated and
accelerated CR8 writes.

Xen previously kept the subclass as a workaround for checked builds of
Windows but clearing it only if it changes is probably sufficient (and
likely why Windows worked on real hardware in the first place).

There is an edge case which isn't handled. If the guest changes CR8 and
then changes it back to the original value within the same VMRUN, the
subclass would not be cleared. This probably has to be accepted since
fixing it would require intercepting CR8 writes.

The Intel behaviour is unchanged - the subclass is cleared whenever CR8
is written.

Signed-off-by: Ross Lagerwall <ross.lagerwall@citrix.com>
---
 xen/arch/x86/hvm/svm/svm.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/xen/arch/x86/hvm/svm/svm.c b/xen/arch/x86/hvm/svm/svm.c
index b29955fc0567..894286d54010 100644
--- a/xen/arch/x86/hvm/svm/svm.c
+++ b/xen/arch/x86/hvm/svm/svm.c
@@ -198,7 +198,11 @@ static unsigned int cf_check svm_get_guest_cr8(const struct vcpu *v)
 
 static void cf_check svm_set_guest_cr8(struct vcpu *v, unsigned int val)
 {
-    vlapic_set_reg(vcpu_vlapic(v), APIC_TASKPRI, ((val & 0x0f) << 4));
+    struct vlapic *vlapic = vcpu_vlapic(v);
+
+    if ( (vlapic_get_reg(vlapic, APIC_TASKPRI) & 0xf0) !=
+         ((val & 0x0f) << 4) )
+        vlapic_set_reg(vlapic, APIC_TASKPRI, (val & 0x0f) << 4);
     svm_update_tpr(v);
 }
 
@@ -2613,18 +2617,15 @@ void asmlinkage svm_vmexit_handler(void)
         vcpu_guestmode = 1;
 
     /*
-     * Before doing anything else, we need to sync up the VLAPIC's TPR with
-     * SVM's vTPR. It's OK if the guest doesn't touch CR8 (e.g. 32-bit Windows)
-     * because we update the vTPR on MMIO writes to the TPR.
-     * NB. We need to preserve the low bits of the TPR to make checked builds
-     * of Windows work, even though they don't actually do anything.
+     * Sync up the VLAPIC's TPR with SVM's V_TPR. Clear the TPR subclass iff
+     * CR8 has changed.
      */
     if ( !vcpu_guestmode )
     {
         intr = vmcb_get_vintr(vmcb);
-        vlapic_set_reg(vlapic, APIC_TASKPRI,
-                   ((intr.tpr & 0x0F) << 4) |
-                   (vlapic_get_reg(vlapic, APIC_TASKPRI) & 0x0F));
+        if ( (vlapic_get_reg(vlapic, APIC_TASKPRI) & 0xf0) !=
+             ((intr.tpr & 0x0f) << 4) )
+            vlapic_set_reg(vlapic, APIC_TASKPRI, (intr.tpr & 0x0f) << 4);
     }
 
     exit_reason = vmcb->exitcode;
-- 
2.56.0


