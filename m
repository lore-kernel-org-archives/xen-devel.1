Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCAC2606A31C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 06:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=kPzISFfc
Received: from list by lists.xenproject.org with outflank-mailman.1507351.1700372 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXvLw-00023Q-MF; Mon, 30 Nov 2026 06:59:08 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507351.1700372; Mon, 30 Nov 2026 06:59:08 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXvLw-00022n-H1; Mon, 30 Nov 2026 06:59:08 +0000
Received: by outflank-mailman (input) for mailman id 1507351;
 Mon, 30 Nov 2026 06:59:07 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xXvLv-0001x5-4A
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 06:59:07 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXvLu-0035Lk-Gg
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 07:59:06 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0d1eb4-2eae-0a2a0a5409dd-0a2a4509bf00-30
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 07:59:06 +0100
Received: from [52.101.125.134]
 (helo=TYVP286CU001.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0d1eb6-be1a-0a2a45090019-34657d861853-4
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 07:59:06 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYCP286MB1730.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:187::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 06:59:04 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 06:59:04 +0000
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
 b=au1KtJ5TfiZtqSMcNK/UW6XQ37+//wiUH+N4WhJdlK/hD3TqeygM+XU090imWMQ2C1W4l8o5VDeKa36VRV7dAi4K4G0vafiybqDt0kusvV/fXqG2lWvZlLmMNt9oOxoLNJa2IoUdyFT4XGnOwHg638MpMcpkdcjoY2HTHYVElZl1EIesjcBusARDFb+AJ05KWB8/Isn+MGmY/7Sn8favdyzAWA55PXWJw6QbRjRueRjt+Trn84Oa34OBD9CjhupQNQX4znl37yeDiNxPC/5QPS9FvaWYr2RTJB+ZUZQ2z3QquoPgu9sXnWVrgaUoFDzqN3NYbjXmFNIgTnfLdUftfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7lgYkgIKX1cCx3gdDuUPsbxojzeLu+LdyxB39X8aqyg=;
 b=q082Dh2lwSMpdeuf/aJstLqgkuaI0FzqKG3RTSdJqVe3ZWVJZuACLVdF9ax16tSbiLp0SWoxpOti/JNDyoNe7KnoGxf2jVPp52KTIiNFhsgtu4N+KLeFsa1scIgWucoHWFzBwWhjr83SFAan8hQxhjcmjvtvimPs++jcB6MPaYnUMrrVCGU0xc24dl/5YvHcr7BQ4Hyvwx5Q06jUgbwKgungsSO0K7nEtwxumhvnDJHa9sjm2GUNYLX6i3nWgZMTmuBqKzN30ud67w5c4TDslO0N/SWVVGAW6v5Yo4IZbA1DysY9h4aKudwYbd3/lXawpduX2xNgC7brbTtmEPm8tA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7lgYkgIKX1cCx3gdDuUPsbxojzeLu+LdyxB39X8aqyg=;
 b=kPzISFfc3i+J38U45D0CjDhEKbxnSY1tW1wE67vUaOkfH8Cl4mU1q9r5PgfJH8Y9AyndEU+4260jYuF8mdmlmuJq6OC+lC5wJHOFjcPjNk4AmzSXce879yax0/0uSlTRZSOyylM903lYcy9xl5x7yNKPbyz1DiLGBxE/Edh8BwY=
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
Subject: [PATCH v13 5/5] xen/acpi: Do not pass ACPI PPTT to Dom0
Date: Mon, 30 Nov 2026 15:57:21 +0900
Message-ID: <20261130065721.95202-6-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130065721.95202-1-taka@valinux.co.jp>
References: <20261130065721.95202-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0091.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b4::13) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|TYCP286MB1730:EE_
X-MS-Office365-Filtering-Correlation-Id: a1ef1630-1e1b-451a-90ad-08df4eaf6b72
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|10070799003|366016|23010399003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261102123227099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	hvJ0J/6BP6UKM8OLln1lgMjf+1u8m3xEHXdNJDTFovxvh5g9ytYjd8Rdc0jB3ztfEj7kK85Emu1vth0WR3ZABTYlkNOadtuyOGXv3j26SnWRlxTjhmCX5BHNWKetw6/Bcc2OPKvJT0pRK8UNroHlvubme7+SI2p0tHyVx1UCHbFgPxTNMprZYeXK44l+UskEtQ4yvQkpZxZf6HECeVf+7ASIeyVE0728cCdXdPb/SPAA60mKXSRp/TZD2pKsVwyU/Kr3cSutmGQK/IeZtdEkI2cEqpMWt7HN4tzo9hR6kKh4KuAxvHBHBqJv0FPtFpz9bWUKeo2FnD5iajdERaGybcaXPw9KR/uKh5+JJFfzY5vj/ETdORusd7uKycrqH8FWLMyAjUKAPltvvb911NFfWV9R7gSs9bzv9GJnmKw51UmqNpKKQ8ElktwyyC9mxsCFdIy/DxmTWsoTATrbsBQQNwueKAJVcw/RoPIZVbYNhrHEjIoVILWyk0dkNm1507D6Onfl1lwIQe2ipa8Baz0vpz2mx6X91IHv3iQN+UR1/X8JrjOQknEGburhvY5jjBLsN8J0cmuoUU5AN8x033bEYOSJRBphHCWIFluJd/zzLnDm2hBEFAt0w8xhOI1ffyCxrvFk7rpjZwRxyjWFGIEwgskJg82xZm7JBnmpOXAH0xk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(10070799003)(366016)(23010399003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261102123227099003)(261022105027099003)(261021121427099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ZXPTrueyVUGPjg0phcgyEXkf2YY3X26xX2Xpz0KFDB9FosN3oV9xrVrxyV9c?=
 =?us-ascii?Q?D4mqeIOWFn5sWQN/K3DPyTTxTNVDoxID3lfQpBIbxj+5/QNJZRdmJwY25um0?=
 =?us-ascii?Q?sMahBU3CtEUMn4M8x7HlLM06iQGgMHwhK8xAm3mAUu78gYq/xTNsZpRVQtJ3?=
 =?us-ascii?Q?+AYx6GUaYSuErF3DjWm6xZ/g9QzKlO5qYWvH0s6LX502duB+o2MnPibPsdfQ?=
 =?us-ascii?Q?YszWfAcoJG2MhljVfVMiaJMmghxJ2cVjlG44yU7hhPSx3uSeLVammZWVLL/V?=
 =?us-ascii?Q?dkhym/+4nQ6CaRCjkj4OjqfLAbEm7DNfgycJYpyYYYuhoMwmkYQbc/yFmd5/?=
 =?us-ascii?Q?/p3z8ixgI62PyPkTlCs+YZeHp5HX9uu6KtW/qazQZQkFjN/dH0Nkk9P/6sx4?=
 =?us-ascii?Q?5CVcQhfeTU3mpUjtIXcNH12rRuIUE5nuJ9XIsbyxu+t+ywabK6KAkWn/QQJh?=
 =?us-ascii?Q?ViOFCx+PWuZ7ViX4drJpzn5Dqb3DnnF8n6QoqrOEKSh4gYE5LJgWA7U6OmKp?=
 =?us-ascii?Q?pj7w/O37WtWGEZsYxeg42n+Jr/52ngLEjQTBtvyTL0HLeZoewhIj4UDXX8lY?=
 =?us-ascii?Q?3F6pAB/FUyxuLZMOq+WnILJ+OuQElCxVpkvfRMx3jZsD2gp0E9vRJREd3k1U?=
 =?us-ascii?Q?e0zU4UifiXpqjuVQU2tnS9D2WeCHKUl0bTNXZqWwDFaGtXngwipidyD6y9E4?=
 =?us-ascii?Q?aSMSB7X4t2rzmR4kNBqwL+cRVZDFm1wTM4CTG9JJPxZCZlWcIPmL/0kaBkE/?=
 =?us-ascii?Q?G3TR+hne94IS0bPkLYyR3dFu4fUkhaE2fgS/hOQxB2QOXMPNFYQLj7t40NL0?=
 =?us-ascii?Q?a38P2ph7uPRrlI/49TnaB5k/coKpzHeH07+jn+FKKjv0I1MWXje+5VYo0tqO?=
 =?us-ascii?Q?z4bv1YRptTxPttlkwN4wFj7s4VA6ZL/angrn7VHMolC/VkYQyHcdFYLVItfn?=
 =?us-ascii?Q?nX1UhTmmmgO3shzAqXRbnp8rA/QWfsNb6+PCCpDpKxH/9c4IIi0Ll102qvQc?=
 =?us-ascii?Q?7uotymgWxkVmb56yYukVXPPVabNMGksiC/VCICYr3wmJPNUOab53wR0dvIBl?=
 =?us-ascii?Q?6dlHKS4tRQdPK3UqstTWwNh774cF+RQpZyfhXE2bXTp6Q3DDyieX1vsNw8a5?=
 =?us-ascii?Q?a2LQ784jIbcpA5O+wbmYfaAu9LehSrTtzA4glNOW6hVVxhAaIGTip0lRgM7J?=
 =?us-ascii?Q?p9fXy8Apztc26RtdAtJEUt4DiVN1DYZtEHCAzxC1F5MwWiMTGA1ZeAig0iJb?=
 =?us-ascii?Q?oYSfHw8WhvxKxEka8mENDyk4vBb/iEyOe89P5ii3J8S7WCF3USQNMRnmzmPm?=
 =?us-ascii?Q?jOtLG8iq8eONslJxTaYXHjPWqkApZ0X33LY+v5aRLOEvB+d4O8XYctRl7cKP?=
 =?us-ascii?Q?NyugzUlLWhR/V8Z7X2gGqk/BtuWkHXH++CyCCsVRVVscBtVLplfNoxhK48Ei?=
 =?us-ascii?Q?QtJJady8g+fqhbHAVgFl2OPNUtlLs/4+JOvYfsHODzgh7n5JB+b0Q4XzlxjY?=
 =?us-ascii?Q?dtym+GCl9NfHYGH8IoiYVqQZzVV1tjoPgieg7xGTegxu3oGGrjff3V9dShd/?=
 =?us-ascii?Q?zcFr0t4gdh47d34qmV9ITiLJGSsL87orcIpjVnJuwvFwNelY90h3JdUrybth?=
 =?us-ascii?Q?wRzURUgmrMer7xxLe887CPSUDxj4yIXatbrHDoFvpk+yHePBsyQYlHexHk6y?=
 =?us-ascii?Q?lZWwwt0QDrBxA8o9odTAFlAIOboegROiGj44NbmF54XdznTj6nxxFRCWzagt?=
 =?us-ascii?Q?JbHknkkt1Vv0Zl8CMS2HR85OEa+XCG7yrZsC9LUCP/8hVZvNMqhb?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: a1ef1630-1e1b-451a-90ad-08df4eaf6b72
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:59:03.9697
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7PcrS94z1mxnYc0nFtGcKZQgZAHI3DsUKoVW5Votwd9jTuaWZD97Ona/POQJ8TSXW8kQGYgIibsMVF5RID+CGA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB1730
X-purgate-ID: tlsNG-bad1c0/1796021946-BD0CD034-792531E5/0/0
X-purgate-type: clean
X-purgate-size: 2286
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PPTT received by Xen shows the topology of the physical CPUs,
rather than the vCPUs used by Dom0. Leave topology-aware
scheduling to Xen.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
Changes in v13:
 - Do not pass ACPI PPTT to Dom0, as PPTT does not represent the
   topology of Dom0 vCPUs.

 xen/arch/arm/acpi/domain_build.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/xen/arch/arm/acpi/domain_build.c b/xen/arch/arm/acpi/domain_build.c
index db16f7fa94..89c69e647d 100644
--- a/xen/arch/arm/acpi/domain_build.c
+++ b/xen/arch/arm/acpi/domain_build.c
@@ -263,6 +263,34 @@ static void __init acpi_xsdt_modify_entry(u64 entry[],
     }
 }
 
