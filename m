Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F464606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1v9OcyZA
Received: from list by lists.xenproject.org with outflank-mailman.1538112.1717352 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZX-0006vc-0j; Thu, 17 Dec 2026 19:55:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538112.1717352; Thu, 17 Dec 2026 19:55:26 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZW-0006vL-Qp; Thu, 17 Dec 2026 19:55:26 +0000
Received: by outflank-mailman (input) for mailman id 1538112;
 Thu, 17 Dec 2026 19:55:25 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHZV-0006aY-05
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:55:25 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHZU-001wlc-Cq
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:55:24 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e2a-e002-0a2a0a5209dd-0a2a450a968e-4
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:24 +0100
Received: from [52.101.53.60]
 (helo=BL0PR03CU003.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e2b-f2d2-0a2a450a0019-3465353cefba-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:24 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV9PR12MB9831.namprd12.prod.outlook.com
 (2603:10b6:408:2e7::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 19:55:21 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:55:21 +0000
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
 b=zT30RE0UBUazKfogURTyqaraJUUoWkeJRTtvsb+gfba9+GIi9dATYLWJGo5b25DHDgMZV/+IxXcK2T6ndS6As5uSthBTi0HjnMRoKQIYEsPvOm3mp6ZyZWn6MvmJGDrsVCUUi4QrRmGTCg9gsINzzEcy3uJK8nN+IetRQjIw0Zg9HMCwnbU52Y0fbU4LxT9Zokmud2AbQC2gxBtHeZ3wgUNXfbGaQAeFQAKufD0HrxdDSspQKCHQM8Iv3Q0Df4RsK4yJWNnJWeIIht8GbFHCx6FSg5e4rDk+F+ohhiMuwrPwio8ITLkbTq9M2npMoy71GzznHLjcsJgpHqOjCb1y0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DmeJImmi9lMSB3qqza8zClVNnri2NrIBntw1UJEfhHY=;
 b=ghlnKFVKzarh9sG4ryE7VywGbbLRSNrBnW5w32Esob1xt5Zh1SsuACMHQfPgV4s5an2PdoYOVydJeiNwgZ9tBlAiURsjrj/RxdUI9L57vznE+yLPNtQePwq11IYVhwLTlbLFp1GnvqUrDq+ED7VMIDPlg0MoC0WWuoqDztzntFtEoQEZT+7AKHjcRxVP4ZRB3B3bVa8QqPJ0cJPH1sqJ5M2Ngd2zLuy0Ws20ulmI+YjuvWolqA/a6hQr33tazyS9RK/ALCF/Jv5oRbHS43NO2ujcqVvlz5CyJ3NivLSuEIecIwjUtSXNBwKT/rTjiAPogxLNiw/ncd2pM9wHsQMdFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DmeJImmi9lMSB3qqza8zClVNnri2NrIBntw1UJEfhHY=;
 b=1v9OcyZAgpP5xgqsCnvIzJrVh5qefBPPBt7hft2h0FYEUQtzNE9HchwjoWIFNl5LkR8h4sWbovvlRIhUN8kuohQ1vyjSjs3Tr8TXnH4pnYjZMv/Q6kuipWe5HpzFuInn3ZrvATQAVmFGfZf+Ilj76BeCW8CAkx8FP/a1QIvOBGU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 12/39] x86/p2m-pt: tolerate a spurious fault after a re-calculation
Date: Thu, 17 Dec 2026 20:50:34 +0100
Message-ID: <20261217195101.15369-13-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MR1P264CA0032.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:2f::19) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV9PR12MB9831:EE_
X-MS-Office365-Filtering-Correlation-Id: 5f98d864-4e0a-4cc6-6ec9-08df5c77aec6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|5023799004|18002099003|22082099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	6uHYqCrtIOHhiEywBhfbgwO4U2UxDVVJUPmbQteaDznM+lHfpqHo0e86e+NhE7mLO45t0/qiiA9c04b5yQiaD6yhz0P2Zmcgnh905fwlMF4Pbd9bS/53xy0YThOddkFC97140bjoW08zb4ptZTHRAJUgM8K9So5I1aRsap37kbAGjwMnkpVolQZC5CHKdq3XB0VsjcoHOTraeFDQZzuDAEUypXYRn/ZxFyKMXJ+UqGgIr0zkKa7R2lj5e/IgLxT6tj6Db79ctaZjdpLujJoAu1TvPtRLrAtO6zrNIuL1ANyrzI8JQaZ6JlGjKWRiIybQ65jgqsElAb5hd0YeYVe7pwkfsEm7XrT0aarwID6n3J9gnSHGa/WAfNfahrLM00ZgvSeOJA6XznCVsARytMPlp7egUSEp7os/pDQCuUdyE8lxANEEuXWKYl4ol6xnww9nsUISy0fPnGeec+Nya+cvwZUDdR2/OuQcr+qkZvrA2pmHeDrlHJYs44QfUjZVI1TehxHUGA0TTIqMzBlQT+P4t8KYWhSzJd+DSHamc404+CgCJnIBE0Pmxpx4Gpa5IYx/vmxdeJr3AEiE6uoqiKMjV3rq74clloBMwszH3cb2GnIS/n6Ukn8aJqR5vskEmJ8Kfb2kVeMHYuUEqyBGGxWXWg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(5023799004)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?JVkvH9tChHmLOETB9/aeGlGokDwB2TlVNM4fVqE/bjRj2IQeFOAgs1zU1oHl?=
 =?us-ascii?Q?haxPjYVl5/ERvo4PpvaUUAqnJVy2j7+JCQ/9etbhSkstnuwaxYpBnkeVSaaK?=
 =?us-ascii?Q?SSg0rk/20L/1NaLvzGS9Sxl4Hk96EGc6faHHjl/A1+0YNyBhPNMRFBqJW/L7?=
 =?us-ascii?Q?S7zbGckXzofhfVolcevsj5N1J0xDw5CCKNkDpLxZLUo5oBtxJZZpCCYyq0VU?=
 =?us-ascii?Q?ok1XM5YLfJISqfi2VX0rW0fIXldCplbMaAjHvZrDzb1d9XgrDMvqGIQeQaxa?=
 =?us-ascii?Q?Wn5ZbQoIyQawwW/WghnqJR6dPXILPRKMwuf69o5g24gLOa2JCVrBztK/Ql52?=
 =?us-ascii?Q?npKi1QPeAR1SMsybzRWFcKQuC/mQOZGpwcog9oBGBvr8F2trBuI/kBpY6J4M?=
 =?us-ascii?Q?bQVcBbtjuFxzrMzgF+zKeV6V+tyVkUEhNWwvtbF13d5JaxRubozjztfASu0t?=
 =?us-ascii?Q?zyJ6XFSwkI72sizYPR9XcHPmIroK0OXQS9l4n98vpiEsG7r/fSIyvnakLMpT?=
 =?us-ascii?Q?W0+ATqXZg/FoXnK30PSzhdIrWo4r/t0Fxx1C3QOzyKTjtfQ80HuawHSQn243?=
 =?us-ascii?Q?9Xwt8XwICZkjkaX8CRtYYODiC/0VeWeWUf2mtetumlIcipx1A7DzxBRpScht?=
 =?us-ascii?Q?d57joS02wayZolMH1Aib/qpBerP1w7mXW2KBu6/DWC1lO8bWjIKqH8Dk80T/?=
 =?us-ascii?Q?WIi4yM9XMFiV7F3ae4xC6Js2SdOOcacMPypzJeEs1Ojp36ST1J4i2GJF/gxM?=
 =?us-ascii?Q?52N4zm/ZDNG1+JmJHrrfzAFi/0V92aZaCuHKyjZDsyC+a+3apyOp3sm17MB2?=
 =?us-ascii?Q?oYgMOo2jwJ4EITBRwGOkS8J+g0tSw5M9zQItOzY0exqPTSm30vxWQq6jtoZT?=
 =?us-ascii?Q?VMvv88sqKMd5xH5JvZVccnQdgxQXdVuQK7AyzVsc4Y8K7aHdXna9pwOtRCQm?=
 =?us-ascii?Q?H1VcqP8OctfPfFChv+bRGdKgPo2HK+4vvdg2/lxDDke5m3TJY+61umwh47Bi?=
 =?us-ascii?Q?PlGEpdRX4WNDaB6y+C4gJgGJqta23PVUvCsBvZEx1PeaRxZ3rnsxmYhsEjs5?=
 =?us-ascii?Q?pXqCKV83GHsyMQKGthB2jBfrMWPh9ElmxFilQRiPRY/1SigHE4se1nzSLQkT?=
 =?us-ascii?Q?eaPINns5Eyh8elI7SbFRRMMgNGriITZmhBGD+SWWB6+bCVfkoo6iauCAobyB?=
 =?us-ascii?Q?7uYf3oxWuV/fU4o49salIqANZcoFfu5yzl/abHih4Imf0g7jtecX4pNu5UvR?=
 =?us-ascii?Q?xYmw1tT11l49DmIEI5kdWhPTr5RJDEeIsE2ok8PCWdnsi23JKAw+0lLJLUWB?=
 =?us-ascii?Q?Ktr0jALCddHNeJzBNfyH8RQs6f7FCDenhkBiWgPtDdWGbXOXPPHqSrG41wy9?=
 =?us-ascii?Q?Q9+4fUv2W3PKs/PSSoja1FUlgXaJoPqaLiucwnS9IXyZQfsAm9UuTVDI1672?=
 =?us-ascii?Q?5TrGAe+VeaTmsnivDpcWdjMuGAexiuqW8UGiGi82ECwDCjhOunYp4kjRsdyX?=
 =?us-ascii?Q?hygO30fLuU/aZMMrxjEmum2D16hT5tmUH13K1WX4UQNWXOFowhOLria7PoWy?=
 =?us-ascii?Q?BJATtKUya4INmt1DAFrxQEdRIzlVT4ih1milw43MoSJpb+upAFE2m194uwnU?=
 =?us-ascii?Q?Gv6fhR5sKOwit4ojPiq2Zre/SCAIwwvwmoMc7OJ8hVj0j5+SOXlqU+a7RoGM?=
 =?us-ascii?Q?NTZII7ZDeqTCR3+J3XQQPrKy6Wxr8UzFY8OA/gOY7ygpTXoa?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f98d864-4e0a-4cc6-6ec9-08df5c77aec6
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:55:21.4496
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0gcEcqGyy3wZTWQpqc+khSNz5ciN178rpka5mUgJH/BV2MohdxFGjsePaYgaP5O2ud73lyuocPNQS7htd1dlrw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR12MB9831
X-purgate-ID: tlsNG-4011c0/1797537324-4ACDBCFC-5C1D044A/0/0
X-purgate-type: clean
X-purgate-size: 3214
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An entry marked for re-calculation makes each vcpu that uses it take a
nested page fault.  The first one to get the p2m lock re-calculates the
entry.  The others then find nothing pending, and their fault is handled
as a real one.  That is harmless for RAM, as hvm_hap_nested_page_fault()
takes it for a spurious fault.  For any other type that the guest can
access, like a grant, a foreign or a direct MMIO mapping, the domain is
crashed.

