Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B64E0606A32E
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BUac044V
Received: from list by lists.xenproject.org with outflank-mailman.1540335.1718085 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeZ9Y-00032C-QM; Fri, 18 Dec 2026 14:41:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540335.1718085; Fri, 18 Dec 2026 14:41:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeZ9Y-000325-NR; Fri, 18 Dec 2026 14:41:48 +0000
Received: by outflank-mailman (input) for mailman id 1540335;
 Fri, 18 Dec 2026 14:41:47 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeZ9X-00031C-MW
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 14:41:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeZ9X-00CbjK-2s
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 15:41:47 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b254623-bab6-0a2a0a5309dd-0a2a45048faa-42
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 15:41:46 +0100
Received: from [52.101.57.29]
 (helo=BN8PR05CU002.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b254629-b57f-0a2a45040019-3465391da451-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 15:41:46 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by DM6PR12MB4186.namprd12.prod.outlook.com
 (2603:10b6:5:21b::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 14:41:42 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 14:41:42 +0000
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
 b=MsMiKW9zEA9qrjwSFeUXPffb5MM9YzCTtiRvUFA0yh8CuGJnKmcPp2y9VHQuDQde3KV0jIbYeC3sGs1DMq1f+DhxlPiN3e5wOeUvpDNksmsvDIhfxmLRkYKZg4s6vA4vmlDOvJqDrV2lxFvwUzXGf2GNNOAzkYPS+ILua5jZjJJSien3//kP/rJG2YbnQsDCEUv0vHGBAqAJrlLR4ptqa+dEkvA94AJ9g/gOkADOR0TQxYe4q6XVnsHy3fyxAOJs1az/2HcRq54+Li6OLFBhtBNY35bkvNU7xkECCGVJP1vMgaUCN11mFdlpDlnsbTQD+KUMSwD9IoNeXKYiw3oO5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F6kZB1kgcJ+0nfNXKb/PEXytzxJ5d4NeYhckQc+AAhA=;
 b=AcWXHiCgACOA/oQXM/1grbq9cnitm8YyHetYFExWgWhJdvgQrGngdI96ib50CYf0Hd3HAT6Abwoj2J0Q+x1r0SgfV30z0g4e6Fs3M3oWCIRLJFk8uaJWepY1sz3pE8kew25KQ2cm1/weI/ha+m1cwq+4aR4Y5adJrllcu/zts6hU4CWSS2b2KXASR5bout1+iCa9goBIwpT0CfLvMcR328khCWIRK5zWbHhCsOiqJkKUGvta6SNaa+ylO4Icwn7kk5ikvJtZ6kNJQbC6YerFr9shsxFAtmqkAmLBBnUU7aBtjdiPQnHWwEFDiS5vwPqTiUkPfCPql1sOQTLmmVqxGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F6kZB1kgcJ+0nfNXKb/PEXytzxJ5d4NeYhckQc+AAhA=;
 b=BUac044VjIyUw3b0P0cXMLvuo4/j5WGnVx7C8Cg47Gb09PBJTO4jOrksqu/DFuKapPLUbPmFJyednw9MXo1L1z7Tv5bdFPGJYNIh6OP1x2aGg//I3iG1IFazjbZInh1vnrWr7wy0Fst7cMCdX4Q82ww9sd+HCKK4mInpBuRJNlo=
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
Subject: [PATCH v4 2/2] xen/pdx: reject regions crossing a lookup table index
Date: Fri, 18 Dec 2026 15:40:33 +0100
Message-ID: <2e3dafb00ccafd71743ca518bf26af83829f442a.1797604516.git.roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797604516.git.roger.pau@amd.com>
References: <cover.1797604516.git.roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MA2P292CA0005.ESPP292.PROD.OUTLOOK.COM (2603:10a6:250:1::8)
 To SAWPR12MB999315.namprd12.prod.outlook.com (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|DM6PR12MB4186:EE_
X-MS-Office365-Filtering-Correlation-Id: 77edb647-0d3c-4837-4d8a-08df5d150817
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|18002099003|22082099003|261026121527099003|10067099003|261022075727099003|261102123227099003|261022105027099003|261009223027099003|261021121427099003|261021123027099003|261028144727099003|261026140227099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	vCaevs72ZDljIbkfQzWGenv17pc7cf9fZDp2LejQjdHWI/hHrhyqw4BiaOiLtRL50rTJQo/C5C9GfgnMP+tywXK+4/g91Xa2HZecoCTfVyW7lIDt2cEtWtW3ROuS4dDHI3kob+FVpkjIgfDLjxW62PVwEmF5lvhyiD9BfsTa/bZpcFJqBj7UTdIIRJKdAr3rA3UgQ8IygnPJ2Y3ucMC7SUJZERri+DJkrWuw9q3U8EGlnH4rR48+LUVa5Xd8pQpm9Hl0+XXElIDKHwFD/1rOBihXNuKxhQzwRcpSAle0lwCsd9pSFaiONVnZYvvB6GSeTt3RoGKxWSRMQbZ4wSrg3Sc3jYO8BdIjF6DNfTM/jq1hqiuhuUEUV4XUnhtjwFCu/8xS7QuS1LYcPgCr+/dZE94Jx3P4lFuYMouQL75OR2uqoltrVNHZx10UHyhmrmAkPyLNevMDufNaAsV/yZZj0O5V6AWARPOUY8YPWacDuxMcSS3wsKPjIVphj6lG573O4XHOZ6MVvT96d7AA1sCIURrENIX13LQnPNbPtV7M7c7+WLH1tOzKDJmjw0S3V4ErYe4OKbTBglzEdeI30H3Qq4q8b3Rh4+7fgtQdEse4lNBX77B+CoshK/AtH/4KyrpIcifE3KzTI7fXIIzl9I+M5dmHJwYRvb23xULJHEC7aUU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(18002099003)(22082099003)(261026121527099003)(10067099003)(261022075727099003)(261102123227099003)(261022105027099003)(261009223027099003)(261021121427099003)(261021123027099003)(261028144727099003)(261026140227099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?K7uzSK7VZ5SdjfqXu/8aluIGhzJz4pKUjN8aAeTjZJltDL6aGn3qo+H0vc0n?=
 =?us-ascii?Q?8nPb7j9F3bFLFqT9U8saQF+x6Ael+9PHqrV473aSkbrEfEJw4nd/qX6Vy9iH?=
 =?us-ascii?Q?5eTj4IUPI5S1YGjmTKBZhcn8Jv50rhw+VbB6yZJsLzPZ4To+hi+JVO7WBphA?=
 =?us-ascii?Q?wHo0sfY/RuDlFTaNy+PjPpvKQqWi+H/ukhS99N3fvJB5fg0ih9d8Thkg9uuA?=
 =?us-ascii?Q?tU5bbhIXThRcZk1MT78Gq0yP0FoutT3etSNgghVzJmK7Je1puAHsf6OFHqZ9?=
 =?us-ascii?Q?v7xHyGAgWO7AKaSWrRhwgQsyRBaWKacY1SB9Kio60J1xNqW8teG708i6s1KX?=
 =?us-ascii?Q?Cw0ynxB3it9fcmSW45zey08GoMVdL26nfmf3WvC6KZLhJmaj+/FMwexE4wd8?=
 =?us-ascii?Q?+y9YY7+3re38dE2RzNsjm5Qq9E4jXrAlH2o1nu3H+5tpwIl0FUDGHl5Pl9gJ?=
 =?us-ascii?Q?a20TBAJKa8D1/SX38d+KTa+wLGF+W+I5UIjvR+UG6q91S0v2WbVup3ofow/g?=
 =?us-ascii?Q?i5uY4em1WdyTzW8tht/DXinq+CjgnCQfXUjmKVyPl8b4oVkudiUhmKssSZD+?=
 =?us-ascii?Q?r6RytSdpi3ho54vw/bKJDZ6vF3HzRK3ya7TF0I4iVx/JNWGODlRBMl43oAq5?=
 =?us-ascii?Q?FUPce4vZVk2ZFTfalZodfsIdfzZd155/MJS8+Uc3KfcvKgwMm65lrewACuv2?=
 =?us-ascii?Q?UyzUNHm4kKTJA+iTlpZVso1RzT51jWE0g7hfB7ACd3L8DUuCA4utBYMQBE/r?=
 =?us-ascii?Q?klLdotTSTLvHEygW+fXM789WiedOR39nZQ+vPnX/b9/B4d3TnNAIQpooaYB6?=
 =?us-ascii?Q?FM13rhM1+RZGZUCzhCJrIX/BwtdKfeFBXJgUzH/o0MZ73gHExT7iFJNzT1E5?=
 =?us-ascii?Q?rE0lr7zhiwX8KJWEKchDE/l1Q+Fw/cKG+WmhwHxuDSIeJtObNq8VaRjqbVyq?=
 =?us-ascii?Q?0QvvH/Box+BMIHGIJxu09Ms1hY1PSfjFs51K17lDzS3bPPaq3cvns1XbhEDv?=
 =?us-ascii?Q?ubTJaEAZF+nC6sT5FeSbvgrjSG5Snz/G+YqiD78/uuaajAwqAypXtchsq5CM?=
 =?us-ascii?Q?CnUa6DldnzN8TaK5GdvJps/SU1YYF3+e9ig8FTl6yiwnId2osS8I2hP4W3lA?=
 =?us-ascii?Q?lGZyvgAfCLkuNno+kQOiNLHEPxIVHE97UTYB/txfmIu3A0A8si+KLgv69GCs?=
 =?us-ascii?Q?SQC2cf0xlYeHe4rNigutrAv9tUhe9dGhAmm6K99zmR8L5PoenHVgsiC/vrHe?=
 =?us-ascii?Q?omE9WtBuk09dqxj4he9tIlVgo6dN2efv6yCZQ7bikI1gA3OHXM4LKG5TIv7k?=
 =?us-ascii?Q?evvyswuOacwlmd13FnT0tKeeGNdaa81REV0StJnbDgvNoqKY6UC083gAcV8N?=
 =?us-ascii?Q?+kdifcQ8gq4Nrd/hzLdQRZJqi3vhB/wSYLY35hR93rb0Hlz23u7uHJkHCZG6?=
 =?us-ascii?Q?q0c3QQym16izOi2K30p+4V3TlDRNLqlKfcU51bkIB0+77FFxwnmDaLGw2yuo?=
 =?us-ascii?Q?PXpcfZIJmV7fmRu7VHaz2/sw0yDEIJnV/tkkzLrRp00Z5QAKz9cYm+qatFL3?=
 =?us-ascii?Q?87piFgJGmjms+AReS9xheJzAmgvdU075X17hjwOqnFgQlzIWJASLPkdEfVMW?=
 =?us-ascii?Q?zGmcsmliU+LUdNaCwPMPznstzEo+DnksKo8Xxe77zzXJLK8d610QcFGFbIeu?=
 =?us-ascii?Q?vOjSaaMNBHaCTO4hVfY3x6AqEwobi7aPVy6X9N14+c2u/E62?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 77edb647-0d3c-4837-4d8a-08df5d150817
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:41:42.2961
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nv69bAV41TsYJFumZ4P+vsJj/oCuwdPogbI1lzgkRR+Eqdcu1SBbG7yZig/6MbH3Q/QNya7lIKo1amp0Mmw7dA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4186
X-purgate-ID: tlsNG-ebf023/1797604906-C16D2B50-B3B368A8/0/0
X-purgate-type: clean
X-purgate-size: 6224
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
check is meant to catch.

Make the test check every range of every example.  The range itself
must be compressible.  When a region of a power of two size that starts
at the range is reported compressible, it must be contiguous in PDX space
up to its last page.
Add two examples where such a region reaches into the table index of the
next range.  In the first one the region ends in the hole before that
range, in the second one inside that range.  The test fails without this
change.

Found with the ESBMC bounded model checker, and confirmed by running the
failing case natively against the unmodified code.

Fixes: c5c45bcbd6a1 ("pdx: introduce a new compression algorithm based on region offsets")
Assisted-by: Claude Code:claude-opus-5-5 # finding the issue with ESBMC, patch creation
Signed-off-by: Weiqi Wang <weiqi.wang-2@postgrad.manchester.ac.uk>
Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
Changes since v3:
 - Compare the bases of the two table entries and not the table indexes.
   The v3 check rejected almost every region when offset compression is
   built in but not in use, as the index shift is 0 then.
 - Replace the hardcoded test with checks done for every range of every
   example, and add two examples.
 - Drop Jan's Reviewed-by, as the fix has changed.

 tools/tests/pdx/test-pdx.c | 57 ++++++++++++++++++++++++++++++++++++++
 xen/common/pdx.c           |  3 +-
 2 files changed, 59 insertions(+), 1 deletion(-)

diff --git a/tools/tests/pdx/test-pdx.c b/tools/tests/pdx/test-pdx.c
index fcfd2a74c601..22387c6ca182 100644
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
+        /* PDX region of the first range overlaps the range in the next index. */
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
@@ -282,6 +309,36 @@ int main(int argc, char **argv)
                 print_ranges(tests[i].ranges);
                 ret_code = EXIT_FAILURE;
             }
+
+            if ( !pdx_is_region_compressible(pfn_to_paddr(start), end - start) )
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
index 23655ef3bd85..bdcfd7ae0421 100644
--- a/xen/common/pdx.c
+++ b/xen/common/pdx.c
@@ -324,7 +324,8 @@ bool pdx_is_region_compressible(paddr_t base, unsigned long npages)
     unsigned long pfn_base = pfn_bases[PFN_TBL_IDX(pfn)];
 
     return pfn >= pfn_base &&
-           pfn + npages <= pfn_base + pdx_region_size;
+           pfn + npages <= pfn_base + pdx_region_size &&
+           pfn_base == pfn_bases[PFN_TBL_IDX(pfn + npages - 1)];
 }
 
 static int __init cf_check cmp_node(const void *a, const void *b)
-- 
2.47.3


