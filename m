Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AFFD606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 01:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=AMyX9T+l
Received: from list by lists.xenproject.org with outflank-mailman.1533531.1715417 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xddPP-00035K-6w; Wed, 16 Dec 2026 01:02:19 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533531.1715417; Wed, 16 Dec 2026 01:02:19 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xddPP-00035D-29; Wed, 16 Dec 2026 01:02:19 +0000
Received: by outflank-mailman (input) for mailman id 1533531;
 Wed, 16 Dec 2026 01:02:18 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <takakura@valinux.co.jp>) id 1xddPO-000353-2d
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 01:02:18 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xddPM-003DMs-VD
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 02:02:16 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <takakura@valinux.co.jp>)
 id 6b21e2d1-e002-0a2a0a5209dd-0a2a450496e6-46
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 02:02:16 +0100
Received: from [52.101.229.113]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <takakura@valinux.co.jp>)
 id 6b21e315-b57f-0a2a45040019-3465e571fe13-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 02:02:16 +0100
Received: from TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:511::19) by TYWP286MB3126.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2a0::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Wed, 16 Dec
 2026 01:02:10 +0000
Received: from TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 ([fe80::5f8d:a6bf:3b84:5a82]) by TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 ([fe80::5f8d:a6bf:3b84:5a82%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 01:02:08 +0000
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
 b=OquT+vtZSK1/wKkWl+EiY91veiU4dD9jhvSutFuAnYcyb+TYJJqbDuCJrbUpWM3YitDYKXpsIqk0+957z9D7cI1cwYn5XipBNpYXAhvNK6GZMd2oOC0/iC0d6RfH4AMOOzUfkMa2T6gIhpIOM8BFOtkZWtWsW+UhlZLnE2AJb0guAYQRduDAgcnAKFKMZQNa93qkc0UD/E0BJmNSc8P5yRwIaS0KemPbFZAl44M10UKNSXFnqpFlAvu+k0MlJbxMhsEE2KhiwPzdPZHzHS+UwBaDsspC3pCbqwAE3HCoTx9Y4k/Cjpfb2ACHyLEEIC1IVbs6UAW0rmTBj0FgGdNguQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hpBW3Ks9afdefKbv9Q7qs+K5igCx7bdRKxDQhUHWvf4=;
 b=JV3jewds59v3ZPlE0O1vhnliwW5BLPl1mV7wC/oJI2ZOsQKg5B0T3GFKtHLKvn1sWCSyEBSJAPEj77li4nveEmgzvKzXfkpS8NPvMXaZMlGZWdP67TylTKVSHzUEJyalAaz1nfFM6+0TMG7QaXqjMwTwJHNy+L1VwCdtW2UIbo6lbHgUOgP+a9hvpp/m79fXOWe0Sf5lhMr69sm7588Y0JlORgE5nvWIjGZYuqShadrMpm1F2Fe9UQFfqeGwxmTKowwZXtcuA+3FXHpiU6XERgkpSjb7no37JqKMOlr45GPSCAphpsGmtfFSvu2ISF8pWzIrDuJOu5vGiUOLbAO4VA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hpBW3Ks9afdefKbv9Q7qs+K5igCx7bdRKxDQhUHWvf4=;
 b=AMyX9T+lcSCJJohG2yFwXkcXFpkqBTLSFh4kMQYph21Rrz4FDeCu9iG8czZSvMlQE1zeCSLUAtIEmqJEXl9Y6sgVdPDor1KbtZhd7ZC+riGGEFGf9K3RFgH7Lktc9Ky9RqHS/yDA6hoMPtDL2b6ezTCAXXtIZ1dTmcJqwb2M3L4=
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
Subject: [RFC v2 2/5] xen/tracing: prepare a livepatch payload and its controlling interface
Date: Wed, 16 Dec 2026 10:02:01 +0900
Message-Id: <20261216010201.35093-1-takakura@valinux.co.jp>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216005713.33645-1-takakura@valinux.co.jp>
References: <20261216005713.33645-1-takakura@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: OS7PR01CA0220.jpnprd01.prod.outlook.com
 (2603:1096:604:252::13) To TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:511::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY5P286MB319683:EE_|TYWP286MB3126:EE_
X-MS-Office365-Filtering-Correlation-Id: 969f6316-9167-431f-847b-08df5b103563
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|7416014|376014|56012099006|5023799004|6133799003|3023799007|22082099003|18002099003|260925022911599003|260925021311599003|260925021911599003|261021133027099003|261028144727099003|261022115727099003|261022105027099003|261022113327099003|261026121527099003|261026130827099003|261022075727099003|261026140227099003|261021130227099003|261021123027099003|261021135927099003|261021121427099003|261102123227099003|261026135527099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	9g+Bvazb7LPB86cL7YrdbTliJ18AI2kAXFq+n7UyRqRjvVjJcQv4AU2Z8iTgfWBBIYHAW2prf59orwCd3uV6MydopaG6RH9sn28RbIy8jH7qB2YozXjzh4g9jXkJ83QIL/ULeOJ4Es8mDqVVIkAK7WgmoUpGO2SV2UEQHHKeqZQVjjIiwugNqb+RFmg4/xrMdc8RtZ8uNPGHj1rdegyr7dyqWtx1PD9tJI9494bKp/iPVaUQ69MGuY1rZWkHCZqO++hjYpm972XJKcNzPqWpexDWk2queNdS5q4txsp0XaQjXO+WO45DCf/8xbVvuTUCT/bR8ucZv8jQ1LWrpd+VTSU3KSWFlKPcLD6v5DDv1wbPSKZ8MhfAlZl888JeFjeAUpUw8mi332v/0e2kAbeLSnp9zysOtcRvPwAlUQoJFPv5Ez8PkIp5tKK+EGr1qHapAs6w9BJESGRxcn4hd8e4WRHgOMGFLoywaAWu0KYSn11gXREUuKH4fN2PU+nAxsSrbZn3uP+Qw9YQHecuz2UnEDWfNaAtnAvRA0uyLFgJEzdcFNkV3J5p+a943X8QSi+lKSt74S0vHlwEH8h9MTlDSUCIOXSsAH0CEqzal/sIFHGbssBsWwaQMSNxoIpLU8DDdTW318FRG9odF37bjIc4zIAiMDM3sJa2f7yggLI23FQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(56012099006)(5023799004)(6133799003)(3023799007)(22082099003)(18002099003)(260925022911599003)(260925021311599003)(260925021911599003)(261021133027099003)(261028144727099003)(261022115727099003)(261022105027099003)(261022113327099003)(261026121527099003)(261026130827099003)(261022075727099003)(261026140227099003)(261021130227099003)(261021123027099003)(261021135927099003)(261021121427099003)(261102123227099003)(261026135527099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?DqR92YfmNaz9bmhVZDJSw+GA/uUkGplO1HkenDt0qQaHnPBa/ldHgeVf7mn6?=
 =?us-ascii?Q?k4/YYFSkqvCq8OLCspqoUD3hZSgdgJC/7F1swjG9uE7dmoJhprTCLVTzQ22L?=
 =?us-ascii?Q?P6LTKrc2TbJacl/oIrbnYQfJVM4tNgDzDmK1o09GBKOqpQ36CXeIvxp7/qN5?=
 =?us-ascii?Q?vqp8BoHWXXbr8v689aOTZxrcRmHsxgAX+HufS8k4YuNOvfodkeE81XLf8fQK?=
 =?us-ascii?Q?YOYBQkm8+Wo8cpRQOl2ydQgpRDTvPnBRYSgzdn0FKx1+rPFqi9N0ahXWJqYO?=
 =?us-ascii?Q?4qaIE9dwWYB1baYA9vvwQCp/ujV0Zry2TcxM5wB/+O4YFcJs4wxCp3U1t7xN?=
 =?us-ascii?Q?LOiYRAiIAmRW7GXIqXChZxs/oR4vOdz83U17hddtQhS0lI6j4Sx9wCVplX7s?=
 =?us-ascii?Q?+fcdegkF/ACcH6vY+Afcb22zmkY1JI7Vj6fnX3tm8unU8aCVuN8VWCSAOo8W?=
 =?us-ascii?Q?d74tBexRqY1U7eXE/jdu7o6zc/tJ697qqc+p9/ISqmoNOVFlCLbhw3gp0Meu?=
 =?us-ascii?Q?GCv2gf9qAvRFc/8Caastaw4Ubi6anWicFTbadxVzW/CXbDDp2XyL0qH0EVTF?=
 =?us-ascii?Q?a3UcEfrpcs2e3lHnTwK4jEbAK6R/+mDYgeKU/RvoswChH9WYtVS39p6s33bv?=
 =?us-ascii?Q?rceokrUyoH/J6D8IJPS37zVi2JlDcMD5FNhuESTADirZlBken/HKxoNoPhMU?=
 =?us-ascii?Q?PSOm1k6BFUU+wtb8Y9t0022N2Vzci5xTpwT+QRz9Hhfnm4Qz/X3c/DN48P3O?=
 =?us-ascii?Q?6xd+zyYk8wxN0Nmmiuf0b1xUGMOMsOxKhypJSyo05yWME33jpVWoDPRqwDxz?=
 =?us-ascii?Q?Y88+bmj3eliXyo+jtUXa3vMs3swh7yzzzrsZ71c46T6Su/xTwm/taXNxeEUB?=
 =?us-ascii?Q?YZa+GiocXSgrMFTadaJNXOeh8SSQ/ggrmwAOVZJvLX1691EirRCSSsyYSrrW?=
 =?us-ascii?Q?HogBVQcs6RGO6g99lxOvOmIPKNlD0jeoy8NNVYIyzrbIaiLVzF+mTViT+u0x?=
 =?us-ascii?Q?3XVSjZYfvSaILb5Le94jU+/vNfByLWREay1kd8/nNG4PsruCfcC+ET+7saq4?=
 =?us-ascii?Q?NbblZgmkwmxFFZ/fMxqzgK+WcusdIEgThNIiBhUD7S7zpe/gbNiDA38ZXqxi?=
 =?us-ascii?Q?GAxRjLUFj9C626XwmA2y5I9QiFqRADhfKE+7EhzKYIaufvVfhzfhMftuYJc9?=
 =?us-ascii?Q?L1BrCroWaBhi6oLhTcPfVHIAOASecFCxA8C3wOVo/1vKCdj6Cq0IHj2IZVIk?=
 =?us-ascii?Q?q+/L9D626Q++PN8eLNlI7lToG/Y6Z6//7bDPwrnQ+p5+TXmA0oPF5McHfrBH?=
 =?us-ascii?Q?ZHmsC5FA3eDgtzfbTSnpi43r10zzDtZCZqll/qbopBAPPFM5V/ouSlMnSEVV?=
 =?us-ascii?Q?Mqof9ePvSal2UuaXmR1gvDw/4/FHVpY4LbQkNkbbTMFifkpjHsIBZGRmysko?=
 =?us-ascii?Q?IpzvEpBuSOYU/DIj88/JWVLQXSS9OSAyjyPLCwKdMH8tSo9MU0nnut1jZkxt?=
 =?us-ascii?Q?mj3Ss/ELNG2vZeegOHza5F7kTewaXNg8lcLlEIyhNMdKCxPaySTHWpQZt5Ig?=
 =?us-ascii?Q?WerhVsBYjan889o0TWzRzEqsTk3Sw7y5ZKPW09aFg5CIyQf7FoOt5HyAxDIK?=
 =?us-ascii?Q?kRB1P6kDcR11BXzazb+fhVtJjnYHZJQmKJBMMWcBTyOBDs3fqKEkjOkZ+Pre?=
 =?us-ascii?Q?v749IK76Kdwx78/km10gyyR029CPkGcJGkOEqOI/XsI08ZcIxOD6whg4X5a4?=
 =?us-ascii?Q?ZWdmilkJPw=3D=3D?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 969f6316-9167-431f-847b-08df5b103563
X-MS-Exchange-CrossTenant-AuthSource: TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 01:02:08.4513
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: U+L7n3CR9jEZLKdePwZ+dF1IH76Zoph4+MFTErlzY4eqY2TURFtJz7R69Ca379+PlJSni13xpLu8Hx2rVvmFaA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWP286MB3126
X-purgate-ID: tlsNG-ebf023/1797382936-50CDFB50-B3D48AD7/0/0
X-purgate-type: clean
X-purgate-size: 34984
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Introduce a shared livepatch payload that tracers can
use to patch their target functions. The payload will be
scheduled to the TRACE_ON/OFF path which will let tracers
request livepatch without satisfying the requirements for regular
livepatch payloads. The paths let tracers reuse the existing
livepatch logic and keep the payload uploaded by tracers separate
from the ones uploaded by users.

Each tracer is represented as struct tracer with optional callbacks
for managing its state and recordings. Expose these operations through
HypFS files under /tracing, following Linux ftrace's naming and usage:

 available_tracers: List registered tracers.
 current_tracer: Read or select the active tracer.
 available_functions: List functions available for tracing.
 set_function_filter: Read, select, or clear the target function.
 tracing_on: Read or change whether recording is enabled.
 trace: Read or clear output from tracers.
 filter_status: Show the status of the latest livepatch attempt.

Signed-off-by: Ryo Takakura <takakura@valinux.co.jp>
---
 xen/common/Kconfig            |  11 +
 xen/common/Makefile           |   4 +
 xen/common/hypfs-trace.c      | 873 ++++++++++++++++++++++++++++++++++
 xen/common/livepatch.c        | 100 +++-
 xen/include/xen/hypfs-trace.h |  54 +++
 xen/include/xen/livepatch.h   |   5 +
 6 files changed, 1046 insertions(+), 1 deletion(-)
 create mode 100644 xen/common/hypfs-trace.c
 create mode 100644 xen/include/xen/hypfs-trace.h

diff --git a/xen/common/Kconfig b/xen/common/Kconfig
index 759f14431d..e03914fb7f 100644
--- a/xen/common/Kconfig
+++ b/xen/common/Kconfig
@@ -625,6 +625,17 @@ config PATCHABLE_FUNCTION_ENTRY
 
 	  This support is also used by the HypFS livepatch tracer.
 
+config LIVEPATCH_TRACER
+	bool "Livepatch Tracer"
+	depends on HAS_PATCHABLE_FUNCTION_ENTRY && CC_HAS_PATCHABLE_FUNCTION_ENTRY
+	depends on !GCC_PATCHABLE_FUNCTION_ENTRY_BROKEN
+	depends on LIVEPATCH && HYPFS
+	select PATCHABLE_FUNCTION_ENTRY
+	help
+	  Enable dynamic tracers. Tracers attach/detach their callback functions
+	  using the livepatch infrastructure. The user can select the tracer and
+	  the target function through the HypFS interface exposed as /tracing.
+
 config LLC_COLORING
 	bool "Last Level Cache (LLC) coloring" if EXPERT
 	depends on HAS_LLC_COLORING
diff --git a/xen/common/Makefile b/xen/common/Makefile
index cbabaf1e2b..f61bac3bea 100644
--- a/xen/common/Makefile
+++ b/xen/common/Makefile
@@ -80,6 +80,10 @@ obj-$(CONFIG_UBSAN) += ubsan/
 obj-$(CONFIG_NEEDS_LIBELF) += libelf/
 obj-$(CONFIG_LIBFDT) += libfdt/
 
+obj-$(CONFIG_LIVEPATCH_TRACER) += hypfs-trace.o
+# Do not generate patchable entries for the tracer functions.
+$(obj)/hypfs-trace.o: CFLAGS-y += -fpatchable-function-entry=0,0
+
 CONF_FILE := $(if $(patsubst /%,,$(KCONFIG_CONFIG)),$(objtree)/)$(KCONFIG_CONFIG)
 $(obj)/config.gz: $(CONF_FILE)
 	gzip -n -c $< >$@
diff --git a/xen/common/hypfs-trace.c b/xen/common/hypfs-trace.c
new file mode 100644
index 0000000000..7b9b88c4e5
--- /dev/null
+++ b/xen/common/hypfs-trace.c
@@ -0,0 +1,873 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#include <xen/ctype.h>
+#include <xen/cpu.h>
+#include <xen/err.h>
+#include <xen/init.h>
+#include <xen/hypfs.h>
+#include <xen/hypfs-trace.h>
+#include <xen/kernel.h>
+#include <xen/livepatch_payload.h>
+#include <xen/rcupdate.h>
+#include <xen/symbols.h>
+#include <xen/string.h>
+#include <xen/guest_access.h>
+#include <xen/xmalloc.h>
+#include <xen/lib.h>
+#include <xen/list.h>
+#include <xen/spinlock.h>
+
+#include <public/sysctl.h>
+
+#define MAX_TRACER_SIZE 100
+
+/* Applied state, symbol name, and return code */
+#define TRACE_STATUS_SIZE (KSYM_NAME_LEN + 256)
+
+/*
+ * Multiple tracers can be registered, but single callback
+ * can be installed at a time, targeting a single function.
+ * Multiple callbacks and multiple target functions are not
+ * currently supported.
+ */
+static LIST_HEAD(tracer_list);
+
+static struct rcu_head trace_drain_rcu;
+static bool trace_drain_pending;
+
+/* Table of patchable functions generated by -fpatchable-function-entry. */
+extern const unsigned long __start_patchable_function_entries[];
+extern const unsigned long __stop_patchable_function_entries[];
+
+/*
+ * .old_addr holds the address of the target function.
+ * .new_addr holds the address of the selected tracer's callback.
+ */
+static struct livepatch_func global_trace_func;
+
+static struct livepatch_fstate global_trace_fstate = {
+    .applied = LIVEPATCH_FUNC_NOT_APPLIED,
+};
+
+/* Nop tracer is the default tracer */
+static unsigned int cf_check nop_get_trace_size(struct trace_context *tr)
+{
+    return sizeof("# tracer: nop\n");
+}
+
+static ssize_t cf_check nop_print_trace(struct trace_context *tr, char *buf, size_t size)
+{
+    return scnprintf(buf, size, "# tracer: nop\n");
+}
+
+static struct tracer nop_tracer = {
+    .name = "nop",
+    .get_trace_size = nop_get_trace_size,
+    .print_trace = nop_print_trace,
+};
+
+/*
+ * Payload used by tracers for scheduling livepatch.
+ *
+ * It describes the target patch site through global_trace_func,
+ * with its patching state tracked by global_trace_fstate.
+ * The payload starts ready for use (LIVEPATCH_STATE_CHECKED).
+ */
+static struct payload global_trace_payload = {
+    .name = "function-trace",
+    .state = LIVEPATCH_STATE_CHECKED,
+    .rc = 0,
+    .funcs = &global_trace_func,
+    .fstate = &global_trace_fstate,
+    .nfuncs = 1,
+    .is_trace = true,
+};
+
+/*
+ * Context tracking the selected tracer, recording state,
+ * and references to the payload and target function used for patching.
+ *
+ * Initially, the nop tracer is selected as default.
+ */
+static struct trace_context global_trace = {
+    .current_trace = &nop_tracer,
+    .payload = &global_trace_payload,
+    .func = &global_trace_func,
+    .tracing_on = false,
+};
+
+static bool trace_operation_pending(void)
+{
+    struct livepatch_trace_status status;
+
+    livepatch_trace_get_status(global_trace.payload, &status);
+    return status.pending;
+}
+
+static void trace_installed_name(unsigned long ip, char *buf, size_t len)
+{
+    char namebuf[KSYM_NAME_LEN + 1];
+    unsigned long size, offset;
+    const char *name;
+
+    buf[0] = '\0';
+    if ( !ip )
+        return;
+
+    name = symbols_lookup(ip, &size, &offset, namebuf);
+    if ( name )
+        strlcpy(buf, name, len);
+}
+
+/* Trim HypFS inputs */
+static char *strim(char *s)
+{
+    char *end;
+
+    while ( isspace(*s) )
+        s++;
+
+    end = s + strlen(s);
+    while ( end > s && isspace(end[-1]) )
+        end--;
+
+    *end = '\0';
+    return s;
+}
+
+static bool tracing_is_on(void)
+{
+    return global_trace.tracing_on;
+}
+
+static bool tracing_is_draining(void)
+{
+    return trace_drain_pending;
+}
+
+static bool tracing_is_busy(void)
+{
+    return tracing_is_on() || tracing_is_draining();
+}
+
+static void cf_check trace_drain_complete(struct rcu_head *head)
+{
+    trace_drain_pending = false;
+}
+
+/* Make sure all the callbacks are drained when turning off */
+static int tracing_set_on(bool on)
+{
+    const struct tracer *tracer = global_trace.current_trace;
+    int rc = 0;
+
+    if ( trace_operation_pending() || tracing_is_draining() )
+        return -EBUSY;
+
+    if ( tracing_is_on() == on )
+        return 0;
+
+    if ( on )
+    {
+        if ( tracer->start )
+            rc = tracer->start(&global_trace);
+
+        if ( !rc )
+            global_trace.tracing_on = true;
+
+        return rc;
+    }
+
+    if ( tracer->stop )
+        rc = tracer->stop(&global_trace);
+
+    if ( rc )
+        return rc;
+
+    global_trace.tracing_on = false;
+    trace_drain_pending = true;
+
+    call_rcu(&trace_drain_rcu, trace_drain_complete);
+    return 0;
+}
+
+/* The dispatcher holds the RCU read-side lock */
+void trace_dispatch_callbacks(unsigned long ip, unsigned long parent_ip)
+{
+    livepatch_trace_func_t callback;
+    unsigned long addr;
+
+    if ( !tracing_is_on() )
+        return;
+
+    callback = (livepatch_trace_func_t)(unsigned long)
+                rcu_dereference(global_trace_func.new_addr);
+    if ( !callback )
+        return;
+
+    addr = (unsigned long)global_trace_func.old_addr;
+    if ( !addr || arch_livepatch_trace_entry(addr) != ip )
+        return;
+
+    callback(addr, parent_ip);
+}
+
+/* Called with the HypFS write lock held */
+int trace_register_callback(livepatch_trace_func_t callback)
+{
+    if ( tracing_is_busy() )
+        return -EBUSY;
+
+    if ( global_trace_func.new_addr )
+        return -EEXIST;
+
+    rcu_assign_pointer(global_trace_func.new_addr,
+                       (void *)(unsigned long)callback);
+
+    return 0;
+}
+
+int trace_unregister_callback(livepatch_trace_func_t callback)
+{
+    if ( tracing_is_busy() )
+        return -EBUSY;
+
+    if ( !global_trace_func.new_addr )
+        return -ENOENT;
+
+    if ( global_trace_func.new_addr != callback )
+        return -EINVAL;
+
+    /*
+     * tracing_is_busy() ensures that recording is disabled
+     * and the previous callbacks have drained.
+     */
+    rcu_assign_pointer(global_trace_func.new_addr, NULL);
+
+    return 0;
+}
+
+static void get_patchable_function_entries(const unsigned long **start,
+                                           const unsigned long **stop)
+{
+    *start = __start_patchable_function_entries;
+    *stop = __stop_patchable_function_entries;
+}
+
+static struct tracer *trace_find_tracer(const char *name)
+{
+    struct tracer *tracer;
+
+    list_for_each_entry( tracer, &tracer_list, list )
+        if ( !strcmp(tracer->name, name) )
+            return tracer;
+
+    return NULL;
+}
+
+static int trace_set_tracer(const char *name)
+{
+    const struct tracer *prev = global_trace.current_trace;
+    const struct tracer *new;
+    int rc;
+
+    new = trace_find_tracer(name);
+    if ( !new )
+        return -EINVAL;
+
+    if ( trace_operation_pending() || tracing_is_busy() )
+        return -EBUSY;
+
+    if ( new == prev )
+        return 0;
+
+    if ( prev->reset )
+    {
+        rc = prev->reset(&global_trace);
+        if ( rc )
+            return rc;
+    }
+
+    global_trace.current_trace = &nop_tracer;
+
+    if ( new->init )
+    {
+        rc = new->init(&global_trace);
+        if ( rc )
+            return rc;
+    }
+
+    global_trace.current_trace = new;
+
+    return 0;
+}
+
+static int trace_set_filter(const char *name)
+{
+    struct livepatch_trace_status status;
+    unsigned long ip = 0;
+    int rc = 0;
+
+    if ( *name && strcmp(name, "0") )
+    {
+        ip = symbols_lookup_by_name(name);
+        if ( !ip || !livepatch_is_patchable_trace_entry(ip) )
+            return -EINVAL;
+    }
+
+    livepatch_trace_get_status(global_trace.payload, &status);
+
+    /*
+     * Reject if the previous request is still pending
+     * or if the tracer is still running.
+     */
+    if ( status.pending || tracing_is_busy() )
+    {
+        rc = -EBUSY;
+        goto out;
+    }
+
+    /* The requested function is already patched. Nothing to do. */
+    if ( status.installed_ip == ip )
+        goto out;
+
+    if ( status.installed_ip )
+    {
+
+        /* Remove the patch on the currently installed function */
+        rc = livepatch_schedule_trace_off(global_trace.payload);
+        /*
+         * For a replacement request, return busy as the removal we just scheduled
+         * is still ongoing. User needs to retry after successful removal.
+         */
+        if ( !rc && ip )
+            rc = -EBUSY;
+    }
+    else
+        /* Patch the requested function */
+        rc = livepatch_schedule_trace_on(global_trace.payload, global_trace.func, ip);
+ out:
+    return rc;
+}
+
+static HYPFS_DIR_INIT(tracing_dir, "tracing");
+
+/*
+ * /tracing/available_tracers
+ * Lists the names of all registered tracers.
+ */
+static size_t available_tracers_size(void)
+{
+    const struct tracer *tracer;
+    size_t size = 0;
+
+    list_for_each_entry( tracer, &tracer_list, list )
+        size += strlen(tracer->name) + 1;
+
+    return size;
+}
+
+static int cf_check available_tracers_read(const struct hypfs_entry *entry,
+                                           XEN_GUEST_HANDLE_PARAM(void) uaddr)
+{
+    const struct tracer *tracer;
+    size_t size = available_tracers_size();
+    size_t pos = 0;
+    char *buf;
+    int rc = 0;
+
+    buf = xmalloc_array(char, size);
+    if ( !buf )
+        return -ENOMEM;
+
+    list_for_each_entry( tracer, &tracer_list, list )
+    {
+        size_t len = strlen(tracer->name);
+
+        memcpy(buf + pos, tracer->name, len);
+        pos += len;
+        buf[pos++] = ' ';
+    }
+
+    buf[pos - 1] = '\0';
+
+    if ( copy_to_guest(uaddr, buf, size) )
+        rc = -EFAULT;
+
+    xfree(buf);
+
+    return rc;
+}
+
+static unsigned int cf_check available_tracers_getsize(const struct hypfs_entry *entry)
+{
+    return (unsigned int)available_tracers_size();
+}
+
+static const struct hypfs_funcs available_tracers_funcs = {
+    .enter = hypfs_node_enter,
+    .exit = hypfs_node_exit,
+    .read = available_tracers_read,
+    .write = hypfs_write_deny,
+    .getsize = available_tracers_getsize,
+    .findentry = hypfs_leaf_findentry,
+};
+
+static HYPFS_VARSIZE_INIT(available_tracers, XEN_HYPFS_TYPE_STRING,
+                          "available_tracers", 0, &available_tracers_funcs);
+
+/*
+ * /tracing/current_tracer
+ * Print and select the active tracer.
+ */
+static int cf_check current_tracer_read(const struct hypfs_entry *entry,
+                                        XEN_GUEST_HANDLE_PARAM(void) uaddr)
+{
+    const char *name = global_trace.current_trace->name;
+
+    return copy_to_guest(uaddr, name, strlen(name) + 1) ? -EFAULT : 0;
+}
+
+static int cf_check current_tracer_write(struct hypfs_entry_leaf *leaf,
+                                         XEN_GUEST_HANDLE_PARAM(const_void) uaddr,
+                                         unsigned int ulen)
+{
+    char buf[MAX_TRACER_SIZE + 1];
+    char *name;
+
+    if ( ulen > MAX_TRACER_SIZE )
+        return -EINVAL;
+
+    if ( copy_from_guest(buf, uaddr, ulen) )
+        return -EFAULT;
+
+    buf[ulen] = '\0';
+    name = strim(buf);
+
+    if ( !*name )
+        return -EINVAL;
+
+    return trace_set_tracer(name);
+}
+
+static unsigned int cf_check current_tracer_getsize(const struct hypfs_entry *entry)
+{
+    return (unsigned int)strlen(global_trace.current_trace->name) + 1;
+}
+
+static const struct hypfs_funcs current_tracer_funcs = {
+    .enter = hypfs_node_enter,
+    .exit = hypfs_node_exit,
+    .read = current_tracer_read,
+    .write = current_tracer_write,
+    .getsize = current_tracer_getsize,
+    .findentry = hypfs_leaf_findentry,
+};
+
+static HYPFS_VARSIZE_INIT(current_tracer, XEN_HYPFS_TYPE_STRING,
+                         "current_tracer", MAX_TRACER_SIZE + 2, &current_tracer_funcs);
+
+/*
+ * /tracing/available_functions
+ * Lists the names of functions whose entries can be patched for tracing.
+ */
+static int cf_check available_functions_read(const struct hypfs_entry *entry,
+                                             XEN_GUEST_HANDLE_PARAM(void) uaddr)
+{
+    const unsigned long *start, *stop, *p;
+    char namebuf[KSYM_NAME_LEN + 1];
+    const char *name;
+    unsigned long size, offset;
+    int ret = 0;
+    char *buf;
+    size_t buf_size = 0;
+    size_t buf_pos = 0;
+
+    get_patchable_function_entries(&start, &stop);
+
+    for ( p = start; p < stop; p++ )
+    {
+        if ( !is_active_kernel_text(*p) )
+            continue;
+
+        name = symbols_lookup(*p, &size, &offset, namebuf);
+        if ( name )
+            buf_size += strlen(name) + 1;
+    }
+
+    if ( buf_size == 0 )
+    {
+        char empty = '\0';
+        if ( copy_to_guest(uaddr, &empty, 1) )
+            return -EFAULT;
+        return 0;
+    }
+
+    buf = xmalloc_array(char, buf_size);
+    if ( !buf )
+        return -ENOMEM;
+
+    for ( p = start; p < stop; p++ )
+    {
+        if ( !is_active_kernel_text(*p) )
+            continue;
+
+        name = symbols_lookup(*p, &size, &offset, namebuf);
+        if ( name )
+        {
+            size_t len = strlen(name);
+            memcpy(buf + buf_pos, name, len);
+            buf[buf_pos + len] = '\n';
+            buf_pos += len + 1;
+        }
+    }
+    buf[buf_pos - 1] = '\0';
+
+    if ( copy_to_guest(uaddr, buf, buf_size) )
+        ret = -EFAULT;
+
+    xfree(buf);
+    return ret;
+}
+
+static unsigned int cf_check available_functions_getsize(const struct hypfs_entry *entry)
+{
+    const unsigned long *start, *stop, *p;
+    char namebuf[KSYM_NAME_LEN + 1];
+    const char *name;
+    unsigned long size, offset;
+    size_t buf_size = 0;
+
+    get_patchable_function_entries(&start, &stop);
+
+    for ( p = start; p < stop; p++ )
+    {
+        if ( !is_active_kernel_text(*p) )
+            continue;
+
+        name = symbols_lookup(*p, &size, &offset, namebuf);
+        if ( name )
+            buf_size += strlen(name) + 1;
+    }
+
+    if ( buf_size == 0 )
+        return 1;
+
+    return (unsigned int)buf_size;
+}
+
+static const struct hypfs_funcs available_functions_funcs = {
+    .enter = hypfs_node_enter,
+    .exit = hypfs_node_exit,
+    .read = available_functions_read,
+    .write = hypfs_write_deny,
+    .getsize = available_functions_getsize,
+    .findentry = hypfs_leaf_findentry,
+};
+
+static HYPFS_VARSIZE_INIT(available_functions, XEN_HYPFS_TYPE_STRING,
+                          "available_functions", 0, &available_functions_funcs);
+
+/*
+ * /tracing/set_function_filter
+ * Print and select the target function.
+ */
+static int cf_check set_function_filter_read(const struct hypfs_entry *entry,
+                                             XEN_GUEST_HANDLE_PARAM(void) uaddr)
+{
+    struct livepatch_trace_status status;
+    char name[KSYM_NAME_LEN + 1] = { 0 };
+
+    livepatch_trace_get_status(global_trace.payload, &status);
+    trace_installed_name(status.installed_ip, name, sizeof(name));
+
+    return copy_to_guest(uaddr, name, sizeof(name)) ? -EFAULT : 0;
+}
+
+static int cf_check set_function_filter_write(struct hypfs_entry_leaf *leaf,
+                                              XEN_GUEST_HANDLE_PARAM(const_void) uaddr,
+                                            unsigned int ulen)
+{
+    char buf[KSYM_NAME_LEN + 1];
+    char *name;
+
+    if ( ulen > KSYM_NAME_LEN )
+        return -EINVAL;
+
+    if ( copy_from_guest(buf, uaddr, ulen) )
+        return -EFAULT;
+
+    buf[ulen] = '\0';
+    name = strim(buf);
+
+    return trace_set_filter(name);
+}
+
+static unsigned int cf_check set_function_filter_getsize(const struct hypfs_entry *entry)
+{
+    return KSYM_NAME_LEN + 1;
+}
+
+static const struct hypfs_funcs set_function_filter_funcs = {
+    .enter = hypfs_node_enter,
+    .exit = hypfs_node_exit,
+    .read = set_function_filter_read,
+    .write = set_function_filter_write,
+    .getsize = set_function_filter_getsize,
+    .findentry = hypfs_leaf_findentry,
+};
+
+static HYPFS_VARSIZE_INIT(set_function_filter, XEN_HYPFS_TYPE_STRING,
+                          "set_function_filter", KSYM_NAME_LEN + 1, &set_function_filter_funcs);
+
+/*
+ * /tracing/filter_status
+ * result of the last livepatch attempt
+ */
+static unsigned int cf_check filter_status_getsize(const struct hypfs_entry *entry)
+{
+    return TRACE_STATUS_SIZE;
+}
+
+static int cf_check filter_status_read(const struct hypfs_entry *entry,
+                                       XEN_GUEST_HANDLE_PARAM(void) uaddr)
+{
+    struct livepatch_trace_status status;
+    char buf[TRACE_STATUS_SIZE] = { 0 };
+    char installed[KSYM_NAME_LEN + 1];
+    const char *state;
+
+    livepatch_trace_get_status(global_trace.payload, &status);
+    trace_installed_name(status.installed_ip, installed, sizeof(installed));
+
+    state = status.state == LIVEPATCH_STATE_APPLIED ? "APPLIED" : "CHECKED";
+    scnprintf(buf, sizeof(buf),
+              "Function                                 | status     | rc\n"
+              "-----------------------------------------+------------+----\n"
+              "%-40s | %-10s | %d",
+              installed[0] ? installed : "(none)", state, status.rc);
+
+    return copy_to_guest(uaddr, buf, sizeof(buf)) ? -EFAULT : 0;
+}
+
+static const struct hypfs_funcs filter_status_funcs = {
+    .enter = hypfs_node_enter,
+    .exit = hypfs_node_exit,
+    .read = filter_status_read,
+    .write = hypfs_write_deny,
+    .getsize = filter_status_getsize,
+    .findentry = hypfs_leaf_findentry,
+};
+
+static HYPFS_VARSIZE_INIT(filter_status, XEN_HYPFS_TYPE_STRING,
+                         "filter_status", TRACE_STATUS_SIZE, &filter_status_funcs);
+
+/*
+ * /tracing/tracing_on
+ * Enable or disable tracing by writing 1 or 0.
+ */
+static int cf_check tracing_on_read(const struct hypfs_entry *entry,
+                                    XEN_GUEST_HANDLE_PARAM(void) uaddr)
+{
+    char buf[] = "0";
+
+    buf[0] = tracing_is_on() ? '1' : '0';
+
+    return copy_to_guest(uaddr, buf, sizeof(buf)) ? -EFAULT : 0;
+}
+
+static int cf_check tracing_on_write(struct hypfs_entry_leaf *leaf,
+                                     XEN_GUEST_HANDLE_PARAM(const_void) uaddr,
+                                     unsigned int ulen)
+{
+    char buf[sizeof("0\n") + 1];
+    char *enabled;
+
+    if ( ulen > sizeof("0\n") )
+        return -EINVAL;
+
+    if ( copy_from_guest(buf, uaddr, ulen) )
+        return -EFAULT;
+
+    buf[ulen] = '\0';
+    enabled = strim(buf);
+
+    if ( strlen(enabled) != 1 || (enabled[0] != '0' && enabled[0] != '1') )
+        return -EINVAL;
+
+    return tracing_set_on(enabled[0] == '1');
+}
+
+static unsigned int cf_check tracing_on_getsize(const struct hypfs_entry *entry)
+{
+    return sizeof("0");
+}
+
+static const struct hypfs_funcs tracing_on_funcs = {
+    .enter = hypfs_node_enter,
+    .exit = hypfs_node_exit,
+    .read = tracing_on_read,
+    .write = tracing_on_write,
+    .getsize = tracing_on_getsize,
+    .findentry = hypfs_leaf_findentry,
+};
+
+static HYPFS_VARSIZE_INIT(tracing_on, XEN_HYPFS_TYPE_STRING,
+                          "tracing_on", sizeof("0\n"), &tracing_on_funcs);
+
+/*
+ * /tracing/trace
+ * Print the output from the current tracer.
+ */
+static unsigned int cf_check trace_getsize(const struct hypfs_entry *entry)
+{
+    const struct tracer *tracer = global_trace.current_trace;
+    unsigned int size;
+
+    if ( !tracer->get_trace_size || !tracer->print_trace )
+        return sizeof("");
+
+    size = tracer->get_trace_size(&global_trace);
+
+    return size ? size : sizeof("");
+}
+
+static const struct hypfs_entry *cf_check trace_enter(const struct hypfs_entry *entry)
+{
+    const struct tracer *tracer = global_trace.current_trace;
+    int rc;
+
+    if ( tracing_is_busy() )
+        return ERR_PTR(-EBUSY);
+
+    if ( tracer->enter )
+    {
+        rc = tracer->enter(&global_trace);
+        if ( rc )
+            return ERR_PTR(rc);
+    }
+
+    return entry;
+}
+
+static void cf_check trace_exit(const struct hypfs_entry *entry)
+{
+    const struct tracer *tracer = global_trace.current_trace;
+
+    if ( tracer->exit )
+        tracer->exit(&global_trace);
+}
+
+static int cf_check trace_read(const struct hypfs_entry *entry,
+                               XEN_GUEST_HANDLE_PARAM(void) uaddr)
+{
+    const struct tracer *tracer = global_trace.current_trace;
+    unsigned int size;
+    char *buf;
+    ssize_t len;
+    int rc = 0;
+
+    if ( tracing_is_busy() )
+        return -EBUSY;
+
+    if ( !tracer->get_trace_size || !tracer->print_trace )
+        return copy_to_guest(uaddr, "", sizeof("")) ? -EFAULT : 0;
+
+    size = tracer->get_trace_size(&global_trace);
+    if ( !size )
+        return copy_to_guest(uaddr, "", sizeof("")) ? -EFAULT : 0;
+
+    buf = xzalloc_array(char, size);
+    if ( !buf )
+        return -ENOMEM;
+
+    len = tracer->print_trace(&global_trace, buf, size);
+    if ( len < 0 )
+    {
+        rc = (int)len;
+        goto out;
+    }
+    buf[len] = '\0';
+
+    if ( copy_to_guest(uaddr, buf, size) )
+        rc = -EFAULT;
+
+ out:
+    xfree(buf);
+
+    return rc;
+}
+
+static int cf_check trace_write(struct hypfs_entry_leaf *leaf,
+                                XEN_GUEST_HANDLE_PARAM(const_void) uaddr,
+                                unsigned int ulen)
+{
+    const struct tracer *tracer = global_trace.current_trace;
+
+    if ( tracing_is_busy() )
+        return -EBUSY;
+
+    if ( trace_operation_pending() )
+        return -EBUSY;
+
+    if ( !tracer->clear_trace )
+        return 0;
+
+    return tracer->clear_trace(&global_trace);
+}
+
+static const struct hypfs_funcs trace_funcs = {
+    .enter = trace_enter,
+    .exit = trace_exit,
+    .read = trace_read,
+    .write = trace_write,
+    .getsize = trace_getsize,
+    .findentry = hypfs_leaf_findentry,
+};
+
+static HYPFS_VARSIZE_INIT(trace, XEN_HYPFS_TYPE_STRING, "trace", sizeof("0\n"), &trace_funcs);
+
+int __init trace_register_tracer(struct tracer *tracer)
+{
+    if ( !tracer->name )
+        return -EINVAL;
+
+    if ( trace_find_tracer(tracer->name) )
+        return -EEXIST;
+
+    list_add_tail(&tracer->list, &tracer_list);
+
+    return 0;
+}
+
+static void __init initialize_hypfs_trace(void)
+{
+    int rc;
+
+    rc = trace_register_tracer(&nop_tracer);
+    BUG_ON(rc);
+
+    hypfs_string_set_reference(&current_tracer, "");
+    hypfs_string_set_reference(&available_tracers, "");
+    hypfs_string_set_reference(&available_functions, "");
+    hypfs_string_set_reference(&set_function_filter, "");
+    hypfs_string_set_reference(&filter_status, "");
+    hypfs_string_set_reference(&tracing_on, "");
+    hypfs_string_set_reference(&trace, "");
+
+    hypfs_add_dir(&hypfs_root, &tracing_dir, true);
+    hypfs_add_leaf(&tracing_dir, &available_tracers, true);
+    hypfs_add_leaf(&tracing_dir, &current_tracer, true);
+    hypfs_add_leaf(&tracing_dir, &available_functions, true);
+    hypfs_add_leaf(&tracing_dir, &set_function_filter, true);
+    hypfs_add_leaf(&tracing_dir, &filter_status, true);
+    hypfs_add_leaf(&tracing_dir, &tracing_on, true);
+    hypfs_add_leaf(&tracing_dir, &trace, true);
+}
+
+static int __init cf_check hypfs_trace_init(void)
+{
+    initialize_hypfs_trace();
+
+    return 0;
+}
+__initcall(hypfs_trace_init);
diff --git a/xen/common/livepatch.c b/xen/common/livepatch.c
index c5718225ab..77901d049b 100644
--- a/xen/common/livepatch.c
+++ b/xen/common/livepatch.c
@@ -7,6 +7,7 @@
 #include <xen/elf.h>
 #include <xen/err.h>
 #include <xen/guest_access.h>
+#include <xen/hypfs-trace.h>
 #include <xen/kernel.h>
 #include <xen/keyhandler.h>
 #include <xen/lib.h>
@@ -50,6 +51,11 @@ static LIST_HEAD(applied_list);
 static unsigned int payload_cnt;
 static unsigned int payload_version = 1;
 
+#ifdef CONFIG_LIVEPATCH_TRACER
+#define LIVEPATCH_TRACE_ON  100
+#define LIVEPATCH_TRACE_OFF 101
+#endif
+
 /* Defines an outstanding patching action. */
 struct livepatch_work
 {
@@ -59,7 +65,7 @@ struct livepatch_work
     struct payload *data;        /* The payload on which to act. */
     volatile bool do_work;       /* Signals work to do. */
     volatile bool ready;         /* Signals all CPUs synchronized. */
-    unsigned int cmd;            /* Action request: LIVEPATCH_ACTION_* */
+    unsigned int cmd;            /* Action request: LIVEPATCH_ACTION_* or LIVEPATCH_TRACE_* */
 };
 
 /* There can be only one outstanding patching action. */
@@ -237,6 +243,9 @@ livepatch_trace_dispatcher(unsigned long ip, unsigned long parent_ip)
     }
 
 out:
+#ifdef CONFIG_LIVEPATCH_TRACER
+    trace_dispatch_callbacks(ip, parent_ip);
+#endif
     rcu_read_unlock(&rcu_payload_lock);
 
     this_cpu(livepatch_trace_recursing) = false;
@@ -1832,6 +1841,27 @@ static void livepatch_do_action(void)
         }
         break;
 
+#ifdef CONFIG_LIVEPATCH_TRACER
+    case LIVEPATCH_TRACE_ON:
+    case LIVEPATCH_TRACE_OFF:
+    {
+        bool applying = livepatch_work.cmd == LIVEPATCH_TRACE_ON;
+
+        rc = applying ? apply_payload(data) : revert_payload(data);
+
+        if ( rc )
+        {
+            printk(XENLOG_ERR LIVEPATCH
+                   "Failed to %s tracer: %d\n", applying ? "attach" : "detach", rc);
+            break;
+        }
+
+        data->state = applying ? LIVEPATCH_STATE_APPLIED : LIVEPATCH_STATE_CHECKED;
+
+        break;
+    }
+#endif
+
     default:
         rc = -EINVAL; /* Make GCC5 happy. */
         ASSERT_UNREACHABLE();
@@ -1918,6 +1948,70 @@ static int schedule_work(struct payload *data, uint32_t cmd, uint32_t timeout)
     return 0;
 }
 
