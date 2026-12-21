Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BC3606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 16:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=T6ouLYpJ
Received: from list by lists.xenproject.org with outflank-mailman.1544285.1719577 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfgGY-0007Q9-G1; Mon, 21 Dec 2026 16:29:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544285.1719577; Mon, 21 Dec 2026 16:29:38 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfgGY-0007Pu-Cq; Mon, 21 Dec 2026 16:29:38 +0000
Received: by outflank-mailman (input) for mailman id 1544285;
 Mon, 21 Dec 2026 16:29:37 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xfgGX-0007JT-1c
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 16:29:37 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfgGW-004Bdw-Eo
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 17:29:36 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b2953eb-bab6-0a2a0a5309dd-0a2a450a8ebe-6
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 17:29:36 +0100
Received: from [40.107.201.16]
 (helo=CH4PR04CU002.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b2953ec-f2d2-0a2a450a0019-286bc910ada2-4
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 17:29:36 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by IA0PR12MB8976.namprd12.prod.outlook.com
 (2603:10b6:208:485::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 16:29:30 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 16:29:30 +0000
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
 b=ZyiTnmD+FyohPw7wYSf8SFpMgwNVQbL3xywO39XuRONDYteOGJWHm7C69Ep9I0ILtbONhmRTufibuYLHcHCEfvaMv8K54u61CTV7y6kuxz+2a14QjQzlOW/Gxb4j8OJMbFg1rm19KjfbW7+mUhi0w1/lruOHI6sZiRLoJ1y0VFYrq/1B4E8IUQk+aQ3HRLyG9/Gsx3bjZV7x3g3q8GcKCA7bZj16NXIpi3yCLV4GAzqcjtttJ8hofuTNiYVO1u4IAm3Sv97P4zRwMdutJnpFY+0SVeWx6edHXIQy/xC7thI6fe71LeekG3n1pLKFCYPDcRtvLz9ODc3pQ8WM1bl4Ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BGa2lNp+6ytuRRpRGjxXkSVk5y/XDfjAHPYH39tSZNE=;
 b=kaeB/SGUFATMQ2kQIlaGu5wWi4NyOarumVX5tAQoPnldBq8E4F5AMubxr5dprdxzF/1irpDWv6BxFBPspAwmvyvIlkRgvrRU1JGrIoAEccaaC3G81WrxRJCLTGqf6D6qJvvxTlzbqw6BmILxU9IAny58MCwV597U/VOY1pBLdOVpkS6sQtLpkewxCISnSiCtL1Qqne01wtEx23lAWWVowN0TrE7OKpBTgueU0sRFOhmJHWV6SwqJyfawVwjTJdEfqFY4DugWbXzlyd6db13z33ZH1SYZR5+FCizh19RPw8mprbNaG7fsGZSIqB5yp7qejK8CtT/7K2GonEl93rOjDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BGa2lNp+6ytuRRpRGjxXkSVk5y/XDfjAHPYH39tSZNE=;
 b=T6ouLYpJwB3LVfhF6GoMss6npTt1YgsCu5SNQfZvbk/nFh4+19Y1G57OvcF14wm3xeANL596ekWKxl79ehqntxIMmYUdCjd6+Q676MWp7WFDwXTvkWEuzYIBfG7Sm3ASOSWoHq9vLd3+RNvSvZ+OaKLCJpumMri+UiGaddDMzFM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Weiqi Wang <weiqi.wang-2@postgrad.manchester.ac.uk>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH v5 4/4] xen/pdx: reject regions crossing a lookup table index
Date: Mon, 21 Dec 2026 17:26:50 +0100
Message-ID: <ccbf5b5ce18be6f60e4e8aab7f751641add372f2.1797869501.git.roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797869501.git.roger.pau@amd.com>
References: <cover.1797869501.git.roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MAD0EPF000008E7.ESPP292.PROD.OUTLOOK.COM
 (2603:10b6:140::308) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|IA0PR12MB8976:EE_
X-MS-Office365-Filtering-Correlation-Id: ceca5b3a-484d-4366-fe44-08df5f7f9691
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|261026140227099003|10067099003|261026121527099003|261028144727099003|261021123027099003|261022105027099003|261021121427099003|261022075727099003|261009223027099003|261102123227099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	FCcNxhXxBsBPTSZeReF9eyK8opbLy8O0koX1oGUe8DPVuHZlQi/HI9GrBeTukfv//XlCNJNvTv5EbA9egp4cnqS4ojUpXGE/set9V5OlSrszqtR/GDGoJnokh/bLKB6cxcWsFii8LBsG+6A+4bOEJYPiOSHjgTKRoS8j7E5aLCIxoA63hKF6DSDd7P9ySWCY4JOvt5lar/8TSWjGVukfSFv9avoFgj1fMWcb4gTZ1grYo7ZXqFCqrDVoAmxZs1tERC/RwZqlt5qIIt4WmSKYFov7IBgbg6RjOfgfV/sHwukfVZ6g8SeivzxTBFDcXjwjJ9P9+5m4vxYIEb/Os5iBnbAoLnGXdtnkbsXrrSPCYBC5DcCBanJ7AU8UlwGv3U+MpPLvr9m3UAeC4NBLR9zbMAd/6O/8eTlVsmO4RQTgK5dnitLe8XCmOgUNPnmR5B7vGu2u9p+1aBy2lwzRpU6m72f/l/VhDk/0OJs9rGY2GEE7Z9s1SctX23HN0B3I/cVdaEWxgn8c2lyvvvLZlMLsc4LHMmPOlZxk4cdw2j+nFQ//lui5VlWHocKBv/I6p49fShFUkXar3N1GHyJvKhvZ774b7TdoZ4sH38Qw4rGrYW8BW02DqA7/tQu33BDHHN2Koo/hSTmsHKeJbuIfI7g9QbVn0Lj7TFlvbAQNjG+ANIg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(261026140227099003)(10067099003)(261026121527099003)(261028144727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261022075727099003)(261009223027099003)(261102123227099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Kc4Jh3zXrfHEdnTIo/jnX8iUPrrkEsPdHsKY8IQ7FJvq9cZvxdyKOjToo232?=
 =?us-ascii?Q?P2Pn/kkJ6CkYO1+54nLajTWhBx2E3SGlmjy5IxnaaL9cRTN9gCpslNhoUrjV?=
 =?us-ascii?Q?xDaH6Byk1AKScPa8l32Wb2IUbhRo9DLfWCCQH/7sG8M7Ikz+L0Vi2BcXP6DX?=
 =?us-ascii?Q?DRoL7Q7dQyI0DdummNdXpCVMo1jNJ0d0DsmtAGeDfxel12vxG6tR8MM5dlu7?=
 =?us-ascii?Q?ILeNt7ZmAux/el1HC/kZWnpagbvM7tN5A0wdvIXRyE6MAUKZascYQ30Zf2sw?=
 =?us-ascii?Q?gThqfVXN06hSEuAycqnLdXvER1XTJE+tRRK+VDJ2NYtMPmlI2NumXIcTSGQA?=
 =?us-ascii?Q?rrmV8gCQhugJg+RWegsMWdOeOfahqdT+HNawJu3ysTdfAHG7y0GM6v3EIe/d?=
 =?us-ascii?Q?tnRJ16ojkVAJnKGJPX2cIml6UB2IJ9bPVycEOc7vWKJZVN0L/Rd7Wx3RK7Da?=
 =?us-ascii?Q?DtzRuS/9abnLrE93dgsxVZe/I38j57RZ27sv6c17arZfi+M4T/pWf9RFhgUJ?=
 =?us-ascii?Q?ixwBL78L3mJ9bYWsVupkyxUVoOnzVU6L0jWwq7xHWKNffCwJp+YKXqoGz5NE?=
 =?us-ascii?Q?dW0Hdodm0HbsBuKThRwdh183GlZqIHW5anvL2/AbJU2KRIITE8QwizEpcWRD?=
 =?us-ascii?Q?QKTJrm0MyuVyDw6hjhP2vZkXUaQ75I8AZwe8YzFMRF2HffPYCHGS/VXKg/Ux?=
 =?us-ascii?Q?a5izskmQ5W/5y7feYmnZOvUo7GMCp+37/BBZizEKbZINF2+QFJAjrc9fC0qw?=
 =?us-ascii?Q?pMnyr4Uv5mSXxRxNiVz/AaOOMLUV7EK8mVh80BVEXWXTjYixwUJWrRhkrVA6?=
 =?us-ascii?Q?6Akhe729f4UO8/723Vo2Q7pTOoKVK8YZv0+wT8MW5yddSzdbLtOPbKmBDRVd?=
 =?us-ascii?Q?bCL5hfP9QXbqRE2mjpm38awJ0lbmtRGUIYxp0exKBd1lijfyxygbsoqquxqW?=
 =?us-ascii?Q?CQk06/msqXYuU2VJFnUL6zfeFbJv+yGxIvEF/+7fIvtpCbp+/IYMVIVnq2Y1?=
 =?us-ascii?Q?sMCaFDlEVYihSZOaD4npm49OeZTYrIIz8UOEifXHPrKnyIWFPLEeftEVJzq/?=
 =?us-ascii?Q?W9kTJPcoVordeW5sxd4eTKeh8zwFHxkM3n2VB8IiW/N+QzR65+gdWlEq5S+A?=
 =?us-ascii?Q?x45qXsnlQGGRoGU0kPHfSdA3wHi3x5tETFg+uTWSyq9zbEfbbEbTUOYqczQY?=
 =?us-ascii?Q?Lij87aUdeIC4jb6uLXGDBaAE9NPGj0mWuUg8Otk+GT8rAl8jy2unCJuYmsoj?=
 =?us-ascii?Q?5IXGj+PY4uYBPb8RooUOQvYzWEFwLT8TzK2K/R3ScWrRkUMd7bO73wh9G08V?=
 =?us-ascii?Q?coftMZRJUeHBOsRv2wECODx6sOlhYPTkBxpMXs4acxbE8ujDocjljPEhC6Tv?=
 =?us-ascii?Q?NH/VN5XGF1386Sd7/3OMXfjg0dWT2SpFCxWtc1wzIEjDGfRbnipH958NsXeO?=
 =?us-ascii?Q?yAzYEQqEgd6jS+HUN8to9zYeCuIzmIWNbpZOa0tOdvQdkWkaAPJoNdr2cuHL?=
 =?us-ascii?Q?LMIF7tuG0GJbBod7mvFDB267l7J7V5uS0z1n4vm7tbtbx70VBaoUBVHiABmw?=
 =?us-ascii?Q?uqjL+AdAquSkOhrmueDOs4fifQOuxxJM8sK/Qg6ImjLdvciSJYzdozba8Pvi?=
 =?us-ascii?Q?rEBA8TTiHPJ3KiSTYemDd42sHJVHzZiTHlF+i5+q0ISTK7xnEsZNUM3DhiCz?=
 =?us-ascii?Q?V1mB9l5OmM8sGAck8X2hKusJG7X84dRjz/zQc/I4lf6ShOGX?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ceca5b3a-484d-4366-fe44-08df5f7f9691
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 16:29:30.3186
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2NkpNorI55UqsGu3M/X7CbFTYl7BXDCLPKQpDXJLq0jJqfqogYT93AmzoZ1VVv749WAJ2uHmgkhC4C210JLcCA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8976
X-purgate-ID: tlsNG-4011c0/1797870576-585CBCFC-D9EC7B54/0/0
X-purgate-type: clean
X-purgate-size: 6735
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Weiqi Wang <weiqi.wang-2@postgrad.manchester.ac.uk>

pdx_is_region_compressible() only looks up the table entry of the first
page, and checks the region against [pfn_base, pfn_base +
pdx_region_size).  pfn_base need not be aligned to the table index
granularity, so that window can extend into the next index, which belongs
to a different range with a different offset.  A region whose tail lies
there is reported compressible, yet its tail is translated through the
offset of the next index.  The last page is then either not compressible
on its own, or the region is not contiguous in PDX space.

Require the table entry of the last page of the region to have the same
base as the entry of the first page.  The bases are compared, and not the
table indexes, because every region must stay compressible when
compression is not in use: the index shift is 0 then.

This can be reached from the coverage check in srat_parse_regions() when an
e820 RAM range is not covered by the SRAT ranges, which is the case that
check is meant to catch.  init_pdx() on Arm has the same coverage check.
mem_hotadd_check() can accept a range whose tail is in the next index, and
efi_init_memory() can map such a range in the directmap as if it was
contiguous in PDX space.

Add two checks on every range of every example to the test.  The range
itself must be compressible.  When a region of a power of two size that
starts at the range is reported compressible, it must be contiguous in PDX
space up to its last page.  Add two examples where such a region reaches
into the table index of the next range.  In the first one the region ends
in the hole before that range, in the second one inside that range.  The
test fails without this change.

Found with the ESBMC bounded model checker, and confirmed by running the
failing case natively against the unmodified code.

Fixes: c5c45bcbd6a1 ("pdx: introduce a new compression algorithm based on region offsets")
Signed-off-by: Weiqi Wang <weiqi.wang-2@postgrad.manchester.ac.uk>
Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
---
Changes since v4:
 - Look up the last page as calculated for an empty region, so npages
   being 0 needs no special case.
 - Keep the lines of the test within 80 characters.
 - Mention the other callers in the commit message, and reword the
   paragraph about the test.
 - Drop the Assisted-by tag.

Changes since v3:
 - Compare the bases of the two table entries and not the table indexes.
   The v3 check rejected almost every region when offset compression is
   built in but not in use, as the index shift is 0 then.
 - Replace the hardcoded test with checks done for every range of every
   example, and add two examples.
 - Drop Jan's Reviewed-by, as the fix has changed.

 tools/tests/pdx/test-pdx.c | 58 ++++++++++++++++++++++++++++++++++++++
 xen/common/pdx.c           |  3 +-
 2 files changed, 60 insertions(+), 1 deletion(-)

diff --git a/tools/tests/pdx/test-pdx.c b/tools/tests/pdx/test-pdx.c
index 7ba6b0427dcf..8ed85b5aeb77 100644
--- a/tools/tests/pdx/test-pdx.c
+++ b/tools/tests/pdx/test-pdx.c
@@ -104,6 +104,32 @@ int main(int argc, char **argv)
             .compress = false,
 #endif
         },
