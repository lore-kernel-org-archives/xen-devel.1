Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A343E606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 01:04:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=tWDDeewg
Received: from list by lists.xenproject.org with outflank-mailman.1533543.1715434 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xddQy-00041l-Ow; Wed, 16 Dec 2026 01:03:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533543.1715434; Wed, 16 Dec 2026 01:03:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xddQy-00041c-Ll; Wed, 16 Dec 2026 01:03:56 +0000
Received: by outflank-mailman (input) for mailman id 1533543;
 Wed, 16 Dec 2026 01:03:54 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <takakura@valinux.co.jp>) id 1xddQw-00041O-LW
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 01:03:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xddQw-001Rj0-2J
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 02:03:54 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <takakura@valinux.co.jp>)
 id 6b21e367-bab6-0a2a0a5309dd-0a2a4504e782-10
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 02:03:54 +0100
Received: from [52.101.229.120]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <takakura@valinux.co.jp>)
 id 6b21e377-b57f-0a2a45040019-3465e57874a4-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 02:03:53 +0100
Received: from TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:511::19) by TY7P286MB375520.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:402::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 01:03:49 +0000
Received: from TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 ([fe80::5f8d:a6bf:3b84:5a82]) by TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 ([fe80::5f8d:a6bf:3b84:5a82%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 01:03:49 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=valinux.co.jp header.i="@valinux.co.jp" header.h="From:Date:Subject:Message-Id:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nvv9S/ajwvyZoYJ06ZZJGKonz2d1aonUgU77SsbZGnrWRn6YEHGjDgLD9Nz+0ED9JtTZD8PPC8dQnxJs8s97YEEIHw312QhBtERYXmNT4U2kfuFGPlINm+vxMohB91Klup4QS2XE2QXim+YFYkhjmIDp5AIaanDg8/yIf7EsHF+QHYQV809zIxgem1CwFtFVWqUtFk6oBcuqDmm8/HiNdUYHxFcxMNlCRFETcJ/nXk++KP9mpiwjuKAjgHS7sgxaZyiuJNWDVPWd4Hd+Alry9+pHYAAsJU3Vwzl2NgQbHfg+LdyxA0iEEkBNFNHDoqjdzrBjhI7+xe5B1elbYSxjPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TeiQgjFp62NmcevKm917WNz8ggPrnvRxc2hi/ebT91M=;
 b=H8eFdgySWxUnPq1/RP2rjeNXcjmFrTOttYGRZ48EprpPCnFPTquIJfYrImyuPN7/5FI3+YVZ3fuAPW7BrruNdlSfFdffCCbH5a9aRlW9ST26cSwe+ov8iHG+xT3CJC8ds1lcvy7iTlk4MVZtcXk8p2NJ3EabuOCzWdwzGTsrZX3VTfuaXBwqw6WZ3ElpBiq7oAuod81MAq/yCIbwBjzzFQOwePrO6SjoSHqBjckK4POz67RCFMA3wvmbpahw8YsV7z/L5syXJ3wmQtLd+chgs7kJ0trQYuxz4sIvx7rs+WNKCrkzfGHiODFUqSJIGp3jbOFwI0PVQ6I5KG4JNEa1jA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TeiQgjFp62NmcevKm917WNz8ggPrnvRxc2hi/ebT91M=;
 b=tWDDeewg3mHvlMFSfrlajQdmvbLQIbv1EH6rlOE/pVXmUaD2kwbu+OY7OGoJromvKYIq7FyaWXbXRggo5NEqY9i4yxuW5cmCUO5QQDNoo0pHYyvyrzq8WrK1bX0uWJt/4dnK2+C5V/1fBOZlhYA81pCgvVaXN4YwiWyLPfNfHCo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Ryo Takakura <takakura@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: jbeulich@suse.com,
	andrew.cooper3@citrix.com,
	roger@xenproject.org,
	teddy.astie@vates.tech,
	ross.lagerwall@citrix.com,
	bernhard.kaindl@citrix.com,
	Ryo Takakura <takakura@valinux.co.jp>
Subject: [RFC v2 4/5] xen/x86: livepatch: Enable livepatch tracer
Date: Wed, 16 Dec 2026 10:03:39 +0900
Message-Id: <20261216010339.35878-1-takakura@valinux.co.jp>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216005713.33645-1-takakura@valinux.co.jp>
References: <20261216005713.33645-1-takakura@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0292.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c8::17) To TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:511::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY5P286MB319683:EE_|TY7P286MB375520:EE_
X-MS-Office365-Filtering-Correlation-Id: c2332341-2f56-43a1-3640-08df5b1071ad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|56012099006|5023799004|6133799003|3023799007|22082099003|18002099003|261026130827099003|261028144727099003|261022113327099003|261021130227099003|261022075727099003|261026140227099003|261022105027099003|261022115727099003|261026121527099003|261021123027099003|261021121427099003|261021133027099003|261026135527099003|261102123227099003|261009223027099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	IQLVzuYsBdKun6K2N96j5dEh1MR3QXIcpfY6txBgtbc7mr2yMKAYTCBuZpypAGO6tn7f7S4fHotQx4ifeQtiS7NpaPSsL94BdaWehsLuG/rDn4QqySoFRXrujiwm5mDcfMk596coIpAe3Boo7ppUoLw3pC2D/+/zsNutfFJuWDsx6v1d+E5IcOaNkDDEFTZSGkkrn8K31x+CX3tlziLJlsl1Gkirj0cKUqhBCl+PYkD8jZ70W2yeW9qdpklzNcBpKlsWu8NTZ37rcUv8xDzKX50222uCrIRRIge6e4/FIuQFYHG3hb6TgTgKfY+g5aKJRhwOzYOx1Cz94jv1qBmskREf88JESF5O4fNZ9ALR8v7GDiGml8FtrP6lVxG/D1OWEq+MdiSBd17hgeJmCGbn3B+fjNWlotBomJWXAEjtKNFXLwGjT/mTwvvjP0SO1Z8KPQ89QpqEjrIoLKUYucj88BgaTpfNjSA8nz4shAeVaRdgI8B/bxv2dTQzAuFlWvvI7+QyPu7xmuj0vqwehj5B7U1kq+8sY8eIARCG+obwv2VVnqAexZFD1u1vGUKvafTMigHm8dHvpEA9YNLJ7Tf9wDgB4d0a/F+jiQfocfl1pMnRLRfY4hQDtLqrNH0/jIKebJYLQLH4awgIKno8HcOWX0n5co5AeSwJdZYpwnkBl0Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(56012099006)(5023799004)(6133799003)(3023799007)(22082099003)(18002099003)(261026130827099003)(261028144727099003)(261022113327099003)(261021130227099003)(261022075727099003)(261026140227099003)(261022105027099003)(261022115727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261021133027099003)(261026135527099003)(261102123227099003)(261009223027099003)(261021135927099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?scZU8upuCM7m1d5z/5Bk2GHyLauRkwiuM+CR5I/ELA0iuJskZKOO3niWpYc1?=
 =?us-ascii?Q?hTrxi+5BpM7fKQ8wj0aO3nypA60IjGgQYedozSEqkk78XgjPYbaFv21CEXCA?=
 =?us-ascii?Q?T/j/FFBapPoeuv0p3XLUJmRNpxdIruUcHNRBfjX1xlvgZorlX/0gMEG1wLAh?=
 =?us-ascii?Q?pbT1KPAK2AlZohURWomDxky3vIm5QJTyFyB6Yze9oPPjz/gTbS4Q4CiUAlHX?=
 =?us-ascii?Q?ryr2rRRJgvlfeqohJJhrNFk3LnfXh3eCwO/LxsLXo65Gs49xBC79pTmU4WQQ?=
 =?us-ascii?Q?WRKqFbX/BY6qHUpaMyx+Gn0HWxhi3KmEKXzcA/gIHVSH2ltMAI4Td0jqT5as?=
 =?us-ascii?Q?aWLtzslDXnocaO/5FxXRT8XtXFOgykT6mfczAKeWmQXR+m5u86Gd/4Ayr/1N?=
 =?us-ascii?Q?dzW9a/XrJzpCba/3YzfW6ILSoPb3+03iAiWVIJLqNxAsZNM/kAMwwbrA8jUM?=
 =?us-ascii?Q?z7XEEKL5KcJBxDyyJJk8m97ZDb1b++465UD9jNRH0i3eErWc5eTLec7gNU5a?=
 =?us-ascii?Q?mPNrDQxbBfxPVq0aZ6nY80hTWVGFX8XmBfRv3UHHfJ0sfOJU7HvZJIZZakyJ?=
 =?us-ascii?Q?0Ayj6S3aB3UYOOv2wrI8Hc1RcVV7GerVpdzLt0LipYwJ28TR6o8LZGWQEztv?=
 =?us-ascii?Q?eMlUvsqkJGhxZURwqQSfh1Hoouw4fe+740kmIWAUA579Me4/SAplvRvRaYk+?=
 =?us-ascii?Q?KwKJlBIk++eWa6zg17EbjRKlRCO081GtwmGbEhADw8c294uzEGJ276JEHxw8?=
 =?us-ascii?Q?ZtRFZUPXitFK+DfQBCyUvrAJZQTruPYk7WNM/mL2PqhU5pwuoJVErE87TmvE?=
 =?us-ascii?Q?nFP9ZMuS3wUJUux8Y0c/4ybU7+rD3h/eE1F8fJA+pA+TSmSYY7G9qFjVtENO?=
 =?us-ascii?Q?DkCv00fAbg+mh9BLKsTmuCNFE+aFyPyrvXMSEJYUSXwgXAt9+n0vWbsX4aom?=
 =?us-ascii?Q?JW5l/WMlCiTb2ek2xeVH+353OFx7XC+HjkbC7m70kooaADPY9NVv/AKBXGoH?=
 =?us-ascii?Q?vuoWxd2Ak76HIErKOhbqaPyOvKliHgjYqxUfHnkT5rF2bydkQSt7nj9dgU/H?=
 =?us-ascii?Q?BbLgx4OHo/xNPR/L47t2M1+uWQbtUGQ18gkdMKq/VoVF876cQUzR6y3lRY2a?=
 =?us-ascii?Q?YhIaAI9jA0qk4AqxrMbrb6t5uWZgZQyeMJx+E+iYLKPPgKmEKMbGxgD69YQD?=
 =?us-ascii?Q?6h4PAVGd4eGdvZh+e84gwv/8PGh5bjFgKIrdJ7z7Q9IpqKYR80L15u7rOZzf?=
 =?us-ascii?Q?NUCf2Yx2utdfaXq+gaN3IKAT0oLqLesQNQBHLXBKXujS4BOT3AJT9x86jfEw?=
 =?us-ascii?Q?AiD0H2RGOTcPQkyt4iWi6E7+z6rb5GvfqUYpiTK/UnUQbFZNK3obcSeokaJm?=
 =?us-ascii?Q?4hv8msfVRP9iP+zBpitQ0czMgJx8+GdhctZV8WEpGuQO3vLodvOoG3Ko0pGC?=
 =?us-ascii?Q?Exw1hvSggLo83kOwQZNo0xopJvmMe2WHCWXKpNlhDMxK0QCgK7HNSgLmskgo?=
 =?us-ascii?Q?esuqt+2/tpoaeb5SOf/RZzct21rsXwkff1pTWZyubXuz9vaE1vhF3jJmqbpA?=
 =?us-ascii?Q?gIJLVLsm1XAmnx7ORZQJaTP2r9duCtkjf7Joq0KTAq2rW3asJ8bk+7tLDw1v?=
 =?us-ascii?Q?2oetWayJNLmZOWHUBI0TO1p0iC595yu5qYeM5WKNJ0WiMCMP5rVBOmcUml6t?=
 =?us-ascii?Q?D/yGuRdRuPrZ4KpXwX/ztaF+oBeW9jSll/3xYUkxYopjAfDPSXCDM0XDt6Jz?=
 =?us-ascii?Q?vHjyp54jsQ=3D=3D?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: c2332341-2f56-43a1-3640-08df5b1071ad
X-MS-Exchange-CrossTenant-AuthSource: TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 01:03:49.5912
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8E29buNutd0MNo8FTFQU6J2WqWTVLOi6P484TXirlZgLoGOxQ1b7w26MpLMdgEax9+BeOyKOCds9GqVf25e8DQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7P286MB375520
X-purgate-ID: tlsNG-ebf023/1797383034-510DDB50-C8312163/0/0
X-purgate-type: clean
X-purgate-size: 6881
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add x86 support for attaching callbacks using livepatch.

It reserves function entry as NOP(s) and replaces them with:

    call    livepatch_trace_caller

livepatch_trace_caller serves as a trampoline for saving
registers before calling livepatch_trace_dispatcher where
callbacks are invoked. Callbacks receive:

    ip: Address of the traced function
    parent_ip: Address where the traced function was called

This patch will also let x86 use the livepatch tracer.

Signed-off-by: Ryo Takakura <takakura@valinux.co.jp>
---
 xen/arch/x86/Kconfig     |   1 +
 xen/arch/x86/arch.mk     |   3 +
 xen/arch/x86/livepatch.c | 118 +++++++++++++++++++++++++++++++++++++++
 xen/arch/x86/xen.lds.S   |   5 ++
 4 files changed, 127 insertions(+)

diff --git a/xen/arch/x86/Kconfig b/xen/arch/x86/Kconfig
index dbef5cebc7..c71948ab97 100644
--- a/xen/arch/x86/Kconfig
+++ b/xen/arch/x86/Kconfig
@@ -27,6 +27,7 @@ config X86
 	select HAS_KEXEC
 	select HAS_NS16550
 	select HAS_PASSTHROUGH
+	select HAS_PATCHABLE_FUNCTION_ENTRY
 	select HAS_PCI
 	select HAS_PCI_MSI
 	select HAS_PIRQ
diff --git a/xen/arch/x86/arch.mk b/xen/arch/x86/arch.mk
index cd0602a79a..a29f9e759b 100644
--- a/xen/arch/x86/arch.mk
+++ b/xen/arch/x86/arch.mk
@@ -129,6 +129,9 @@ endif
 # Set up the assembler include path properly for older toolchains.
 CFLAGS += -Wa,-I$(objtree)/include -Wa,-I$(srctree)/include
 
+# Reserve entries for livepatch tracing
+CFLAGS-$(CONFIG_PATCHABLE_FUNCTION_ENTRY) += -fpatchable-function-entry=5
+
 # The GNU assembler will interpret '/' as a comment start marker instead of a
 # divide for some ELF targets.  Pass --divide when when available to signal '/'
 # is always used as an operator in assembly.
diff --git a/xen/arch/x86/livepatch.c b/xen/arch/x86/livepatch.c
index 5158e91f7e..54f21e173c 100644
--- a/xen/arch/x86/livepatch.c
+++ b/xen/arch/x86/livepatch.c
@@ -19,6 +19,35 @@
 #include <asm/nmi.h>
 #include <asm/setup.h>
 
+#ifdef CONFIG_PATCHABLE_FUNCTION_ENTRY
+/*
+ * Trampoline for livepatch tracer.
+ *
+ * If livepatch tracing is enabled, function entries reserve five bytes
+ * of NOPs. arch_livepatch_apply_trace() replaces those NOPs with:
+ *
+ *     CALL      livepatch_trace_caller
+ *
+ * On entry to the trampoline:
+ * 0(%rsp): traced function + 5
+ * 8(%rsp): return address to the traced function's caller
+ *
+ * It will then save all the general purpose registers
+ * and calls the dispatcher where registered callbacks
+ * gets invoked.
+ */
+static void __attribute__((no_caller_saved_registers, force_align_arg_pointer,
+                           patchable_function_entry(0, 0)))
+livepatch_trace_caller(void)
+{
+    const unsigned long *frame = __builtin_frame_address(0);
+    unsigned long ip = frame[1] - ARCH_PATCH_INSN_SIZE;
+    unsigned long parent_ip = frame[2];
+
+    livepatch_trace_dispatcher(ip, parent_ip);
+}
+#endif
+
 static bool has_active_waitqueue(const struct vm_event_domain *ved)
 {
     /* ved may be xzalloc()'d without INIT_LIST_HEAD() yet. */
@@ -365,6 +394,95 @@ int arch_livepatch_secure(const void *va, unsigned int pages, enum va_type type)
     return modify_xen_mappings(start, start + pages * PAGE_SIZE, flag);
 }
 
+#ifdef CONFIG_PATCHABLE_FUNCTION_ENTRY
+unsigned long __attribute__((patchable_function_entry(0, 0)))
+arch_livepatch_trace_entry(unsigned long addr)
+{
+    if ( is_endbr64((const void *)addr) || is_endbr64_poison((const void *)addr) )
+        addr += ENDBR64_LEN;
+
+    return addr;
+}
+
+/* Make sure the patch site is in the expected state */
+int arch_livepatch_verify_trace(const struct livepatch_func *trace,
+                               const struct livepatch_fstate *state)
+{
+    const void *new_addr = livepatch_trace_caller;
+    uint8_t expected[ARCH_PATCH_INSN_SIZE];
+    void *site;
+    long offset;
+    long range = ARCH_LIVEPATCH_RANGE;
+    int32_t val;
+
+    if ( state->applied == LIVEPATCH_FUNC_NOT_APPLIED )
+    {
+/* Clang inserts one 5-byte NOP; GCC inserts 5 1-byte NOPs */
+#ifdef __clang__
+        static const uint8_t nops[] = {
+            0x0f, 0x1f, 0x44, 0x00, 0x08,
+        };
+#else
+        static const uint8_t nops[] = {
+            0x90, 0x90, 0x90, 0x90, 0x90,
+        };
+#endif
+
+        site = (void *)arch_livepatch_trace_entry((unsigned long)trace->old_addr);
+
+        /* Make sure the trampoline is within the range */
+        offset = new_addr - (site + ARCH_PATCH_INSN_SIZE);
+        if ( offset < -range || offset >= range )
+            return -EOVERFLOW;
+
+        /* Expect the NOPs generated by the compiler */
+        memcpy(expected, nops, sizeof(expected));
+    }
+    else
+    {
+        site = trace->old_addr + state->patch_offset;
+
+        /* Expect the CALL installed when applying */
+        val = new_addr - (site + ARCH_PATCH_INSN_SIZE);
+        expected[0] = 0xe8; /* CALL rel32. */
+        memcpy(&expected[1], &val, sizeof(val));
+    }
+
+    /* Reject the patching if the site is not as we expect */
+    if ( memcmp(site, expected, sizeof(expected)) )
+        return -EINVAL;
+
+    return 0;
+}
+
+void arch_livepatch_apply_trace(const struct livepatch_func *trace,
+                                struct livepatch_fstate *state)
+{
+    void *site = (void *)arch_livepatch_trace_entry((unsigned long)trace->old_addr);
+    const void *new_addr = livepatch_trace_caller;
+    uint8_t insn[ARCH_PATCH_INSN_SIZE];
+    int32_t val = new_addr - (site + ARCH_PATCH_INSN_SIZE);
+
+    state->patch_offset = site - trace->old_addr;
+
+    insn[0] = 0xe8; /* CALL rel32. */
+    memcpy(&insn[1], &val, sizeof(val));
+
+    /* Save the instructions before patching */
+    memcpy(state->insn_buffer, site, sizeof(insn));
+
+    memcpy(site, insn, sizeof(insn));
+}
+
+void arch_livepatch_revert_trace(const struct livepatch_func *trace,
+                                         struct livepatch_fstate *state)
+{
+    /* Restore the site with the saved instructions */
+    memcpy(trace->old_addr + state->patch_offset,
+           state->insn_buffer, ARCH_PATCH_INSN_SIZE);
+}
+#endif
+
 void __init arch_livepatch_init(void)
 {
     void *start, *end;
diff --git a/xen/arch/x86/xen.lds.S b/xen/arch/x86/xen.lds.S
index e25863f331..31b7336b03 100644
--- a/xen/arch/x86/xen.lds.S
+++ b/xen/arch/x86/xen.lds.S
@@ -129,6 +129,11 @@ SECTIONS
        *(.data.rel.ro)
        *(.data.rel.ro.*)
 
+       . = ALIGN(8);
+       __start_patchable_function_entries = .;
+       KEEP(*(__patchable_function_entries))
+       __stop_patchable_function_entries = .;
+
 #if defined(BUILD_ID) && defined(EFI) && !defined(BUILD_ID_EFI)
 /*
  * No mechanism to put an PT_NOTE in the EFI file - so put
-- 
2.34.1