+#ifdef CONFIG_LIVEPATCH_TRACER
+int livepatch_schedule_trace_on(struct payload *payload, struct livepatch_func *func, unsigned long ip)
+{
+    void *old_addr;
+    int rc;
+
+    spin_lock(&payload_lock);
+    if ( is_work_scheduled(payload) )
+    {
+        rc = -EBUSY;
+        goto out;
+    }
+
+    old_addr = func->old_addr;
+    func->old_addr = (void *)ip;
+
+    payload->rc = -EAGAIN;
+    rc = schedule_work(payload, LIVEPATCH_TRACE_ON, 0);
+    if ( rc )
+    {
+        func->old_addr = old_addr;
+        payload->rc = rc;
+    }
+
+out:
+    spin_unlock(&payload_lock);
+
+    return rc;
+}
+
+int livepatch_schedule_trace_off(struct payload *payload)
+{
+    int rc;
+
+    spin_lock(&payload_lock);
+    if ( is_work_scheduled(payload) )
+    {
+        spin_unlock(&payload_lock);
+        return -EBUSY;
+    }
+
+    payload->rc = -EAGAIN;
+    rc = schedule_work(payload, LIVEPATCH_TRACE_OFF, 0);
+    if ( rc )
+        payload->rc = rc;
+
+    spin_unlock(&payload_lock);
+
+    return rc;
+}
+
+void livepatch_trace_get_status(const struct payload *payload,
+                                struct livepatch_trace_status *status)
+{
+    spin_lock(&payload_lock);
+    status->pending = is_work_scheduled(payload);
+    status->state = payload->state;
+    status->rc = payload->rc;
+    status->installed_ip = status->state == LIVEPATCH_STATE_APPLIED
+                           ? (unsigned long)payload->funcs[0].old_addr : 0;
+    spin_unlock(&payload_lock);
+}
+#endif /* CONFIG_LIVEPATCH_TRACER */
+
 static void cf_check tasklet_fn(void *unused)
 {
     this_cpu(work_to_do) = 1;
@@ -1956,6 +2050,10 @@ static void noinline do_livepatch_work(void)
             ACTION(APPLY),
             ACTION(REVERT),
             ACTION(REPLACE),
+#ifdef CONFIG_LIVEPATCH_TRACER
+            [LIVEPATCH_TRACE_ON] = "TRACE_ON",
+            [LIVEPATCH_TRACE_OFF] = "TRACE_OFF",
+#endif
     };
 #undef ACTION
     unsigned int cpu = smp_processor_id();
