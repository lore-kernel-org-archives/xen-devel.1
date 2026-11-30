Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74FA2606A31C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 06:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=PnPfLCrT
Received: from list by lists.xenproject.org with outflank-mailman.1507350.1700368 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXvLw-00020h-D3; Mon, 30 Nov 2026 06:59:08 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507350.1700368; Mon, 30 Nov 2026 06:59:08 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXvLw-00020V-8k; Mon, 30 Nov 2026 06:59:08 +0000
Received: by outflank-mailman (input) for mailman id 1507350;
 Mon, 30 Nov 2026 06:59:06 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xXvLu-0001wE-BV
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 06:59:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXvLt-0035Lk-G2
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 07:59:05 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0d1eb4-2eae-0a2a0a5409dd-0a2a4509bf00-26
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 07:59:05 +0100
Received: from [52.101.125.134]
 (helo=TYVP286CU001.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0d1eb6-be1a-0a2a45090019-34657d861853-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 07:59:04 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYCP286MB1730.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:187::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 06:58:57 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 06:58:57 +0000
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
 b=BjX+a8fQGP5aDex7DH7LmdIsoy5p5/IWjGh+kjyWi3tx39OUTRLQnCMAFzS80l7fGqsC9C53OQYAjUzR2Q03BsdbW7SMWG2Z63ly8rMkpYhQMPg8Of982uLECMxpZaQvm/bPKoCGgBdTFKjyHi9BibalKMwDdSmwPEgcVMBD2gHxhd+1utw8FD204xKsjeq3n6mCQa/toWLvRRYFNFoGA3Kqx7Ainu7I56cpexZGbKN84lOeeawDdVL9nUgKKT8NSwUlF0X1k9HneDs5xQLeCjJCPZU63pii425uTVU6+XzVW5FhWrvnY1RhHm7gQq4bKPk7V8n/47iBOzbhezGfAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=npJ7NKi+WeUMefJowSiSlpMBm9zgxV9oz69jR6vsSSg=;
 b=vwSnybQiLh9JpNWxodnRYDZF1kn1kNSLtCalWELcoii5TpSFIsyvKkmrUaHfFab2EXsNMWFGVJ/304L3lbEoH8KwTkPjQveo/M/eg+UKbTm2oyC77HQVI4LNqGYJ024BMsVXV3AQhw9tCgGKX9KdLt/oDcEsW+iuH5AqyN69LwxndaQS0zJimqip+sZK9atacbB8/55POchgVMn5Vk/MXGykg9qUBOvfQy1coOb3SzHGbI6xa+vpg0LauKHRG9UrEiSZ2BZdk9vTR5c+IDdT3k86awN8sX1UgvvNBqvgIgx/qizDYz6CK8zftjY7Kz8xv3oYomFw7OBbTI1WljOv4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=npJ7NKi+WeUMefJowSiSlpMBm9zgxV9oz69jR6vsSSg=;
 b=PnPfLCrTeAwc9Kx1r+XxG2/2kiomX3RGOkLcxwQvXgjvbhZaOaMRnYaccJobf5VTdHJ7vaInjHJbgJZ4UaPqSiX1nDC8zTj1/2Y4qtgEmueHql7CYlrgh3pMhRrP2qpNMYgZGvamMUUASy4tJ7wdkzh4sfQgFXgClesZte/T6V4=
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
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH v13 4/5] xen/acpi: Parse PPTT to initialize CPU topology
Date: Mon, 30 Nov 2026 15:57:20 +0900
Message-ID: <20261130065721.95202-5-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130065721.95202-1-taka@valinux.co.jp>
References: <20261130065721.95202-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0354.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:7c::17) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|TYCP286MB1730:EE_
X-MS-Office365-Filtering-Correlation-Id: 0f17abea-3ec2-4fab-5ada-08df4eaf676d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|10070799003|366016|23010399003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261022105027099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	tMJHbcJMQeV4jv1TIzbK/Hrgv0kia398HbX8GH4OT+9QORJQm63xfNnH5RGOCsAQwW8IhdKxEil8RNqdjwkw4mg/PsrkH4uR69UjTj8aLUjC3uaaXWhoLlaBxWzTqeuSM8d4fHuESRm5vRwBm7u/ElIpQvb83Yoq+LLnx3E6Gwo47ckkvm3VhYeXWEYt0tvfyvh5w2kG5MYphzmUJowkPceND02M4VvP0LfogGNuhQZj0h6+9I/c21hB8qQFR2uBspQZk5mf0aLnSZmd940cWwr37JMuEqrqZLgVCXZLJQxR0FAj2SxWnxncfLAxh88otEk/difzTWGxByVclPYt+CkXk9yKNZbWQ+F95jcFyCQfm8X8UKzQnIn4CltJDkqfX6smZSUVtIwrDfBMzXZBpvRb7GYT3OOF7TB6gHImfUFNfqYI97z+9lQ5j4Pq16o2D1Bb1Ijg0k0ikQq6yF22owJvEFjnzQ9+PAr9FDHQoom5yW4Y+3M5cQSCnjA4D21+GnT4LmaZNP7zpxlbVh4rh7lSFkxxU447b+YPPRgdHrpBkLfvGVBB1Bz3awykUO8DRTI7xdT8ZKaddTfx++/3Hd+25GYpWO+q6qZyKrKNxzrat3Frr2Yy60/En4ahtiMuAHA7BkY89mvMldDRBG1CI8/pKSjNMcAQ7ubhsgtAg7M=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(10070799003)(366016)(23010399003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022105027099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6KlyMUPd7wdfKXn8yIwCS6ojxQhkpagbxLffKhD/BiTUk2eQS5OUjyd/re2D?=
 =?us-ascii?Q?yFZs1luyKTsBuw4TyXDB13phUJ8CgZ6DfLCRv/GrYKvTqKf9Gvd88KS8d3jd?=
 =?us-ascii?Q?AQ5sj0RLTZ0k/loziaW6tYgm2Ogvm0sqhvFdLnpjMXcv+y+YJvvY6k5DxL61?=
 =?us-ascii?Q?cON+0YvHGmjkmDo5a5+0XskkwqCzUz0nXV6SgikIfyobDUOrWJcJlHMJHo3d?=
 =?us-ascii?Q?K7gOmO3pP6WjbB97sHGAB9GqHQSLCp3qXSvl+DhvISwGL7M7xX+HJC7jbbX/?=
 =?us-ascii?Q?Rg0eDmsq5sF+ehxeOtOvzNp52Op14WUOedSeqy9t8789sTzG5sv8LEHPl4x4?=
 =?us-ascii?Q?yTbQ2mFc81iy1kQv0auCQeimf+TEtNwYijXaHSCOyUIp0nPR8GQbz4w6RecL?=
 =?us-ascii?Q?lw2rqOlG3QkZoszI4Wk004Yt6sin3JAWqN0zZmlV+1qKd+nXRd/W0dvjDATQ?=
 =?us-ascii?Q?mpldue0hTC6DlDN58RLN+bLKN2M3MK9RfZCl5B0B10AyLPSFI5cmDoMDHqi2?=
 =?us-ascii?Q?5YFSNZRsOoJgE5Nb9eg1clUcM+M7rLtwHpwOIWvIm/Uy/AjmurwDRybPZ/Oq?=
 =?us-ascii?Q?+RETMkbt2aLh1lujTd4PPwCtE202YYSeL4W8LUiUC6fPBY/v7nXwNzGJbnKx?=
 =?us-ascii?Q?nu8tKjOpJ/ViH3/aIJQyeZQZmmZ5RRWBvzJkMbs8D5KqDjwC8jv05ttm1nRh?=
 =?us-ascii?Q?ahTlSdzH4yDvjo67PEFxxVnx+4BUm7KTmREmkP/grHjA8vyMzrWanAKoWM4D?=
 =?us-ascii?Q?4aT13pe4LKOAi9jJ51365+6vD/zISm8ab65QoGn1cxaxUEyfAI/RITOvaaml?=
 =?us-ascii?Q?w548Ht5mB14Il1xrPl4nyKgNvsbsdDgN0NZx/D4crDwB6vnA9jenK+z2030q?=
 =?us-ascii?Q?MI1W8X2huQEkUHUN4NQ9Q1sZC4FI0rIGvjNjnG5zcYEqRS8DYxs/9fBsE9w6?=
 =?us-ascii?Q?7RqJB1ETBgtfCIb5nMnDWcoS6yRTUu9gA8Km4G+iMTQALbE1zpdoPN9p827g?=
 =?us-ascii?Q?kFfydKp2MgbMuddo1ojpTY3/Ujgm+NZDeMwZqq1YIhL2EdaNpf5ysJyAvsKA?=
 =?us-ascii?Q?sonzF9A7UIQxYqrcIVgSUIDKCC150OaGPaIKABtdi/v0LpazBhdj4kp6Ld26?=
 =?us-ascii?Q?U9mpHaXR7PBZ+O7+hDvZS9949MAejZypD7/LEklutwSbqYYX8WwaNfkFFucy?=
 =?us-ascii?Q?9FDQcCD5EU7B+7SkV8pqqB6GcOmwzjcsldQe5z/Ekoee2cky/N4oI0bjGi6e?=
 =?us-ascii?Q?3Qe71uo1dDCD7BthIKnJBOKH6IVizaNiCGTC9rV5nnuyKNjL60TFHjkhEq9X?=
 =?us-ascii?Q?LJZ7vuFE7tm6e1IX43K0KU7MT/HKdvB1VpFYfO7FvibrpXyqY9eTEhKQrfSk?=
 =?us-ascii?Q?qlT3REV5LoRW1PYzT1w1t0dpVhiD2a4kzBKdIUmhUDge6zf+dyXospRAVpfI?=
 =?us-ascii?Q?uKW7BepaPvwV3bM/6tqXGL3ek/CROFbD0DE/RFhQTnW4gMpxOikxZXvLjuJ4?=
 =?us-ascii?Q?MMHsNdZ7GoNjHNX6i37W+IOkO86OIXSw3MkJMNiXxjssOYwSnzQmlZhfYaC3?=
 =?us-ascii?Q?wgC3y7y6ygUsb1p0BTlDKT7VpqqPIxLaWBM/bNvqOPy1AYx8a2pPVNq5X50j?=
 =?us-ascii?Q?yVjmFHiCZuuV9VZJ0DMcA4Frfr6KotDX998YTS5bOHnRfwWlOKe+eHh7BZfk?=
 =?us-ascii?Q?AFxnrGEVaBsgNR+fxBDNaOfMbhhdaQ3kSuvuBMKiYLzTdLUPU3KzOZrmHcKw?=
 =?us-ascii?Q?XvoZOOjoy31W3/HH+VXWMMlpMJeYEf9uJcmU+WxeJyewchmq4s4m?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f17abea-3ec2-4fab-5ada-08df4eaf676d
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:58:57.3415
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3eyaHlvBoAlnBHpVgzh/LEve8zuHg3OHJTix01RSnWlUNuUw8fvTfyJEtYGLxA4mrdkzsQr7izcyQ7oBO64rwQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB1730
X-purgate-ID: tlsNG-bad1c0/1796021945-BEAD8034-74D5C860/0/0
X-purgate-type: clean
X-purgate-size: 14080
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Parse the ACPI PPTT (Processor Properties Topology Table) to
initialize the CPU topology.

For ACPI 6.3 and later, the ACPI_PPTT_ACPI_PROCESSOR_IS_THREAD flag
is checked to determine the presence of threading. For ACPI 6.2 and
earlier, CPUs are assumed not to support threading.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
Acked-by: Jan Beulich <jbeulich@suse.com>
---
 xen/arch/arm/acpi/boot.c        |   2 +
 xen/arch/x86/include/asm/acpi.h |   2 -
 xen/drivers/acpi/cpu-topology.c | 323 ++++++++++++++++++++++++++++++--
 xen/include/xen/acpi.h          |   4 +
 4 files changed, 316 insertions(+), 15 deletions(-)

diff --git a/xen/arch/arm/acpi/boot.c b/xen/arch/arm/acpi/boot.c
index 4ac0fd8f51..fc7ecb5749 100644
--- a/xen/arch/arm/acpi/boot.c
+++ b/xen/arch/arm/acpi/boot.c
@@ -85,6 +85,7 @@ acpi_map_gic_cpu_interface(struct acpi_madt_generic_interrupt *processor)
             return;
         }
         bootcpu_valid = true;
