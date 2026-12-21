Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35623606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=bv+pBo/L
Received: from list by lists.xenproject.org with outflank-mailman.1543860.1719213 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSr-0001WO-JL; Mon, 21 Dec 2026 11:22:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543860.1719213; Mon, 21 Dec 2026 11:22:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSr-0001UP-3Y; Mon, 21 Dec 2026 11:22:01 +0000
Received: by outflank-mailman (input) for mailman id 1543860;
 Mon, 21 Dec 2026 11:21:59 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xfbSp-00015M-JT
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:21:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbSo-0057rF-Vr
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:21:59 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bd0-2eae-0a2a0a5409dd-0a2a4507c948-24
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:21:58 +0100
Received: from [52.101.229.95]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bd3-b4ea-0a2a45070019-3465e55fd8a1-4
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:21:58 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS9P286MB7953.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:474::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:21:52 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 11:21:52 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=valinux.co.jp header.i="@valinux.co.jp" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zCLN9AjZGzVUN3QjDrR2aZAc8uWxPuuMivAsdQUEJ/ANXIexAcnrpPNPDdiMM1T+mWxXHnDjrkIEtXVB+7w0VcRB5bvbYL9pdRUhhWtp8yAFoAumIqd34IwB/gxmr9VNqsn1SJweapqEabbI7Jukac/Gc9of/7p7jr6JmjyfABSTiqqlYg4krMWt3IyHNBVKr0v4Io7NWjPaVuu8tR6Bf9Ib4wf4ymx7k60mVvEn0vdvF2YZh2yV/f4OthLg60TgGSRTI1kPar6tJ8Q0+8WDk5GKUgFT4/8EUhRGhtsvnIw9rCIoV7BH2GTGoz7HTQb/p55IYqLlba7naFOU0xdVYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aVsmRGO1AMRO7DES9U+rz8W9RjyJIML+qa0kQAFwEMo=;
 b=TRFOqaGKtngpHUTmFex5bxrppEfv7xPybcOT+cvdrSHbpysXJeBPshtQIuGJqbGA9i21ZL/qj0brQD8A8vAFb2Z3kvoMdwKbn6y8BwIEy2qwvP4kjo6MXfBgIi6VrAgYaE5RbZzxa81vIdafNGW7ZjCVnbzuii5jawfjyF6SBQkWsuYBYLyn/X+tBWW8YLigJY3T+b5PwWY2uphKRs6osc/uSQ/Dof3qeTOKdJl+kzi4BRKNGBxn37fvCLMOvzBhMZSz05+iIL+MAGqku6GtqUs+SMX8T5B7efJA2Cs3ySw5WV7gi9MHhFaVN+VgBMsZoW7JA8YFnuAkK98dcDCqag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aVsmRGO1AMRO7DES9U+rz8W9RjyJIML+qa0kQAFwEMo=;
 b=bv+pBo/L6fmz3C9cIZKgXlZldxbt8eCoukKtgNHcf9JKbgynfNd7vG+3Pb9ycw1P81uJpMgujUQvMwFFXysFbLBtL5s6dkEmC3ssMWo9XClwVNm9Rjg8Y6GrGWapIihPMIsxIgIATgOFpUUG7aJP7sMXWNKmjQ4l/KlfXVXJWCE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: michal.orzel@amd.com,
	jbeulich@suse.com,
	Hirokazu Takahashi <taka@valinux.co.jp>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Jan Beulich <jan@xenproject.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH v4 11/30] xen/arm: acpi: Apply SRAT memory affinity information to membanks
