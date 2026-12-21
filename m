Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF98606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=mFYWy3xh
Received: from list by lists.xenproject.org with outflank-mailman.1543932.1719344 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbTL-0007v8-DJ; Mon, 21 Dec 2026 11:22:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543932.1719344; Mon, 21 Dec 2026 11:22:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbTL-0007uW-51; Mon, 21 Dec 2026 11:22:31 +0000
Received: by outflank-mailman (input) for mailman id 1543932;
 Mon, 21 Dec 2026 11:22:28 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xfbTI-0007EO-HG
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:22:28 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbTH-00Gcwt-T9
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:22:27 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290be7-8faa-0a2a0a5109dd-0a2a4503d11c-26
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:27 +0100
Received: from [52.101.229.130]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bf0-fae8-0a2a45030019-3465e58211e2-4
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:27 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYCP286MB1828.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:101::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:22:25 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 11:22:24 +0000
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
 b=zHShgBt5k3T6D7+nfFvJbfgDvHdK+KZlYimSxEqOBjXR+85vekcFRsxmEeDq5+PPobSVAx5lzdRMo+XlzQzz775NcccoW0Fl+ld37GOaM7rWk4RnmDQwCclS0vkUwH3Gysall8Jli51G/b+RL7IzbDPPS+td+yWVqfFwrk1AyBggcD7oleDMNiAjnL8A5Dt6WR5PjMsOc3N3SI18wOGVKf9MZ2flv1SCitdUSu83jbX8jqlysOnjOydaba4jcpdcZNUiKMt4Q2eV644JZs2iBMSG1SaS9BrTosd4aVregEIoArP0BT3iQLS5Pp6SSbpT+BAapF6O9lCqdaO5EXpRaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4e9xdKNbj9tMVpo6COULBYuY+OVx15ih3OW8GwPkXDw=;
 b=iejmN9GdpWMy2fVDnbA60xSd0kE90Pzasi1yFWh1SmLwtiO+Y7Cu0NRUQevKvqM3Iezt/EHlZcrQy04KrnarRsYZP+mtZadyndylO0OuO2nxp5u2Z5ZTvWjlK9rKXOQktUYvnnk2R6PZIdI02af40HDn9HqSJKBzmw1/RhmMoG/3m3DMNWl/cGlan4kOZGl63gLPEVehZp8stxlhQlYTdTWDfJdesPFZ9Rda83DIOGihpZU67g1rUBZmm4YEbe7SrF9mZY9MJzWqoO+4noCTkDQxYmCQbu/qTTjiimd9adSBGjjgIA4c4TfOjKzUmh04j1g2XZ7j2yt7xjgg0lmmzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4e9xdKNbj9tMVpo6COULBYuY+OVx15ih3OW8GwPkXDw=;
 b=mFYWy3xhZ1++iWNdgIXrTKM1wMApSHAVQH9MHb7U+zuRj/NkwEZ2t8fMgwCWX1X/LR1wpovr5kg2AXIlVUBB3NQeQNW6ejJ1pWO8aNnfUqqiLouwPeaaqeFYvKwG3gczg3kLVZLNPUOa5umTAKm4Y/qWOZ/UzRMtNMvSsknxpC0=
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
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH v4 24/30] xen/arm: acpi: Generate SRAT for Dom0
Date: Mon, 21 Dec 2026 20:21:00 +0900
Message-ID: <20261221112107.338468-25-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221112107.338468-1-taka@valinux.co.jp>
References: <20261221112107.338468-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0348.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:7c::11) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|TYCP286MB1828:EE_
X-MS-Office365-Filtering-Correlation-Id: 33f3ec26-e1a9-4f38-c009-08df5f54b01b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|10070799003|1800799024|10067099003|261028144727099003|261021130227099003|261021121427099003|261022105027099003|261022113327099003|261022075727099003|261022115727099003|261021135927099003|261021133027099003|261009223027099003|261021123027099003|261026140227099003|261026121527099003|261026130827099003|261102123227099003|261026135527099003|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	QF9GzhbG4edA3is3cAg1DKa0WlfuZybwwIqEr4U1v4YqDN9cTTYHcNDRij0xxlyGTadRb9EwEFY4qRlTyIN1cW6mIAjDV1uuF1TgG0DU8hr3YGKCyn3/5wrlXc495BL+bOab9lm6WVeQBJNrPFOmuolxL+2e81/eh6PHnzr1vCwEr63D955nvi01Kp8P4hcpqtx0ww8YpAX56C2uf24A63lPEA2WxdEqF6lSL5xIQlhT+5zPbeAY0VV0n5MJJEG8EYv2SrcnqTwti2PiyakLNzBZFku1UFs9f+AZ811//m5VGIh7YAh7vnwMehtm+ZhlCDWml4b7eJmLJqrBAURS++fYLOX6wGZrdpFlyZNs/xsgivyeEG6frPDhK3hdc9kjIgHbpVZ4v78PlSoHynf0CT1u/DvbTLtuQL+ZT3qYHM9LSQLHd2ASs5vyvhkvIfw+HLk2S1OxymHAHzeauN0tA7Sf0b3KDbLR4CJ/sEnbwJZxTX4f3gm7VTkkyVHGe0ayFjnCn1cINacDa2JLxQIMAbmBqbOIJ8f+O4k4SrZHIDT+3/A9LhZ2semlf/CRh5fySDObJjUfjD6t4Pqxc4frLNP31XSgl5vPTApcoDXH+uw8uCXfauxzhbUs78GcHWmH1uKz87w7+tu4eVBnOfpGi7ILLS0VBGJWNnCsQDoY1rc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(10070799003)(1800799024)(10067099003)(261028144727099003)(261021130227099003)(261021121427099003)(261022105027099003)(261022113327099003)(261022075727099003)(261022115727099003)(261021135927099003)(261021133027099003)(261009223027099003)(261021123027099003)(261026140227099003)(261026121527099003)(261026130827099003)(261102123227099003)(261026135527099003)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?a8Ve+NpU1v/uxTPaqOMS9DXdwjxkPfLFl/yZPY0lt+yxJ84GFhtenJCRc4I7?=
 =?us-ascii?Q?lJ34V3wpWR01yF5DeurSPNf9XfH6MUciCMYsUE/9M1L+q6xw4guFmi6lOkcq?=
 =?us-ascii?Q?tXjb33wY+5Yrhm2nziwx/KOOt7rqosBRPFATJuNRiIvCHGEQhhQbj/+i5wpJ?=
 =?us-ascii?Q?3bQ1OtNcwcTFMhBL/2iKL/rA0QSZAFxvmK4r2ho06lv/0enpkf5NKJZC/HCL?=
 =?us-ascii?Q?NyO3ThEjMbJGRhvCJx8qE0A/34PiJgfP3p6/zizT4t8dH+7RXG5MKMhRM2wv?=
 =?us-ascii?Q?RKlvpx9J0y7ecrRzFl+qGKTuwSgGQ82TX1Smrvf60K4BMRLHkWd4SmBuFTjR?=
 =?us-ascii?Q?cvhz3gH17wql/BfPT7EFI5mZlreXCfbVaCoTZDUIKxfO6KE4ovtIaOsUylaM?=
 =?us-ascii?Q?gxe52UifuPLICFdp+ktIXFVUVIxhIPRMmKNVmiTp96jR7uqFpzP9naLWBgf+?=
 =?us-ascii?Q?N4ruk3RSSjqdu/IlVASJDvlOyAOofAnmkSG/8khw/XGtA0rMeRggXHH3dI/M?=
 =?us-ascii?Q?qN3SwTxOXB8E74Jk2gXV0rllrZBLH6Q/X7XDoBYYsmRPs4et5jcVVS58oiUa?=
 =?us-ascii?Q?/eA4TwgIQGJRocTYOQMqmZ7VfmpOxe4CYc7VAzkuZdTsAysyy0U/z1JQHgwj?=
 =?us-ascii?Q?OjYrz3Ws++kMBRzSjb9jZS4905TCKY8AcuTatIMQ0APmzWvxhDrMrlNcVzpe?=
 =?us-ascii?Q?Kmmmr1Qn/VVtBLVu/nBW/9ubyylGHoA14kfwthTr1KaIge1A5NwfdZ+9m/Ch?=
 =?us-ascii?Q?YYK61gjYtDGIv0OJvmj4VgQfNeoJQfjncrBiulASBmI0Mr3OO/nZpH9bmnls?=
 =?us-ascii?Q?QElH3eXaYzPAALEYBvC/OhRDBqkAh4yZubTEXazN2d6AUo+TPtgc5a3Rp/J8?=
 =?us-ascii?Q?8gyvOoB3bGhLt5gwySynKUhcI6/hozAGt4vtwb90D4NzAWwqUN5moHrTj3n1?=
 =?us-ascii?Q?xqWxPHkTgXLJC8Cr83iKIOjzkzG8SJBeNpZCikW1Ohsm3kA5BQz1AshHRZgM?=
 =?us-ascii?Q?NMHDwXE7SM4LW83rOBfv8aoTk3exfyjxzWTKwg0AFUa+w/VkdxUE4j79PRXq?=
 =?us-ascii?Q?3jGw5hKiOrkCspYiXMZLysCgrpJFv8h5CmJBon340DkWdivIZoRU7hoBXwmd?=
 =?us-ascii?Q?smGLcWcU4TUSaX/5WJ17xVn4eoSBQD5Y7QI1RThbrtC3TE0ioV60lr/4dvUa?=
 =?us-ascii?Q?1Ii9VuK+xYqtWBf7T0OU5kPNePyhZ7YpZ7YQhsraSy7yNlVRqypL88Fvwk+K?=
 =?us-ascii?Q?vJX9B9ya4q5dZII+tdg9jyIpLgO9dukvSFRbc2cVeTcDNTQqp4xJQulSmH/G?=
 =?us-ascii?Q?JZabUMEY2zv7We4VnhnTdDrCsfJlIaGZ6AvNwLkgKR4Jhpe3R6y6m1quPf/0?=
 =?us-ascii?Q?YWuGjvdMB/uyT8sv7XWqwNTwYhbHIVQi7cbLtt612CyUcuPvlwH7fatIwnsK?=
 =?us-ascii?Q?MEpD5fgAB1E6jglsd0CvYsorTwAVUcxE3VTQEFOBF3CAlTgLNu1ZHZzxJo0v?=
 =?us-ascii?Q?D5eA4Z3tjyoGkeogUvrfkU/MYbmjzdc8BMBTtJwFb8NMQREa3u0S0zQAbjxr?=
 =?us-ascii?Q?2cEhJowCC8yEoc/eS5S4P8cqTcP90lNR9HfW/FcjxbUXxgtZS2RoHtNgP/0m?=
 =?us-ascii?Q?hEySdI4pirVYaUQAePcpg6hE/6Va8zZcZN2sLwTUZjmeUPl4ZucBLuPR1r8w?=
 =?us-ascii?Q?86kK+nyyqBjGp4nsGPWBNoae+u+dvRDC3MxMszx0C8q5hU/xxtPFOfJ14KF4?=
 =?us-ascii?Q?MKi7FY3HfQj+9AfoyjP0uHVt4rWuIQfT94J+zRdNStVm1hGFZZPl1BnTJzNV?=
