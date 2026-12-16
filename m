Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B491E606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 01:04:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=Z7fUobxw
Received: from list by lists.xenproject.org with outflank-mailman.1533550.1715442 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xddRi-0004eD-55; Wed, 16 Dec 2026 01:04:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533550.1715442; Wed, 16 Dec 2026 01:04:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xddRi-0004e6-1w; Wed, 16 Dec 2026 01:04:42 +0000
Received: by outflank-mailman (input) for mailman id 1533550;
 Wed, 16 Dec 2026 01:04:41 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <takakura@valinux.co.jp>) id 1xddRh-0004dw-IH
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 01:04:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xddRg-000cQp-VQ
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 02:04:40 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <takakura@valinux.co.jp>)
 id 6b21e3a8-8faa-0a2a0a5109dd-0a2a450be8d8-2
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 02:04:40 +0100
Received: from [52.101.229.114]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <takakura@valinux.co.jp>)
 id 6b21e3a6-b7e8-0a2a450b0019-3465e5728b13-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 02:04:40 +0100
Received: from TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:511::19) by TY7P286MB375520.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:402::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 01:04:36 +0000
Received: from TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 ([fe80::5f8d:a6bf:3b84:5a82]) by TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 ([fe80::5f8d:a6bf:3b84:5a82%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 01:04:36 +0000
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
 b=vG7AnPpHJHrihvp76XYwJbQaW1PirykMQOWJrCIY5T3ABxiRPLlnSDP69/uTML2ZJdwFYZLALW4tIjm+z7ceTQf4x35WbE/QaB+PiYv1a/H+dgCCs+iO5i5/QMtV9E9qsDLqwAqNbVf2lg0HpOCppk56bFOBxB/6/xw03t3vy4Tyij+Ll5L9796PbVtkmhfBRheM/XPSoQxXZFLV7kvK+Pa64KurZvmLAZ0zqk2CWPZsR4ybWNNGSAM5A4j//sEvBw+EoLryb8iNYmqPmZZ/MhLLKAgIK5Aku3/Iml+wQeak1GXwH3lKr83FGUqg2lHxoAyAuoZe+/oIy0i0LUu67Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TB2OsLmtBye85DNHnOh3l7Qfj2FWn9DIBfUBvNQP3rk=;
 b=fnymzo+89zvpd18cKE7O8L7F3z7RYSONB5YgVGnqiaxSSD+NCpmTYoFQZCmvLNnc8frRZK9msZVZgl/CFmthCEMiDfaDcexG0BXHmDsieXoHL7/46MX7yLGT82cJyk5xs0DcH+T8CPEuPCrChphGWSH9tA+DcfZLsoj9Zue7wsPhFA3A704oUOt5aLXB1ERJQcGbP4ldTK7PIo4z0FF1NZVr4fXi6DO8ByL7BJpm6SiBxEQhE6hTnpF7UkhfFD25nRXKimgEgKrK/Gq9cbYSBE7esasB1BLGFztUkNajc2F82vScguBBSAMrF0O5ASYICNG6Ys96R/omHK0vHTr9jQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TB2OsLmtBye85DNHnOh3l7Qfj2FWn9DIBfUBvNQP3rk=;
 b=Z7fUobxw+UTmdRaHbDnmbzQoLCX1AicbR+Fd5t6KZ0ZmiuhjIAuAC+NoK2eMxM+q4uemxBWNn54fuuOPNxSbe5r3OeBTlQFUHjFaJWKWUnLVtQ+e0d4/3tZS6gpDyh11C7Fx2NDTKEgLgWlc1qGppM9EKejsPT7dckTjhuc2Ie0=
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
	bernhard.kaindl@citrix.com,
	Ryo Takakura <takakura@valinux.co.jp>
Subject: [RFC v2 5/5] xen/tracing: Add a function tracer
Date: Wed, 16 Dec 2026 10:04:32 +0900
Message-Id: <20261216010432.36339-1-takakura@valinux.co.jp>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216005713.33645-1-takakura@valinux.co.jp>
References: <20261216005713.33645-1-takakura@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: OS3P286CA0076.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:201::17) To TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:511::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY5P286MB319683:EE_|TY7P286MB375520:EE_
X-MS-Office365-Filtering-Correlation-Id: f7c0047f-b23f-4894-236d-08df5b108dbd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|56012099006|6133799003|22082099003|18002099003|261026130827099003|261028144727099003|261022113327099003|260925021311599003|260925021911599003|260925022911599003|261021130227099003|261022075727099003|261026140227099003|261022105027099003|261022115727099003|261026121527099003|261021123027099003|261021121427099003|261021133027099003|261026135527099003|261102123227099003|261009223027099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	AWziNgiRvDnOr+2FZWMb94LHlkfpJSlcEKEXwKxnIjlifQbWwfhEjvjNZ3uW5J91tGS3Jjr3aN07XRGg10F/rgbcgfIilSSdm1G8BCWfjxOJcR83VhW7Ucr8uBFUgb+Xe7uYvd9FuM4KhPFw6DEiojETQBy+sNas3Wiq6dbBZ5yrSUN/HsIPZCpwJQFFNa3FshD9wnck4EXeyk+UDpONfm1fbwhbpTT8a6jicH1zAHwHR+3O0O+4Z/5LDmcWWNuFTuOzMg2ccTkcTdTWXuN3ZTU2bwrOAu/h7PVDB32Bhtzl+QLwWMLQwjmNO1frWb6wWkzDDsAHsja6/TUu2toBq2dlknfSLrSLkloefEbphyzVoJqifetRtBFB0fN1eEhG38c/jlFSdPospNkCSR4BMJiaCqj+KEtAZ87I4sh5B7z6TDcgcxbuJuyjBfd0oBdhrKRubDoGG6czC7Eex8tQNcehq0LBDXkBVYOs1elfXm4XrVcJlvqgizVnFVwmEOHRLUBRApZRf+iVgag8xfCflIKYRuSTmFTT4t4xlSrDUTPIjm0z+6PqLud1z1zr9AA8wWDHDPCZkoSJWhK3ghvrS2sUHY9N5nUxWb6c0G0l6xfPYpbcXKFzTlWprWlRlNy+vaceHWXN61k7XzZs7OlR5FbkPwvtJiWoBrWXyY76dF0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(56012099006)(6133799003)(22082099003)(18002099003)(261026130827099003)(261028144727099003)(261022113327099003)(260925021311599003)(260925021911599003)(260925022911599003)(261021130227099003)(261022075727099003)(261026140227099003)(261022105027099003)(261022115727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261021133027099003)(261026135527099003)(261102123227099003)(261009223027099003)(261021135927099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?b86JMuj9J7FLzTE2M7h/yEXlvtPSWmeLPR3efJZHRdjTwFt+0DZbvufYLjMe?=
 =?us-ascii?Q?L0yx26r0O+whKRD9V4SsaiQZ2/g5iuClWZsl8GlzQEpnR7CP3aMmQlYB5vRZ?=
 =?us-ascii?Q?8SPbRVdk5Rcorkzdbdkh/L8+qeR2PDjAl9tn2c1fnZn6bhVr38X0C80MMMeZ?=
 =?us-ascii?Q?x5lj6p0hpcdpJ6tAZ38dSpFiY/rg+I8DcejVOkmx5FvtUWGGYWAmKyfvceUZ?=
 =?us-ascii?Q?AgCigoOVu+ENyNO2mKNbzTl5r/q3FRj3/njq5ZuXt+I+2X7F9PUGU93nXdhG?=
 =?us-ascii?Q?Dgi6KroruOHQUFManR7S1KE6dShwtFX7YMSX3CXMeS3TaIuTdKu4QreGX9yR?=
 =?us-ascii?Q?EwJvQwKxhErK9A93qF4P0S3oalsbSCWZxRLcq79AVFdVgfZ68GHwfi+LPWrO?=
 =?us-ascii?Q?IjtowvjwYUr7lQ4AIK0pocdKJhyWCGFq/Z4lcJjD6MSnfX4MsF+fNJC4RELL?=
 =?us-ascii?Q?7Cgo3hT9/X7YR8r99xMKNXr4GXwrcx7XpUXfSLA8cY5pW6NLGfHb8LPr2QDr?=
 =?us-ascii?Q?9xGMIGFWlA2cmhslxU8EbQpjyQgtZac1JUY6AoBLPq7ymV8RZMMILZ4bhr3y?=
 =?us-ascii?Q?Bsn4VuCE3uNU3F4pSdt0NSqxccUojYN1DzkH3n/kmUuOl1BSSUGwLHXQ9iCs?=
 =?us-ascii?Q?oyynpuAkJJLCHhtfKqScVByEYJcXx2OMfaFHg3Ts/UOykLWXkF6zwl11j1fY?=
 =?us-ascii?Q?P3Lr7prB4I0NiOIlmBFqmpgs6gmp+7/vpyUFoKwk+D4U5I5R/PjvTbLu29P1?=
 =?us-ascii?Q?Qk8QOpIKg+D8ldxpYwZfppnsNlZGtUzeh8lDht11IwNGnYUv5PrlUQCuaUUH?=
 =?us-ascii?Q?z5wiV/alLwwdfNg+putlWHvfi2nxMU3R/xlgTzv2mtkq5AfCFF8Pk3SZZewZ?=
 =?us-ascii?Q?xDL4TEfsQQq5mMYuEv80GT2LIYhwqAhOimI8wdQm8nNf5ElBmsLhMFMvcC0T?=
 =?us-ascii?Q?LK+IftK2Fa+Bx2D5jmb1RVSRDjjY4HtcvEpA4csbPg0EqaAcm6MILtMvZ/x9?=
 =?us-ascii?Q?BaPwBryI+uwbPdID8J3FRpaSBDwgykdBD8gxRP1Ky2azMAU5JY/aIpPndAQ6?=
 =?us-ascii?Q?yUQ/VRGea06xb5eKr+52X6DRF1snsgg6lN+ASVeiDvS2W/x8SrjSY7PrS788?=
 =?us-ascii?Q?R2BKpKfEYsPYKW+N+wFGh3PwOHTgRjhCz682sNDXHQyRDjznuL32gHjmlSgh?=
 =?us-ascii?Q?GrKwyl67tMViXUdglw57rXpbYr3uJjw4a1bUdyZoKB4DS9ghp7CHC1jbeQq+?=
 =?us-ascii?Q?nCymftUy2tWNbkmQS10zFbjJKFof2CnfDyBg5BDyC8es4/dzkUF45nyhXZsy?=
 =?us-ascii?Q?qdCa/3rolnJfYLnZRtB/JIsghf3Z1iV1FJyFYj23uXF2fRJfk58kpHlx5DY6?=
 =?us-ascii?Q?nXHPSAiG79XksAbYfnp1hm8EE73r9yiVl5i3tYloTNGx+gnACocA1nm4LntH?=
 =?us-ascii?Q?vmi5wXvCZh0qhmlAir2l9aFa++oFWAgMnPODrqJ1hJBFacbF5+q7JCCFfE5i?=
 =?us-ascii?Q?GOfCOcukPPV+UE9tZt/4O2gs83YcudtO9e/CG5jypZ2qJQoazYdZ1Sf+uXx5?=
 =?us-ascii?Q?0gFiJODUbFF61i4SSwCNiZ3qXz+Xt19PvyMiJPT3RZ0ruSleg69DIUP3dJSP?=
 =?us-ascii?Q?8zVjQVrSf7W3MF3pmUCilMLicLylppkDriekv790QCVfsqpFdnrDXKbCK785?=
 =?us-ascii?Q?kCRSjYe/Cd3PNPSywYNdBuhTUCTlQ3ka+LryqVeOULx+R/UlF9GY08H19ZtJ?=
 =?us-ascii?Q?HQGeRJaoPg=3D=3D?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: f7c0047f-b23f-4894-236d-08df5b108dbd
X-MS-Exchange-CrossTenant-AuthSource: TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 01:04:36.6522
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: u5IhfyPe+bWiqAM6o5+BHnEfImJQAJPVWZb24DvzTyKhNR52Ldcjj3yFT5hGm6CYX1xV52hj/G8B+02UUUQA5Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7P286MB375520
X-purgate-ID: tlsNG-42698a/1797383080-A8ECE9EA-1C48FA68/0/0
X-purgate-type: clean
X-purgate-size: 13081
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a function tracer which records calls to the selected function
inspired by Linux ftrace's function tracer.

Each record includes things like timestamp, CPU ID, context info, ...
at the time the function was called.

~$ sudo xenhypfs cat /tracing/trace
# tracer: function
#
# entries-in-buffer/entries-written: 10/10   #P:1
#
#                    _---------=> irqs-off
#                    |_--------=> need-resched
#                    ||_-------=> in-irq
#                    |||  _----=> preempt-depth
#                    |||  |
# DOMAIN/VCPU  PCPU  |||  |     TIMESTAMP         FUNCTION
#          |     |   |||  |              |        |
         d0/v0 [000] nnn  1           250.503170: xen_extra_version <-do_xen_version
         d0/v0 [000] nnn  1           250.562170: xen_extra_version <-do_xen_version
         d0/v0 [000] nnn  1           250.619251: xen_extra_version <-do_xen_version

Signed-off-by: Ryo Takakura <takakura@valinux.co.jp>
---
 xen/common/Makefile         |   2 +
 xen/common/function-trace.c | 361 ++++++++++++++++++++++++++++++++++++
 2 files changed, 363 insertions(+)
 create mode 100644 xen/common/function-trace.c

diff --git a/xen/common/Makefile b/xen/common/Makefile
index f61bac3bea..61fc332fe6 100644
--- a/xen/common/Makefile
+++ b/xen/common/Makefile
@@ -81,8 +81,10 @@ obj-$(CONFIG_NEEDS_LIBELF) += libelf/
 obj-$(CONFIG_LIBFDT) += libfdt/
 
 obj-$(CONFIG_LIVEPATCH_TRACER) += hypfs-trace.o
+obj-$(CONFIG_LIVEPATCH_TRACER) += function-trace.o
 # Do not generate patchable entries for the tracer functions.
 $(obj)/hypfs-trace.o: CFLAGS-y += -fpatchable-function-entry=0,0
+$(obj)/function-trace.o: CFLAGS-y += -fpatchable-function-entry=0,0
 
 CONF_FILE := $(if $(patsubst /%,,$(KCONFIG_CONFIG)),$(objtree)/)$(KCONFIG_CONFIG)
 $(obj)/config.gz: $(CONF_FILE)
diff --git a/xen/common/function-trace.c b/xen/common/function-trace.c
new file mode 100644
index 0000000000..7dc93883dd
--- /dev/null
+++ b/xen/common/function-trace.c
@@ -0,0 +1,361 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#include <xen/cpu.h>
+#include <xen/init.h>
+#include <xen/lib.h>
+#include <xen/percpu.h>
+#include <xen/preempt.h>
+#include <xen/time.h>
+#include <xen/hypfs-trace.h>
+#include <xen/symbols.h>
+#include <xen/sched.h>
+#include <xen/irq.h>
+#include <xen/smp.h>
+#include <xen/softirq.h>
+#include <xen/cpumask.h>
+#include <xen/xmalloc.h>
+
+#include <asm/system.h>
+
+#define FUNCTION_TRACE_CTX_NORMAL  0
+#define FUNCTION_TRACE_CTX_IRQ     (1U << 0)
+#define FUNCTION_TRACE_CTX_IDLE    (1U << 1)
+#define FUNCTION_TRACE_CTX_IRQS_OFF (1U << 2)
+#define FUNCTION_TRACE_CTX_RESCHED  (1U << 3)
+#define FUNCTION_TRACE_RECORD_TEXT_SIZE (2 * KSYM_NAME_LEN + 128)
+#define FUNCTION_TRACE_BUFSIZE 256
+
+static const char function_trace_header[] =
+    "#\n"
+    "#                    _---------=> irqs-off\n"
+    "#                    |_--------=> need-resched\n"
+    "#                    ||_-------=> in-irq\n"
+    "#                    |||  _----=> preempt-depth\n"
+    "#                    |||  |\n"
+    "# DOMAIN/VCPU  PCPU  |||  |     TIMESTAMP         FUNCTION\n"
+    "#          |     |   |||  |              |        |\n";
+
+struct function_trace_record {
+    uint64_t timestamp; /* Timestamp of when the event occurred */
+    unsigned long ip; /* The address of the traced function */
+    unsigned long parent_ip; /* The address where the traced function was called */
+    unsigned int pcpu; /* pCPU */
+    domid_t domid; /* Domain ID */
+    unsigned int vcpuid; /* vCPU */
+    unsigned int context_flags; /* Execution context */
+    unsigned int preempt_depth; /* Preempt count */
+};
+
+struct function_trace_cpu_buffer {
+    struct function_trace_record records[FUNCTION_TRACE_BUFSIZE];
+    unsigned int head;
+    uint64_t written;
+};
+
+struct buffer_iterator {
+    const struct function_trace_cpu_buffer *buffer;
+    unsigned int start;
+    unsigned int count;
+    unsigned int next;
+};
+
+static DEFINE_PER_CPU(struct function_trace_cpu_buffer, function_trace_buffer);
+static DEFINE_PER_CPU(bool, function_trace_recursing);
+
+struct function_trace_snapshot {
+    char *buf;
+    unsigned int size;
+};
+
+static DEFINE_PER_CPU(struct function_trace_snapshot, function_trace_snapshot);
+
+static void cf_check function_trace_callback(unsigned long ip, unsigned long parent_ip)
+{
+    struct function_trace_cpu_buffer *buf;
+    struct function_trace_record *rec;
+    unsigned int ctx = FUNCTION_TRACE_CTX_NORMAL;
+    unsigned long pending;
+
+    if ( this_cpu(function_trace_recursing) )
+        return;
+
+    this_cpu(function_trace_recursing) = true;
+
+    buf = &this_cpu(function_trace_buffer);
+    rec = &buf->records[buf->head];
+
+    rec->preempt_depth = preempt_count();
+
+    if ( !local_irq_is_enabled() )
+        ctx |= FUNCTION_TRACE_CTX_IRQS_OFF;
+
+    pending = softirq_pending(smp_processor_id());
+    if ( pending & ((1UL << SCHEDULE_SOFTIRQ) |
+                    (1UL << SCHED_SLAVE_SOFTIRQ)) )
+        ctx |= FUNCTION_TRACE_CTX_RESCHED;
+
+    rec->timestamp = NOW();
+    rec->ip = ip;
+    rec->parent_ip = parent_ip;
+    rec->pcpu = smp_processor_id();
+
+    if ( in_irq() )
+        ctx |= FUNCTION_TRACE_CTX_IRQ;
+
+    if ( is_idle_vcpu(current) )
+        ctx |= FUNCTION_TRACE_CTX_IDLE;
+
+    rec->context_flags = ctx;
+    rec->domid = current->domain->domain_id;
+    rec->vcpuid = current->vcpu_id;
+
+    buf->head = (buf->head + 1) % FUNCTION_TRACE_BUFSIZE;
+    buf->written++;
+
+    this_cpu(function_trace_recursing) = false;
+}
+
+static int cf_check function_tracer_clear(struct trace_context *tr)
+{
+    struct function_trace_cpu_buffer *buf;
+    unsigned int cpu;
+
+    /*
+     * Clear offline CPUs' buffer too so that the old
+     * records don't reappear.
+     */
+    for_each_present_cpu ( cpu )
+    {
+        buf = &per_cpu(function_trace_buffer, cpu);
+        buf->head = 0;
+        buf->written = 0;
+    }
+
+    return 0;
+}
+
+static int cf_check function_tracer_init(struct trace_context *tr)
+{
+    int rc;
+
+    rc = function_tracer_clear(tr);
+    if ( rc )
+        return rc;
+
+    return trace_register_callback(function_trace_callback);
+}
+
+static int cf_check function_tracer_reset(struct trace_context *tr)
+{
+    return trace_unregister_callback(function_trace_callback);
+}
+
+static void format_ip(char *buf, size_t size, unsigned long ip)
+{
+    const char *name;
+    unsigned long sym_size, offset;
+    char namebuf[KSYM_NAME_LEN + 1];
+
+    name = symbols_lookup(ip, &sym_size, &offset, namebuf);
+    if ( name )
+        snprintf(buf, size, "%s", name);
+    else
+        snprintf(buf, size, "0x%lx", ip);
+}
+
+static unsigned int function_trace_buffer_size(void)
+{
+    unsigned int size = sizeof(function_trace_header) + 128;
+    unsigned int cpu, count;
+    struct function_trace_cpu_buffer *buf;
+
+    for_each_present_cpu ( cpu )
+    {
+        buf = &per_cpu(function_trace_buffer, cpu);
+        count = min(buf->written, (uint64_t)FUNCTION_TRACE_BUFSIZE);
+        size += count * FUNCTION_TRACE_RECORD_TEXT_SIZE;
+    }
+
+    return size;
+}
+
+/*
+ * Recording is stopped and callbacks have drained.
+ * The cpu_maps lock keeps the cpu set stable.
+ */
+static ssize_t function_trace_format_buffers(char *buf, size_t size)
+{
+    struct buffer_iterator *iters;
+    unsigned int cpu, nr_iters = 0;
+    uint64_t entries = 0, written = 0;
+    size_t pos = 0;
+
+    iters = xzalloc_array(struct buffer_iterator, nr_cpu_ids);
+    if ( !iters )
+        return -ENOMEM;
+
+    pos += (size_t)scnprintf(buf + pos, size - pos, "# tracer: function\n#\n");
+
+    for_each_present_cpu ( cpu )
+    {
+        const struct function_trace_cpu_buffer *cbuf = &per_cpu(function_trace_buffer, cpu);
+        struct buffer_iterator *iter = &iters[nr_iters++];
+
+        iter->buffer = cbuf;
+        iter->count = min(cbuf->written, (uint64_t)FUNCTION_TRACE_BUFSIZE);
+        iter->start = cbuf->written >= FUNCTION_TRACE_BUFSIZE ? cbuf->head : 0;
+
+        entries += iter->count;
+        written += cbuf->written;
+    }
+
+    pos += (size_t)scnprintf(buf + pos, size - pos,
+                     "# entries-in-buffer/entries-written: "
+                     "%"PRIu64"/%"PRIu64"   #P:%u\n",
+                     entries, written, num_present_cpus());
+    pos += (size_t)scnprintf(buf + pos, size - pos, "%s", function_trace_header);
+
+    while ( pos < size - 1 )
+    {
+        const struct function_trace_record *rec = NULL;
+        unsigned int i, selected = 0;
+        char func_str[KSYM_NAME_LEN];
+        char parent_str[KSYM_NAME_LEN];
+        char vcpu_str[32];
+        uint64_t seconds;
+        unsigned int useconds;
+
+        for ( i = 0; i < nr_iters; i++ )
+        {
+            const struct buffer_iterator *iter = &iters[i];
+            const struct function_trace_record *next_rec;
+            unsigned int idx;
+
+            if ( iter->next == iter->count )
+                continue;
+
+            idx = (iter->start + iter->next) % FUNCTION_TRACE_BUFSIZE;
+            next_rec = &iter->buffer->records[idx];
+
+            if ( !rec || next_rec->timestamp < rec->timestamp )
+            {
+                rec = next_rec;
+                selected = i;
+            }
+        }
+
+        if ( !rec )
+            break;
+
+        iters[selected].next++;
+
+        format_ip(func_str, sizeof(func_str), rec->ip);
+        format_ip(parent_str, sizeof(parent_str), rec->parent_ip);
+
+        seconds = rec->timestamp / 1000000000ULL;
+        useconds = (unsigned int)(rec->timestamp % 1000000000ULL) / 1000;
+
+        if ( rec->context_flags & FUNCTION_TRACE_CTX_IDLE )
+            snprintf(vcpu_str, sizeof(vcpu_str), "idle");
+        else
+            snprintf(vcpu_str, sizeof(vcpu_str), "d%u/v%u",
+                     rec->domid, rec->vcpuid);
+
+        pos += (size_t)scnprintf(buf + pos, size - pos,
+                         "%14s [%03u] %c%c%c%3u %13"PRIu64".%06u: %s <-%s\n",
+                         vcpu_str, rec->pcpu,
+                         rec->context_flags & FUNCTION_TRACE_CTX_IRQS_OFF ? 'y' : 'n',
+                         rec->context_flags & FUNCTION_TRACE_CTX_RESCHED ? 'y' : 'n',
+                         rec->context_flags & FUNCTION_TRACE_CTX_IRQ ? 'y' : 'n',
+                         rec->preempt_depth, seconds, useconds, func_str, parent_str);
+    }
+
+    xfree(iters);
+
+    return (ssize_t)pos;
+}
+
+/*
+ * Capture the snapshot that can be used for the sizing and rendering
+ * for reading /tracing/trace.
+ */
+static int cf_check function_tracer_enter(struct trace_context *tr)
+{
+    struct function_trace_snapshot *snap = &this_cpu(function_trace_snapshot);
+    unsigned int size;
+    char *buf = NULL;
+    ssize_t len;
+    int rc;
+
+    if ( !get_cpu_maps() )
+        return -EBUSY;
+
+    size = function_trace_buffer_size();
+
+    buf = xzalloc_array(char, size);
+    if ( !buf )
+    {
+        rc = -ENOMEM;
+        goto out;
+    }
+
+    len = function_trace_format_buffers(buf, size);
+    if ( len < 0 )
+    {
+        rc = (int)len;
+        goto out;
+    }
+    buf[len] = '\0';
+
+    snap->buf = buf;
+    snap->size = (unsigned int)len + 1;
+    buf = NULL;
+    rc = 0;
+ out:
+    put_cpu_maps();
+    xfree(buf);
+    return rc;
+}
+
+static void cf_check function_tracer_exit(struct trace_context *tr)
+{
+    struct function_trace_snapshot *snap = &this_cpu(function_trace_snapshot);
+
+    XFREE(snap->buf);
+    snap->size = 0;
+}
+
+static unsigned int cf_check function_tracer_get_trace_size(struct trace_context *tr)
+{
+    const struct function_trace_snapshot *snap = &this_cpu(function_trace_snapshot);
+
+    return snap->size;
+}
+
+static ssize_t cf_check function_tracer_print_trace(struct trace_context *tr,
+                                                  char *buf, size_t size)
+{
+    const struct function_trace_snapshot *snap = &this_cpu(function_trace_snapshot);
+
+    if ( size < snap->size )
+        return -ENOBUFS;
+
+    memcpy(buf, snap->buf, snap->size);
+    return snap->size - 1;
+}
+
+static struct tracer function_tracer = {
+    .name = "function",
+    .init = function_tracer_init,
+    .reset = function_tracer_reset,
+    .clear_trace = function_tracer_clear,
+    .enter = function_tracer_enter,
+    .exit = function_tracer_exit,
+    .get_trace_size = function_tracer_get_trace_size,
+    .print_trace = function_tracer_print_trace,
+};
+
+static int __init cf_check function_trace_init(void)
+{
+    return trace_register_tracer(&function_tracer);
+}
+__initcall(function_trace_init);
-- 
2.34.1