Date: Mon, 21 Dec 2026 20:20:47 +0900
Message-ID: <20261221112107.338468-12-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221112107.338468-1-taka@valinux.co.jp>
References: <20261221112107.338468-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYWP286CA0021.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:262::12) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|OS9P286MB7953:EE_
X-MS-Office365-Filtering-Correlation-Id: d3294c29-9d82-43ab-403b-08df5f549cb8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|10070799003|6133799003|10067099003|261009223027099003|22082099003|18002099003|261028144727099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	QvNFnNd/KEUSnmAghceKb3sA+MpV+Hrvewyjqc5iXn6KHrH7+XR6/XIi/CAHKQ7C5cHjHZgiARhhCznsyTmFX+rt2n2zK7OrBTX/T2zux7B6rAJNW4J0efhVzltjAt64OpLcT3KOyExIHagfPaaAEEFhixhcTYrz8djZDcXs3jcBSAzzFkRZrmRxqkiytI6oCcvGxqkYupWKqnuup3U2a4+lNlEuAFY6T1ybH/dY88UWYrb3e29eZl27glx4FLReQtrGRzdu1Fm60na6xQ5U0E7twcU2oxFsxPaUXosnwWX18x5XZxb47shnkiu/m5bcskXDOMjNr9P2T4LhIJzUNzH/sE7gyDTGckOFop+6Go7QJ3Hq+Jeu2KZLSJTmicOmoWo6ZhVmH9p5VnFz+yLc3qFkBi7VuN8Z/0bVfzct4oXuqxZXwDgkqOVJAvCXvLRjbOBu0qn+dMADaI8OYGkgbX50j8wj7qQr7jawM9xcXHCPBgI5NrqgQltbW1Iv3GMcSLrnoINW9iXpFYtYY5fQi+R8bv3sy/OC9kRsIdWe3UTq8yv4cX+ncKs7u3PD5hKtaEEzHem36Wg4RtouRk9cwEaqRwesPez00E0qgDmzeDf2DzhiJHI6qVoLRKLt73eQR6d/rYu0ditBw79uAK1XoiUB9KEW+sefJ3LFlWpevoc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(10070799003)(6133799003)(10067099003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(56012099006)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?vpGDnnfyEYHV86uMeSKAcG4gpc4IOweKlT8ui3hlss5dGd4PWc/qMni+vK7W?=
 =?us-ascii?Q?d70kbgY6jxD39ZxaqNk4W2dgjWMFqag43QQbB4ysXkO0bESPsbPPBSPW3UoN?=
 =?us-ascii?Q?iksH9dzRkup1V1C0a/84H4qziyLNRe2gdAZkTQCOgyg6WJ517luCifv33hFx?=
 =?us-ascii?Q?R9GFjo8fy2+sGyA9sjnmfcuPki526YQtnXgMUERpJLX9ZhS3PbA6U5FNXWDr?=
 =?us-ascii?Q?WBdI0NOI6r97OFl0kvK8yxE5gMm2XYcMZTvb9N0mbJ1AOmbc4vs/8thJCcug?=
 =?us-ascii?Q?94Emar4WD5ZGDG6GF90tMhP01OnecpBni6ntczBgokdBhzbIwNIcIHpXytHu?=
 =?us-ascii?Q?3B67IozzMWXyOtj5UybJ54ay4HfrTq9VCKSNj5wAUx7kFd6ajDxI6Vlj2dyG?=
 =?us-ascii?Q?MlleFY8Hk+Flu7vh5s4Z2YWhee0kSiKf1wIm3Pl0wvHTy8YhnP/JqPlZA7lM?=
 =?us-ascii?Q?8UdEPlJARMKSBQzb8ptWXw5Quwlx9QeTlZRee9rc247Sb1Bm86tq+Byu0LxA?=
 =?us-ascii?Q?OEKasK2hlsNKzPqVJDvlDFUPDADYiDUtxrvKAfahSbIPKxeVL0Bqn1YFC521?=
 =?us-ascii?Q?9YfI5a8mtjlfNTbbfZxg9PFpqWQrW2jqHb2vYVj9xtE17+MdbYWeWNL2Ck6C?=
 =?us-ascii?Q?eD9RXv6QRtqYsKmTfZQdRcNgSARCpMxJIknOdyIhvWs8mP4wvxQgQiAy5jiu?=
 =?us-ascii?Q?hMj2UXHhxcDRF9qId9JdV0HS4Dq+51NdCX6DHIRGgdHDXgBaD9a6tQiqhYuk?=
 =?us-ascii?Q?LMsJZkhSFkhEb+dq8MpOPoMRP/daZZGTedeRiEJZmfm1r5590pnnBq3Dg8Rs?=
 =?us-ascii?Q?AeCffFhBhR40yA5k/spWESnm8ZvOj3dJe9z4J09txy4YHWMh8g6g8KPtGSxT?=
 =?us-ascii?Q?9FyvgiDxPBNg5Fib0RW0KCIibNTD6SEM2FBDzeOSMMk73wjbfQx1UJxH+tK0?=
 =?us-ascii?Q?5mE2VPlVK2WQQN2ZGja0Khqbsrbt4tlYsUVdksKBLlSVntMSufPzmpEWCCnR?=
 =?us-ascii?Q?qfZwlOv12BgaJgtUd8iaaIO2lcM0I21WKgYoOPAmMByyTZa1AgIprESEwRWU?=
 =?us-ascii?Q?OCC8Gl/Xkos2iSfncjCLxCA8IJeWN1RYDu3VFHZz5eLykJ13P4yuVKBPTLXz?=
 =?us-ascii?Q?VQkkKsXzaVkXfuS11SOJANSLdiHrJeVwdBvF24ZJRIIuIlBX4Eu1v1GOJGMA?=
 =?us-ascii?Q?6bciabGWG6w7xE3TsjTSDtR6caEOGWaHVmWsMY3WhteBJ3i+evzD6pWIw9dj?=
 =?us-ascii?Q?kIRauRXXiaUQmROPr4FH4KFCyS+TKj7iJ3hMP3+lXaL+xqtrDHzCD46IP6oo?=
 =?us-ascii?Q?VkhH/dN/okgr6q7I019n7WJfKw3BbrSNsARLXJQPJWMqCwUjJD/OAdP8dMwN?=
 =?us-ascii?Q?VugWaRWDl7gDo8wxGzkT8FxGKcZJH/coA9YV0Dr+R7UjGFR8HbmkGqdva8HL?=
 =?us-ascii?Q?jVs0P3Bz4njdniCPnGD04iZtpMoIG5JTc7dz2Aegm32Cspri6aiNJQigc7dq?=
 =?us-ascii?Q?kRWKjCqe+qmA/i0i/X5tm7lzsxHza8sUlc28VFDjGxJVeph4Yc/0kxXa2WwC?=
 =?us-ascii?Q?3YCVuw2B2zQ+IwBylMApY4PzsyNtzW4TedNspjiE5ptwZY6F59D/GTrFiWFQ?=
 =?us-ascii?Q?RycY+DHVxz4Cl+uGqmOHIni6SL9vME8EhsI5WzJuXhH2dMPXILLU+thnKB66?=
 =?us-ascii?Q?Ftjufz6T3oEPptXqtBBAK3ExMhq1qxg5TPf4p3JkKIAMVawkP7m64oUgfQQT?=
 =?us-ascii?Q?sUM4S1Hv9q8h5PjoY5w2KgNgbpDfSXFsKF/mQhUpwFaP3rKbNEDl79zQxGX7?=
X-MS-Exchange-AntiSpam-MessageData-1: tCa3wvZTCZCxOw==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: d3294c29-9d82-43ab-403b-08df5f549cb8
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:21:52.2658
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BlcUUFERr9ycpPbg01fWcf0bx9WBzQd+a6i6Vq3bIMtUafGlWuCRuHhuqm1O13GGOZv6pJix0vI7+MXTG5bOFQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB7953
X-purgate-ID: tlsNG-ef75cf/1797852118-3C817AE4-31170EAF/0/0
X-purgate-type: clean
X-purgate-size: 9189
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Extract NUMA information from the ACPI SRAT Memory Affinity
structures during Xen boot, and apply it to the membanks
managing physical memory regions.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
Changes in v4:
- Support passing NUMA information to Xen when booting via ACPI as well.
- Move prototypes of functions required when NUMA is enabled from the
  x86-specific header to the common `xen/include/xen/numa.h` header.


 xen/arch/arm/numa.c             |   6 -
 xen/arch/x86/include/asm/numa.h |   3 -
 xen/common/gen-numa.c           |   5 +
 xen/drivers/acpi/srat.c         | 192 ++++++++++++++++++++++++++++++++
 xen/include/xen/acpi.h          |   4 +
 5 files changed, 201 insertions(+), 9 deletions(-)

diff --git a/xen/arch/arm/numa.c b/xen/arch/arm/numa.c
index 9286428d5a..b27db16289 100644
--- a/xen/arch/arm/numa.c
+++ b/xen/arch/arm/numa.c
@@ -4,7 +4,6 @@
  */
 
 #include <xen/bootinfo.h>
-#include <xen/dt-numa.h>
 #include <xen/init.h>
 #include <xen/numa.h>
 
@@ -13,11 +12,6 @@ bool arch_numa_disabled(void)
     return false;
 }
 
