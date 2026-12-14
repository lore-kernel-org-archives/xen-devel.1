Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C849C606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 07:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=MIcQpKAn
Received: from list by lists.xenproject.org with outflank-mailman.1529558.1712332 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd0e8-0007CE-T9; Mon, 14 Dec 2026 07:38:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529558.1712332; Mon, 14 Dec 2026 07:38:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd0e8-0007C7-OG; Mon, 14 Dec 2026 07:38:56 +0000
Received: by outflank-mailman (input) for mailman id 1529558;
 Mon, 14 Dec 2026 07:38:54 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <nishimura@valinux.co.jp>) id 1xd0e5-0007C1-QV
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 07:38:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd0e5-00AL01-7H
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 08:38:53 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <nishimura@valinux.co.jp>)
 id 6b1f9d01-2eae-0a2a0a5409dd-0a2a450bea06-38
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 08:38:52 +0100
Received: from [52.101.125.73]
 (helo=TYVP286CU001.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <nishimura@valinux.co.jp>)
 id 6b1f9d09-b7e8-0a2a450b0019-34657d49c530-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 08:38:51 +0100
Received: from TYCP286MB2019.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:15b::9)
 by OSCP286MB5300.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:34c::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Mon, 14 Dec
 2026 07:38:44 +0000
Received: from TYCP286MB2019.JPNP286.PROD.OUTLOOK.COM
 ([fe80::1150:c5cb:d781:8147]) by TYCP286MB2019.JPNP286.PROD.OUTLOOK.COM
 ([fe80::1150:c5cb:d781:8147%5]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 07:38:44 +0000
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
 b=RTp3JunmMqgwwVv3EOT8ROXr7/Pi/RiTR3bM9PtuUkI8cVkc91nloOMZ00oQqG9bZ89WxnU99Ucw8LF6t7K2b2Z4eYopYYZJ3hH3hxruGHwIrd6cg8dwkKy59fFjMt0QeHx155lIIuCUmQtPn/0ojsZ75jgPu1lPCWWjB+6CbG0Dtxg9Sfbs0Ve5RZMUZY5K9fJLa/9ve2SuQ9HbERUJ5hcH7GzgL0Ch+JRPSGSvN1Htt7fWC1BimZCaiXX8PJfERFwdtUjrB7BTBkQIv2fpgyGQP9WdCf68DmLo9CxOmsjGsuLPa2qaXtsfVViavBIFjE/6q+0mPYMXlXyKiurEDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ucQNeoYz/4yomj2aljcBgMxwnZeLK3HAnj5IzeDACR0=;
 b=Wrv/gLXzzltt9aDGAfxm3y1Z6ZN44E2Y8IVa8Dppnp3gUKJd9F1QVCgxby5IjgddASjdi0Kfzg2D+XBLBkcbzC1RASmtmjLyRIeHcoyfn2PeXFa0XIFzYl8sCwuNexZuF8RfJnMrsq86P8SCS+SEmE/lRo8bgmtLEqIEFiaiT+8uyZEQzmAtlB/UeQ8C+nk2QUpoZ4XatXWmJ82pF1omYanmtZiM+pFiWzDJUCj4SZTICFjfAsMsdtYX0UrN2gv9sc1gQYbsPp7PpSdomUl0CrO61ewXM9l7fh6OYrh3F77hr8DE6WyMVOCnGu9TIitn8jR0FssL+dQIXEWN6yw3Yg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ucQNeoYz/4yomj2aljcBgMxwnZeLK3HAnj5IzeDACR0=;
 b=MIcQpKAnOgxi3lSGbBgFtZIvGMgFEuiEW+jNMnypjae+6WImV5QaBPDh93iDZVTVOUrSIBV57wSTfdcqixgNOw9p353UOC7hLmkaXK5fNTSf0vqfiphSjNyCGP/Ybu5xg9Kgg2jJwm6ymGO92J/8+34kpBzeb0Pvz/8UMRNeSBM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Daisuke Nishimura <nishimura@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: Daisuke Nishimura <nishimura@valinux.co.jp>,
	Leonid Komarianskyi <leonid_komarianskyi@epam.com>,
	Volodymyr Babchuk <volodymyr_babchuk@epam.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH v2] xen/arm: Set MDCR_EL2.HPMN for domains with vPMU enabled
