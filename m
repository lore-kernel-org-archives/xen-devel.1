Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB8A606A31C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 07:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=HTnt7yIy
Received: from list by lists.xenproject.org with outflank-mailman.1507385.1700398 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXvyk-0001dL-Vq; Mon, 30 Nov 2026 07:39:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507385.1700398; Mon, 30 Nov 2026 07:39:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXvyk-0001dE-T3; Mon, 30 Nov 2026 07:39:14 +0000
Received: by outflank-mailman (input) for mailman id 1507385;
 Mon, 30 Nov 2026 07:39:13 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <chunjie.zhu@citrix.com>) id 1xXvyj-0001cl-Gs
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 07:39:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXvyi-004RqD-TS
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 08:39:12 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b0d281d-bab6-0a2a0a5309dd-0a2a450bb8cc-12
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 08:39:12 +0100
Received: from [52.101.48.29]
 (helo=MW6PR02CU001.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b0d281e-b7e8-0a2a450b0019-3465301d57fb-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 08:39:12 +0100
Received: from DSWPR03MB989140.namprd03.prod.outlook.com (2603:10b6:8:362::8)
 by LV1PR03MB989657.namprd03.prod.outlook.com (2603:10b6:408:3f4::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 07:39:09 +0000
Received: from DSWPR03MB989140.namprd03.prod.outlook.com
 ([fe80::ffb:8708:b9c5:4f81]) by DSWPR03MB989140.namprd03.prod.outlook.com
 ([fe80::ffb:8708:b9c5:4f81%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 07:39:09 +0000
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
 b=EOds/1s/NNDt/2c83bNkhD0lKHxEI1cLaaca4V8Wl0TnQ3PYTAG29/9jnOxtfgH7tD2v8L3XjaBDxiI0NBzNxIz+FdjWTD50cAgWIBUviCYVEm96YyzJyuelkuTXf5x/G1PFJYeWPNx3zFeB+Fuoampg2hyP1mE1W4DcBef68LDS7vHU0KqYgk+IroLeFE7aHVZpdK99rl8UdDRWFd0gzgV8K/80TUIB6HAFC2hvunf9T4zESEiWgNUAtNkix5PJfqYbX/04xMAjRi7Ww2jTvrxJKHEVvwuCKb6B5Oq2t2MKvCdiaQVXjGcqCrBI3oUURFLkwSVGaeVw6Paj+AnI1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2KKzCTdmsoYSIyXmHKyJsfz2wTYqLR+pPWrVkNPLkus=;
 b=r4+3cKRaVN686Jf8TfS3sxH7u5LonVWhxL0Du80qMnOymohV28gNt0c4iqOXyezNdwJirJGkxSg39RtKc1U1M21gXYdSMHOXj1WNoIfjeXonFNWXkGr2iyyfhReqLzShl1phjgOAGAC4mDII620HTWtMTRpvZEw3yqauP9hCPkKs/L5Fhr1bRRpmVfZGDQ4NREozxi5naPRJfZkwfJ9hlf8f6Q+J7DPv13FuIfb0CgviE10GHRjSyJeclOQSa373CfluihzoPVQHzPEEt4ilNVIs5dyYx+P9HdN/kFDY1JkklRRKprxe5d+VW5+wAsiGXdGIbcBy2BlRVF/PFew6Ow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2KKzCTdmsoYSIyXmHKyJsfz2wTYqLR+pPWrVkNPLkus=;
 b=HTnt7yIyhiArnWI++Oga3KU3hMJqIOsGJv64FHVx2NQiAeuKhJJ9cE0aQK1vUZ4SD1N4eppF1lgkm3SjKh4J9qmJ8N0ADBx+d+v9PRemqZampyt++NaGbho6BSDaJ72+WzLBC4RuSws48KF/9h0GEwSNtZibeXII6GpdhI/tEzM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: chunjie.zhu@citrix.com
To: xen-devel@lists.xenproject.org
Cc: jbeulich@suse.com,
	andrew.cooper3@citrix.com,
	roger@xenproject.org,
	teddy.astie@vates.tech,
	Chunjie Zhu <chunjie.zhu@citrix.com>
Subject: [PATCH v1 1/2] x86/cpuid: Hide XSAVES from nested VMX guests
Date: Mon, 30 Nov 2026 15:38:49 +0800
Message-Id: <20261130073850.22478-2-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130073850.22478-1-chunjie.zhu@citrix.com>
References: <20261130073850.22478-1-chunjie.zhu@citrix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0052.apcprd02.prod.outlook.com
 (2603:1096:4:1f5::20) To DSWPR03MB989140.namprd03.prod.outlook.com
 (2603:10b6:8:362::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSWPR03MB989140:EE_|LV1PR03MB989657:EE_
X-MS-Office365-Filtering-Correlation-Id: 021b133e-9b4b-43c6-0628-08df4eb50558
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|6133799003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	IJI9zmCwJLYKin76R971n1o1j5AMlGW745KMQS7YvDlE/HHATtL2TPw4Z8+WM7qV5NrQHawIbeg+PiJpWtM494OPm4U8RDjs1K9V/+ZrDnERRxoqLS2UGgUqCM4pY5/x9rHlwNbLJZmWBPivfkT7+LBXvCgKg6F+wLQfG2DW4F+EzdgpxDh9K4ga5mBr2r1inDVfk+RlRkUWWwMCH4eWbmOOvT72pnmuPVucc13YpjzpPNsFJ9xaTUAPMFjBw9hkJwP+1Rz36eqEG/CD+kX7MhJtFIQBjf6P9PNsP9clD8Uq0uu0MoqoHipUEHLo13hxNOmxTI9vxOHGTTysdaPb06ErV/9sx1lZ5ZH8eaLpux2e7jUtiURlC2RV9Y6FWdfxVvqu/knG0hJWwDreeaJiRQl24fc23J/9jJbCXPrlCCo7x4CS5iyUot2HUsktO2DRA3t+/GnuogeWqFBXY8YFpBJE7UCLLMKMmOcoML7UyO0M0LznJBnkaqYgCX/PD7IohABQT4a0yf9eoj4rH9Dsc0M+PizgiP/mqE7TXR7z4onAv4XcL391jAEyktsKMMHUUalu26BUhxclIPP5MnoNRTx8dgT+hItjNFgb/0rgAhYHiaG5L9ciymegV4lys+fFJ4RUcTlnr6IZ6IrbadrRzg42KV0AoEQLN9KnmiPN4u8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSWPR03MB989140.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?69T66JTN4cMEjyxmFjUscV5MrvRFlH/ZCO4GQ8zBXb4hLjvK6NI1tGV0Qlg4?=
 =?us-ascii?Q?G29aiKVC9Q1KeDkyMVDcsj/M7Rp8mJlvVKIpfZs35sjhNWYXBajdWq66qIc+?=
 =?us-ascii?Q?i0XBJgEHD71gnHRJTVXdSQej10La83ngxUDBBqf3D2D/l3ggGrH8fNaSKNNl?=
 =?us-ascii?Q?yiJRINE15tUQpYOA5an8XatOgUzkVspfq/kQ3Os2//nXgYkl98YG0PYb9bv9?=
 =?us-ascii?Q?IN6juuinaby4Kwqu3cX+Fl0WhuOZGnDyYyi/q23Evi6Az3EmTbEPHUP4asCb?=
 =?us-ascii?Q?nTro0Vdk279MZftyflb08i/SipeAJeLI5Bi9cjE3Cqwic0ERj/0E374m1EUO?=
 =?us-ascii?Q?2mYKq1efgfaMt2XhR9GC47hpIrAO40W32oI/YMgQNPnAYCrnz0q4Ppvz+Xn2?=
 =?us-ascii?Q?IYBYgQiMYKXdBhFDUNcaujWuTr93RiovgsXma6rVRbU+bM/+RGxv2BIZvP5+?=
 =?us-ascii?Q?chUNvpTh5+IqhCCE8uvBJTawE36JDAGpnmTLGAEj+IpqRYjkBbhEd5u4WfV+?=
 =?us-ascii?Q?DAHBDrmO4DQgSP/W4PVTuH0VJPZWCntwhXRWKa6z+/yRmmKa843jsWnooUGI?=
 =?us-ascii?Q?gnbXDNSZCSHHXnInSm6FeQ6eOxQXTu7cvLguEKxIDQbMmojYG2av4jHaI7/t?=
 =?us-ascii?Q?v/qzS496EpxJ8aIxdIg4dZ0TWQYN6YWym6GlE5GZi+MoRVos+6AAssh58OTJ?=
 =?us-ascii?Q?RYHDJ7dGn2TaADWuoOheYdPQY6njQVnv0gQXJyjAUPI5FppJs25bZMCr2LVA?=
 =?us-ascii?Q?sDUZs06dQGHS21JvU9Z4SquXMwxZJTpyhXEjI+XXAHStMGnUzEfR0LT8yTZF?=
 =?us-ascii?Q?Eggrak1ur4GdR5QMBtqPNcTr7qqVnhr1zG/PZf7mII5eIv1I7y1tJ3vTKPVh?=
 =?us-ascii?Q?5aqvXw8EkK9eHRAiYsHA4ncOSZBHl/K7GBuisd46teJm+v/KrFsdNhtHDWx4?=
 =?us-ascii?Q?EoKqx53qIa6WKUtNeN8/wAmjapQfy/MBriCHpmeLOKLRtqW+Tg+Zvzith+pl?=
 =?us-ascii?Q?xTajQeHui+yDvIv/bgGAF95lMeyiAcpCiOwfH1j39kw+gc+oGzUngdpyIvM3?=
 =?us-ascii?Q?C2ZbL5wS682uu4noVp6LNLEQyTpZZMJ9eTsXErTH3QySAG9LoJoI/c6/3IcJ?=
 =?us-ascii?Q?awqdKHII8DeGYupU0YG2uLlQ7z8i7xFZsbSmkzhbFmdu6nPsaQzuxube33Mj?=
 =?us-ascii?Q?VIEWC1lhM90NOYOgvHvfr1Ngg6Z20jKvEmDiELwc0e8eKZacWWyclymcm3Tk?=
 =?us-ascii?Q?5d22T1LY36YPKT63hrYPRMq9MuBAH/BkifXzgtJV9SFbTFelC6WfRvoxmhpQ?=
 =?us-ascii?Q?R95Q+d+Cc4nvZlnTktNJ/YnFGdEzLaMUxS2bXQdEWfjrtjM5LGlfp8q0Gb5W?=
 =?us-ascii?Q?HLX2BqmKHH+9WiijjH5kXidK78vBIPRMxcRMT7mWwMYESirzTH2EddrDdcB3?=
 =?us-ascii?Q?TL5rKaPFHpRn1thBHpsR/PG84/l0x7I3sKwxQ0JNk48iIoonycGpyCtPM5N1?=
 =?us-ascii?Q?Rzk4QA25WuzKG6xPmyVjHEGkLDgStHmZHLEo9HxENLw0Jw2+QaY6iDqmR4LK?=
 =?us-ascii?Q?/D2/PdqmosR1p1A8gnqcnpnwbtBHtHy9crHCDpGDvf7othnGaXscfxrsTHur?=
 =?us-ascii?Q?xQOJujmwAWl2r8uvFhlNfhh2rpFNlTz28UDETbdcJz9931W3Wee2pZi5o7l4?=
 =?us-ascii?Q?vkPLdZD+5zfc5RnjtLPqHE/CS6+DKnuKGMrypK83t3oLbAvySoKqeaW7c+LW?=
 =?us-ascii?Q?qEg/8uXh+Q=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 021b133e-9b4b-43c6-0628-08df4eb50558
X-MS-Exchange-CrossTenant-AuthSource: DSWPR03MB989140.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 07:39:09.8038
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nomY/MnT0AnVGD8ak0gWT40zkzKCNXESrM+05J/M9YriWDAsBVi+OZd4QMMJVefbUmFzOYmsWHpSWDcrsanGRw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR03MB989657
X-purgate-ID: tlsNG-42698a/1796024352-A82F49EA-43951C7A/0/0
X-purgate-type: clean
X-purgate-size: 1901
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chunjie Zhu <chunjie.zhu@citrix.com>

Hyper-V (hvix64) requires the "enable XSAVES/XRSTORS" secondary
VM-execution control to be available whenever CPUID reports XSAVES, and
refuses to start otherwise.  Nested VMX does not offer that control to L1,
so a Hyper-V L1 sees an inconsistent view and fails early during boot.

Clear the XSAVES bit in CPUID.0xD[1].EAX, along with the IA32_XSS supported
bits in ECX:EDX, for HVM guests which have nested virt enabled and are
exposed VMX.

Signed-off-by: Chunjie Zhu <chunjie.zhu@citrix.com>
---
 xen/arch/x86/cpuid.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/xen/arch/x86/cpuid.c b/xen/arch/x86/cpuid.c
index a9aeb2d268ad..0e79ce67dd3f 100644
--- a/xen/arch/x86/cpuid.c
+++ b/xen/arch/x86/cpuid.c
@@ -8,6 +8,7 @@
 #include <asm/cpu-policy.h>
 #include <asm/cpuid.h>
 #include <asm/guest-msr.h>
+#include <asm/hvm/nestedhvm.h>
 #include <asm/hvm/viridian.h>
 #include <asm/xstate.h>
 
@@ -477,6 +478,19 @@ void guest_cpuid(const struct vcpu *v, uint32_t leaf,
             if ( p->xstate.xsavec )
                 res->b = xstate_compressed_size(v->arch.xcr0 |
                                                 v->arch.msrs->xss.raw);
+
+            /*
+             * Hyper-V (hvix64) requires the "enable XSAVES/XRSTORS" secondary
+             * VM-execution control whenever CPUID reports XSAVES.  Nested VMX
+             * does not offer that control, so hide XSAVES (and the XSS state
+             * components) from nested VMX guests.
+             */
+            if ( is_hvm_domain(d) && nestedhvm_enabled(d) && p->basic.vmx )
+            {
+                res->a &= ~(1u << 3); /* XSAVES */
+                res->c = 0;           /* IA32_XSS supported bits */
+                res->d = 0;
+            }
             break;
         }
         break;
-- 
2.34.1