+        acpi_map_cpu_acpiid(0, processor->uid);
         return;
     }
 
@@ -119,6 +120,7 @@ acpi_map_gic_cpu_interface(struct acpi_madt_generic_interrupt *processor)
 
     /* map the logical cpu id to cpu MPIDR */
     cpu_logical_map(enabled_cpus) = mpidr;
+    acpi_map_cpu_acpiid(enabled_cpus, processor->uid);
 
     enabled_cpus++;
 }
diff --git a/xen/arch/x86/include/asm/acpi.h b/xen/arch/x86/include/asm/acpi.h
index 217819dd61..7a89baa143 100644
--- a/xen/arch/x86/include/asm/acpi.h
+++ b/xen/arch/x86/include/asm/acpi.h
@@ -132,8 +132,6 @@ struct acpi_sleep_info {
 extern u32 x86_acpiid_to_apicid[];
 #define MAX_LOCAL_APIC		MAX(256, 4 * NR_CPUS)
 
-#define INVALID_ACPIID		(-1U)
-
 extern u32 pmtmr_ioport;
 extern unsigned int pmtmr_width;
 
diff --git a/xen/drivers/acpi/cpu-topology.c b/xen/drivers/acpi/cpu-topology.c
index 32f5b97c3e..d727e6f15e 100644
--- a/xen/drivers/acpi/cpu-topology.c
+++ b/xen/drivers/acpi/cpu-topology.c
@@ -4,35 +4,332 @@
 #include <xen/cpu-topology.h>
 #include <xen/cpumask.h>
 #include <xen/init.h>
+#include <xen/xvmalloc.h>
+
+#define ACPI_PPTT_MAX_LEVELS 16
+
+static uint32_t __initdata map_cpu_acpiid[NR_CPUS] = {
+    [0 ... NR_CPUS - 1] = INVALID_ACPIID
+};
 
 /*
- * TODO: Populate the topology information by scanning the ACPI
- *       PPTT (Processor Properties Topology Table).
+ * The first argument 'cpu' is the logical CPU ID assigned by Xen,
+ * and the second argument 'acpi_id' the 32-bit ACPI processor ID.
+ */
+void __init acpi_map_cpu_acpiid(unsigned int cpu, uint32_t acpi_id)
+{
+    map_cpu_acpiid[cpu] = acpi_id;
+}
+
+static unsigned int __init get_logical_id(unsigned int key,
+                                          unsigned int *map,
+                                          unsigned int *count)
+{
+    unsigned int id;
+
+    for ( id = 0; id < *count; id++ )
+        if ( map[id] == key )
+            return id;
+
+    map[*count] = key;
+
+    return (*count)++;
+}
+
+static bool __init verify_subtable(const struct acpi_subtable_header *entry,
+                                   const struct acpi_table_pptt *pptt)
+{
+    unsigned long table_end = (unsigned long)pptt + pptt->header.length;
+
+    if ( entry->length < sizeof(*entry) || (entry->length & 3) )
+    {
+        printk(XENLOG_ERR "ACPI: PPTT subtable length is invalid\n");
+        return false;
+    }
+
+    if ( (unsigned long)entry + entry->length > table_end )
+    {
+        printk(XENLOG_ERR "ACPI: PPTT subtable extends beyond table end\n");
+        return false;
+    }
+
+    return true;
+}
+
+static bool __init verify_proc(const struct acpi_pptt_processor *proc)
+{
+    unsigned long table_size;
+
+    if ( proc->header.length < sizeof(*proc) )
+    {
+        printk(XENLOG_ERR "ACPI: PPTT processor node length is too small\n");
+        return false;
+    }
+
+    /*
+     * Each private resource is represented by a 32-bit resource ID.
+     * Reject if the number of private resources exceeds what can fit in
+     * the 8-bit limit of proc->header.length.
+     */
+    if ( proc->number_of_priv_resources >
+         (UINT8_MAX - sizeof(*proc)) / sizeof(uint32_t) )
+    {
+        printk(XENLOG_ERR "ACPI: PPTT too many private resources\n");
+        return false;
+    }
+
+    /*
+     * Ensure the structure length accurately accounts for the trailing array.
+     */
+    table_size = sizeof(*proc) +
+                 proc->number_of_priv_resources * sizeof(uint32_t);
+
+    if ( proc->header.length < table_size )
+    {
+        printk(XENLOG_ERR "ACPI: PPTT processor node length invalid\n");
+        return false;
+    }
+
+    return true;
+}
+
+static const struct acpi_pptt_processor *__init find_pptt_node(
+    const struct acpi_table_pptt *pptt, uint32_t acpi_id)
+{
+    const struct acpi_subtable_header *entry;
+    unsigned long table_end = (unsigned long)pptt + pptt->header.length;
+    const void *ptr = pptt + 1;
+
+    while ( (unsigned long)ptr + sizeof(*entry) <= table_end )
+    {
+        entry = ptr;
+
+        if ( !verify_subtable(entry, pptt) )
+            break;
+
+        if ( entry->type == ACPI_PPTT_TYPE_PROCESSOR )
+        {
+            const struct acpi_pptt_processor *proc =
+                container_of(entry, const struct acpi_pptt_processor, header);
+
+            if ( !verify_proc(proc) )
+                break;
+
+            /*
+             * Leaf node verification is only required for ACPI 6.3
+             * (PPTT revision 2) or later.
+             */
+            if ( (proc->flags & ACPI_PPTT_ACPI_PROCESSOR_ID_VALID) &&
+                 proc->acpi_processor_id == acpi_id &&
+                 (pptt->header.revision < 2 ||
+                  (proc->flags & ACPI_PPTT_ACPI_LEAF_NODE)) )
+                return proc;
+        }
+
+        ptr += entry->length;
+    }
+
+    return NULL;
+}
+
+/*
+ * Populate the topology information by scanning the ACPI PPTT
+ * (Processor Properties Topology Table).
  */
 int __init acpi_init_cpu_topology(void)
 {
+    struct acpi_table_header *table_header;
+    const struct acpi_table_pptt *pptt;
+    unsigned int num_sockets = 0;
+    unsigned int num_clusters = 0;
+    unsigned int num_cores = 0;
+    unsigned int *socket_map = xvzalloc_array(unsigned int, nr_cpu_ids);
+    unsigned int *cluster_map = xvzalloc_array(unsigned int, nr_cpu_ids);
+    unsigned int *core_map = xvzalloc_array(unsigned int, nr_cpu_ids);
     unsigned int cpu;
+    int ret = 0;
+    acpi_status status = acpi_get_table(ACPI_SIG_PPTT, 0, &table_header);
 
     ASSERT(cpu_topology);
 
-    /*
-     * Generate temporary cpu topology information for now.
-     * It assumes that the cpu doesn't have SMT and all CPUs
-     * belong to the same socket.
-     */
+    if ( ACPI_FAILURE(status) )
+    {
+        /* A missing PPTT is benign; fall back to the default topology. */
+        ret = -ENOENT;
+        goto out;
+    }
+
+    if ( !socket_map || !cluster_map || !core_map )
+    {
+        printk(XENLOG_ERR
+               "ACPI: Failed to allocate memory for topology parsing\n");
+        ret = -ENOMEM;
+        goto out;
+    }
+
+    pptt = container_of(table_header, const struct acpi_table_pptt, header);
+
+    for_each_possible_cpu(cpu)
+    {
+        uint32_t acpi_id = map_cpu_acpiid[cpu];
+        struct cpu_topology *topo = &cpu_topology[cpu];
+        const struct acpi_pptt_processor *proc;
+        unsigned int level;
+        unsigned int core_group_key = 0;
+        unsigned int cluster_group_key = 0;
+        unsigned int socket_group_key = 0;
+        bool threading = false;
+
+        if ( acpi_id == INVALID_ACPIID )
+        {
+            printk(XENLOG_WARNING "ACPI: Invalid ACPI ID for CPU %u\n", cpu);
+            ret = -EINVAL;
+            goto out;
+        }
+
+        proc = find_pptt_node(pptt, acpi_id);
+        if ( !proc )
+        {
+            printk(XENLOG_WARNING
+                   "ACPI: No PPTT leaf node for CPU %u (ACPI ID %#x)\n",
+                   cpu, acpi_id);
+            ret = -EINVAL;
+            goto out;
+        }
+
+        /*
+         * Limit the maximum loop depth to prevent an infinite loop in case
+         * the PPTT is corrupted or contains cyclic references.
+         */
+        for ( level = 0; level < ACPI_PPTT_MAX_LEVELS; level++ )
+        {
+            const unsigned int offset = (const void *)proc - (const void *)pptt;
+
+            /*
+             * If this proc has no parent node, it is the root node. Treat it
+             * as equivalent to an ACPI_PPTT_PHYSICAL_PACKAGE node.
+             */
+            if ( (proc->flags & ACPI_PPTT_PHYSICAL_PACKAGE) || !proc->parent )
+            {
+                socket_group_key = offset;
+
+                /*
+                 * If cluster/core info is absent upon reaching the physical
+                 * package, assume one cluster per socket and one core per
+                 * cluster.
+                 */
+                if ( cluster_group_key == 0 )
+                    cluster_group_key = socket_group_key;
+
+                if ( core_group_key == 0 )
+                    core_group_key = cluster_group_key;
+
+                break;
+            }
+            else if ( level == 0 )
+            {
+                /*
+                 * ACPI_PPTT_PROCESSOR_IS_THREAD is supported in PPTT
+                 * revision 2 and later. Assume no threading support when
+                 * PPTT revision is 1.
+                 */
+                if ( proc->flags & ACPI_PPTT_ACPI_PROCESSOR_IS_THREAD )
+                    threading = true;
+                else
+                    core_group_key = offset;
+            }
+            else if ( level == 1 )
+            {
+                if ( threading )
+                    core_group_key = offset;
+                else
+                    cluster_group_key = offset;
+            }
+            else if ( level == 2 && threading )
+                cluster_group_key = offset;
+
+            if ( (proc->parent & 3) ||
+                 proc->parent < sizeof(*pptt) ||
+                 proc->parent > pptt->header.length - sizeof(*proc) ||
+                 (proc->parent + sizeof(*proc) > offset &&
+                  proc->parent < offset + proc->header.length) )
+            {
+                printk(XENLOG_WARNING
+                       "ACPI: PPTT parent offset is invalid\n");
+                break;
+            }
+
+            proc = (const void *)pptt + proc->parent;
+
+            if ( proc->header.type != ACPI_PPTT_TYPE_PROCESSOR )
+            {
+                printk(XENLOG_WARNING
+                       "ACPI: PPTT parent node is not a processor structure\n");
+                break;
+            }
+
+            if ( !verify_subtable(&proc->header, pptt) ||
+                 !verify_proc(proc) )
+                break;
+        }
+
+        if ( socket_group_key == 0 )
+        {
+            printk(XENLOG_WARNING
+                   "ACPI: Could not reach the physical package node for CPU %u (ACPI ID %#x)\n",
+                   cpu, acpi_id);
+            ret = -EINVAL;
+            goto out;
+        }
+
+        topo->phys_socket_id =
+            get_logical_id(socket_group_key, socket_map, &num_sockets);
+        topo->phys_cluster_id =
+            get_logical_id(cluster_group_key, cluster_map, &num_clusters);
+        topo->phys_core_id =
+            get_logical_id(core_group_key, core_map, &num_cores);
+    }
+
     for_each_possible_cpu(cpu)
     {
         struct cpu_topology *topo = &cpu_topology[cpu];
+        unsigned int tcpu;
 
-        topo->phys_core_id = cpu;
-        topo->num_siblings = 1;
+        for_each_possible_cpu(tcpu)
+        {
+            struct cpu_topology *ttopo = &cpu_topology[tcpu];
 
-        cpumask_set_cpu(cpu, topo->thread_sibling);
-        cpumask_copy(topo->core_sibling, &cpu_possible_map);
-        cpumask_copy(topo->cluster_sibling, &cpu_possible_map);
+            if ( cpu > tcpu )
+                continue;
+
+            if ( topo->phys_core_id == ttopo->phys_core_id )
+            {
+                cpumask_set_cpu(tcpu, topo->thread_sibling);
+                cpumask_set_cpu(cpu, ttopo->thread_sibling);
+            }
+
+            if ( topo->phys_cluster_id == ttopo->phys_cluster_id )
+            {
+                cpumask_set_cpu(tcpu, topo->cluster_sibling);
+                cpumask_set_cpu(cpu, ttopo->cluster_sibling);
+            }
+
+            if ( topo->phys_socket_id == ttopo->phys_socket_id )
+            {
+                cpumask_set_cpu(tcpu, topo->core_sibling);
+                cpumask_set_cpu(cpu, ttopo->core_sibling);
+            }
+        }
+
+        topo->num_siblings = cpumask_weight(topo->thread_sibling);
     }
 
-    return 0;
+ out:
+    xvfree(socket_map);
+    xvfree(cluster_map);
+    xvfree(core_map);
+
+    return ret;
 }
 
 /*
diff --git a/xen/include/xen/acpi.h b/xen/include/xen/acpi.h
index cbb02e0f35..9788586be4 100644
--- a/xen/include/xen/acpi.h
+++ b/xen/include/xen/acpi.h
@@ -52,6 +52,8 @@
                 (!(entry)) || (unsigned long)(entry) + sizeof(*(entry)) > (end) ||  \
                 (entry)->header.length < sizeof(*(entry)))
 
+#define INVALID_ACPIID		(-1U)
+
 #ifdef CONFIG_ACPI
 
 #include <acpi/acpi.h>
@@ -137,10 +139,12 @@ static inline int acpi_boot_table_init(void)
 
 #ifdef CONFIG_ACPI_CPU_TOPOLOGY
 
+void acpi_map_cpu_acpiid(unsigned int cpu, uint32_t acpi_id);
 int acpi_init_cpu_topology(void);
 
 #else /* CONFIG_ACPI_CPU_TOPOLOGY */
 
+static inline void acpi_map_cpu_acpiid(unsigned int cpu, uint32_t acpi_id) {}
 static inline int acpi_init_cpu_topology(void)
 {
     return -EOPNOTSUPP;
-- 
2.43.0