Date: Mon, 14 Dec 2026 16:38:29 +0900
Message-ID: <20261214073829.2760644-1-nishimura@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214150030.000023eb@valinux.co.jp>
References: <20261214150030.000023eb@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0192.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:382::18) To TYCP286MB2019.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:15b::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TYCP286MB2019:EE_|OSCP286MB5300:EE_
X-MS-Office365-Filtering-Correlation-Id: 4007c4bd-c23d-40dd-7175-08df59b54824
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|10070799003|6133799003|261022105027099003|261021121427099003|261026121527099003|261026140227099003|18002099003|22082099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	25alxt2wJrTRCXXB8uRcZq8bxDPi3TuwzVAw6py0YkOwPJ50Undyyhr0jr+VHELHZWIYnm+aSUXbV2fj3vzOuLkHZiWC5qAIcdMoRDeDn6Az0xkf3r34j1783Qg2s8Iumfo1LO6SpHpK/4ZtQ+n/0+kQpiLMqXsiIWNPeQPiXZd7XBkv+KWaYFFDUXyOb6oHCHX+suNXZxjbHJP33FFBh+1UUUieVykLMHQDiH/EIZ90ngkwZZ/Ps2FsJIc8ZXmWCOLcXK6JInYYNH0f+hVLMEmzg9Xsb8OXgQzGeVwT6neOf+J/zjR6dPQpcY1R9r0dPP7D9LAKVtnvcOpUyUpqhu068IbMw2ddErb/3ZLnQhLI8PHQbKzutp1IQAWftJuB0RD4t0g/myGAxZnzv5UfYKPuJvTSXVGHcz3pVw9ooB1aoLvxOkIzV+Lui3P+cn1Hay3Jp0o04FA/RH5eNDKmFfg8NPi+zFHNt/rpaINzn9K506lKX1FRd0nDz/gzwaQacrAKrKiJmsIa2x/c52KGR637srP3BnBeAZGTTbmyKrsDzz9RLx4raeMHAgOrfw/AmQZiZXnSwb/uC/fiFyXHzoUk5Bqaq3ln7oeHVJBbM+N8zzhCkZpNftyJukED3Be7bp9aoKDP7d9BoTQQDeM5tKgNWLdxMU5fjfDKSWCa8Wk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYCP286MB2019.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(10070799003)(6133799003)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(18002099003)(22082099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tfSytVdbeN6Gf+HgBWPSjs+xy7KW4HeC1ce1z+PYJJGjYdGLu5m6EYhkhZpz?=
 =?us-ascii?Q?HZvXSXbNEvL1NztaL6huKaBv6WPwYoTxkCK1JPsY9NH4bPbZZqaSKpGq+7QN?=
 =?us-ascii?Q?C65LtQ6PYvPWXgWHu9BC19Lu4KUL7JuYETm4XvCJ4ZgDqb5c0EEfhpSI3eKC?=
 =?us-ascii?Q?BdHR/N0evRWlf0oCofaB0312iAE6OWQvjQVXxx3LO2+jmd1eODO/50J+K8bt?=
 =?us-ascii?Q?xM0BrSTg5UBa/VYEIsNNyNZZwSJzGXMpZKjarV8BSsu3R0UxBiYs0bXlmEjW?=
 =?us-ascii?Q?dtlKNegP/ib4dQ2+biEUwOkfL6fRQsP9Ut7dKX5lJrI3AFuZ0KHrixw7CzDr?=
 =?us-ascii?Q?JioYztCvB9p+HlM7eWyaLzv8gNEk+6hKyn64dJJ2PXX4pPVK1BUveR1FnsHL?=
 =?us-ascii?Q?8SbBv8mGvUEAo6tA0cLTPHbtYjkqgz3B2/ivMcPrRSX6BO5mjR7+RNV0snAt?=
 =?us-ascii?Q?Ikzpst5ZvFh8Ratbyan+lJD8qMDzGIpUedTh1Vvcwwz9m8Jpezw5Ceh28MLZ?=
 =?us-ascii?Q?D4GfQKq+8LzlTVN9SprMvDF/ljGKO1wyL79MYmHoXx1Ci574E3MMLX1tnJsJ?=
 =?us-ascii?Q?/qigMKThhUiTYuDqb80yZNU2X6AfdGxmK340LIhexJBgbGg72wOFaw+xE06i?=
 =?us-ascii?Q?hfyVk90/ODFQee5tge9Y4H95mcPM7YbOkKjaaJrO1qbsfScESVWQ3iqpN13u?=
 =?us-ascii?Q?k4pK0NVUkq6X0GGNtXTzP3vkV05PyqJAxFa73NIWtIGQ1BS+JbLI1uvNaplm?=
 =?us-ascii?Q?QvfbWXe6ULRCiKVUlEkoKT79cA3TmFBFZkDF0xUwUM+AnqiSJr3AiEMjVsLG?=
 =?us-ascii?Q?bMLuqPpqHrtB/hfaKbx+/fguvq3GqoLcIlzb6O32iGXY1CpFyFkaB8rYKNOK?=
 =?us-ascii?Q?GBLIrJdeAxHx+Ny5BOIfza6xVtGsA1umJt7dzDLvma6TepZvdZzmcf44Xxep?=
 =?us-ascii?Q?i+lorDKGGUvY3wBshwjS9POHDeGWkwAQ4sql3Y3dFJWsJTPmBVY5fby5uAnM?=
 =?us-ascii?Q?WJo1zoE/YH2gZCdv4w8LYrF7DJzu1MuAsIfJCmfyhAQsKK3WoOufepOksGNb?=
 =?us-ascii?Q?hLcqQ3I+TRP3cDR2PQD85MDd70O5IfBMASqClb3af/8ibQFoo8TYiyyB+fHk?=
 =?us-ascii?Q?csrol0BiUy+rCXfg4TZ+8Xny7Ir+Yc1dLZqm65b80zAvLSP3G8cNssBIzHaj?=
 =?us-ascii?Q?3g7neUlXZ8WhqnAxOhCATTIWo7xlMLQ6zgyh7SMLvT+GRFJZMukDdpWxjDQy?=
 =?us-ascii?Q?07yAgZh2j+KSxFzRpAAycjpy3TAauBbnkdVPNIJ49xkaKriYlXhVA/iak6mu?=
 =?us-ascii?Q?zs9QVElzXtpd9jJv3MZAt+IufoJrYWDfrFGrZJSqFAG8mcEy3HTSK2mlcM29?=
 =?us-ascii?Q?VBl+3yM5p4rl9AoVysG6qa0WmfpSLNuQUX6f5BywVWkTCrrN8GcWJfEB6B9m?=
 =?us-ascii?Q?ZFE+yEztTkd+0aBpE3oHf87+hXd1CWyA3o4Rvf5JoQi8stEkOwN7qh5zwY0C?=
 =?us-ascii?Q?ynHRrjJlkl5vjiayFaLINnXbdVyYp/H3pon+i60Jw+hABjpw/zMgzORCYrmP?=
 =?us-ascii?Q?b/bbQcK+NJrd+z6JDci9FeOr9kGHzHeJE8XGNnBFUysfU67rjZ0sMSCz2TNs?=
 =?us-ascii?Q?48LktlYE7g2HThFWH+Uvawt5KQ+xHuVs1fe1Ut/vdFhqRlzfpCulKg15KsEV?=
 =?us-ascii?Q?851i2LI0RuAKyJSka9UMz63tfZagTOf+Y8saYpnzHBUS+Vj9jHpISSuo0Q72?=
 =?us-ascii?Q?w05JMt6/IuRIpxY6WEaGLRPA9/X91dkXoeSOySkzVJ1pSYIZxqxotPfe1/pb?=
X-MS-Exchange-AntiSpam-MessageData-1: Q/T5K2GRwtiZ/Q==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 4007c4bd-c23d-40dd-7175-08df59b54824
X-MS-Exchange-CrossTenant-AuthSource: TYCP286MB2019.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 07:38:44.5173
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qiffi/kKyB1TPMwxOrhacQ6IVlh01UUe/vVSRW2cP1Jr1Iwn2IFp1wTiN96HfL3y/DnxfBLo40dM1CddQkpo/Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCP286MB5300
X-purgate-ID: tlsNG-42698a/1797233932-19EC69EA-ADE43602/0/0
X-purgate-type: clean
X-purgate-size: 4286
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Leonid Komarianskyi <leonid_komarianskyi@epam.com>

According to arm documentation
"When EL2 is implemented and enabled for the current
 Security state, reads of this field from EL1
 and EL0 return the value of MDCR_EL2.HPMN."

This field is PMCR_EL0.N.

To be able to use PMU counters from guest domain, the
counters should be read from pmcr_el0 register and saved
to mdcr_el2.

Fixes: dbb948110a0e ("xen: Expose the PMU to the guests")
Signed-off-by: Leonid Komarianskyi <leonid_komarianskyi@epam.com>
Signed-off-by: Volodymyr Babchuk <volodymyr_babchuk@epam.com>
Suggested-by: Stefano Stabellini <sstabellini@kernel.org>
Signed-off-by: Daisuke Nishimura <nishimura@valinux.co.jp>
---
(cherry picked from commit 8711910a8f xen-troops, originally)
changes in v2:
- Simplified to read PMCR_EL0.N once on the boot CPU and drop the
  per-CPU minimum tracking, as suggested by Stefano. This also avoids
  PMCR_EL0 accesses on CPUs without PMU.
- Renamed to name MDCR_EL2.HPMN explicitly; added Fixes: tag.
---
 xen/arch/arm/domain.c                 | 2 ++
 xen/arch/arm/include/asm/cpregs.h     | 1 +
 xen/arch/arm/include/asm/cpufeature.h | 3 +++
 xen/arch/arm/include/asm/processor.h  | 4 ++++
 xen/arch/arm/setup.c                  | 5 +++++
 5 files changed, 15 insertions(+)

diff --git a/xen/arch/arm/domain.c b/xen/arch/arm/domain.c
index 4c34f616e9..589dd48002 100644
--- a/xen/arch/arm/domain.c
+++ b/xen/arch/arm/domain.c
@@ -503,6 +503,8 @@ int arch_vcpu_create(struct vcpu *v)
     v->arch.mdcr_el2 = HDCR_TDRA | HDCR_TDOSA | HDCR_TDA;
     if ( !is_vpmu_domain(v->domain) )
         v->arch.mdcr_el2 |= HDCR_TPM | HDCR_TPMCR;
+    else
+        v->arch.mdcr_el2 |= pmu_num_cntrs; /* MDCR_EL2.HPMN, bits [4:0] */
 
     if ( (rc = vcpu_vgic_init(v)) != 0 )
         goto fail;
diff --git a/xen/arch/arm/include/asm/cpregs.h b/xen/arch/arm/include/asm/cpregs.h
index 7e559253d7..0c534be5bc 100644
--- a/xen/arch/arm/include/asm/cpregs.h
+++ b/xen/arch/arm/include/asm/cpregs.h
@@ -480,6 +480,7 @@
 #define MIDR_EL1                MIDR
 #define MPIDR_EL1               MPIDR
 #define PAR_EL1                 PAR
+#define PMCR_EL0                PMCR
 #define SCTLR_EL1               SCTLR
 #define SCTLR_EL2               HSCTLR
 #define TCR_EL1                 TTBCR
diff --git a/xen/arch/arm/include/asm/cpufeature.h b/xen/arch/arm/include/asm/cpufeature.h
index 1c5c6e022b..3fa535a8d0 100644
--- a/xen/arch/arm/include/asm/cpufeature.h
+++ b/xen/arch/arm/include/asm/cpufeature.h
@@ -466,6 +466,9 @@ struct cpuinfo_arm {
 
 extern struct cpuinfo_arm system_cpuinfo;
 
+/* Number of PMU event counters (PMCR_EL0.N) of the boot CPU. */
+extern unsigned int pmu_num_cntrs;
+
 extern void identify_cpu(struct cpuinfo_arm *c);
 
 #ifdef CONFIG_ARM_64
diff --git a/xen/arch/arm/include/asm/processor.h b/xen/arch/arm/include/asm/processor.h
index fe4125cd75..e5582f6678 100644
--- a/xen/arch/arm/include/asm/processor.h
+++ b/xen/arch/arm/include/asm/processor.h
@@ -446,6 +446,10 @@
 #define HDCR_TPM        (_AC(1,U)<<6)           /* Trap Performance Monitors accesses */
 #define HDCR_TPMCR      (_AC(1,U)<<5)           /* Trap PMCR accesses */
 
+/* PMCR_EL0/PMCR Number of event counters field, bits [15:11] */
+#define PMCR_N_SHIFT    11
+#define PMCR_N_MASK     0x1F
+
 #define HSR_EC_SHIFT                26
 
 #define HSR_EC_UNKNOWN              0x00
diff --git a/xen/arch/arm/setup.c b/xen/arch/arm/setup.c
index c1aa06bd31..318bbbabd6 100644
--- a/xen/arch/arm/setup.c
+++ b/xen/arch/arm/setup.c
@@ -59,6 +59,9 @@
  */
 struct cpuinfo_arm __read_mostly system_cpuinfo;
 
+/* Number of PMU event counters (PMCR_EL0.N) of the boot CPU. */
+unsigned int __ro_after_init pmu_num_cntrs;
+
 #ifdef CONFIG_ACPI
 bool __read_mostly acpi_disabled;
 #endif
@@ -435,6 +438,8 @@ void asmlinkage __init noreturn start_xen(unsigned long fdt_paddr)
 
     /* This should be done in a vpmu driver but we do not have one yet. */
     vpmu_is_available = cpu_has_pmu;
+    if ( vpmu_is_available )
+        pmu_num_cntrs = (READ_SYSREG(PMCR_EL0) >> PMCR_N_SHIFT) & PMCR_N_MASK;
 
     /*
      * The IOMMU subsystem must be initialized before P2M as we need
-- 
2.43.0