-unsigned int numa_node_to_arch_nid(nodeid_t n)
-{
-    return numa_node_to_dt_nid(n);
-}
-
 int __init arch_numa_setup(const char *opt)
 {
     /* parse "numa=" option */
diff --git a/xen/arch/x86/include/asm/numa.h b/xen/arch/x86/include/asm/numa.h
index 6ac4abc420..65cfa4f261 100644
--- a/xen/arch/x86/include/asm/numa.h
+++ b/xen/arch/x86/include/asm/numa.h
@@ -5,11 +5,8 @@
 
 typedef u8 nodeid_t;
 
-extern int srat_rev;
-
 #define ZONE_ALIGN (1UL << (MAX_ORDER+PAGE_SHIFT))
 
-extern nodeid_t setup_node(unsigned int pxm);
 extern void srat_detect_node(int cpu);
 
 extern nodeid_t apicid_to_node[];
diff --git a/xen/common/gen-numa.c b/xen/common/gen-numa.c
index 0f887c01cd..4c2283fb18 100644
--- a/xen/common/gen-numa.c
+++ b/xen/common/gen-numa.c
@@ -64,3 +64,8 @@ void __init numa_distance_table_init(void)
     else
         ; /* TODO: Initialize the distance-map table with ACPI SLIT */
 }
