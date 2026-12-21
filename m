Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED390606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=f9CgrFrd
Received: from list by lists.xenproject.org with outflank-mailman.1543861.1719226 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSt-00020B-Ir; Mon, 21 Dec 2026 11:22:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543861.1719226; Mon, 21 Dec 2026 11:22:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSt-0001ys-6c; Mon, 21 Dec 2026 11:22:03 +0000
Received: by outflank-mailman (input) for mailman id 1543861;
 Mon, 21 Dec 2026 11:22:00 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xfbSq-0001Ek-BU
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:22:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbSp-0057vu-OC
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:21:59 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bc9-bab6-0a2a0a5309dd-0a2a4509e2e0-40
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:21:59 +0100
Received: from [52.101.229.120]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bce-be1a-0a2a45090019-3465e578ce35-9
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:21:59 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS9P286MB7953.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:474::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:21:55 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 11:21:54 +0000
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
 b=tU53moL7AIZNeaYGbGNYr7x5dQgbcY1hgAaQecSX+fFSI7A6iNnCigxD1AQQ0mrMwXoQW51b6e3R55FnMaiTPZJTO6ejA2z5iDr9H92QV8Vctgw0LRZh6xt/m8ntwqIguyYEk+IWahQRQ79tnjWB0FR9LBInvNYNf42v7cPikVD9Si/GSS1zVsmkzxF+ZgFmBru3j2FOfPPRDPMsMf0YgSfkEVkwjC8mFF0p9oVSbTaVuqpFk1v4SJYMfON8zI08BnsvRGgo9kMb/lib1JRgJ65aeYhTQCZQJ8T//7QNcEU3CdJiBbYsqkFTSK9iu65rJjQZdrb/hF6sbkPiy2uWxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=emDoYEkhIO0MAb3u5gMYoO09CyAHbVDc+i55eRfxQRw=;
 b=wAAX5Hh2167lQmAMx6C+fIGtEApzqpZSSkAh3DhVd/LIlb0+B9/g3m/gYh58yJLUFAIoufzxx3aiMZz2m+KN8NtdmPy7xkjuC2Yb/gpIMcdCcH7Kml9hCsQuhIFh2TJynpCrk5JSdjXya9CtqdJtg5nictQrkHMC/G7RWrfEXCK8U5YyjIsDUBgyMEEVm/zKR7A6dhgHz2SF2BajRQE6NApAKnd3hEMnGRjCFFIU+ep0rAY9XmeL6BPTwAge7uBSM+dQSo9MafxaL9SLiaVtWwMuOMJXlyY8a1z6ptKuqvJm8JCXIcvZcNCNCBclWlQcVTYTNKxvs/fgBuvp+kDcHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=emDoYEkhIO0MAb3u5gMYoO09CyAHbVDc+i55eRfxQRw=;
 b=f9CgrFrdEDBTGOM2/DzDDNodP6esiY2eZySjv2aJ0Huhjne+lJxnRIVMFUdkBMrkHiyi0PBL5U5sXiHPUvMcC9EpERhewgixdjzzwibdxw4b4G6GaeAFccRuH2RNVTDNQeiXsrR2awff31mWfdozFTSyTnOu6buiRZ9J1Fy+UO8=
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
Subject: [PATCH v4 12/30] xen/arm: acpi: Parse CPU NUMA node information from MADT and SRAT
Date: Mon, 21 Dec 2026 20:20:48 +0900
Message-ID: <20261221112107.338468-13-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221112107.338468-1-taka@valinux.co.jp>
References: <20261221112107.338468-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4PR01CA0050.jpnprd01.prod.outlook.com
 (2603:1096:405:372::12) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|OS9P286MB7953:EE_
