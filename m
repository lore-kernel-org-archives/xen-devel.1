Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D78606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=GhQwWbSA
Received: from list by lists.xenproject.org with outflank-mailman.1543855.1719191 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSp-000106-79; Mon, 21 Dec 2026 11:21:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543855.1719191; Mon, 21 Dec 2026 11:21:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSo-0000zP-T2; Mon, 21 Dec 2026 11:21:58 +0000
Received: by outflank-mailman (input) for mailman id 1543855;
 Mon, 21 Dec 2026 11:21:57 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xfbSm-0000Mt-TX
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:21:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbSm-0057vu-AI
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:21:56 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bc9-bab6-0a2a0a5309dd-0a2a4509e2e0-28
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:21:56 +0100
Received: from [52.101.229.120]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bce-be1a-0a2a45090019-3465e578ce35-6
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:21:55 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS9P286MB7953.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:474::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:21:49 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 11:21:49 +0000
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
 b=DiaF03/vwi7xPlEPnNZuBjhU2HM2hdcsYJxxKdQLosUmGuvNHBglXANgCidGk7LBuRfamke8t9CvaJOOPP2FAChca65hqzsH0t3vq1oDw2nEnOjgMjfB2TyWbbNvQShy9ZpI0xjf5M1ntuJpzHEt5/EugrRpqK5HpnHRgXhdjw19K0LJCRMGnh19vepyt3YPB2LKQhOLRGFIEPsD0KyMAymdvcglI88ntoaoAYVm0PZpiR02q31euHMjHC2tHfgymBhSCDmplFWKloROdcNBdbfWU1T62TNJnwsNrftdLe9vJe4rAEq8bYyZy10uBZKPtLnaTMI4OfTpgmF03WNbnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qQNcGNwbJwOYTGXZCno9CG239FbRTb+0J38kyXjp9vA=;
 b=HpYa+DPpfbzlTAJO2am6+npcP13ySkoOFyezaVNrw6OrYtf7mQX0ZxCtxoXET2Mj5HcC+ZraPeVcqqqTtAshcsXL2rOF5VcFacjBFR5nq6HtqRT2+A5KBj5nyzgmziJBwthlw/Oj8JqPe06E2RWBlmIAwxcgoulP1+F1thPDIQMdel36o1eJmOWMYL3ZWPnCv7e782pwnjdaX8mdTPEo0P25X8khPYih6WNAL0OLwu+2QltYNu0wxzRaPx1ESewSdtNof8k6o0obW6+gyTlYk5/ET4W8DOx5qTrZwPUN1btf2Q85A9cJYOXvNZgo6Uo58GvPjFup47wi7Lv6T7hJCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qQNcGNwbJwOYTGXZCno9CG239FbRTb+0J38kyXjp9vA=;
 b=GhQwWbSAVK9S/YhixpcNGgxgt7ADqtjQXF2S8sgBLjVoaEr17NlV1LtT5Tu/KRsINEn4kI4LBZKW8Nu4WzJ1Orn/IuUJPyHKtJUeiz4QX/rt3K6tnpOktw+3BBCGr50MGlNyh8tHzoMPBh5ME6MKkO1u2+LDHUYY0EzXjEeW4FU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: michal.orzel@amd.com,
	jbeulich@suse.com,
	Hirokazu Takahashi <taka@valinux.co.jp>,
	Jan Beulich <jan@xenproject.org>