+
+unsigned int numa_node_to_arch_nid(nodeid_t n)
+{
+    return acpi_disabled ? numa_node_to_dt_nid(n) : numa_node_to_pxm(n);
+}
diff --git a/xen/drivers/acpi/srat.c b/xen/drivers/acpi/srat.c
index 32c530c2a5..4731c036a5 100644
--- a/xen/drivers/acpi/srat.c
+++ b/xen/drivers/acpi/srat.c
@@ -4,15 +4,203 @@
  */
 
 #include <xen/acpi.h>
+#include <xen/bootinfo.h>
 #include <xen/init.h>
+#include <xen/lib.h>
+#include <xen/numa.h>
+
+struct pxm2node {
+    uint32_t pxm;
+    nodeid_t node;
+};
+
+static struct pxm2node __read_mostly pxm2node[MAX_NUMNODES] =
+    { [0 ... MAX_NUMNODES - 1] = { .node = NUMA_NO_NODE } };
+
+static inline bool node_found(unsigned int idx, uint32_t pxm)
+{
+    return (pxm2node[idx].pxm == pxm) && (pxm2node[idx].node != NUMA_NO_NODE);
+}
+
+uint32_t numa_node_to_pxm(nodeid_t n)
+{
+    unsigned int i;
+
+    if ( (n < ARRAY_SIZE(pxm2node)) && (pxm2node[n].node == n) )
+        return pxm2node[n].pxm;
+    for ( i = 0; i < ARRAY_SIZE(pxm2node); i++ )
+        if ( pxm2node[i].node == n )
+            return pxm2node[i].pxm;
+    return 0;
+}
+
+nodeid_t pxm_to_node(uint32_t pxm)
+{
+    unsigned int i;
+
+    if ( (pxm < ARRAY_SIZE(pxm2node)) && node_found(pxm, pxm) )
+        return pxm2node[pxm].node;
+
+    for ( i = 0; i < ARRAY_SIZE(pxm2node); i++ )
+        if ( node_found(i, pxm) )
+            return pxm2node[i].node;
+
+    return NUMA_NO_NODE;
+}
+
+nodeid_t __init setup_node(uint32_t pxm)
+{
+    nodeid_t node;
+    unsigned int idx;
+    static unsigned int __initdata nodes_found = 0;
+
+    BUILD_BUG_ON(MAX_NUMNODES >= NUMA_NO_NODE);
+
+    node = pxm_to_node(pxm);
+    if ( node != NUMA_NO_NODE )
+        return node;
+
+    if ( (pxm < ARRAY_SIZE(pxm2node)) && (pxm2node[pxm].node == NUMA_NO_NODE) )
+    {
+        /* Try to maintain indexing of pxm2node by pxm */
+        idx = pxm;
+        goto finish;
+    }
+
+    for ( idx = 0; idx < ARRAY_SIZE(pxm2node); idx++ )
+        if ( pxm2node[idx].node == NUMA_NO_NODE )
+            goto finish;
+
+    printk_once(XENLOG_WARNING
+                "SRAT: Too many proximity domains (%#x)\n", pxm);
+
+    return NUMA_NO_NODE;
+
+ finish:
+    if ( nodes_found >= MAX_NUMNODES )
+        return NUMA_NO_NODE;
+
+    node = nodes_found++;
+    pxm2node[idx].pxm = pxm;
+    pxm2node[idx].node = node;
+
+    return node;
+}
 
 void __init acpi_numa_slit_init(struct acpi_table_slit *slit)
 {
 }
 
