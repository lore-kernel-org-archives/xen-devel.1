Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F4F606A335
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 07:32:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=ByfeUyfM
Received: from list by lists.xenproject.org with outflank-mailman.1509435.1702080 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYepA-0007Ul-Ra; Wed, 02 Dec 2026 07:32:20 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509435.1702080; Wed, 02 Dec 2026 07:32:20 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYepA-0007U6-Kz; Wed, 02 Dec 2026 07:32:20 +0000
Received: by outflank-mailman (input) for mailman id 1509435;
 Wed, 02 Dec 2026 07:32:19 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xYep9-0007AL-6H
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 07:32:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYep8-007PUi-IV
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 08:32:18 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0fc97e-bab6-0a2a0a5309dd-0a2a4507a8e4-20
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 08:32:18 +0100
Received: from [40.107.74.122]
 (helo=OS0P286CU010.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0fc97d-b4ea-0a2a45070019-286b4a7afd51-5
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 08:32:18 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYCP286MB2549.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:20f::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 07:32:10 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 07:32:10 +0000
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
 b=RNAjqRLFdIYlII0IoIyuupq7P/jD3YpHoMmT+oeBsb2BXBrmuh1Tf7Q/KXfMO6f6unpSoJWb/bsWV1w2m6KkXzMoir3jY1IsOXqrKSoYoOGxna/bU5RqZyjfwMRz8JnpIvdftTIiSZr4GfGwWcN6elgQHq3USJKKQukSrePttlgNVMM4fKAffKZ2kd85Xh60RWVM6e0WfA2HM8d5CrphMAc4mBHkdYUsD2OB1u+JHgd9SrOJ2N4qydg1jNxsAAymMIk1e23s0Rgq+OOPd1AGDO/RZzx03eMvGx8Chjtp6viMIfvz7XjSVZvb2tJY08xY7bkOmf02/5My9j/Wangbfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=npJ7NKi+WeUMefJowSiSlpMBm9zgxV9oz69jR6vsSSg=;
 b=zQfGoR+m6JQYpYGJoxrNxkRg8HdWjB9acF7e9cs/GsPCFvj8kbgVH5RvVjtGSi5fKow6296Fz+6cXUSHdHRdXRPGJ94YuliNnOPkx9dASXs4pahLUcCTthSIWhWjebCQczZFfbKvyYTaPFajO7XfW3Wbz80o3uT5aVDyOxCWnFiaEUiEEzov3QmoMkFnNixm+npwqST1VzAT6ytRbXYgrCYn9XfF5z7kJEh3nBhv/HvC9cbWaF46qe/F503TPS3FEmjhQ8TgUnYISX7YQNt4JqDX/A2b106KMGGacYXigZvmQKKu/IJPUUeO7sjEB5MIMcVNROgkHefjcx6kbK0sgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=npJ7NKi+WeUMefJowSiSlpMBm9zgxV9oz69jR6vsSSg=;
 b=ByfeUyfMonPdOUoob+300urlpzkJwHc0jGEsC3KyCOdvBtghyANVwxY2MwynirJP1wGZSaC65rzDvdW3phfaWogPaCsWdvDNJbv4wxkyPomtTN0Tw7fFhj54Z65c3WVfA9hiKbc1J0HQOe1BMen45cKoQZHsY2qqTr7QnAJSf9U=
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
Subject: [PATCH v14 4/4] xen/acpi: Parse PPTT to initialize CPU topology
Date: Wed,  2 Dec 2026 16:31:35 +0900
Message-ID: <20261202073135.160416-5-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202073135.160416-1-taka@valinux.co.jp>
References: <20261202073135.160416-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4PR01CA0109.jpnprd01.prod.outlook.com
 (2603:1096:405:378::10) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|TYCP286MB2549:EE_
X-MS-Office365-Filtering-Correlation-Id: dc02af98-4a29-4284-7979-08df50465ff0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|10070799003|18002099003|261009223027099003|22082099003|10067099003|56012099006|261021121427099003|261026121527099003|261021123027099003|261028144727099003|261102123227099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	eX5BL8XtauHayWLZCTQ0xP4y48HCKkTBGqSEQmq8oFa40o11UuwKDWLxVjNlMJ16fNnugNV8LB1ftj1clzKVzVDES++b20X5SjsdSqrO9hN7X56qjnzhQTFqTJQNNxMaOaz59s4qcXKz9UUSMrQcDaUcFw3o4k89axjmdh2y5YW8DIUcKXBFfL5jm1pKuQBzhEOjisS7f0lPmL4ZJav9TO8+9L0AMln7FFjbS4NmKrumM8K6P3l412ylzQ6xLVjijhO1uEo6O9hqpKh97YQR5MWomcbCohAzGVkAOkyUCkpqrb5cII4eu3BcSmN35MUGExZ2Uu0n5H/1fnAXgH7GI6t3HT08JRmMVbsYJCZWlyGW4d0i8p2RrLbUlwk9IErioVzSUFqvZIddY7alJi7Z6saBYJ2X3nOWmJyiE/EW+33MfLZgKmc7nsSdY1hMmolYQ614SsHBmE3iFKo+aWAhHf/Kuo4IqjaS5eAhOIUOjoY4KX7NR5qPBEjr2CU/X173BGCqcPkzFwH9uxTwj3OGjykcZvvDThiNvUYD0QqkCQ9idqPQXiN5naR1AJfBrbtFGKICLilUtUJkHskuMVyVdyi99F3PeTCko7+rTS11RZjDpoEXqmb4lysTEK+fe1oaYMZE+nbu8o9fCV+WwrPWo9kbM3rC/t69z8qO3OvMR0U=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(10070799003)(18002099003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261026121527099003)(261021123027099003)(261028144727099003)(261102123227099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?dYp4INiCOw7fBxKcn4W8JwYwIYN1AmRlnP6qk9QlHkUBxUKP1ksi1xyEd5+i?=
 =?us-ascii?Q?WaiSjAAkIWFHA+4bvlPZLN1hA1x8uyyL/MQU+cWvZUhZx5mTQ61a0Jx9WfGY?=
 =?us-ascii?Q?9Cu1InLBxA8Nn/8PcWiBHjPoEidtcdulNDLaEN08XGL/SHMUdvaypBnNIfVz?=
 =?us-ascii?Q?m0TKArMC3aluT2LEGdPTVWooixkh8+txe2yqU2SoaDOrFpGjwbxF5WFHDWyT?=
 =?us-ascii?Q?znNKXFbez0+JBMwJ3dReast5x+PsfogQRYLTF5Vipj/hRcK5dqtBpOYunXnz?=
 =?us-ascii?Q?zV81paHT4s4ravKrp5cduuXlg9ZrrTkNcmNqEjAFWzzvpXFXJc3f3ouzaOva?=
 =?us-ascii?Q?A07MObaXKR8+hTbIITVQSOxhXsQt4xSO07DOvJO0vPUplah0W5Yw+AqJf9uC?=
 =?us-ascii?Q?4wC7x7X3xxDn17UPB1L9bm1NOcNcgXExFpMdBhS3Gf+e1CiLqMC+k1Ne/7fr?=
 =?us-ascii?Q?G2u5qAVBXbz6ZszuEkDRYMsfw+1Eq28G31D/WtqsF68FUtr5NF7zzT3KYXSH?=
 =?us-ascii?Q?MvVeZM+HBKopatM+YoK2IbWVZ18xAczQ/y26ISHG/bMC8DzikMycrxG8eYIN?=
 =?us-ascii?Q?ctGoV4Gk5q6gFoT/pa/QHG3f+gq8O/GtZTXjQ0f9lnEzsMOjWGsFHqJ0sdrB?=
 =?us-ascii?Q?MXsLbUMBD/vFtY1AKiuXhJSckLOGYNE7N9fB6jdh2gKyw6V0kq/ILx4SYysB?=
 =?us-ascii?Q?o4mPnVpdXZjo1eiz3u9vwA5LBOaEZzITQRPf+Eh2adk81QLpZjA/fvuCXxga?=
 =?us-ascii?Q?3Sxcft1srkz04PQVGpOmym32XzZkDlJdTW75iQZd35WsY/4e5WTY/a62sPr3?=
 =?us-ascii?Q?7wmgca6+3Rs5Xy604HEQzoaYnf2H7RVWsZYY6R0nXvwbD5DbirgJp75TbZCj?=
 =?us-ascii?Q?JXpJMvrpfT3YPjlZl/15lFBTXaiBkv10aMrbfzykvfehv8QMndV9Ysk1VGPr?=
 =?us-ascii?Q?ydumye03Dqz3TcuuNAdnDJDkhyq+P/WkEI26N4MzTPV3XPdKn3KmbuEcvPvp?=
 =?us-ascii?Q?SB2kGKZkMq225CorEx463k26CWLpfvabyV3UMmdN2Fcex72gdvCRFV55fwZM?=
 =?us-ascii?Q?akM7iTvwKpxB8JGs9qcZj+nMeAis9du+lVWvCneugA9uoE0JoAs1dWlRHIQ3?=
 =?us-ascii?Q?A0qv67sjsgutqhQwWmn6A5+pNqLzqAg9eoEvGDjCTFyRfiINYumvJLY3iqek?=
 =?us-ascii?Q?avCDv40J6+I1OEYLy8xLaS0wT2ZLfybj+c6+XaxlizN3C2HawDDKQcAFbq0q?=
 =?us-ascii?Q?pphqPpvqZyrmAtQ/xaQYiA6cyWNh4udDIKCfVcpHgnCl9pIg+ix7QxjE+qRr?=
 =?us-ascii?Q?7FZr8F/YmFVeSRXMKvQVwkgIxW+CN5eLMZkd4weKf66RGDI2lCJ0FNDQniuU?=
 =?us-ascii?Q?R6FtFSRDmHzfq4eJ/xRZdHDeajEJ8r8H6TYoHiaFm41v2Vz3YVC5pOlT8e/y?=
 =?us-ascii?Q?NUeEKQIKzkDteHC+42MMKZqYI2hNBby9iYmHXW0JioFEXTTqwDureq2SB8N4?=
 =?us-ascii?Q?ebtltqQrHxrsNDxMCKrEf5ttbekgZBoCgid203VyBbqleXQ9y2jgTIByhQ+n?=
 =?us-ascii?Q?zyECLvOFzvoXhKskoKumiMhkPLauYzi0IPa0ib2BlluVpa/vqQGX5UaRnpRz?=
 =?us-ascii?Q?d+PI1g/JfEpDObnUqbYtmUk1/x+O6rRUdsZoMiLEN8jaIx+58BBXSpY/GcZg?=
 =?us-ascii?Q?GkGxZB6nN6JvGdzNPuapexMJ/1O3wr+1ZvkyNFlxeVp7rGGM8m/1k9rpAj4d?=
 =?us-ascii?Q?OBCajEOB2Z+KlXmwo3A9r8ylFZBP+sL2XfAcjZzSSMGUezAxdTXKXi2P44+R?=
X-MS-Exchange-AntiSpam-MessageData-1: bN4eMbG8hwHLlw==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: dc02af98-4a29-4284-7979-08df50465ff0
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 07:32:09.8784
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: blkYUnU8mSC69uGlcSGSbolhnlWJ4tYvP2tX6ycer8/Z1fDX+GBwCDOGwXgIjGq22jCLO0bjHjFFvGCF9yZ54g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB2549
X-purgate-ID: tlsNG-ef75cf/1796196738-A44CBAE4-44F95BE7/0/0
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


