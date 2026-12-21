Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06CEF606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=p/i/NfJI
Received: from list by lists.xenproject.org with outflank-mailman.1543859.1719207 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSq-0001QA-Sl; Mon, 21 Dec 2026 11:22:00 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543859.1719207; Mon, 21 Dec 2026 11:22:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSq-0001NT-Kd; Mon, 21 Dec 2026 11:22:00 +0000
Received: by outflank-mailman (input) for mailman id 1543859;
 Mon, 21 Dec 2026 11:21:59 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xfbSp-00011C-97
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:21:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbSo-0057vu-Ln
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:21:58 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bc9-bab6-0a2a0a5309dd-0a2a4509e2e0-34
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:21:58 +0100
Received: from [52.101.229.120]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bce-be1a-0a2a45090019-3465e578ce35-8
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:21:58 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS9P286MB7953.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:474::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:21:50 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 11:21:50 +0000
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
 b=l5cdo6Wa26HyqTOhD3ZZANXvPFUYW0+stnNPq3Ste/kd1eAvM2+mxAqQ+jjrgl1s16BHMSoD3MipbsmTqqRnUbFjgrsGpG27NAznStUu3pHlxupk/qZCX1KLYZ73NOnhECjlhwi2HfjyYZxpQb5ma0qduaMhr9lW7Ul2uEGvz/0A4g4KEYo0Pv+iUW1ykz9LUB0MyehjyIfn3gt4gEEFRXNhEuTyRSuJK6uSzVri4O53KUEp8L5/7wD7sNKnyi0D9uqDncoxtmPtoeHIxus5smucAPQUw7Ln0ZHz2nEdw6JuaMr9j7oC6yId6Js3y7r60HDoy4nkqu4AW1XxtJGrgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yQrAxVf6oSfkcIZdwGTGOwj+ofAE41/nRCHXYAm+nfo=;
 b=xv/rLjX42xtE7KNTwvdlcG/H70/tCDP4yWDfHF8FCNkPO3he8qWhR4hPUe/uuu6nXYOqhTzs6dHE/RNN1NT4mwN3+pv/o7jiVhhpcQpiofAbd+wD5JsuoaIKMpww/iCa4u3mQhfczepcU/JGn+whHOfLqXuxQ+dTMTwLf0vTgcNXw4/Gpq+yAjVslINPe3i0Bc9nA0q/Yu+Qto3sJLFGcLO+S0ixWslaYPbOYWiL3TQEAWbQsgHr+gEon3fxWwKfSKdssMvmLSjlGuvW12fQJeLPtJxpGSbAw3y64iHduXq2EsBjlWeX+uubq4Pi8E/hQvAiw+Baw+UQ1V9ttWcrsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yQrAxVf6oSfkcIZdwGTGOwj+ofAE41/nRCHXYAm+nfo=;
 b=p/i/NfJI3Kw2jUipUqIMPDXV520Mzvu0No8nSsBDm9QqEt72Mk5pPfzXE8JGgB5MfZEaje+61mZeDDglVdVzvG+aTqjxXgNzpeFu04EZwQaj60/pZVyg3Stn/0LSjzutLcuJZBgGrD724uk5oJo50NKcAgIeykJR3nmQJc/7Igg=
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
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>
Subject: [PATCH v4 10/30] xen/arm: acpi: Initial framework for ACPI NUMA support
Date: Mon, 21 Dec 2026 20:20:46 +0900
Message-ID: <20261221112107.338468-11-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221112107.338468-1-taka@valinux.co.jp>
References: <20261221112107.338468-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYWP286CA0024.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:262::9) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|OS9P286MB7953:EE_
X-MS-Office365-Filtering-Correlation-Id: 832478dd-87e3-4295-d410-08df5f549b9d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|10070799003|6133799003|10067099003|261009223027099003|22082099003|18002099003|261028144727099003|261022075727099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|5023799004|56012099006|261102123227099003|260925022911599003|260925021311599003|260925021911599003;
X-Microsoft-Antispam-Message-Info:
	WJ8Qax/koc69SQj1iaWVYUl4BCn3GiXjES8B23VeUBb0G+FBdDYecdG1fXToRfYQAX35nQ1DfvqKZxAxuohC6pVsysKOKjTrHc0uqoZrVflXUjxMl+W3EACJW0ecb3L9+rthyWz5QpHQKcNesnajtaiv52fpi3bmdk0g/lm9VqWg0qxUptIoB7vPRrxNZn+zClhfNaWRtKUxmaW+J3gBIKK0odLgmZMBF9i4Ga5CmJWzAt8ijOLPxcBUyBHWyo5psYgV9ltqd1EL2veZdb5pwTjknZ2/digOCeH60a8+/fTmUWIV+0dDrGElJKXfQL+3EdsAM9FXyK8bHHBBVcla+zM+2AWmXN05o25Y8nY62Fq8htmp/jVeywm9hBaegkxa3HeM4d9XSFQIHVML+4SUphE/C+buhbJnI/2gHwgkSg7iMRhcQrM1STahVC4kyPx1jS4kNukZTsZuEQWIvfa5+9GtDszVe4yorYVjASv/6ka5ssos6bYK0Rn5rAsB/mEHXyWxnF6HSGMT6EpVtFRSLEfenIaUhJsiV6C8KxMgeeX1BUI2Rb4HgnSsais75nolxbwj2+TFl6Zbe2+ggzCKU7A41Mt13qQuW5Yw/Ea3hG6DFcuqfFIS1Dr1WOr8sEuABDnjBCkbVG8sE5KjbM3JgSfhRH7TPR0b6oKTynWcEuc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(10070799003)(6133799003)(10067099003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(5023799004)(56012099006)(261102123227099003)(260925022911599003)(260925021311599003)(260925021911599003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ldYGwpWqtbONuatZ5vwfrsP+M0J/ZC4WFMlL3OfJRQPFWxmbkNjBiyEfQMhJ?=
 =?us-ascii?Q?KRoHYaCNF1Tk0i5cVflBUxCykGSzQHzpU60ye00BTRwy/I0R4VrfKYzOI8na?=
 =?us-ascii?Q?RdwOm3/XiP/tkQK8zxJhbXyzlMWqOmJ3kL2kXcf5uUoiP7g5NpM7jjE5E83q?=
 =?us-ascii?Q?HhUQSRNn5FIIya8PqNomx7o1by8MI+nSR3a3PndrP75ly1XlOMx5mhMEmZn8?=
 =?us-ascii?Q?LkdRgxYwnA2yyGiZjmpwiRTAKcgfip1sif1LNiyWmsrflWLwHsWXCBvUYVHx?=
 =?us-ascii?Q?pFVJZ/3mI6xx8xMkCiD2qRevlRT7kixhpMvLytegxzq6MkTG3PO8cDpRT/aj?=
 =?us-ascii?Q?jQl65HWzR/hwUNkjSHPcaIyCeS3Z5zRUaUFNFqSCXSF+pr4S3mf2nS+Bipye?=
 =?us-ascii?Q?Kj+L5W45RkCQQinCKVMDU/3yXK8XQxHTA0PoZyOhxidS2J2xH52VS2L08awo?=
 =?us-ascii?Q?sbDuQTOfCWFx5g8LYaQCwIVoS8ojlxFiDOunU1DJfNCQc7uiBj18jaFkxIQQ?=
 =?us-ascii?Q?3ii8V4KiCiEzR5vMHCBDEswfp89QcXxasTrOz+r8l4kFOZiOARCNoIrTp0ix?=
 =?us-ascii?Q?JfonEIw551V8z0l44aM12n0rv6qfV+fsI1Qg92p0UulCTeMZ0QPb03Io3k01?=
 =?us-ascii?Q?NOBfkKzGLjJH51J8CN0C4FQxis+Nh0wReXY20nnCLXgVtU1m6qjD7jDg0Mzf?=
 =?us-ascii?Q?Y8tzlWfZ8cvblp97UduOHtVi9+iAEve8QTUu1aF53Wwi9wSEF2eUgTOFyIrk?=
 =?us-ascii?Q?TpJPm72RBPLDIpB8Id2DuAmzX764POlmaFwf0JvnXAP09ulhMKjnlJJbbpxh?=
 =?us-ascii?Q?hPmN7im/xWsvZG2qbdPhEYunCTcSczG8S+eW33osbMUBIT41K2ISWXhCCI8x?=
 =?us-ascii?Q?RlZwgRpjZzIeopvg9rM8n3ZVQyz5dWisV6zP7SoIGnb6m1GnfBnbtBq2e1+C?=
 =?us-ascii?Q?Z3AKDgHhnkraITPWGceYXNnVWVUuRSD2VZs5tpPl9QXVv/vM1v/HLEUPwG1A?=
 =?us-ascii?Q?fw3vNhuev6a78SXQyVGFhh/d5IZjbK12/3yvUp3/uU6hmJO1oUeQkheF0+7m?=
 =?us-ascii?Q?/pHgfR5XbAjwRy5jRgXXU/Zb1vciiO6xcphOfBngPf2MVSvTJD0MqxsufecH?=
 =?us-ascii?Q?+jviQz4gmqe9WrUpIdiCSzxAq3uAMTsUZy0fET1XvL3Hav2Gfd6t3i4y0gFx?=
 =?us-ascii?Q?61FHLiKEjxiTeo4QALnmY2OqU/WB8D6BYFW2A8gIQVJQT83dMsyp4KaMNTU1?=
 =?us-ascii?Q?xymQQ3CXE8NnQEgtTjMykf0cnCzlMGZa3zR6eHa3Odn6JYn5lFOXVdQySpjF?=
 =?us-ascii?Q?BapnfksuEzKF7wwuCYRazKzjvxoTil+B82vwFJm7RsN5D/qQq8/0ryTv2PVI?=
 =?us-ascii?Q?lU04D+ZoraA/uPhgpK3uGg/guC8NOlNG/9fAIuhRkg4aZUWGMD3DMAPngVnQ?=
 =?us-ascii?Q?IRdFgXCwrlQaLYtATE7R8GRwlOn3AaZeG7GoF+5X0NBC9XNBPDeFDYp94zvw?=
 =?us-ascii?Q?JYmNxidbpNmW8Wl2M7G8qP8KcXdNYKgPpCTzOixb4JEYFnLcqIKzoBtKp1T4?=
 =?us-ascii?Q?NkXM3i/V3gmFJlEDUsBjbz9bK0YGfWDZiP19drFuadmCuJ2ESvE+Ogo62aTl?=
 =?us-ascii?Q?Ewj79K40fXTKK+zjQpSxB4mrnxP4peoqzCahHVTw28o8aQwZ57i/GXff5JGJ?=
 =?us-ascii?Q?Bff5hXMIGiwQvRstE9ViWRn4FC813k4L6n7EUm3arwNU9rYqKtsO5CIE5R9j?=
 =?us-ascii?Q?Ctz37R9eHJzm4fpxJN174PcgVXjV8cGcP9gCQOUFnuK+6msm/CFFZO1SnM2S?=
X-MS-Exchange-AntiSpam-MessageData-1: UuSpftIBJCQTew==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 832478dd-87e3-4295-d410-08df5f549b9d
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:21:50.3462
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FNaf8h1RbcNyNmR451SjdWsI4nrmlEU6rw9njCZInAtWGAYZBeAJEJ+IDc0tVFmq4XX3wEfKYLWc+AO3oURsdQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB7953
X-purgate-ID: tlsNG-bad1c0/1797852118-BFAD0034-40F78995/0/0
X-purgate-type: clean
X-purgate-size: 4387
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement generic ACPI-based NUMA support under CONFIG_ACPI_NUMA.
When CONFIG_ACPI_NUMA is enabled, provide the architecture-specific
functions for ARM that are invoked during ACPI table parsing at
Xen boot time.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
Changes in v4:
- Support passing NUMA information to Xen when booting via ACPI as well.

 xen/arch/arm/numa.c       |  4 ----
 xen/arch/arm/setup.c      |  2 ++
 xen/common/Kconfig        | 10 ++++++++--
 xen/drivers/acpi/Makefile |  1 +
 xen/drivers/acpi/srat.c   | 38 ++++++++++++++++++++++++++++++++++++++
 xen/include/xen/acpi.h    |  4 +++-
 6 files changed, 52 insertions(+), 7 deletions(-)
 create mode 100644 xen/drivers/acpi/srat.c

diff --git a/xen/arch/arm/numa.c b/xen/arch/arm/numa.c
index 145f38cb04..9286428d5a 100644
--- a/xen/arch/arm/numa.c
+++ b/xen/arch/arm/numa.c
@@ -8,10 +8,6 @@
 #include <xen/init.h>
 #include <xen/numa.h>
 
-#if CONFIG_ACPI_NUMA
-#error "ACPI NUMA isn't supported yet."
-#endif /* CONFIG_ACPI_NUMA */
-
 bool arch_numa_disabled(void)
 {
     return false;
diff --git a/xen/arch/arm/setup.c b/xen/arch/arm/setup.c
index 0746ebea7d..c5a579fc9a 100644
--- a/xen/arch/arm/setup.c
+++ b/xen/arch/arm/setup.c
@@ -341,6 +341,8 @@ void asmlinkage __init noreturn start_xen(unsigned long fdt_paddr)
 
     if ( acpi_disabled )
         dt_numa_memory_affinity_init();
+    else
+        acpi_numa_init();
 
     numa_initmem_init(0x0UL, 0x1UL << (PADDR_BITS - 12));
 
diff --git a/xen/common/Kconfig b/xen/common/Kconfig
index 79694d9356..24620de012 100644
--- a/xen/common/Kconfig
+++ b/xen/common/Kconfig
@@ -244,8 +244,14 @@ config DEVICE_TREE_NUMA
 	  the CPU and memory nodes of a Device Tree defines the NUMA node
 	  to which they belong.
 
-	  Note: Implementation for parsing NUMA info from the ACPI SRAT
-	  is currently missing.
+config GENERIC_ACPI_NUMA
+	bool "ACPI based NUMA support"
+	depends on HAS_GENERIC_NUMA && ACPI
+	select ACPI_NUMA
+	select GENERIC_NUMA
+	help
+	  ACPI based NUMA support.
+	  Parsing NUMA information from the ACPI SRAT and SLIT.
 
 config STATIC_MEMORY
 	bool "Static Allocation Support (UNSUPPORTED)" if UNSUPPORTED
diff --git a/xen/drivers/acpi/Makefile b/xen/drivers/acpi/Makefile
index 8337f4cc8b..60feac4b93 100644
--- a/xen/drivers/acpi/Makefile
+++ b/xen/drivers/acpi/Makefile
@@ -7,6 +7,7 @@ obj-$(CONFIG_ACPI_NUMA) += numa.o
 obj-y += osl.o
 obj-$(CONFIG_PM_STATS) += pmstat.o
 obj-$(CONFIG_PM_OP) += pm-op.o
+obj-$(CONFIG_GENERIC_ACPI_NUMA) += srat.o
 obj-$(CONFIG_ACPI_CPU_TOPOLOGY) += cpu-topology.init.o
 
 obj-$(CONFIG_X86) += hwregs.o
diff --git a/xen/drivers/acpi/srat.c b/xen/drivers/acpi/srat.c
new file mode 100644
index 0000000000..32c530c2a5
--- /dev/null
+++ b/xen/drivers/acpi/srat.c
@@ -0,0 +1,38 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * ACPI SRAT (System Resource Affinity Table) support
+ */
+
+#include <xen/acpi.h>
+#include <xen/init.h>
+
+void __init acpi_numa_slit_init(struct acpi_table_slit *slit)
+{
+}
+
+void __init
+acpi_numa_memory_affinity_init(const struct acpi_srat_mem_affinity *ma)
+{
+}
+
+void __init acpi_numa_arch_fixup(void) {}
+
+void __init
+acpi_numa_processor_affinity_init(const struct acpi_srat_cpu_affinity *pa)
+{
+}
+
+void __init
+acpi_numa_x2apic_affinity_init(const struct acpi_srat_x2apic_cpu_affinity *pa)
+{
+}
+
+/*
+ * Local variables:
+ * mode: C
+ * c-file-style: "BSD"
+ * c-basic-offset: 4
+ * tab-width: 4
+ * indent-tabs-mode: nil
+ * End:
+ */
diff --git a/xen/include/xen/acpi.h b/xen/include/xen/acpi.h
index ba3f08f33a..b3dc3e8c46 100644
--- a/xen/include/xen/acpi.h
+++ b/xen/include/xen/acpi.h
@@ -82,7 +82,6 @@ char * __acpi_map_table (paddr_t phys, unsigned long size);
 bool __acpi_unmap_table(const void *ptr, unsigned long size);
 int acpi_boot_init (void);
 int acpi_boot_table_init (void);
-int acpi_numa_init (void);
 int erst_init(void);
 void acpi_hest_init(void);
 
@@ -155,6 +154,9 @@ static inline int acpi_init_cpu_topology(void)
 
 #ifdef CONFIG_ACPI_NUMA
 nodeid_t pxm_to_node(unsigned int pxm);
+int acpi_numa_init(void);
+#else /* CONFIG_ACPI_NUMA */
+static inline int acpi_numa_init(void) {return 0;}
 #endif /* CONFIG_ACPI_NUMA */
 
 int get_cpu_id(u32 acpi_id);
-- 
2.43.0


