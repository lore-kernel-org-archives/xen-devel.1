Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A29C6606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 01:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=TEgKGjk+
Received: from list by lists.xenproject.org with outflank-mailman.1533521.1715398 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xddNb-0002jM-LR; Wed, 16 Dec 2026 01:00:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533521.1715398; Wed, 16 Dec 2026 01:00:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xddNb-0002ii-Id; Wed, 16 Dec 2026 01:00:27 +0000
Received: by outflank-mailman (input) for mailman id 1533521;
 Wed, 16 Dec 2026 01:00:27 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <takakura@valinux.co.jp>) id 1xddNa-0002JG-QX
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 01:00:27 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xddNZ-001RFB-VY
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 02:00:25 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <takakura@valinux.co.jp>)
 id 6b21e251-bab6-0a2a0a5309dd-0a2a4504b08a-22
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 02:00:25 +0100
Received: from [52.101.228.123]
 (helo=OS0P286CU011.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <takakura@valinux.co.jp>)
 id 6b21e2a7-b57f-0a2a45040019-3465e47bf562-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 02:00:25 +0100
Received: from TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:511::19) by TYWP286MB3126.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2a0::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Wed, 16 Dec
 2026 01:00:18 +0000
Received: from TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 ([fe80::5f8d:a6bf:3b84:5a82]) by TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 ([fe80::5f8d:a6bf:3b84:5a82%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 01:00:16 +0000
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
 b=jPZY4IH1RGgieq0c7WfC/W8Rm8+SKnNBjNTQ74lAj2CNZ4lmvpQFsqv0x6agaxGQIgkWStaySMUoiVNpyAwTmutOy33SbtOi+gFztLP5pz65fNvozBZayFeGFzT3OeVLhl/aZog0IFUrWDqz6FVd5i+FHQz0eO0CX+YUXblLnm0T/FRE7iYKai37D72pJvExjaovw9TZQ7LIemrlCzkJnBkqGV6tZ0H7OUA7jc7CXdqfejZ7BigxIe1mHyeYUpFPzM8pDJ8tXegmSmqORZvCg03szch301vh54+pHc5fBZY6GEuM2hRJMbL1wVZfkbwBLPRWsTZv5fV5gVfl3eCZpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1Jqr6OBdyOFPRqUJmG7mewiNbTamBtIH66rlVvdmHpE=;
 b=XCaraosSRwv1zMx4twTiJkUR4Os2f7r7BWmJu0eRGo5T/fnah7/n3OTubFWALNPPLt4hD8jnA7c0KjLK+rZu/f5abKU29vzfcHjmm1vmv8NQbPPtU2pvv1DhVs6XoSlATf0QyptFzwyqd/tmYa9HOfg2vlZGWNdWnzYNPduMGCHX3JYUK53tkVAZx8w+pAiyYckqpI3uzF0IoNilDwma4Qryl3SCixqBqFd7fibj7CjLyMBzcRKCPgWEPXP7cB7R5q+qWauoFL4JCRZFnWtmCskoQycqGakw4h4mSYRJle4TibFi6LLocwZK+/5/0T7VBg4KcKrrHKSCVY5QSd2Fig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1Jqr6OBdyOFPRqUJmG7mewiNbTamBtIH66rlVvdmHpE=;
 b=TEgKGjk+D6b22MpclGSbhLVt/CsVe5BPcYVfldrvJefGin2ZSYOTAjaca7zy9UwQOGBkBHPW9tj8f+iD+shVPu/I89FZxjRK1876zFUvkgAUplmVaD9ZpHU0IQYx6ffoTuXrGtLSQd6ln0b/42QsuXkDBBvYMED7jstchc63aBA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Ryo Takakura <takakura@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: andrew.cooper3@citrix.com,
	anthony.perard@vates.tech,
	michal.orzel@amd.com,
	jbeulich@suse.com,
	julien@xen.org,
	roger@xenproject.org,
	sstabellini@kernel.org,
	ross.lagerwall@citrix.com,
	bernhard.kaindl@citrix.com,
	Ryo Takakura <takakura@valinux.co.jp>
Subject: [RFC v2 1/5] xen: livepatch: enable attaching callbacks
Date: Wed, 16 Dec 2026 10:00:04 +0900
Message-Id: <20261216010004.34418-1-takakura@valinux.co.jp>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216005713.33645-1-takakura@valinux.co.jp>
References: <20261216005713.33645-1-takakura@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0265.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:455::17) To TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:511::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY5P286MB319683:EE_|TYWP286MB3126:EE_
X-MS-Office365-Filtering-Correlation-Id: 8805dcd2-a685-4718-005d-08df5b0ff2d8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|7416014|376014|56012099006|6133799003|3023799007|22082099003|18002099003|261028144727099003|261022105027099003|261026121527099003|261022075727099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	MCOyJ55OS9P3LIRmdzmbMnOd+JuIUplb6+SfpfG7XQdMF+Wh9mOt8D6fMnBrcfOMehKGkVoNZJutObV3El4R/jgGYO5L7mTq4F1yF46fJiIQGOBmPF5tAVxS+HDhB2VVYxzaMMeWg8lzBrifsqS+Oz0Lq4PvV3Pcmx8YoPV5iDJqokMGtBDGtccyhrVnXzaPM2qTAroyHn393RknxK5nJhLKzOQrrCJvfV1YnsAnu6pot6msYbOBA+DstHitUzTsOw77iY494iibzoiRdU5ECWQ9y4ljwKNTSVGhK3qlLcbZIIadq/YZgktb5VtxalOIHUeCLRq/Q/8+F53NHu406w0IpuN6Ld9TMG0jRjLia1+NhvHV1rS3nvybDr68bELJOSlOUMHJEOdstOBHIoLlzkUmiUIiRJ9s5i1joHjqmxwMSF8Zle5WUTaCclBh5hYTMisunkYuLQz5skHM9bt+TqEtajPe0iFsJjeuzV2CciABNBI/m9Vr/ZHIDXJjcnClgkBOAsv44hljhrfW09Pr2U+QEM2fkP+DFvLGAvwF1QjO/dJIU519IZPikdp871LmzNR6FFycRY0d4Dj4GYC0USGlqXaG2Lv3Qyo5+VgzKsNq0Pv51hl8lPM49SpLshp8
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(56012099006)(6133799003)(3023799007)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261026121527099003)(261022075727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?AfP0TUtXnocwSkJphfU4PmIIauDW2ZkfyHu/VXzonONqK3s/r2ROCM2fPjUI?=
 =?us-ascii?Q?JUlv9uFQ/DP2Zfz2Kd4EXOYPeBZhaxRH4bCLCuqF2I2gdgzKRvNKU9fBxJcd?=
 =?us-ascii?Q?rs3KroWEgrnzpIsqF5rFDhlClQl4ruBg9IxyYRW7tmX9XM08bS+Jn1a+SmZu?=
 =?us-ascii?Q?I39jWfInZ57VR2HJVJ51vH+tO5ap1rSu4d2xtdstr21gE+BQTnp4M1QEAetZ?=
 =?us-ascii?Q?ZvGaXnpqbakJEzE1Pow9+QDfAsoWnSvOPQqPONcXfqIdb5hcGPp1ecISETbb?=
 =?us-ascii?Q?/RLEoq6f8nrzJHYQvd80xGeX4Ks8WyqZC2JPPNhG2phTZgLxBtxf6L2k66Wv?=
 =?us-ascii?Q?tWMl1P0sCkg9+iZDov7S8ke2EUuHoFc1sReVVlwhBJnjEtUxi8VPZukhkOPW?=
 =?us-ascii?Q?yb/7yC/4x11oUjzBtmhZGChyG0Z2lSDGd4+xdZwhQaZ5Xl6HsNOcC/ttqJSD?=
 =?us-ascii?Q?GHPsxu7im/eRsqJOgeFlDXTYmLfxxd7Sv9cQ6l8wzNQ1NwlX3M15/mCfeHq9?=
 =?us-ascii?Q?esbiA+dYZGWC/8ksMWZD0xuwV8KXs4uzpBxsazgXDW0Q2PFCkRslVOuSVmw+?=
 =?us-ascii?Q?F9wIfhQ2fa3dfsuQOKwUJaaoSCDHwGLER+/3xF5TADl0/jWCaYq0LQj6Jl2h?=
 =?us-ascii?Q?s+lekOIKObWkPKoV50j2fo9Rmkvu59gZIDMeLkUqaz1cb2okQ6VFP8PFgl0Q?=
 =?us-ascii?Q?E6DhCi7l/uNiBXv4IjgaFxnzlMrWycmcZDYKx6qiSwRsJQTY/eoIL46V9Mz7?=
 =?us-ascii?Q?hQZx2E1guuNXiuGEbNfcqESUZMrQ7vnran2Z4TZ1IkoUFxllkPKN4bibKvSa?=
 =?us-ascii?Q?cWrGC9Lstf2la6a2Wysnbg0eT8aANiDzLMoAEcBJ0ObylTiFu44vXG4el3D0?=
 =?us-ascii?Q?Hn0myVbJ2pyNWJTF7CDOiIade5PW8Xc7fj4Wr/ad3JHExS3A9naXOBsFaNrJ?=
 =?us-ascii?Q?lJ+aBA1FiUKzMFTLA0BZ1jix/OlfyI9vLrFJmooROoCr73gZ5WHsxS7zJug1?=
 =?us-ascii?Q?ECIFJVX379/byvun3mg+eSAfu+DSObKcWajlGOEHutje9cNvYeikwPXdwfHy?=
 =?us-ascii?Q?1sLeMgT+4MLJSZl4+Ed2DKKZrfDr6AtyivNg/hpP0RYZfT+j7t1WQSaE7885?=
 =?us-ascii?Q?ORmqoaNbohQqTj5YALYsy8FFfo5q2AKOT4TAQiq5AmZNydeLvdnYmjcFTeqv?=
 =?us-ascii?Q?fU/jyaL3yPHF7hofWPB9Z6NLGSYqu4MwA90pDfeDdbc30MrDwvLxokBnl1p9?=
 =?us-ascii?Q?IhgXOTKxjVNI/01tezQiMYdHzo14ebCGaWcxF1+0/Zq5ZiSiQAX+Lyzrz2tA?=
 =?us-ascii?Q?5dICrgf9TKRyd9tNHaGhXHxwlXBanJUtO24yZ0wqmLyCGNNoer5b/CjD5k2l?=
 =?us-ascii?Q?M1RBgVLuOyp3DhR5E83BALBtmr0ccmoYwQUqAIImkY/hbMMk3cVpV9D/mW/8?=
 =?us-ascii?Q?LaKIJFOG7ZbbhA0/5IJUCXFd8MKYLD6ItM9Fe2/3qC4YG+VM587M40JqC/Ik?=
 =?us-ascii?Q?88trdQQo7Cem8utVkMaJNOtUqXcrO6nRTOhZ01gCK00nqp0scTpJeIejL1TH?=
 =?us-ascii?Q?CZy+9SxRviG6RT8nssG/MHXz6rmDXjaX8J3o9YmVjr6xBt4Ce9aW+WnAW6RH?=
 =?us-ascii?Q?bZ0nJhNPrZGGXQdMmq5vsIzMz9tMVBnwK1rPSbHr11xGvtCoUI2hwYpVZG8t?=
 =?us-ascii?Q?7sLvTZMHXfzzqhNYQUoGdAPk+u6xX8QcRx3OUnuAmFL2rRoIHPj5wAXahwQd?=
 =?us-ascii?Q?2q3o9EkTAA=3D=3D?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 8805dcd2-a685-4718-005d-08df5b0ff2d8
X-MS-Exchange-CrossTenant-AuthSource: TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 01:00:16.7501
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fpcqLzxNmTrLs0RMQahv8nILdMQyj3PErWA+0HnwuUf3X8wFskviojLUe7FKhEFgDyhnXEYnHVYJltJTgICbaQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWP286MB3126
X-purgate-ID: tlsNG-ebf023/1797382825-53EC6B50-C0CD3D0E/0/0
X-purgate-type: clean
X-purgate-size: 14154
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Linux ftrace allows registering callbacks which is useful
for debugging and tracing events. On Linux, it is done by
reserving NOPs at function entry at compile time which
can later be patched with a branch instruction to a trampoline.

This patch introduces similar callback feature adopting
linux-like approach of reserving NOPs at function entry.
When user requests the feature, the reserved NOPs will be
livepatched with a branch instruction to livepatch_trace_caller,
which serves as a trampoline for saving the general purpose
registers and passing arguments to the callbacks.

Callbacks receive two arguments:

  ip: Address of the traced function
  parent_ip: Address where the traced function was called

The feature can be selected by PATCHABLE_FUNCTION_ENTRY.
And user can use the feature by specifying the section name
for struct livepatch_func as .livepatch.traces. The rest of
the procedure is the same as for regular livepatch.

Signed-off-by: Ryo Takakura <takakura@valinux.co.jp>
---
 xen/Kconfig                         |  11 ++
 xen/common/Kconfig                  |  14 +++
 xen/common/livepatch.c              | 168 +++++++++++++++++++++++++++-
 xen/include/xen/livepatch.h         |  15 +++
 xen/include/xen/livepatch_payload.h |   7 +-
 5 files changed, 209 insertions(+), 6 deletions(-)

diff --git a/xen/Kconfig b/xen/Kconfig
index fe5f1179f4..5190f7e92d 100644
--- a/xen/Kconfig
+++ b/xen/Kconfig
@@ -56,6 +56,17 @@ config CC_HAS_MCDC
 	# GCC >= 14, or Clang >= 18
 	def_bool $(cc-option,-fcondition-coverage) || $(cc-option,-fprofile-instr-generate -fcoverage-mapping -fcoverage-mcdc)
 
+# Compiler supports -fpatchable-function-entry.
+config CC_HAS_PATCHABLE_FUNCTION_ENTRY
+	def_bool $(cc-option,-fpatchable-function-entry=0,0)
+
+# Fixed in GCC 11. Clang works properly since its introduction in 10.
+# https://gcc.gnu.org/bugzilla/show_bug.cgi?id=93492
+config GCC_PATCHABLE_FUNCTION_ENTRY_BROKEN
+	bool
+	depends on CC_IS_GCC
+	default y if GCC_VERSION < 110000
+
 # Set code alignment.
 #
 # Allow setting on a boolean basis, and then convert such selection to an
diff --git a/xen/common/Kconfig b/xen/common/Kconfig
index b203a4f12a..759f14431d 100644
--- a/xen/common/Kconfig
+++ b/xen/common/Kconfig
@@ -611,6 +611,20 @@ config TRACEBUFFER
 	  to be collected at run time for debugging or performance analysis.
 	  Memory and execution overhead when not active is minimal.
 
+config HAS_PATCHABLE_FUNCTION_ENTRY
+	bool
+
+config PATCHABLE_FUNCTION_ENTRY
+	bool "Livepatch function callbacks"
+	depends on HAS_PATCHABLE_FUNCTION_ENTRY && CC_HAS_PATCHABLE_FUNCTION_ENTRY
+	depends on !GCC_PATCHABLE_FUNCTION_ENTRY_BROKEN
+	depends on LIVEPATCH
+	help
+	  Reserve space at function entries so that livepatch can attach
+	  callbacks using uploaded .livepatch.traces payloads.
+
+	  This support is also used by the HypFS livepatch tracer.
+
 config LLC_COLORING
 	bool "Last Level Cache (LLC) coloring" if EXPERT
 	depends on HAS_LLC_COLORING
diff --git a/xen/common/livepatch.c b/xen/common/livepatch.c
index 38d0cf8635..c5718225ab 100644
--- a/xen/common/livepatch.c
+++ b/xen/common/livepatch.c
@@ -7,6 +7,7 @@
 #include <xen/elf.h>
 #include <xen/err.h>
 #include <xen/guest_access.h>
+#include <xen/kernel.h>
 #include <xen/keyhandler.h>
 #include <xen/lib.h>
 #include <xen/list.h>
@@ -198,6 +199,76 @@ static const char *cf_check livepatch_symbols_lookup(
     return n;
 }
 
+#ifdef CONFIG_PATCHABLE_FUNCTION_ENTRY
+/* Avoid recursive tracing. */
+static DEFINE_PER_CPU(bool, livepatch_trace_recursing);
+
+void __attribute__((patchable_function_entry(0, 0)))
+livepatch_trace_dispatcher(unsigned long ip, unsigned long parent_ip)
+{
+    const struct payload *data;
+    unsigned int i;
+    const struct livepatch_func *f;
+
+    if ( this_cpu(livepatch_trace_recursing) )
+        return;
+
+    this_cpu(livepatch_trace_recursing) = true;
+
+    rcu_read_lock(&rcu_payload_lock);
+
+    list_for_each_entry_rcu ( data, &payload_list, list )
+    {
+        if ( data->state != LIVEPATCH_STATE_APPLIED || !data->is_trace )
+            continue;
+
+        for ( i = 0; i < data->nfuncs; ++i )
+        {
+            f = &data->funcs[i];
+
+            if ( arch_livepatch_trace_entry((unsigned long)f->old_addr) != ip )
+                continue;
+
+            ASSERT(f->new_addr);
+            ((livepatch_trace_func_t)(unsigned long)f->new_addr)((unsigned long)f->old_addr, parent_ip);
+
+            goto out;
+        }
+    }
+
+out:
+    rcu_read_unlock(&rcu_payload_lock);
+
+    this_cpu(livepatch_trace_recursing) = false;
+}
+
+/* Table of functions whose entries have been reserved for tracing. */
+extern const unsigned long __start_patchable_function_entries[];
+extern const unsigned long __stop_patchable_function_entries[];
+
+bool __attribute__((patchable_function_entry(0, 0)))
+livepatch_is_patchable_trace_entry(unsigned long addr)
+{
+    const unsigned long *p;
+    unsigned long site;
+
+    /* The table contains init functions. Reject them. */
+    if ( !is_active_kernel_text(addr) )
+        return false;
+
+    site = arch_livepatch_trace_entry(addr);
+
+    for ( p = __start_patchable_function_entries;
+          p < __stop_patchable_function_entries; p++ )
+    {
+        if ( *p == site )
+            return true;
+    }
+
+    return false;
+}
+#endif /* CONFIG_PATCHABLE_FUNCTION_ENTRY */
+
 /* Lookup function's old address if not already resolved. */
 static int resolve_old_address(struct livepatch_func *f,
                                const struct livepatch_elf *elf)
@@ -546,6 +617,9 @@ static int check_patching_sections(const struct livepatch_elf *elf)
 {
     unsigned int i;
     static const char *const names[] = { ELF_LIVEPATCH_FUNC,
+#ifdef CONFIG_PATCHABLE_FUNCTION_ENTRY
+                                         ELF_LIVEPATCH_TRACES,
+#endif
                                          ELF_LIVEPATCH_LOAD_HOOKS,
                                          ELF_LIVEPATCH_UNLOAD_HOOKS,
                                          ELF_LIVEPATCH_PREAPPLY_HOOK,
@@ -691,7 +765,14 @@ static int prepare_payload(struct payload *payload,
     struct virtual_region *region;
     int rc;
 
-    sec = livepatch_elf_sec_by_name(elf, ELF_LIVEPATCH_FUNC);
+#ifdef CONFIG_PATCHABLE_FUNCTION_ENTRY
+    sec = livepatch_elf_sec_by_name(elf, ELF_LIVEPATCH_TRACES);
+    payload->is_trace = !!sec;
+
+    if ( !sec )
+#endif
+        sec = livepatch_elf_sec_by_name(elf, ELF_LIVEPATCH_FUNC);
+
     if ( sec )
     {
         if ( !section_ok(elf, sec, sizeof(*payload->funcs)) )
@@ -716,6 +797,15 @@ static int prepare_payload(struct payload *payload,
                 return -EOPNOTSUPP;
             }
 
+#ifdef CONFIG_PATCHABLE_FUNCTION_ENTRY
+            if ( payload->is_trace && !f->new_addr )
+            {
+                printk(XENLOG_ERR LIVEPATCH "%s: Trace new_addr is NULL\n",
+                       elf->name);
+                return -EINVAL;
+            }
+#endif
+
             /* 'old_addr', 'new_addr', 'new_size' can all be zero. */
             if ( !f->old_size )
             {
@@ -732,6 +822,24 @@ static int prepare_payload(struct payload *payload,
             if ( rc )
                 return rc;
 
+#ifdef CONFIG_PATCHABLE_FUNCTION_ENTRY
+            if ( payload->is_trace )
+            {
+                if ( !livepatch_is_patchable_trace_entry((unsigned long)f->old_addr) )
+                    return -EINVAL;
+
+                /*
+                 * The distance check must be handled seperately from regular livepatch
+                 * as it branches to the trampoline, not 'new_addr'.
+                 */
+                rc = arch_livepatch_verify_trace(f, &payload->fstate[i]);
+                if ( rc )
+                    return rc;
+
+                continue;
+            }
+#endif
+
             rc = livepatch_verify_distance(f);
             if ( rc )
                 return rc;
@@ -1419,6 +1527,26 @@ static int apply_payload(struct payload *data)
         return rc;
     }
 
+#ifdef CONFIG_PATCHABLE_FUNCTION_ENTRY
+    /*
+     * Before attaching, verify the reserved NOPs. Make sure that we don't
+     * patch a function that is already patched with regular livepatch.
+     */
+    if ( data->is_trace )
+    {
+        for ( i = 0; i < data->nfuncs; i++ )
+        {
+            rc = arch_livepatch_verify_trace(&data->funcs[i], &data->fstate[i]);
+            if ( rc )
+            {
+                printk(XENLOG_ERR LIVEPATCH "%s: Trace verification failed for function %u: %d\n",
+                       data->name, i, rc);
+                return rc;
+            }
+        }
+    }
+#endif
+
     printk(XENLOG_INFO LIVEPATCH "%s: Applying %u functions\n",
             data->name, data->nfuncs);
 
@@ -1455,7 +1583,13 @@ static int apply_payload(struct payload *data)
             continue;
         }
 
-        arch_livepatch_apply(func, state);
+#ifdef CONFIG_PATCHABLE_FUNCTION_ENTRY
+        if ( data->is_trace )
+            arch_livepatch_apply_trace(func, state);
+        else
+#endif
+            arch_livepatch_apply(func, state);
+
         state->applied = LIVEPATCH_FUNC_APPLIED;
     }
 
@@ -1478,6 +1612,28 @@ int revert_payload(struct payload *data)
     unsigned int i;
     int rc;
 
+#ifdef CONFIG_PATCHABLE_FUNCTION_ENTRY
+    /*
+     * Before detaching, verify that the previously installed branch
+     * instruction remains installed in case regular livepatch has
+     * patched the function meanwhile. User may retry after reverting
+     * the conflicting patch.
+     */
+    if ( data->is_trace )
+    {
+        for ( i = 0; i < data->nfuncs; i++ )
+        {
+            rc = arch_livepatch_verify_trace(&data->funcs[i], &data->fstate[i]);
+            if ( rc )
+            {
+                printk(XENLOG_ERR LIVEPATCH "%s: Trace verification failed for function %u: %d\n",
+                       data->name, i, rc);
+                return rc;
+            }
+        }
+    }
+#endif
+
     printk(XENLOG_INFO LIVEPATCH "%s: Reverting\n", data->name);
 
     rc = arch_livepatch_quiesce();
@@ -1504,7 +1660,13 @@ int revert_payload(struct payload *data)
             continue;
         }
 
-        arch_livepatch_revert(func, state);
+#ifdef CONFIG_PATCHABLE_FUNCTION_ENTRY
+        if ( data->is_trace )
+            arch_livepatch_revert_trace(func, state);
+        else
+#endif
+            arch_livepatch_revert(func, state);
+
         state->applied = LIVEPATCH_FUNC_NOT_APPLIED;
     }
 
diff --git a/xen/include/xen/livepatch.h b/xen/include/xen/livepatch.h
index 5dc8c61d37..c263193e7e 100644
--- a/xen/include/xen/livepatch.h
+++ b/xen/include/xen/livepatch.h
@@ -26,6 +26,7 @@ struct xen_sysctl_livepatch_op;
 #define LIVEPATCH             "livepatch: "
 /* ELF payload special section names. */
 #define ELF_LIVEPATCH_FUNC        ".livepatch.funcs"
+#define ELF_LIVEPATCH_TRACES      ".livepatch.traces"
 #define ELF_LIVEPATCH_DEPENDS     ".livepatch.depends"
 #define ELF_LIVEPATCH_XEN_DEPENDS ".livepatch.xen_depends"
 #define ELF_BUILD_ID_NOTE         ".note.gnu.build-id"
@@ -86,6 +87,11 @@ void arch_livepatch_init(void);
 
 int arch_livepatch_verify_func(const struct livepatch_func *func);
 
+typedef void (*livepatch_trace_func_t)(unsigned long ip,
+                                       unsigned long parent_ip);
+void livepatch_trace_dispatcher(unsigned long ip,
+                                unsigned long parent_ip);
+
 static inline
 unsigned int livepatch_insn_len(const struct livepatch_func *func,
                                 const struct livepatch_fstate *state)
@@ -122,8 +128,17 @@ void arch_livepatch_apply(const struct livepatch_func *func,
                           struct livepatch_fstate *state);
 void arch_livepatch_revert(const struct livepatch_func *func,
                            struct livepatch_fstate *state);
+unsigned long arch_livepatch_trace_entry(unsigned long addr);
+int arch_livepatch_verify_trace(const struct livepatch_func *trace,
+                                const struct livepatch_fstate *state);
+void arch_livepatch_apply_trace(const struct livepatch_func *trace,
+                                struct livepatch_fstate *state);
+void arch_livepatch_revert_trace(const struct livepatch_func *trace,
+                                 struct livepatch_fstate *state);
 void arch_livepatch_post_action(void);
 
+bool livepatch_is_patchable_trace_entry(unsigned long addr);
+
 void arch_livepatch_mask(void);
 void arch_livepatch_unmask(void);
 
diff --git a/xen/include/xen/livepatch_payload.h b/xen/include/xen/livepatch_payload.h
index c6dc7cb5fa..3a81abe0de 100644
--- a/xen/include/xen/livepatch_payload.h
+++ b/xen/include/xen/livepatch_payload.h
@@ -52,9 +52,10 @@ struct payload {
     size_t ro_size;                      /* .. and its size (if any). */
     unsigned int pages;                  /* Total pages for [text,rw,ro]_addr */
     struct list_head applied_list;       /* Linked to 'applied_list'. */
-    const struct livepatch_func *funcs;  /* The array of functions to patch. */
-    struct livepatch_fstate *fstate;     /* State of patched functions. */
-    unsigned int nfuncs;                 /* Nr of functions to patch. */
+    const struct livepatch_func *funcs;  /* The array of functions to patch or trace. */
+    struct livepatch_fstate *fstate;     /* State of patched/traced functions. */
+    unsigned int nfuncs;                 /* Nr of functions to patch or trace. */
+    bool is_trace;                       /* Is a trace payload. */
     const struct livepatch_symbol *symtab; /* All symbols. */
     const char *strtab;                  /* Pointer to .strtab. */
     struct virtual_region region;        /* symbol, bug.frame patching and
-- 
2.34.1


