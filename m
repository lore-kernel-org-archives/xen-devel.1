Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1312606A32C
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 18:26:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=h+bmgTGN
Received: from list by lists.xenproject.org with outflank-mailman.1510918.1703479 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYp1o-0002Ii-JO; Wed, 02 Dec 2026 18:26:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510918.1703479; Wed, 02 Dec 2026 18:26:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYp1o-0002Ib-FD; Wed, 02 Dec 2026 18:26:04 +0000
Received: by outflank-mailman (input) for mailman id 1510918;
 Wed, 02 Dec 2026 18:26:02 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <kevin.lampis@citrix.com>) id 1xYp1m-0002Gi-KI
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 18:26:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYp1m-001QNU-07
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 19:26:02 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <kevin.lampis@citrix.com>)
 id 6b1062b7-bab6-0a2a0a5309dd-0a2a450bd2b8-2
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 19:26:01 +0100
Received: from [40.93.194.62]
 (helo=SN4PR0501CU005.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <kevin.lampis@citrix.com>)
 id 6b1062b8-b7e8-0a2a450b0019-285dc23e4219-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 19:26:01 +0100
Received: from BY1PR03MB7996.namprd03.prod.outlook.com (2603:10b6:a03:5b2::8)
 by IA3PR03MB7547.namprd03.prod.outlook.com (2603:10b6:208:507::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 18:25:59 +0000
Received: from BY1PR03MB7996.namprd03.prod.outlook.com
 ([fe80::5068:e1b5:b478:8d07]) by BY1PR03MB7996.namprd03.prod.outlook.com
 ([fe80::5068:e1b5:b478:8d07%3]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 18:25:59 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=citrix.com header.i="@citrix.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mibw+jmXOwBHL6tGAfMn2J3rQLzqSPAF8DFtfBgh+Dx6CpqTr5rjFbTmf7VpPPYZRySxgxcsGrmrfpK3Tho8gegc48gB4cRJFFRez+S7AGQc9csDCaH7Q2Cmz1A6Iz6pZ9lrJoRYklWij2JpvTb9kebk6r69Zysw6rqILMdU4odc8gt28kDN/3U+q223k0wCYoZvAXUCz8N2TtTSJTyiWQz//Sr7vJEWAil8fM/t2UzEXKUBgGKp8/oKrWyOgdkSip8P+tTnMsrETBvjJkWX4n65fIsbw/vwgT2PEe4GJDe9HD0lCeqh21lUXMd6q8SXqpBcEAhTMHJrRzDwsWM7ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PVdRQOPdTl0O5ZFndIqN/t6K06o4iaGYC1dajwK6ObU=;
 b=rbhKr/ntyVH2J6EtvdkfYyZXwEvCUZSt1zcbm/KWsNhjVNflyiSJycVw44yaf3hyVK53c1YEfR3SVOBT6xWn7UrcqGnIqVbADlnGKu4YwkLfj6YxdmD028NVMyrQRpUDwLRqTxGvVEtK9SdNIAolXHJ7PecVfQuHH1ZTXY5x5spKYTioyERj38EcKhBb2HmFMBu74YOt5MpkkGSCUjJMJfxh1+rxxYiaaS93xGWfuCxa1uXo3egAVy9ZWqd3T7Jw54M1ulq7LAUadaIxQRbwtuvT3hWbANLh29fsiVDJq854tbr2z3KYCPIpRUzaG0wi7DhiT0Tgus4f6oyw5NsojA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PVdRQOPdTl0O5ZFndIqN/t6K06o4iaGYC1dajwK6ObU=;
 b=h+bmgTGNjgorJbsYeB7oY+aq67BE2f/xYJuvJ2HcHnwahQuwxLgZIbXGmtUUxmt+AOhwfff6cT6olBwEE/VC24Y6hBNgZ4smlqi9I3XcowuH1bxWBIprJsr7p9MKgi4N9Q1QHXGcVzREAj9wDoE8N5GEacHc2h4gf1uOM6EJ/xk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Kevin Lampis <kevin.lampis@citrix.com>
To: xen-devel@lists.xenproject.org
Cc: jbeulich@suse.com,
	andrew.cooper3@citrix.com,
	roger@xenproject.org,
	teddy.astie@vates.tech,
	Kevin Lampis <kevin.lampis@citrix.com>,
	jgross@suse.com
Subject: [PATCH Linux v7 3/4] xen: Add new Xen pv-op pte_get_and_clear
Date: Wed,  2 Dec 2026 18:25:35 +0000
Message-ID: <20261202182536.2452477-4-kevin.lampis@citrix.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261202182536.2452477-1-kevin.lampis@citrix.com>
References: <20261202182536.2452477-1-kevin.lampis@citrix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P265CA0110.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2c3::14) To BY1PR03MB7996.namprd03.prod.outlook.com
 (2603:10b6:a03:5b2::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PR03MB7996:EE_|IA3PR03MB7547:EE_
X-MS-Office365-Filtering-Correlation-Id: 33e2fb37-2ef3-4022-368e-08df50a1b636
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|22082099003|261009223027099003|18002099003|6133799003|56012099006|10067099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261022105027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	DvJWw3ZZvZJDTN+wTjQ9Yh3ndoos/R8562Dk9pFjPilyrkwUHwrM8/ndCyKYZNsqh6sXxBMbz0/7AhTJJDWfI7ljYmtRUzKG98GLJanuLqKrcmQXkVNWGPEj/TwlbOwgM+7mhUr5jZwY+FNf16ebNUbarUrCkIZh9NdgtSt9mZXHaMmd684LDebkJUGuzrhG4kuGNIj6B8yi4+KczGFPXGeEHYB6FeoaemyMFWJBO/fG968lgPPoxb48e0OJpSjCt4sn3IN6PQhZdPb8BNKnNA6NnjH2bFEQsjBpawR/fpkeDLR2+mg7n9E6CR8i5huKWGFdzYqAtt76g8aGy+dumoZ3PitDmnJWpOVcv7uG14+silwwHDb3kSZKhNENbiu1OeKz94IwSzUpg3iE0zu9cIRLTzFNqvWbSmCfLF56HUHYpbCWLKEcFiMd5ADPTlDxCEFJXUQUdnpX/j1LwoAuqFXzFPzjQzTpFiKGxnSQ6TtOn0XApBrt8Gs+qoD7uFu9TPHeD64a35ntSrhaFJchT2UlD8hj4Lf68WQNbSpFJM4JTI+E08xPnet/tsb09nIVNzWttPndYjL0Tw/UucVeeHkqOOTdO9uGOLBUyxmFzBH+h6K6oKgAlTa7GBUve9eFj6hyY7siJXciskglZZB2NtpMIadwPT1SIFF634ZT6Fw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BY1PR03MB7996.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(22082099003)(261009223027099003)(18002099003)(6133799003)(56012099006)(10067099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?2BSlhbLeh7ag74REItvhMQ8BlTJ4KUla1cUDHW4xFeoF29Wt+d5hySqequzw?=
 =?us-ascii?Q?i1QUeFZ3RgD55CwgRwuHlRsKAgqpc/NfggSvEFc+DQ7GQMg0YgX3mhKLkDaj?=
 =?us-ascii?Q?7R7OfsF2zc5yGzDllGKSMqkt9t4sJBqWyC6/6RW9dpNb/QzaAVk6+blN1KKF?=
 =?us-ascii?Q?vB8cDba54R8XgQdTKy74nyMAL9yqSvAJu8qTS3wRbpw+M6bj+OiERo6jpJ81?=
 =?us-ascii?Q?QtjuJiDQ1vvBdwI6fVSAL06Vp4MXfTwmbPTfz+RTEtyeiQmFgrKVpL+9T6DW?=
 =?us-ascii?Q?1O6qPuxTKLpWQj7BDOqe6Mi2PHltTicYQnplvg1+NsQjH08NUC8zil2SEyHD?=
 =?us-ascii?Q?Hk6hYq3p99Es2jAiRRdzGPUava2bk758p+A2hEuAHHPe+W1EnyZFzSgNdiNU?=
 =?us-ascii?Q?R2WJpLXLCrD3FlU/kiQh9YjgqCdSgIBGl4IRlGKWks/Ed+y+qWKXy/fra/gS?=
 =?us-ascii?Q?9ArXj5seUGa9dR61Ltcr/sDZLe2tc4fY3lzEyLLLplqHgffnBOibfNsjhx+M?=
 =?us-ascii?Q?Q5oC2cHBvk3DGjrOUnf2gQXmSPA3o3I8t6WmafYUw39I5F5XoWcBQNu+6idI?=
 =?us-ascii?Q?9zfRgFcBIn3ReuzZ1YF0O83ZrO4Ct07ZjRWOLvcIWv7qthQO641nuzMpzZnV?=
 =?us-ascii?Q?yciFNBXuwszIj2C7vvlmvj3/vgb8zzQ2seunIvjuCPHFYrMLupKer8ZCzXcM?=
 =?us-ascii?Q?fKGmVzAytJFXn5BEdMi6yQpsCfRREhH/OF7x+cmQKuEfSbZVoBRkV5Yny5uV?=
 =?us-ascii?Q?csJpt05K6qWBr9x/c1y6YwbLLpWV2wMEco4C0Rb9jd8U2mX5reHgXZt5vSBb?=
 =?us-ascii?Q?ipYstvZEXFmHt4/3NpYv1DzgbuPuV4FX8iDCQBIbY3Dpts6L9ypyUSeXCmoH?=
 =?us-ascii?Q?2PFR+b3DRXpYT0YjRPVhtWPXw8vkAFbJz7pUe6dFmpo05Sqh6NGpUaaYKhwC?=
 =?us-ascii?Q?2D4bLe3KgRPi3wH0EYDuXmySw75+KWKiPl5HPigMcHyeRMkz0N8F0Lx26P1y?=
 =?us-ascii?Q?qAboThvF6ezDWCKIusA9gr7ERo9ZzrHdo6/sLoNbT6Fdy6BvPLgFZ4HLWmcT?=
 =?us-ascii?Q?XmML0L9aVwar3uucsUTDItIUhVYNnLid72s0khNKMijKeMzkEJ6UwP3BrAGv?=
 =?us-ascii?Q?Vz1Wc/ljJBL6+gyW3bpf6Hw7lfXWmZhSBjsE7ZfA/BOF3A8k20cxHzm1ZZpt?=
 =?us-ascii?Q?cvGevlv1Lc4XG+NEhEkri0RM7lrlrSP/Xf8zYL9dFOm2ISmheGnHcgqCBW4V?=
 =?us-ascii?Q?d9///PIwAJei3gdDp034GClIFwuImzIyF+McM24yMxLNdSzw1avoMmFp49U+?=
 =?us-ascii?Q?2e6RZaFbe76BHtLkH/+Tejs/ScbD2mTybWXxw8Je5+3rfLdWEvtr7t3z76bD?=
 =?us-ascii?Q?371jrZ5IjsEax2XQdgErzfhbYxX/Wd8WFXXQLhXhAlarG88FzsZoB5lmtRww?=
 =?us-ascii?Q?+/rJe/8pwUs8NBlrOD+sdBAeIPO75/N44hyK/75735zsl50XM60FjVIQ4uUG?=
 =?us-ascii?Q?Wpko5oQ0ZCZ91qKCq9Iuqdm69fA9RaefpMzNBzMl4qjFXqc4nSbMYwBcKsma?=
 =?us-ascii?Q?8PbvjbBAzjxHbgfJbYOCduyCOj1Uq87Xq9VJXNRXA5j9WjkuaEJqZSNTPiD4?=
 =?us-ascii?Q?NwMshiXTPqxLXSxckPItrgeX+PPBOK7bqmdbM3FHxISX/i3ueL/VlZrEnibx?=
 =?us-ascii?Q?PmSjQ2e8IYV1Y+lZg9P1kwbSf/548temJwBdiaAS4hvHPpC0MmC+dK0cNKa6?=
 =?us-ascii?Q?3Ad5BCK4zg=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 33e2fb37-2ef3-4022-368e-08df50a1b636
X-MS-Exchange-CrossTenant-AuthSource: BY1PR03MB7996.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 18:25:59.0673
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NJJcBO/zHdvZDjHwJOilp09UdVkv3cfEb/ySvfcs915bbNGHP8DuYQwQUOr2Ez7B26aox0BzIOcpsKD8w7GU8A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR03MB7547
X-purgate-ID: tlsNG-42698a/1796235961-AAAD89EA-D67213FC/0/0
X-purgate-type: clean
X-purgate-size: 5690
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If Xen supports XENFEAT_mmu_pt_update_swap, use the new
MMU_PT_UPDATE_SWAP instead of native_ptep_get_and_clear(). This avoids
the pagetable write trapping for emulation.

Signed-off-by: Kevin Lampis <kevin.lampis@citrix.com>
Reviewed-by: Juergen Gross <jgross@suse.com>
---
Changes in v7:
- No changes

Changes in v6:
- No changes

Changes in v5:
- No changes

Changes in v4:
- Reword the commit message

Changes in v3:
- Add spacing to xen_pte_get_and_clear
- BUG_ON if hypercall fails
- Remove extra blank line
- Add documentation for MMU_PT_UPDATE_SWAP

Changes in v2:
- New patch
---
 arch/x86/include/asm/paravirt.h       |  5 +++++
 arch/x86/include/asm/paravirt_types.h |  1 +
 arch/x86/include/asm/pgtable.h        |  3 ++-
 arch/x86/kernel/paravirt.c            |  1 +
 arch/x86/xen/mmu_pv.c                 | 17 +++++++++++++++++
 include/xen/interface/features.h      |  2 ++
 include/xen/interface/xen.h           |  1 +
 7 files changed, 29 insertions(+), 1 deletion(-)

diff --git a/arch/x86/include/asm/paravirt.h b/arch/x86/include/asm/paravirt.h
index 0591aa38fd85..0a3a286c46f0 100644
--- a/arch/x86/include/asm/paravirt.h
+++ b/arch/x86/include/asm/paravirt.h
@@ -373,6 +373,11 @@ static inline void set_pmd(pmd_t *pmdp, pmd_t pmd)
 	PVOP_VCALL2(pv_ops, mmu.set_pmd, pmdp, native_pmd_val(pmd));
 }
 
+static inline pte_t pte_get_and_clear(pte_t *ptep)
+{
+	return (pte_t){PVOP_CALL1(pte_t, mmu.pte_get_and_clear, ptep)};
+}
+
 static inline pmd_t __pmd(pmdval_t val)
 {
 	return (pmd_t) { PVOP_ALT_CALLEE1(pmdval_t, pv_ops, mmu.make_pmd, val,
diff --git a/arch/x86/include/asm/paravirt_types.h b/arch/x86/include/asm/paravirt_types.h
index b4c4a23e77a1..1bd4c19450b5 100644
--- a/arch/x86/include/asm/paravirt_types.h
+++ b/arch/x86/include/asm/paravirt_types.h
@@ -135,6 +135,7 @@ struct pv_mmu_ops {
 	/* Pagetable manipulation functions */
 	void (*set_pte)(pte_t *ptep, pte_t pteval);
 	void (*set_pmd)(pmd_t *pmdp, pmd_t pmdval);
+	pte_t (*pte_get_and_clear)(pte_t *ptep);
 
 	pte_t (*ptep_modify_prot_start)(struct vm_area_struct *vma, unsigned long addr,
 					pte_t *ptep);
diff --git a/arch/x86/include/asm/pgtable.h b/arch/x86/include/asm/pgtable.h
index ac295ca6c92f..c2a7035b4848 100644
--- a/arch/x86/include/asm/pgtable.h
+++ b/arch/x86/include/asm/pgtable.h
@@ -58,6 +58,7 @@ extern pmdval_t early_pmd_flags;
 #include <asm/paravirt.h>
 #else  /* !CONFIG_PARAVIRT_XXL */
 #define set_pte(ptep, pte)		native_set_pte(ptep, pte)
+#define pte_get_and_clear(ptep)	native_ptep_get_and_clear(ptep)
 
 #define set_pte_atomic(ptep, pte)					\
 	native_set_pte_atomic(ptep, pte)
@@ -1243,7 +1244,7 @@ bool ptep_clear_flush_young(struct vm_area_struct *vma,
 static inline pte_t ptep_get_and_clear(struct mm_struct *mm, unsigned long addr,
 				       pte_t *ptep)
 {
-	pte_t pte = native_ptep_get_and_clear(ptep);
+	pte_t pte = pte_get_and_clear(ptep);
 	page_table_check_pte_clear(mm, addr, pte);
 	return pte;
 }
diff --git a/arch/x86/kernel/paravirt.c b/arch/x86/kernel/paravirt.c
index 00b59d774389..58ecd12b10ee 100644
--- a/arch/x86/kernel/paravirt.c
+++ b/arch/x86/kernel/paravirt.c
@@ -178,6 +178,7 @@ struct paravirt_patch_template pv_ops = {
 
 	.mmu.set_pte		= native_set_pte,
 	.mmu.set_pmd		= native_set_pmd,
+	.mmu.pte_get_and_clear	= native_ptep_get_and_clear,
 
 	.mmu.ptep_modify_prot_start	= __ptep_modify_prot_start,
 	.mmu.ptep_modify_prot_commit	= __ptep_modify_prot_commit,
diff --git a/arch/x86/xen/mmu_pv.c b/arch/x86/xen/mmu_pv.c
index 820af6f0aa57..a1e79672a408 100644
--- a/arch/x86/xen/mmu_pv.c
+++ b/arch/x86/xen/mmu_pv.c
@@ -359,6 +359,18 @@ static void xen_set_pte(pte_t *ptep, pte_t pteval)
 	__xen_set_pte(ptep, pteval);
 }
 
+static pte_t xen_pte_get_and_clear(pte_t *ptep)
+{
+	struct mmu_update u = {
+		.ptr = virt_to_machine(ptep).maddr | MMU_PT_UPDATE_SWAP,
+		.val = pte_val_ma(native_make_pte(0))
+	};
+
+	BUG_ON(HYPERVISOR_mmu_update(&u, 1, NULL, DOMID_SELF) != 0);
+
+	return native_make_pte(u.val);
+}
+
 static pte_t xen_ptep_modify_prot_start(struct vm_area_struct *vma,
 					unsigned long addr, pte_t *ptep)
 {
@@ -2165,6 +2177,11 @@ static void __init xen_post_allocator_init(void)
 	pv_ops.mmu.set_pud = xen_set_pud;
 	pv_ops.mmu.set_p4d = xen_set_p4d;
 
+	if (xen_feature(XENFEAT_mmu_pt_update_swap))
+		pv_ops.mmu.pte_get_and_clear = xen_pte_get_and_clear;
+	else
+		pv_ops.mmu.pte_get_and_clear = native_ptep_get_and_clear;
+
 	/* This will work as long as patching hasn't happened yet
 	   (which it hasn't) */
 	pv_ops.mmu.alloc_pte = xen_alloc_pte;
diff --git a/include/xen/interface/features.h b/include/xen/interface/features.h
index 53f760378e39..b346d58c0a41 100644
--- a/include/xen/interface/features.h
+++ b/include/xen/interface/features.h
@@ -97,6 +97,8 @@
 #define XENFEAT_not_direct_mapped         16
 #define XENFEAT_direct_mapped             17
 
+#define XENFEAT_mmu_pt_update_swap        21
+
 #define XENFEAT_NR_SUBMAPS 1
 
 #endif /* __XEN_PUBLIC_FEATURES_H__ */
diff --git a/include/xen/interface/xen.h b/include/xen/interface/xen.h
index 40c9793e9880..64c120d8a100 100644
--- a/include/xen/interface/xen.h
+++ b/include/xen/interface/xen.h
@@ -252,6 +252,7 @@
 #define MMU_MACHPHYS_UPDATE        1 /* ptr = MA of frame to modify entry for */
 #define MMU_PT_UPDATE_PRESERVE_AD  2 /* atomically: *ptr = val | (*ptr&(A|D)) */
 #define MMU_PT_UPDATE_NO_TRANSLATE 3 /* checked '*ptr = val'. ptr is MA.      */
+#define MMU_PT_UPDATE_SWAP         4 /* Update and return the old value. */
 
 /*
  * MMU EXTENDED OPERATIONS
-- 
2.52.0