X-MS-Exchange-AntiSpam-MessageData-1: 6mOfEVNURYz4DA==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 33f3ec26-e1a9-4f38-c009-08df5f54b01b
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:22:24.8448
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4eyZKWYYGaQ+vhggURJA6Ldqf1wjUPeHKOU6cRYbuw2sWNj3DtYUx1v0vN92dGAEOcqJZ9wDi3GRQ5qnNfxp2Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB1828
X-purgate-ID: tlsNG-33051d/1797852147-6DAD44E9-42784A09/0/0
X-purgate-type: clean
X-purgate-size: 8905
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Generate a modified SRAT for Dom0 when booting with ACPI so that
Dom0 can recognize its NUMA topology.
Preserve the host SRAT subtables except for GICC Affinity entries,
which are replaced with entries for Dom0's vCPUs using each vCPU
ID as the ACPI Processor UID and the PXM of its assigned NUMA node.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
Changes in v4:
- Support passing NUMA information to Xen when booting via ACPI as well.

 xen/arch/arm/acpi/domain_build.c        | 151 ++++++++++++++++++++++++
 xen/arch/arm/domain_build.c             |   3 +-
 xen/arch/arm/include/asm/acpi.h         |   3 +
 xen/arch/arm/include/asm/domain_build.h |   3 +
 4 files changed, 158 insertions(+), 2 deletions(-)