+static bool __init acpi_xsdt_remove_entry(u64 entry[],
+                                          unsigned long *entry_count,
+                                          const char *signature)
+{
+    unsigned long i;
+    struct acpi_table_header *table;
+    u64 size = sizeof(*table);
+
+    for ( i = 0; i < *entry_count; i++ )
+    {
+        table = acpi_os_map_memory(entry[i], size);
+        if ( !table )
+            continue;
+
+        if ( ACPI_COMPARE_NAME(table->signature, signature) )
+        {
+            acpi_os_unmap_memory(table, size);
+            memmove(&entry[i], &entry[i + 1],
+                    (*entry_count - i - 1) * sizeof(u64));
+            (*entry_count)--;
+            return true;
+        }
+        acpi_os_unmap_memory(table, size);
+    }
+
+    return false;
+}
+
 static int __init acpi_create_xsdt(struct domain *d, struct membank tbl_add[])
 {
     struct acpi_table_header *table = NULL;
@@ -298,6 +326,9 @@ static int __init acpi_create_xsdt(struct domain *d, struct membank tbl_add[])
                            ACPI_SIG_FADT, tbl_add[TBL_FADT].start);
     acpi_xsdt_modify_entry(xsdt->table_offset_entry, entry_count,
                            ACPI_SIG_MADT, tbl_add[TBL_MADT].start);
+    if ( acpi_xsdt_remove_entry(xsdt->table_offset_entry, &entry_count,
+                                "PPTT") )
+        table_size -= sizeof(u64);
     xsdt->table_offset_entry[entry_count] = tbl_add[TBL_STAO].start;
 
     xsdt->header.length = table_size;
-- 
2.43.0