Subject: [PATCH v4 08/30] xen/acpi: Update SRAT definitions to ACPI 6.6
Date: Mon, 21 Dec 2026 20:20:44 +0900
Message-ID: <20261221112107.338468-9-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221112107.338468-1-taka@valinux.co.jp>
References: <20261221112107.338468-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYWP286CA0027.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:262::11) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|OS9P286MB7953:EE_
X-MS-Office365-Filtering-Correlation-Id: 811e0896-5949-4454-992d-08df5f549991
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|10070799003|10063799003|10067099003|261009223027099003|22082099003|18002099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	GcED55AMZqpZvwUBNayW7921hWO+Dk6PWve5DNEDmIE3mbjzUwESQTKA3oIM0mLi9rHqH07f7w6r0bITGYTiOHb7ik83ssPkhLENkGX39250f5cHWhNdfsVJuJyPcBmgyGWa/YzJnVw+j/HVWS83/bG0Gdg7P412ojPvteb12ZBowHTxKFMDZqEgfOUc+HOgpzmpSpqFcAB47u8qgNaJ3ZVxaH5sGqyVVC5r+bI3zgtIiiBTzfMiTo5udxpUVIJQ7ysaF2yMlZIGlD2/euMmnB0Ekx98CrG6aEfxcBcj5ds052Hyvuxk5qIIJfiDSDDymbcUVDezut7cYmetoPNwHaxWLP5iq4pcujd0kCv4fKvBB7qY3VCOvvarh2blptegvorXn5HBcoG6Sg0NynqO7NkDhRJbQFOdjmI0VHeWWrkCyxikD2r4NwW7g7h4P2c57Bo6lvhqmG57PjE2dcVFvQeondrY2byDaqI5WFLcCkn/5gm9P7bSEp307oy+89IeA2URCiInsyyyoDkypn/kmDSts6PteAKBp1ol4kCqp5BNoRdb3D+jjshBxMGc1LOSt4yQE1/9zqjyUHevJgJmwz7UpSnLf6ZNsP3IRe8hNaGHjURHbXJUB692AFFXkYV2RcPRfp6RZYz7KI/eZBYcAv5i7P+HMQrLuDqQEBB4erc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(10070799003)(10063799003)(10067099003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(56012099006)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?bX+G9h77ArCJdQRON5L71l0qU8cW4XB4JoLyXbPhe3rJ2ABeSE7Xnu9PaqE5?=
 =?us-ascii?Q?Z55BLDqOcohlQuNmjh8uZK8VJWQ7aolgeHPUeyyYcl2DwSgn/Edvhdixj3/v?=
 =?us-ascii?Q?ejOAPtzmLGf4giZc8hB/RFR0CxLSfnW6oqFIswhyozEGRczTiAYpUefbl119?=
 =?us-ascii?Q?vzgoAmf60n63LhNBo1Roe07BpwlgTKDaKPJ0e5CQhJSZ5MFtz3kznU6PKKx8?=
 =?us-ascii?Q?3RC1aA8B2m9g/GaDAZ6ex2OHDzHUGF07dViuf1MH8MG9cawGrrSpGpeil92z?=
 =?us-ascii?Q?/iEyKiKOUsf3up/RViGZiJcQzDe1iMVReIPWFFLvxWJ/Pk3FjR5RmcJc29Se?=
 =?us-ascii?Q?/mr+EWDm7FblvauijVMglKz5IycwzrAK1nqQo/EaPUbAd4yM74s0Y1Ey3Of5?=
 =?us-ascii?Q?3l8xMA1ykDTGkJLtaSgXMko1tfcEP7bRnGc1wnRxGmBZ1TgN4K8AJ3PJP8tv?=
 =?us-ascii?Q?m7BmSY9PsO3AQdKz29+ivrlFwi2DDsuwVE/qPaJKfXMi9/D7tE8kwozbBb0X?=
 =?us-ascii?Q?77Px3sHWq3ZeBO6rkf4KlrKzIFUflNiGDlh9caS+w7InZRiIxKDfWv15bfY6?=
 =?us-ascii?Q?lR/KCboARTGeNH6XKimn66LxsBurDeAVqtF+w6VGoRcm3+axFIc75sMKqnuT?=
 =?us-ascii?Q?/2OllI4sEexo+H1vEppPZgjx6UvgVlSdHF0Exk+ux8s5KomUTji3h6GO7drV?=
 =?us-ascii?Q?MnDp/3nP2Xx8iR0lUdy+yzM4kS/MXiSKXlgpEPsc9jYnD0UliFU2mVOWZ9oB?=
 =?us-ascii?Q?ykE1jm2RK6jRN/WOiBn6JCIgoGOBINtGJ3lmSpy2SWMGoihSa1fHGxueulj4?=
 =?us-ascii?Q?B6d2lmC5UpZWM0A7iEoGy7PYMqA3AQvf2wGW5VEGTJf7pcvbyeWTtgPy8QGb?=
 =?us-ascii?Q?ZcgUTca3SKtt8l42vnyv/YB5BedbCM33tzY02hRtpvu3ESEPsCuxZNz49DQN?=
 =?us-ascii?Q?X53mpr7lV98VgZMoNrySJ9TxaJUa+C/gn1y1DJPbU4jMIJzFCRMEq3hRjCu6?=
 =?us-ascii?Q?Vz2mZdQ9V8nnlJ5NTSTd/cX1YgY839pVopWs31eYv57rtS7PhYMyjPaRgi8A?=
 =?us-ascii?Q?EzHitDb9XfxQ5Yk54QQDgwad+p+tB+1iGyWGDoYHrHnoGFv2e4HD2TyYr7I6?=
 =?us-ascii?Q?am8UOunNRPYbv8sNDE2nR5dg6rUIkKTVjfjrT7ArW3EJG0QYvM0eVpBWZ/p3?=
 =?us-ascii?Q?8P3mWba7VbuNLB3SaSbi/zfPedwNQn9w0enhxQx9GCe6bJa6VFtbzB20kzrk?=
 =?us-ascii?Q?eyZ8jd7kH+gEyxKk96oI9vTunz7fbti8V2PR4nayjcn0f2+wrlxCCxNtICRc?=
 =?us-ascii?Q?T9K/qZhg9uSPMs37fp8Ebf5Y05Zzzm6x2xN9vzfTR4eqY9qbT57J9SnP7/a9?=
 =?us-ascii?Q?dmzCNmACs59dkMGuUBB8+zMkksypDPWoFuT+rEtMqbwqwF502zHqyWvqNPPL?=
 =?us-ascii?Q?ufBGp5tnMlylgh8XJDAi1c+JqcXMfZGDES7uCLqlWFi1xYiAr/W6VS9HHXtK?=
 =?us-ascii?Q?XG3PzA3cvaiCTgsPyAGmbuwUyc6+kDqRNVJFB2bfqWPlLyMFyeezaaMJGqLL?=
 =?us-ascii?Q?ApUGccOoWIWlVIUgAX1HmXWmGYHY1MRcq/vRkFZug0uoRWTOgJMDabr1c75j?=
 =?us-ascii?Q?DQSnVyhZfzCErtnJ0593lfM1EO0cRiKVo60X9hCjeGzaip/BhM8mZe9sL+tQ?=
 =?us-ascii?Q?XioIdrYOCNuIcfBQPWUhFdnqhPD3EVzu82caU7ts9gec8Dc1h1NRVQAX1dVj?=
 =?us-ascii?Q?+AWxMFP+/ZDn3J89iRiau3af3u3QCEOEFMjSiNp0gKZIZh8RibtMJRM97uGl?=
X-MS-Exchange-AntiSpam-MessageData-1: CRCaCrrBeZewug==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 811e0896-5949-4454-992d-08df5f549991
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:21:46.9164
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AJDkdiP4NJj/pku5w4UqvfZfXDgjMzYVnyowpq6Dq94upWuAhM8HpgTIAicQ0SCrICQ7G1wFwHJ6NX7UV4OufQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB7953
X-purgate-ID: tlsNG-bad1c0/1797852116-FD06B034-6DCE6619/0/0
X-purgate-type: clean
X-purgate-size: 4570
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update the ACPI SRAT definitions in the Xen headers to conform
to ACPI 6.6.
This is required to get the proximity domain information from
the SRAT GICC Affinity structure for NUMA support on Xen on ARM.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
Origin: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git e62f8227851d
Origin: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git aa475a59fff1
Origin: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git 2dab2b68d25c
Origin: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git 8a8332f9f812
Origin: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git 25eea70724b4
Origin: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git fe1c408d5060
Origin: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git e19481071d0a
Origin: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git 146b5e78b3ea
---
Changes in v4:
- Support passing NUMA information to Xen when booting via ACPI as well.

 xen/include/acpi/actbl1.h | 73 +++++++++++++++++++++++++++++++++++++--
 1 file changed, 70 insertions(+), 3 deletions(-)

diff --git a/xen/include/acpi/actbl1.h b/xen/include/acpi/actbl1.h
index 923641fc9e..612fa16fca 100644
--- a/xen/include/acpi/actbl1.h
+++ b/xen/include/acpi/actbl1.h
@@ -950,11 +950,16 @@ enum acpi_srat_type {
 	ACPI_SRAT_TYPE_CPU_AFFINITY = 0,
 	ACPI_SRAT_TYPE_MEMORY_AFFINITY = 1,
 	ACPI_SRAT_TYPE_X2APIC_CPU_AFFINITY = 2,
-	ACPI_SRAT_TYPE_RESERVED = 3	/* 3 and greater are reserved */
+	ACPI_SRAT_TYPE_GICC_AFFINITY = 3,
+	ACPI_SRAT_TYPE_GIC_ITS_AFFINITY = 4,	/* ACPI 6.2 */
+	ACPI_SRAT_TYPE_GENERIC_AFFINITY = 5,	/* ACPI 6.3 */
+	ACPI_SRAT_TYPE_GENERIC_PORT_AFFINITY = 6,	/* ACPI 6.4 */
+	ACPI_SRAT_TYPE_RINTC_AFFINITY = 7,	/* ACPI 6.6 */
+	ACPI_SRAT_TYPE_RESERVED = 8	/* 8 and greater are reserved */
 };
 
 /*
- * SRAT Sub-tables, correspond to Type in struct acpi_subtable_header
+ * SRAT Subtables, correspond to Type in struct acpi_subtable_header
  */
 
 /* 0: Processor Local APIC/SAPIC Affinity */
@@ -966,7 +971,7 @@ struct acpi_srat_cpu_affinity {
 	u32 flags;
 	u8 local_sapic_eid;
 	u8 proximity_domain_hi[3];
-	u32 reserved;		/* Reserved, must be zero */
+	u32 clock_domain;
 };
 
 /* Flags */
@@ -991,6 +996,7 @@ struct acpi_srat_mem_affinity {
 #define ACPI_SRAT_MEM_ENABLED       (1)	/* 00: Use affinity structure */
 #define ACPI_SRAT_MEM_HOT_PLUGGABLE (1<<1)	/* 01: Memory region is hot pluggable */
 #define ACPI_SRAT_MEM_NON_VOLATILE  (1<<2)	/* 02: Memory region is non-volatile */
+#define ACPI_SRAT_MEM_SPEC_PURPOSE  (1<<3)	/* 03: Memory is intended for specific-purpose usage */
 
 /* 2: Processor Local X2_APIC Affinity (ACPI 4.0) */
 
@@ -1008,6 +1014,67 @@ struct acpi_srat_x2apic_cpu_affinity {
 
 #define ACPI_SRAT_CPU_ENABLED       (1)	/* 00: Use affinity structure */
 
+/* 3: GICC Affinity (ACPI 5.1) */
+
+struct acpi_srat_gicc_affinity {
+	struct acpi_subtable_header header;
+	u32 proximity_domain;
+	u32 acpi_processor_uid;
+	u32 flags;
+	u32 clock_domain;
+};
+
+/* Flags for struct acpi_srat_gicc_affinity */
+
+#define ACPI_SRAT_GICC_ENABLED     (1)	/* 00: Use affinity structure */
+
+/* 4: GIC ITS Affinity (ACPI 6.2) */
+
+struct acpi_srat_gic_its_affinity {
+	struct acpi_subtable_header header;
+	u32 proximity_domain;
+	u16 reserved;
+	u32 its_id;
+};
+
+/*
+ * Common structure for SRAT subtable types:
+ * 5: ACPI_SRAT_TYPE_GENERIC_AFFINITY
+ * 6: ACPI_SRAT_TYPE_GENERIC_PORT_AFFINITY
+ */
+
+#define ACPI_SRAT_DEVICE_HANDLE_SIZE	16
+
+struct acpi_srat_generic_affinity {
+	struct acpi_subtable_header header;
+	u8 reserved;
+	u8 device_handle_type;
+	u32 proximity_domain;
+	u8 device_handle[ACPI_SRAT_DEVICE_HANDLE_SIZE];
+	u32 flags;
+	u32 reserved1;
+};
+
+/* Flags for struct acpi_srat_generic_affinity */
+
+#define ACPI_SRAT_GENERIC_AFFINITY_ENABLED     (1)	/* 00: Use affinity structure */
+#define ACPI_SRAT_ARCHITECTURAL_TRANSACTIONS   (1<<1)	/* ACPI 6.4 */
+
+/* 7: RINTC Affinity Structure(ACPI 6.6) */
+
+struct acpi_srat_rintc_affinity {
+	struct acpi_subtable_header header;
+	u16 reserved;
+	u32 proximity_domain;
+	u32 acpi_processor_uid;
+	u32 flags;
+	u32 clock_domain;
+};
+
+/* Flags for struct acpi_srat_rintc_affinity */
+
+#define ACPI_SRAT_RINTC_ENABLED     (1)	/* 00: Use affinity structure */
+
 /* Reset to default packing */
 
 #pragma pack()
-- 
2.43.0