diff --git a/xen/arch/arm/acpi/domain_build.c b/xen/arch/arm/acpi/domain_build.c
index 1bd4536aa5..cd2783825a 100644
--- a/xen/arch/arm/acpi/domain_build.c
+++ b/xen/arch/arm/acpi/domain_build.c
@@ -19,6 +19,7 @@
 #include <xen/iocap.h>
 #include <xen/device_tree.h>
 #include <xen/libfdt/libfdt.h>
+#include <xen/numa.h>
 #include <acpi/actables.h>
 #include <asm/domain_build.h>
 
@@ -326,6 +327,21 @@ static int __init acpi_create_xsdt(struct domain *d, struct membank tbl_add[])
                            ACPI_SIG_FADT, tbl_add[TBL_FADT].start);
     acpi_xsdt_modify_entry(xsdt->table_offset_entry, entry_count,
                            ACPI_SIG_MADT, tbl_add[TBL_MADT].start);
+#ifdef CONFIG_ACPI_NUMA
+    if ( tbl_add[TBL_SRAT].size )
+        acpi_xsdt_modify_entry(xsdt->table_offset_entry, entry_count,
+                               ACPI_SIG_SRAT, tbl_add[TBL_SRAT].start);
+    else
+#endif /* CONFIG_ACPI_NUMA */
+    {
+        if ( acpi_xsdt_remove_entry(xsdt->table_offset_entry, &entry_count,
+                                    ACPI_SIG_SRAT) )
+            table_size -= sizeof(uint64_t);
+        if ( acpi_xsdt_remove_entry(xsdt->table_offset_entry, &entry_count,
+                                    ACPI_SIG_SLIT) )
+            table_size -= sizeof(uint64_t);
+    }
+
     if ( acpi_xsdt_remove_entry(xsdt->table_offset_entry, &entry_count,
                                 ACPI_SIG_PPTT) )
         table_size -= sizeof(uint64_t);