+        /* PDX region of the first range crosses into the next table index. */
+        {
+            .ranges = {
+                { .start = (1UL << MAX_ORDER) * 1,
+                  .end   = (1UL << MAX_ORDER) * 4 },
+                { .start = (1UL << MAX_ORDER) * 5,
+                  .end   = (1UL << MAX_ORDER) * 6 },
+            },
+#ifdef CONFIG_PDX_OFFSET_COMPRESSION
+            .compress = true,
+#else
+            .compress = false,
+#endif
+        },
+        /* PDX region of the first range overlaps the next index's range. */
+        {
+            .ranges = {
+                { .start = (1UL << MAX_ORDER) * 1,
+                  .end   = (1UL << MAX_ORDER) * 2 },
+                { .start = (1UL << MAX_ORDER) * 4,
+                  .end   = (1UL << MAX_ORDER) * 7 },
+                { .start = (1UL << MAX_ORDER) * 32,
+                  .end   = (1UL << MAX_ORDER) * 33 },
+            },
+            .compress = true,
+        },
         /* PDX compression, 2 ranges covered by the lower mask. */
         {
             .ranges = {
@@ -256,6 +282,7 @@ int main(int argc, char **argv)
         {
             unsigned long start = tests[i].ranges[j].start;
             unsigned long end = tests[i].ranges[j].end;
+            unsigned long size;
 
             if ( !start && !end )
                 break;
@@ -299,6 +326,37 @@ int main(int argc, char **argv)
                 print_ranges(tests[i].ranges);
                 ret_code = EXIT_FAILURE;
             }
+
+            if ( !pdx_is_region_compressible(pfn_to_paddr(start),
+                                             end - start) )
+            {
+                printf("[%#lx, %#lx) should be compressible\n", start, end);
+                print_ranges(tests[i].ranges);
+                ret_code = EXIT_FAILURE;
+            }
+
+            /*
+             * Check regions of increasing size that start at the range.  A
+             * compressible one is contiguous in PDX space up to its last page.
+             */
+            for ( size = 1UL << MAX_ORDER; size && start + size > start;
+                  size <<= 1 )
+            {
+                unsigned long last = start + size - 1;
+
+                if ( !pdx_is_region_compressible(pfn_to_paddr(start), size) )
+                    break;
+
+                if ( pdx_is_region_compressible(pfn_to_paddr(last), 1) &&
+                     last == pdx_to_pfn(pfn_to_pdx(last)) &&
+                     pfn_to_pdx(last) - pfn_to_pdx(start) == size - 1 )
+                    continue;
+
+                printf("[%#lx, %#lx] wrongly reported compressible\n",
+                       start, last);
+                print_ranges(tests[i].ranges);
+                ret_code = EXIT_FAILURE;
+            }
         }
     }
 
diff --git a/xen/common/pdx.c b/xen/common/pdx.c
index a4924c760eed..f7b79960a442 100644
--- a/xen/common/pdx.c
+++ b/xen/common/pdx.c
@@ -329,7 +329,8 @@ bool pdx_is_region_compressible(paddr_t base, unsigned long npages)
     unsigned long last = pfn + (npages ?: 1) - 1;
 
     return pfn >= pfn_base &&
-           last < pfn_base + pdx_region_size;
+           last < pfn_base + pdx_region_size &&
+           pfn_base == pfn_bases[PFN_TBL_IDX(last)];
 }
 
 static int __init cf_check cmp_node(const void *a, const void *b)
-- 
2.47.3