EPT has a flag per vcpu for this, set by a re-calculation and read by
the vcpus that find nothing pending.  Do the same here, with a flag in
struct hvm_vcpu: do_recalc() sets it, and
p2m_pt_handle_deferred_changes() reports such a fault as handled, so
that the vcpu retries the access.

A fault with another cause may be retried once for each re-calculation
as a result, at the cost of an extra VM exit.

Fixes: b3e024f31f5b ("x86/NPT: don't walk page tables when changing types on a range")
Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/include/asm/hvm/vcpu.h |  3 +++
 xen/arch/x86/mm/p2m-pt.c            | 20 +++++++++++++++++---
 2 files changed, 20 insertions(+), 3 deletions(-)

diff --git a/xen/arch/x86/include/asm/hvm/vcpu.h b/xen/arch/x86/include/asm/hvm/vcpu.h
index 876c230784d9..9bf0e17da7c5 100644
--- a/xen/arch/x86/include/asm/hvm/vcpu.h
+++ b/xen/arch/x86/include/asm/hvm/vcpu.h
@@ -157,6 +157,9 @@ struct hvm_vcpu {
 
     struct nestedvcpu   nvcpu;
 
+    /* Do we need to tolerate a spurious fault for a p2m re-calculation? */
+    bool                p2m_spurious_recalc;
+
 #ifdef CONFIG_ALTP2M
     struct altp2mvcpu   avcpu;
 #endif
diff --git a/xen/arch/x86/mm/p2m-pt.c b/xen/arch/x86/mm/p2m-pt.c
index 28a9f252139d..d2a7d7fd771d 100644
--- a/xen/arch/x86/mm/p2m-pt.c
+++ b/xen/arch/x86/mm/p2m-pt.c
@@ -503,12 +503,23 @@ static int cf_check do_recalc(struct p2m_domain *p2m, unsigned long gfn)
  out:
     unmap_domain_page(table);
 
+    /* A vcpu may fault for an entry that no longer needs re-calculation. */
+    if ( recalc_done )
+    {
+        struct vcpu *v;
+
+        for_each_vcpu ( p2m->domain, v )
+            v->arch.hvm.p2m_spurious_recalc = true;
+    }
+
     return err ?: recalc_done;
 }
 
 int p2m_pt_handle_deferred_changes(uint64_t gpa)
 {
-    struct p2m_domain *p2m = p2m_get_hostp2m(current->domain);
+    struct vcpu *curr = current;
+    struct p2m_domain *p2m = p2m_get_hostp2m(curr->domain);
+    bool spurious;
     int rc;
 
 #ifdef CONFIG_ALTP2M
@@ -517,14 +528,17 @@ int p2m_pt_handle_deferred_changes(uint64_t gpa)
      * should be updated to make use of the active altp2m, like
      * ept_handle_misconfig().
      */
-    ASSERT(!altp2m_active(current->domain));
+    ASSERT(!altp2m_active(curr->domain));
 #endif
 
     p2m_lock(p2m);
+    spurious = curr->arch.hvm.p2m_spurious_recalc;
     rc = do_recalc(p2m, PFN_DOWN(gpa));
+    curr->arch.hvm.p2m_spurious_recalc = false;
     p2m_unlock(p2m);
 
-    return rc;
+    /* Another vcpu may have done the re-calculation. */
+    return (spurious && !rc) ? 1 : rc;
 }
 
 /* Reconstruct a fake p2m_access_t from stored PTE flags. */
-- 
2.56.1