@@ -379,6 +395,136 @@ static int __init acpi_create_stao(struct domain *d, struct membank tbl_add[])
     return 0;
 }
 
+#ifdef CONFIG_ACPI_NUMA
+static size_t __init estimate_srat_size(const struct domain *d)
+{
+    struct acpi_table_header *table = NULL;
+    const uint8_t *ptr, *end;
+    size_t size = sizeof(struct acpi_table_srat);
+    acpi_status status;
+
+    if ( numa_disabled() )
+        return 0;
+
+    status = acpi_get_table(ACPI_SIG_SRAT, 0, &table);
+    if ( ACPI_FAILURE(status) )
+        return 0;
+
+    ptr = (const uint8_t *)table + sizeof(struct acpi_table_srat);
+    end = (const uint8_t *)table + table->length;
+
+    while ( ptr + sizeof(struct acpi_subtable_header) <= end )
+    {
+        const struct acpi_subtable_header *sub =
+            (const struct acpi_subtable_header *)ptr;
+
+        if ( sub->length < sizeof(*sub) || ptr + sub->length > end )
+            break;
+
+        if ( sub->type != ACPI_SRAT_TYPE_GICC_AFFINITY )
+            size += sub->length;
+
+        ptr += sub->length;
+    }
+
+    size += d->max_vcpus * sizeof(struct acpi_srat_gicc_affinity);
+
+    return size;
+}
+
+static int __init acpi_create_srat(struct domain *d, struct membank tbl_add[])
+{
+    struct acpi_table_header *table = NULL;
+    struct acpi_table_srat *srat;
+    const uint8_t *ptr, *end;
+    u32 offset = acpi_get_table_offset(tbl_add, TBL_SRAT);
+    u32 table_size;
+    u8 *base_ptr, *dst, checksum;
+    unsigned int i;
+    acpi_status status;
+
+    if ( numa_disabled() )
+        return 0;
+
+    status = acpi_get_table(ACPI_SIG_SRAT, 0, &table);
+    if ( ACPI_FAILURE(status) )
+        return 0;
+
+    base_ptr = d->arch.efi_acpi_table + offset;
+    memcpy(base_ptr, table, sizeof(struct acpi_table_srat));
+    dst = base_ptr + sizeof(struct acpi_table_srat);
+
+    /*
+     * Copy all SRAT subtables (e.g. Memory Affinity, GIC ITS Affinity)
+     * except host GICC Affinity entries, which will be replaced with
+     * entries matching Dom0's vCPUs.
+     */
+    ptr = (const uint8_t *)table + sizeof(struct acpi_table_srat);
+    end = (const uint8_t *)table + table->length;
+
+    while ( ptr + sizeof(struct acpi_subtable_header) <= end )
+    {
+        const struct acpi_subtable_header *sub =
+            (const struct acpi_subtable_header *)ptr;
+
+        if ( sub->length < sizeof(*sub) || ptr + sub->length > end )
+            break;
+
+        if ( sub->type != ACPI_SRAT_TYPE_GICC_AFFINITY )
+        {
+            memcpy(dst, sub, sub->length);
+            dst += sub->length;
+        }
+
+        ptr += sub->length;
+    }
+
+    /*
+     * Generate GICC Affinity structures for Dom0 vCPUs.
+     * gicv2_make_hwdom_madt() and gicv3_make_hwdom_madt() set each vCPU's
+     * MADT GICC UID to its vCPU ID (0 .. d->max_vcpus - 1), so use the
+     * same ID for acpi_processor_uid here.
+     */
+    for ( i = 0; i < d->max_vcpus; i++ )
+    {
+        struct acpi_srat_gicc_affinity *gicc_aff =
+            (struct acpi_srat_gicc_affinity *)dst;
+        nodeid_t node = map_vcpu_to_node(d, i);
+
+        memset(gicc_aff, 0, sizeof(*gicc_aff));
+        gicc_aff->header.type = ACPI_SRAT_TYPE_GICC_AFFINITY;
+        gicc_aff->header.length = sizeof(*gicc_aff);
+        gicc_aff->proximity_domain = numa_node_to_pxm(node);
+        gicc_aff->acpi_processor_uid = i;
+        gicc_aff->flags = ACPI_SRAT_GICC_ENABLED;
+
+        dst += sizeof(*gicc_aff);
+    }
+
+    table_size = dst - base_ptr;
+    srat = (struct acpi_table_srat *)base_ptr;
+    srat->header.length = table_size;
+    srat->header.checksum = 0;
+    checksum = acpi_tb_checksum(ACPI_CAST_PTR(u8, srat), table_size);
+    srat->header.checksum -= checksum;
+
+    tbl_add[TBL_SRAT].start = d->arch.efi_acpi_gpa + offset;
+    tbl_add[TBL_SRAT].size = table_size;
+
+    return 0;
+}
+#else /* CONFIG_ACPI_NUMA */
+static inline size_t estimate_srat_size(const struct domain *d)
+{
+    return 0;
+}
+
+static inline int acpi_create_srat(struct domain *d, struct membank tbl_add[])
+{
+    return 0;
+}
+#endif /* CONFIG_ACPI_NUMA */
+
 static int __init acpi_create_madt(struct domain *d, struct membank tbl_add[])
 {
     struct acpi_table_header *table = NULL;
@@ -485,6 +631,7 @@ static int __init estimate_acpi_efi_size(struct domain *d,
 
     acpi_len = ROUNDUP(sizeof(struct acpi_table_fadt), 8);
     acpi_len += ROUNDUP(sizeof(struct acpi_table_stao), 8);
+    acpi_len += ROUNDUP(estimate_srat_size(d), 8);
 
     madt_size = gic_get_hwdom_madt_size(d);
     acpi_len += ROUNDUP(madt_size, 8);
@@ -566,6 +713,10 @@ int __init prepare_acpi(struct domain *d, struct kernel_info *kinfo)
     if ( rc != 0 )
         return rc;
 
+    rc = acpi_create_srat(d, tbl_add);
+    if ( rc != 0 )
+        return rc;
+
     rc = acpi_create_xsdt(d, tbl_add);
     if ( rc != 0 )
         return rc;
diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
index 1e15d0afb0..9e6d82beed 100644
--- a/xen/arch/arm/domain_build.c
+++ b/xen/arch/arm/domain_build.c
@@ -1399,8 +1399,7 @@ int __init make_psci_node(void *fdt)
 /*
  * Map vCPU IDs to NUMA node IDs
  */
-static nodeid_t __init map_vcpu_to_node(const struct domain *d,
-                                         unsigned int vcpu_id)
+nodeid_t __init map_vcpu_to_node(const struct domain *d, unsigned int vcpu_id)
 {
     unsigned int nr_nodes = nodes_weight(d->node_affinity);
     unsigned int vcpus_per_node = (d->max_vcpus + nr_nodes - 1) / nr_nodes;
diff --git a/xen/arch/arm/include/asm/acpi.h b/xen/arch/arm/include/asm/acpi.h
index 13756dd341..a3df348d95 100644
--- a/xen/arch/arm/include/asm/acpi.h
+++ b/xen/arch/arm/include/asm/acpi.h
@@ -33,6 +33,9 @@ typedef enum {
     TBL_FADT,
     TBL_MADT,
     TBL_STAO,
+#ifdef CONFIG_ACPI_NUMA
+    TBL_SRAT,
+#endif /* CONFIG_ACPI_NUMA */
     TBL_XSDT,
     TBL_RSDP,
     TBL_EFIT,
diff --git a/xen/arch/arm/include/asm/domain_build.h b/xen/arch/arm/include/asm/domain_build.h
index 85cf46a958..55d178c0e1 100644
--- a/xen/arch/arm/include/asm/domain_build.h
+++ b/xen/arch/arm/include/asm/domain_build.h
@@ -2,6 +2,7 @@
 #define __ASM_DOMAIN_BUILD_H__
 
 #include <xen/fdt-kernel.h>
+#include <xen/numa.h>
 #include <xen/sched.h>
 
 typedef __be32 gic_interrupt_t[3];
@@ -33,6 +34,8 @@ static inline bool has_v8r_vmsa_support(void)
 }
 #endif /* CONFIG_MPU */
 
+nodeid_t map_vcpu_to_node(const struct domain *d, unsigned int vcpu_id);
+
 #endif
 
 /*
-- 
2.43.0