+static int __init membank_assign_numa_node(struct membanks *mem,
+                                           paddr_t srat_start,
+                                           paddr_t srat_size,
+                                           nodeid_t node)
+{
+    paddr_t srat_end = srat_start + srat_size;
+    unsigned int i;
+
+    for ( i = 0; i < mem->nr_banks; i++ )
+    {
+        paddr_t bank_start = mem->bank[i].start;
+        paddr_t bank_end = bank_start + mem->bank[i].size;
+        paddr_t ov_start = max(bank_start, srat_start);
+        paddr_t ov_end = min(bank_end, srat_end);
+        unsigned int extra_banks;
+
+        if ( ov_start >= ov_end )
+            continue;
+
+        extra_banks = (bank_start < ov_start ? 1 : 0) +
+                      (ov_end < bank_end ? 1 : 0);
+
+        if ( mem->nr_banks + extra_banks > mem->max_banks )
+        {
+            printk(XENLOG_ERR
+                   "NUMA: Too many memory banks after splitting for SRAT\n");
+            return -ENOSPC;
+        }
+
+        if ( extra_banks > 0 )
+        {
+            memmove(&mem->bank[i + 1 + extra_banks], &mem->bank[i + 1],
+                    (mem->nr_banks - i - 1) * sizeof(mem->bank[0]));
+            mem->nr_banks += extra_banks;
+        }
+
+        if ( bank_start < ov_start )
+        {
+            mem->bank[i].size = ov_start - bank_start;
+            i++;
+            mem->bank[i] = mem->bank[i - 1];
+        }
+
+        mem->bank[i].start = ov_start;
+        mem->bank[i].size = ov_end - ov_start;
+        set_numa_nodeid(&mem->bank[i], node);
+
+        if ( ov_end < bank_end )
+        {
+            i++;
+            mem->bank[i] = mem->bank[i - 1];
+            mem->bank[i].start = ov_end;
+            mem->bank[i].size = bank_end - ov_end;
+            set_numa_nodeid(&mem->bank[i], bank_start < ov_start ?
+                            get_numa_nodeid(&mem->bank[i - 2])
+                            : NUMA_NO_NODE);
+        }
+    }
+
+    return 0;
+}
+
 void __init
 acpi_numa_memory_affinity_init(const struct acpi_srat_mem_affinity *ma)
 {
+    uint32_t pxm;
+    nodeid_t node;
+
+    if ( numa_disabled() )
+        return;
+
+    numa_fw_nid_name = "PXM";
+
+    if ( ma->header.length != sizeof(struct acpi_srat_mem_affinity) )
+    {
+        numa_fw_bad();
+        return;
+    }
+
+    if ( !(ma->flags & ACPI_SRAT_MEM_ENABLED) )
+        return;
+
+    if ( !numa_memblks_available() )
+    {
+        dprintk(XENLOG_WARNING,
+                "Too many numa entries, try bigger NR_NODE_MEMBLKS!\n");
+        numa_fw_bad();
+        return;
+    }
+
+    pxm = ma->proximity_domain;
+    if ( srat_rev < 2 )
+        pxm &= 0xff;
+    node = setup_node(pxm);
+    if ( node == NUMA_NO_NODE )
+    {
+        numa_fw_bad();
+        return;
+    }
+
+    if ( membank_assign_numa_node(bootinfo_get_mem(), ma->base_address,
+                                  ma->length, node) < 0 )
+    {
+        numa_fw_bad();
+        return;
+    }
+
+    if ( !numa_update_node_memblks(node, pxm, ma->base_address, ma->length,
+                                   !!(ma->flags & ACPI_SRAT_MEM_HOT_PLUGGABLE)) )
+        numa_fw_bad();
 }
 
 void __init acpi_numa_arch_fixup(void) {}