diff --git a/xen/include/xen/hypfs-trace.h b/xen/include/xen/hypfs-trace.h
new file mode 100644
index 0000000000..66caf74c3a
--- /dev/null
+++ b/xen/include/xen/hypfs-trace.h
@@ -0,0 +1,54 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef __XEN_HYPFS_TRACE_H__
+#define __XEN_HYPFS_TRACE_H__
+
+#include <xen/init.h>
+#include <xen/list.h>
+#include <xen/livepatch.h>
+#include <xen/symbols.h>
+#include <xen/types.h>
+
+struct payload;
+struct tracer;
+
+/* State tracking the selected tracer and target function */
+struct trace_context {
+    const struct tracer *current_trace; /* Currently selected tracer */
+    struct payload *payload; /* Payload used for uploading tracers */
+    struct livepatch_func *func; /* Target function and tracer's callback address */
+    bool tracing_on; /* Whether callbacks may record events */
+};
+
+/* Operations registered by each tracer */
+struct tracer {
+    const char *name; /* Name of the tracer */
+    int (*enter)(struct trace_context *tr); /* Called when entering /tracing/trace */
+    void (*exit)(struct trace_context *tr); /* Called when exiting /tracing/trace */
+    int (*init)(struct trace_context *tr); /* Called when this tracer is selected */
+    int (*reset)(struct trace_context *tr); /* Called when this tracer is being deselected */
+    int (*start)(struct trace_context *tr); /* Called before recording gets enabled */
+    int (*stop)(struct trace_context *tr); /* Called before recording gets disabled */
+    int (*clear_trace)(struct trace_context *tr); /* Clear recorded events at the user's request */
+    unsigned int (*get_trace_size)(struct trace_context *tr); /* Required output buffer size */
+    ssize_t (*print_trace)(struct trace_context *tr, char *buf, size_t size); /* Format recorded output */
+    struct list_head list; /* Linked to 'tracer_list' */
+};
+
+/* Livepatch status shown under /filter_status */
+struct livepatch_trace_status {
+    unsigned long installed_ip;
+    uint32_t state;
+    int rc;
+    bool pending;
+};
+
+int __init trace_register_tracer(struct tracer *tracer);
+
+int trace_register_callback(livepatch_trace_func_t callback);
+int trace_unregister_callback(livepatch_trace_func_t callback);
+void trace_dispatch_callbacks(unsigned long ip, unsigned long parent_ip);
+
+void livepatch_trace_get_status(const struct payload *payload,
+                                struct livepatch_trace_status *status);
+
+#endif /* __XEN_HYPFS_TRACE_H__ */
diff --git a/xen/include/xen/livepatch.h b/xen/include/xen/livepatch.h
index c263193e7e..62284b38d3 100644
--- a/xen/include/xen/livepatch.h
+++ b/xen/include/xen/livepatch.h
@@ -147,6 +147,11 @@ struct payload;
 int revert_payload(struct payload *data);
 void revert_payload_tail(struct payload *data);
 
+int livepatch_schedule_trace_on(struct payload *payload,
+                                struct livepatch_func *func,
+                                unsigned long ip);
+int livepatch_schedule_trace_off(struct payload *payload);
+
 #else /* !CONFIG_LIVEPATCH */
 
 static inline int livepatch_op(struct xen_sysctl_livepatch_op *op)
-- 
2.34.1


