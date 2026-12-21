Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63DF5606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 16:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JVvWGI65
Received: from list by lists.xenproject.org with outflank-mailman.1544282.1719550 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfgGQ-0006iE-L3; Mon, 21 Dec 2026 16:29:30 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544282.1719550; Mon, 21 Dec 2026 16:29:30 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfgGQ-0006i7-IN; Mon, 21 Dec 2026 16:29:30 +0000
Received: by outflank-mailman (input) for mailman id 1544282;
 Mon, 21 Dec 2026 16:29:29 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xfgGP-0006Vq-2m
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 16:29:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfgGO-002NZ3-Cp
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 17:29:28 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b2953d4-2eae-0a2a0a5409dd-0a2a45099576-28
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 17:29:28 +0100
Received: from [52.101.53.43]
 (helo=BL0PR03CU003.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b2953e5-be1a-0a2a45090019-3465352baa56-4
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 17:29:27 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by IA0PR12MB8976.namprd12.prod.outlook.com
 (2603:10b6:208:485::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 16:29:21 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 16:29:21 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=amd.com header.i="@amd.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pgfZauWpjBqgcZrnEcXEacInHO3qmns3x2+OSWMpna9a+AYU2Fc9MWPzI5/1IH+Rk8K9mUux3erUfyRgy6RWY176vL7Iqto3InkH6mtajgEauB8UgnRL2Zd+uuxcLrSPTkRjavK9Mrh+/z+21IrLZNxnBPiKn1MjHlX5YfROP0HbxoKL7f8ta53Oc6H/g0mCHEFebZ/kyMYPB1TnZ0WfwHpnRaOd+1LH/qBg4uO0SjiMNB98+SUN2ni94OYRC8BscQdUjajfpqurZDygOtTZxA/67zwqLNemnn/WHh2JTrPLYXuZeSt87T31xoQAgVXNRP44WofJMpmbWNYN6agfBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=om4qGA1LLVV0ha4MAaJWdTfurm7Lxl2DkZw5wgG+AFk=;
 b=pEjWfB5nxFeVgH97oNReISxbcaz2CVbEVn1wId9xSynQtpyqaHhrnctXjn6lu0G7fAWrdjy/nmrS448OKvL0z/jvlQRqlSycKqckcZKod/jFtCf01/4Vm4Xu6Rm5SB3FhykLfK8HwT67E7rUhZpZFspYFy1OziBNTPen/bQSa7KTGR0nVmutdtIfNbTOd7Gihh6WEA/cuHrZ+2u/LRMS4UinTuKxgCCBc3NPIwSYrLvh8UTR1Mheh/9stE/pz9n0kxNG9ZiaIC1aYbe6o3s/vLZNtYmY7NLt5MCb0f+GZ8LWOL6lgHqdpmRxvRkypCJpbfQot/SCMqohtBNKhd9DYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=om4qGA1LLVV0ha4MAaJWdTfurm7Lxl2DkZw5wgG+AFk=;
 b=JVvWGI65M++0qeAoY4vNuYtTnSiopBdcNT798V1IMaRB1RYr2/ljnmIOeSYqjqLYQomeTi4a8t8GlQQIy1bxRs8/ZxNEDEJUNkuCeOGu/UdISJJeitML7PqDvWur+uMasuTj1RX/pCoVoD/2673RWrTIOBwAO1A1vCsN6PpnPTs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH v5 1/4] xen/pdx: check the region in PFN units with mask compression
Date: Mon, 21 Dec 2026 17:26:47 +0100
Message-ID: <a870bd960debcf9401c15af16a7530380c49bb52.1797869501.git.roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797869501.git.roger.pau@amd.com>
References: <cover.1797869501.git.roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CPBP307CA0011.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:1::6)
 To SAWPR12MB999315.namprd12.prod.outlook.com (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|IA0PR12MB8976:EE_
X-MS-Office365-Filtering-Correlation-Id: 9d0e7133-29ec-492b-5c79-08df5f7f9121
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|261026140227099003|10067099003|261028144727099003|261021123027099003|261022105027099003|261021121427099003|261009223027099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	NboQsLaKEAfHafhvBcSo6+t7uXN+pRrkGQQRKL6m3cSptzSAI6oe71hGptQ4TUIOj72saRDUv90xV6eYygiGjELRuQtxpfYvRdF9ULd+ajkVrT2+SwLVg4Or6GppB0cKRDxHDLnhXQkMYL21gXqugLY/VcJKDlV77p38IM6VFjc2DSG2RReU/S/arWJ/lp43mG2vi/s7tscOoUDmylJoX1dUgp83Rc2TtjpIhJbsduy1Mfv/ufob1JMrFK5uNxCqyI25xjh4NdRxSI968rc7ePV+FJkVCTV9aP3BJC5hrRpBn+HohlVyvuQZMEtA0ZedJN1da5+dQ1lstCj3CMG/Od7xW3BHrW6adGkxFRX2/3eaBtdZp6Gi7XNuWIiVuFwaRvDA9tD5PcH9l3uNEYd50zgIGnCwuYrOnj9XMxfShs6wCy/ntrnkr+pJOaD3w1tthgr19CCrhEDKULz0vOKC+5SNYxhRGBlouhABnku+xHYic7Nc0Vi9WzuhpLGr95k+jzwKKCKB679d/ABeD5E7v8KrKs9u5D00jOJNIIuZwKi40t32sT+2sY/Hjv1dp2+F1cY4COC9I6pWFTGILy7W9j/i5UfNVTlyubvztPzI3+/UwLiQgEaiIGOuA5HgVqL7uHWWjfrgvwNBG9fGTJgq82LCaqNeEYt4w9CLeC9HXL8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(261026140227099003)(10067099003)(261028144727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?DmCtj8iNPqgCXLIiFLgXPi8tZ+PEY/F6E29T2xo77RMCr4NICMDKL7n8rfp8?=
 =?us-ascii?Q?jk23VktO6fEqfrGROULyIYkgS2Hlz/fnoTWkUd5AkYrfqKvckPTrzT47m5Pr?=
 =?us-ascii?Q?WLwhnouxpfSIq4K8JMxLtkzwiyw/NZrUizRCW//NXNhOCEaNvHjR6qPCmr3j?=
 =?us-ascii?Q?l5jugZ/nthwz29EkrqjatCMuEyKFBOD2SuPosp/F1XS13twMMYIPAM4IF0Z5?=
 =?us-ascii?Q?lZ3washnV10pREFxEtFtIEzZfV2XI+Gqo97T7EpNY5bXtq6Rbk726ZdwBgKE?=
 =?us-ascii?Q?DDcwAHn8IbPsHMXIUqqCyI2FNUMBhJK45OlI3C+ONl7LiEYpBSWwyDfXrkSb?=
 =?us-ascii?Q?S35UL3JOR9haSuvU0sP5SBiOrC2er+3FwhKJjJyPg9UKmWmDDKaJVaE54PQc?=
 =?us-ascii?Q?zTbYmIeG2GkP0wPfmIen+s0/hp1SbPTJw8Ip5AB6CzF8LFJabKmDbuKjmqmK?=
 =?us-ascii?Q?Imhi1DZF76YvJt0d2a9RNu8gsJ0u70ABZwinw4P4UcFIEDb6o+hEB1gZrIEH?=
 =?us-ascii?Q?cx6SZRYAvM0GI5axufnASu9N+vTKY8io0UvuIj6nBtLYGgTpTx87RQlDgxGD?=
 =?us-ascii?Q?QJN7BQJOEaAlg6E4Fl5uN/UBsPDVNCg8OlEKy4OUCKUmo3Zn2Kri0QzUssH5?=
 =?us-ascii?Q?OPEv23PFIsjJV59eVld1HpikKAxbuwO+gGAeZoiMjQnBIxNqRPRVYjCDo9Ap?=
 =?us-ascii?Q?vhvtVJKWD3xShSJa+Hlt56n/t9mz3NkVkvfl6wAt2WkUM7TmwghcJNeUQFbv?=
 =?us-ascii?Q?a600AyedCvMHld6S9YmhF1G9KsUUjstfpR7cWjk+nrpQzMp/XVQGsEqP38r7?=
 =?us-ascii?Q?qYuO4+IEPs4wkkhQR3CWj4RxXMbMvPa2udxXmZBFyQtdH4ftAz9tD1KqJ05r?=
 =?us-ascii?Q?s3QtVXELX9IiuQw5PWqQEKbbs1AFzCRQvJYVfVjiSFu9HkWfIQE3iN96hadU?=
 =?us-ascii?Q?eTNN8x6vVLoqLu98GaG1rT7Kdf6IwfjE2c/kr3VkgBA2BuMpYzkQ9rvWAK3X?=
 =?us-ascii?Q?NbpFRPyxIILX11T2N8jiFxmGflmTDWakgmiKtwhZg86+a+VYnpZBPKamTaZV?=
 =?us-ascii?Q?xKYB7vaZzRy6BXNpbKesOA7AmKZbIZYshkn9k2WOTxHsgcwwQp0B3sRQAMHG?=
 =?us-ascii?Q?xFZo+C0+XlNq43L+dkcW2snqWCVUfU/PZy0IK9/AKRIzEYgMVGnGhP/60yyh?=
 =?us-ascii?Q?ODP6ze+tPi8uwBBkNl0S+WmM0qvIxnG22uOqmOEZiQtPdlacKRnGQ3Tlboit?=
 =?us-ascii?Q?oD0YXFL8xLm2KHeVdAZv6oBaavLhLVOgHCNplOiPaYrns/9MjoWlkt9TqtB8?=
 =?us-ascii?Q?3SrunQjMgHapFxiwSMqvrV43RQfESNp+1ipG1VN99LmhhDTaLgUjehUJvr+y?=
 =?us-ascii?Q?dSooW48vwIwFEAu3skR8Klkq+Jabk9Y/1Me36FdPVXZEiPFC7y7FaxKjxPgf?=
 =?us-ascii?Q?ZanXYKNg9DXXI0A1UnOf4tCn2gWKwDlYwt1DsfyiT5l9cfP9ktYXKqTH/SN0?=
 =?us-ascii?Q?bh4zXdcCrvvAK1zuYu1BHDPcEX/IPRpZ6Ig6fcmnZduWGKhYgEoJFdxC4wGb?=
 =?us-ascii?Q?Y+n4Gzfx5FR1sGbx1c/4OM8aoOgZHRm2B0a/hsyGAF3GtWMrren5WhI9HN6E?=
 =?us-ascii?Q?fB0VU8b47yjBLHvNPSPWQpt9w9OR/v47Wais/xVDnXKa9c2MXZm9ej0MGkYW?=
 =?us-ascii?Q?+yHQY1lI27fOb4J6HJpnEcW3hYH9Z01w9bOOCGHRkryGKo2O?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d0e7133-29ec-492b-5c79-08df5f7f9121
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 16:29:21.2193
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: x4DjiHU8Gbgd0r7WH/GomEheJ5o2zEOKOY7lh4MWkxW8HU4LrD3ktVb2+LVZDsS2yV4BrMjfs/tih1ZbOlKlEg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8976
X-purgate-ID: tlsNG-bad1c0/1797870568-BCAC8034-D3013DB2/0/0
X-purgate-type: clean
X-purgate-size: 1460
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With mask compression pdx_is_region_compressible() calculates the size of
the region in bytes as an unsigned long, and tests the mask of the region
against the inverse of ma_va_bottom_mask, which is an unsigned long as
well.  When unsigned long is 32 bits wide the size of a region of 4GiB or
more overflows, and the bits of the mask above bit 31 are never tested.
Such a region can then be reported as compressible when it is not.

Calculate the mask of the region from its PFNs, and test it against
pfn_pdx_bottom_mask.

Fixes: 63d077ede470 ("xen/pdx: Standardize region validation wrt pdx compression")
Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
Changes since v4:
 - New in this version.

 xen/common/pdx.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/xen/common/pdx.c b/xen/common/pdx.c
index 23655ef3bd85..2990bed05110 100644
--- a/xen/common/pdx.c
+++ b/xen/common/pdx.c
@@ -229,8 +229,10 @@ unsigned int __ro_after_init pfn_pdx_hole_shift = 0;
 
 bool pdx_is_region_compressible(paddr_t base, unsigned long npages)
 {
-    return !(paddr_to_pfn(base) & pfn_hole_mask) &&
-           !(pdx_region_mask(base, npages * PAGE_SIZE) & ~ma_va_bottom_mask);
+    unsigned long pfn = paddr_to_pfn(base);
+
+    return !(pfn & pfn_hole_mask) &&
+           !(pdx_region_mask(pfn, npages) & ~pfn_pdx_bottom_mask);
 }
 
 bool __init pfn_pdx_compression_setup(paddr_t base)
-- 
2.47.3