@@ -20,11 +208,15 @@ void __init acpi_numa_arch_fixup(void) {}
 void __init
 acpi_numa_processor_affinity_init(const struct acpi_srat_cpu_affinity *pa)
 {
+    printk(XENLOG_WARNING
+           "This architecture doesn't have Processor Local APIC/SAPIC affinity");
 }
 
 void __init
 acpi_numa_x2apic_affinity_init(const struct acpi_srat_x2apic_cpu_affinity *pa)
 {
+    printk(XENLOG_WARNING
+           "This architecture doesn't have Processor Local x2APIC affinity");
 }
 
 /*
diff --git a/xen/include/xen/acpi.h b/xen/include/xen/acpi.h
index b3dc3e8c46..9eceefa82f 100644
--- a/xen/include/xen/acpi.h
+++ b/xen/include/xen/acpi.h
@@ -63,6 +63,7 @@
 extern acpi_physical_address rsdp_hint;
 
 extern bool opt_acpi_verbose;
+extern int srat_rev;
 
 enum acpi_interrupt_id {
 	ACPI_INTERRUPT_PMI	= 1,
@@ -155,8 +156,11 @@ static inline int acpi_init_cpu_topology(void)
 #ifdef CONFIG_ACPI_NUMA
 nodeid_t pxm_to_node(unsigned int pxm);
 int acpi_numa_init(void);
+nodeid_t setup_node(unsigned int pxm);
+unsigned int numa_node_to_pxm(nodeid_t n);
 #else /* CONFIG_ACPI_NUMA */
 static inline int acpi_numa_init(void) {return 0;}
+#define numa_node_to_pxm(n) (n)
 #endif /* CONFIG_ACPI_NUMA */
 
 int get_cpu_id(u32 acpi_id);
-- 
2.43.0