X-MS-Office365-Filtering-Correlation-Id: d53fa54d-2201-4684-e180-08df5f549e3f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|10070799003|10067099003|261009223027099003|22082099003|18002099003|261028144727099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|56012099006|261102123227099003|260925022911599003|260925021311599003|260925021911599003;
X-Microsoft-Antispam-Message-Info:
	yP43BWZM0rVqNTRG1ZzD38kaC02aANjJWE1Ec1LABKA+Nl+TnY4ox+4F0+Vtr47oT31KtyquG1Rd2EduveIO98IbPvn3H2tL9BtPRFsO5z2eTDju7DAfEgDS/EmihscLfbL0K9OkjIEpXyEu1WgWjycDkbfmsVhpIgtgN8RDKlEy6VmT/sGauUtKow9v7pirNgPC5FOVTOMocYlFNrxrseAihPvDY1kfwA8sn1fmHImdN4UIhDTDGER4LDxoZD+IGO1NjFcJwLbRpi97kMJsCTGzisbOycf1eqf6uiILpOnpYagBNwWAZs+KSAtH33UlQK3V8kUJDWrQWGaqWE3v96UzcFSClp5ncmJyEzwzrraYhKtv1EYUReZdu/gO+VsPxQoKErBhSlckLpEXXWlVA+LiTLyzLa7lVmY2w0p+CV/L2xJfrtumjKXKv7jO7xlMlrdGWpllHojX18TWzOceC4ThtyQHD9JNq1IA7DxvDbcURd9V27r+j2+2yI1U1OXw4TWdsHSEKkgDLXpyOZ2z/vp0PBZpWu7NHNHv0hj1QcFM/ilQhqRCS6sI6DrpAEzPXWyI63jrPygtyVWob7L3XhoLAWwzr65VAgCaRZUux643altchGMAqwjFdQynuhVo7w3ZtybxODcJe4d99Ky7IOpWWkaq26X30LC1aoEavk4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(10070799003)(10067099003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(56012099006)(261102123227099003)(260925022911599003)(260925021311599003)(260925021911599003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?2AZhzM1F52d8r+M6an6xItM58glLRkGsE6eY5PA3sBUf5kz2SCPPfYX/AEdr?=
 =?us-ascii?Q?75V6reThPY5dVc7+Q/SXzqUg7+LyHazxQRU8msuNBSJtP6kzx1+8sDawY/se?=
 =?us-ascii?Q?GOfBQpt3CmZJAdDm8HHzfYm0dX4F5BoB92BeJcnILftO6YkyID3GuSSgnJ6k?=
 =?us-ascii?Q?8fbkXituls2McFte/FnjpKsEPkiSQr+VWurop3xwqkXJkvOTUzIgvz3RI7o0?=
 =?us-ascii?Q?6QkXl5S4F5Zdv/SAN7PK66YUOLLXwqDgx29lj1IGxAl2VkQg0ziLTu0x5w0K?=
 =?us-ascii?Q?t+FFgW2vRxUI8y4qeGw0JIZvTHPIOVBUF14Wxo3NktpBF08aBk/b6dXAy/5u?=
 =?us-ascii?Q?ESPwGbd/Q2auK011fiSXthq4IqNDRqnUilHsuSN6ZU6VNJ3odFWHnKI6/gJR?=
 =?us-ascii?Q?zifiEUQ/NFB+dCtTHLZvQQYz8QzGf1ANKnG3SWasJV66YlwLAXWybY2c9dp7?=
 =?us-ascii?Q?KCnwwPivuFOEHTLoIAdM3WXjhY2RWrAntNtkY1vIXUS8BnuE5IRTzdW+lsPz?=
 =?us-ascii?Q?BgAOveLSfGG+HWrqXZVt7a08M6ZW/t4+MBEpf0FdeVBVgLeijRBHd8ZDy5LU?=
 =?us-ascii?Q?z5M7eJdAabbxbU+BrGW0oHDSvhYJTY3GTp1ArXhJbgj/dtKleZF3MnyVebkd?=
 =?us-ascii?Q?S/Asca98mESG1IL0+q6NGRk2Sz0sJ72ZS3BXpznJXmtTcaL93cof1bdlOxBi?=
 =?us-ascii?Q?bivX5FhwLJder7eucIXlgdE65Ju1MAzLiP1/MsmzVill3ojrVYDtuQvryV15?=
 =?us-ascii?Q?iHsTnEdp/i6nWLS8usMH8umA6bTQCREIpOabrxw5VgpGauQRgBp3Dj0vwE8G?=
 =?us-ascii?Q?JnI+cWdApJAIKqPxDSpyNulBsDXdfTA+4xA2BMZP/aHtkUTOr/aUBtbCOo87?=
 =?us-ascii?Q?Rt7gmNTZLMvjpZVcMsyRNFpfEkbxIXQrYPqBA8cLZjx6c0peCI7QJJgigKmF?=
 =?us-ascii?Q?MXC6N/RFYLheY/rbqmHcN4I+lbDdwJ8rWbd91313HaSY4mZYvjNPleVTb6ns?=
 =?us-ascii?Q?MmWGBKvTFQsG8R2BrNA/VmoqlgluADJQrpHd+oa7S+beJt6/llLK5y72WBXO?=
 =?us-ascii?Q?EjyxFx0lIM8RQZ4JnLpJU6AhEFiMFChFNFKzZJ7sKTHOnQb0CFqRM97rd9/t?=
 =?us-ascii?Q?XWU1FSj4tn01oTA3/Vo4zNR+OqhOAHQBVSgeQvzHkv1VgUXhIldo/tk/py+2?=
 =?us-ascii?Q?0fbjF7H2+5B/Q8U2H6LkGc/LvJdOLYDHtZ7Qew+72QaIpoLtGPAXskc9kprL?=
 =?us-ascii?Q?OVbExWL4QSkwsr7jbNGZIOo4LR2B21QLDy8lQKU5i+70Qd7u7q9z63mMVloa?=
 =?us-ascii?Q?rEZbScuxGBwG3Q+ID7nobL+VlIyKpx+8M2JFRqlec2sQVYb48Iad4cDmMRyC?=
 =?us-ascii?Q?q0P15AsHRRrUz3Cars2oe2KLAF/imSZ9ohmLcqYm5NEg2kxyqoNucvxzrx0L?=
 =?us-ascii?Q?cXESGSlWEdpf97v2DwN05m6BwYW+2YWAUzNokdFMUCO7hHENNb9ObE4L/OL5?=
 =?us-ascii?Q?HbEYsMZPVo70rHFEqtDnvXjXUVQtx5QeBGu/HTXJTPB+NBV+U1pQbwHqpb0F?=
 =?us-ascii?Q?q53AsuTUx22ajFUQNXZjh9zEAvJ4N+Blk39hCJV53ADpkJF9pq7t0N5lpLEm?=
 =?us-ascii?Q?4woDccj+CBDf11dZdAubCjbO9bt2MFG01VlO6blWg4fYgNrGQkj5YH8Sprmx?=
 =?us-ascii?Q?8KURRefAnV4aTkMKSrIIfId9QPrJzI77C0XzTyf/35Sc4Y7Lh+KcgEBKQXMv?=
 =?us-ascii?Q?MKSA4Z+BviCd9cl9g69scUn25hvEVZ8BjJGNMyqsFPMPJwdoqSYfJDhDjRDv?=
X-MS-Exchange-AntiSpam-MessageData-1: q2iL1hWgKohrow==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: d53fa54d-2201-4684-e180-08df5f549e3f
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:21:54.8687
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gDUwV6aqU/Upkz0ptaqVmIIbxXtWFyuAGLpkdqnnuYAxuXvlJnZq2MfW6QwakR2ppPHrvIrfyfWr7NQ57HV0DA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB7953
X-purgate-ID: tlsNG-bad1c0/1797852119-BD6C2034-04EEF67A/0/0
X-purgate-type: clean
X-purgate-size: 7154
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During Xen boot, extract the NUMA node assignment for each CPU
using the ACPI MADT GICC and SRAT GICC Affinity structures.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
Changes in v4:
- Support passing NUMA information to Xen when booting via ACPI as well.

 xen/arch/arm/acpi/boot.c        | 60 +++++++++++++++++++++++++++++++++
 xen/drivers/acpi/Makefile       |  2 ++
 xen/drivers/acpi/cpu-acpiid.c   | 36 ++++++++++++++++++++
 xen/drivers/acpi/cpu-topology.c | 15 +--------
 xen/include/xen/acpi.h          | 17 ++++++++--
 5 files changed, 114 insertions(+), 16 deletions(-)
 create mode 100644 xen/drivers/acpi/cpu-acpiid.c

diff --git a/xen/arch/arm/acpi/boot.c b/xen/arch/arm/acpi/boot.c
index fc7ecb5749..917587763c 100644
--- a/xen/arch/arm/acpi/boot.c
+++ b/xen/arch/arm/acpi/boot.c
@@ -140,6 +140,55 @@ acpi_parse_gic_cpu_interface(struct acpi_subtable_header *header,
     return 0;
 }
 
+#ifdef CONFIG_ACPI_NUMA
+static int __init
+acpi_parse_gicc_affinity(struct acpi_subtable_header *table_header,
+                         const unsigned long end)
+{
+    const struct acpi_srat_gicc_affinity *pa =
+        container_of(table_header, struct acpi_srat_gicc_affinity, header);
+    nodeid_t node;
+    unsigned int cpu;
+
+    if ( table_header->length < sizeof(*pa) ||
+         (unsigned long)table_header + sizeof(*pa) > end )
+        return -EINVAL;
+
+    if ( !(pa->flags & ACPI_SRAT_GICC_ENABLED) )
+        return 0;
+
+    node = setup_node(pa->proximity_domain);
+    if ( node == NUMA_NO_NODE )
+    {
+        printk(XENLOG_WARNING "SRAT: Failed to setup node for PXM %u\n",
+               pa->proximity_domain);
+        return -EINVAL;
+    }
+
+    for_each_possible_cpu(cpu)
+    {
+        if ( acpi_cpu_to_acpiid(cpu) == pa->acpi_processor_uid )
+        {
+            if ( (cpu == 0) && (node != 0) )
+            {
+                printk(XENLOG_WARNING
+                       "The boot cpu belongs to Numa node %u\n", node);
+                clear_node_cpumask(0);
+            }
+
+            numa_set_node(cpu, node);
+            numa_add_cpu(cpu);
+            return 0;
+        }
+    }
+
+    dprintk(XENLOG_INFO, "SRAT: GICC UID %u not found in enabled CPUs\n",
+            pa->acpi_processor_uid);
+
+    return 0;
+}
+#endif /* CONFIG_ACPI_NUMA */
+
 /* Parse GIC cpu interface entries in MADT for SMP init */
 void __init acpi_smp_init_cpus(void)
 {
@@ -168,6 +217,17 @@ void __init acpi_smp_init_cpus(void)
     for ( i = 0; i < enabled_cpus; i++ )
         cpumask_set_cpu(i, &cpu_possible_map);
 
+#ifdef CONFIG_ACPI_NUMA
+    if ( !numa_disabled() )
+    {
+        count = acpi_table_parse_srat(ACPI_SRAT_TYPE_GICC_AFFINITY,
+                                      acpi_parse_gicc_affinity, 0);
+        if ( count < 0 )
+            printk(XENLOG_WARNING
+                   "SRAT: Error parsing GICC affinity entries\n");
+    }
+#endif /* CONFIG_ACPI_NUMA */
+
     /* Make boot-up look pretty */
     printk("%d CPUs enabled, %d CPUs total\n", enabled_cpus, total_cpus);
 }
diff --git a/xen/drivers/acpi/Makefile b/xen/drivers/acpi/Makefile
index 60feac4b93..e4e89acb35 100644
--- a/xen/drivers/acpi/Makefile
+++ b/xen/drivers/acpi/Makefile
@@ -3,6 +3,8 @@ obj-y += utilities/
 obj-$(CONFIG_X86) += apei/
 
 obj-bin-y += tables.init.o
+obj-$(CONFIG_ACPI_CPU_TOPOLOGY) += cpu-acpiid.init.o
+obj-$(CONFIG_GENERIC_ACPI_NUMA) += cpu-acpiid.init.o
 obj-$(CONFIG_ACPI_NUMA) += numa.o
 obj-y += osl.o
 obj-$(CONFIG_PM_STATS) += pmstat.o
diff --git a/xen/drivers/acpi/cpu-acpiid.c b/xen/drivers/acpi/cpu-acpiid.c
new file mode 100644
index 0000000000..d1ec9cc2a5
--- /dev/null
+++ b/xen/drivers/acpi/cpu-acpiid.c
@@ -0,0 +1,36 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+
+#include <xen/acpi.h>
+#include <xen/init.h>
+
+static uint32_t __initdata map_cpu_acpiid[NR_CPUS] = {
+    [0 ... NR_CPUS - 1] = INVALID_ACPIID
+};
+
+/*
+ * The first argument 'cpu' is the logical CPU ID assigned by Xen,
+ * and the second argument 'acpi_id' the 32-bit ACPI processor ID.
+ */
+void __init acpi_map_cpu_acpiid(unsigned int cpu, uint32_t acpi_id)
+{
+    ASSERT(cpu < ARRAY_SIZE(map_cpu_acpiid));
+
+    map_cpu_acpiid[cpu] = acpi_id;
+}
+
+uint32_t __init acpi_cpu_to_acpiid(unsigned int cpu)
+{
+    ASSERT(cpu < ARRAY_SIZE(map_cpu_acpiid));
+
+    return map_cpu_acpiid[cpu];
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
diff --git a/xen/drivers/acpi/cpu-topology.c b/xen/drivers/acpi/cpu-topology.c
index d727e6f15e..29a2c72960 100644
--- a/xen/drivers/acpi/cpu-topology.c
+++ b/xen/drivers/acpi/cpu-topology.c
@@ -8,19 +8,6 @@
 
 #define ACPI_PPTT_MAX_LEVELS 16
 
-static uint32_t __initdata map_cpu_acpiid[NR_CPUS] = {
-    [0 ... NR_CPUS - 1] = INVALID_ACPIID
-};
-
-/*
- * The first argument 'cpu' is the logical CPU ID assigned by Xen,
- * and the second argument 'acpi_id' the 32-bit ACPI processor ID.
- */
-void __init acpi_map_cpu_acpiid(unsigned int cpu, uint32_t acpi_id)
-{
-    map_cpu_acpiid[cpu] = acpi_id;
-}
-
 static unsigned int __init get_logical_id(unsigned int key,
                                           unsigned int *map,
                                           unsigned int *count)
@@ -171,7 +158,7 @@ int __init acpi_init_cpu_topology(void)
 
     for_each_possible_cpu(cpu)
     {
-        uint32_t acpi_id = map_cpu_acpiid[cpu];
+        uint32_t acpi_id = acpi_cpu_to_acpiid(cpu);
         struct cpu_topology *topo = &cpu_topology[cpu];
         const struct acpi_pptt_processor *proc;
         unsigned int level;
diff --git a/xen/include/xen/acpi.h b/xen/include/xen/acpi.h
index 9eceefa82f..3754e510a0 100644
--- a/xen/include/xen/acpi.h
+++ b/xen/include/xen/acpi.h
@@ -140,12 +140,10 @@ static inline int acpi_boot_table_init(void)
 
 #ifdef CONFIG_ACPI_CPU_TOPOLOGY
 
-void acpi_map_cpu_acpiid(unsigned int cpu, uint32_t acpi_id);
 int acpi_init_cpu_topology(void);
 
 #else /* CONFIG_ACPI_CPU_TOPOLOGY */
 
-static inline void acpi_map_cpu_acpiid(unsigned int cpu, uint32_t acpi_id) {}
 static inline int acpi_init_cpu_topology(void)
 {
     return -EOPNOTSUPP;
@@ -153,6 +151,21 @@ static inline int acpi_init_cpu_topology(void)
 
 #endif /* CONFIG_ACPI_CPU_TOPOLOGY */
 
+#if defined(CONFIG_ACPI_CPU_TOPOLOGY) || defined(CONFIG_GENERIC_ACPI_NUMA)
+
+void acpi_map_cpu_acpiid(unsigned int cpu, uint32_t acpi_id);
+uint32_t acpi_cpu_to_acpiid(unsigned int cpu);
+
+#else /* defined(CONFIG_ACPI_CPU_TOPOLOGY) || defined(CONFIG_GENERIC_ACPI_NUMA) */
+
+static inline void acpi_map_cpu_acpiid(unsigned int cpu, uint32_t acpi_id) {}
+static inline uint32_t acpi_cpu_to_acpiid(unsigned int cpu)
+{
+    return INVALID_ACPIID;
+}
+
+#endif /* defined(CONFIG_ACPI_CPU_TOPOLOGY) || defined(CONFIG_GENERIC_ACPI_NUMA) */
+
 #ifdef CONFIG_ACPI_NUMA
 nodeid_t pxm_to_node(unsigned int pxm);
 int acpi_numa_init(void);
-- 
2.43.0


