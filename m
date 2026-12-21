Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCDE4606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 16:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=phv8OEg1
Received: from list by lists.xenproject.org with outflank-mailman.1544283.1719556 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfgGQ-0006kZ-V7; Mon, 21 Dec 2026 16:29:30 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544283.1719556; Mon, 21 Dec 2026 16:29:30 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfgGQ-0006kE-Pi; Mon, 21 Dec 2026 16:29:30 +0000
Received: by outflank-mailman (input) for mailman id 1544283;
 Mon, 21 Dec 2026 16:29:29 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xfgGP-0006W2-Jf
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 16:29:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfgGP-002NZ3-0X
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 17:29:29 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b2953d4-2eae-0a2a0a5409dd-0a2a45099576-30
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 17:29:28 +0100
Received: from [52.101.53.43]
 (helo=BL0PR03CU003.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b2953e5-be1a-0a2a45090019-3465352baa56-5
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 17:29:28 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by IA0PR12MB8976.namprd12.prod.outlook.com
 (2603:10b6:208:485::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 16:29:24 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 16:29:24 +0000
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
 b=caTW7ZWeq4Q6oU2R/XEKdkF1zsT4G69HH5H+Pnai3jWg+uhXv8ma8fPtK//MmHA2Eds6WeQOMbaPnYmJOLpZRz9T9R35AQc2gPcdvXFK4WqufVapns4b8/jEDH/5AOGWpMUtT6k82UviHXEtHQX0VvOKXPpmqv92vXXFltzt2mvP06lQvV/szgRKwlxcjwVlaele9IZQc+U1BmbTqoxhUT1j8cbAX5f5HkP+iN+5qiLZ38fOYGap3fPmB9HQ3leDv2lff5A363Nb4AQ9JZi933N/FumSQHJ673EgNxa+4bfd6RuiCSov9yg9OgE235JYGN884WAygkbFd75AH9RWFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5iLzeZAYe5Xbx8QeHKUv26aa4V1GsgTyQU4jdJ6mGlQ=;
 b=XrL1acybLSKKvzDxX+MHG3FeQifnbun2D3Ebgo4bj3N/169haQqKqepxXI2ORrLy2NqqQu2h4i5b10MxQlugT4TvXuFkxcdpZeYPpA9OM51xTO5HvCUt4zAv1WxdqV8SaoNMxRj7JNXQGw9q3pAOoFNFwBSOz5YYPpvSAtfU20c6OjTzwIIQ6q8u8ty4/rI90Gj7pV70C51sew0m3c+XU0Ruplyz9SuM+PxGaIzVRe742E6YY36nJmtKnL+NtsJJo6U3mRmLVLv8YXTO/EOgJHzUyJ6J7VkmYjp8d4MEpidZnkwmqouoQOZroy8iHLgnmGUx3UNIXM0xHG0GJqQByw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5iLzeZAYe5Xbx8QeHKUv26aa4V1GsgTyQU4jdJ6mGlQ=;
 b=phv8OEg1t42Kgaq6AUPVpJ9t4UdrXOclH3t5QFTDW76gyhycc2ZwGstCA7BilVLkEs4WQ+NfNC4q5+sSyUZ+Aqlp9LycmGHGHgmct9PdhGBfNwDThZC5QGXtvhdBUOzE8KHZmneQjJ8oov4ckD0CwnlusbMZFIqz7ervNY/t2QM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH v5 2/4] xen/pdx: handle an empty region as the page at its base
Date: Mon, 21 Dec 2026 17:26:48 +0100
Message-ID: <8467288b33f7ae9d197351fa175c72079f345d7e.1797869501.git.roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797869501.git.roger.pau@amd.com>
References: <cover.1797869501.git.roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CPAP307CA0007.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:3::12) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|IA0PR12MB8976:EE_
X-MS-Office365-Filtering-Correlation-Id: 01dfcaae-8e19-4fc6-a7c0-08df5f7f9326
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|261026140227099003|10067099003|261026121527099003|261028144727099003|261021123027099003|261022105027099003|261021121427099003|261022075727099003|261009223027099003|261102123227099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	jJucbNiBlgHjVwpNj/cd/BIw3pac+ba/IcK/lSk9dZlRK68ZD+f/RLw6zAWSVZu+d8Kjk5sbS5inEQu1rSePEbi21FJjGnDsoFOLdAFMKiyHY7nKgRBg5nuLSD+p3WyjcgOMo7V1XnM9DskLpwulcZ2G7isFIwbJ9aodcVY8ygxM3JLol2P/YvfwHj3Ux//yQldHNKbnGRXykoGvMI4rE46XKqD4BVcVrhL5IaxTv4XTOF0Cp5t2fL8addDNNy+8zzUjrqz/X8EwrysdYH+7COL/3nHHKD+uya+j7oDZYqBsn7eUAI9w+/Gv0ALiQLl4zi0aRhfYGzFuU3DO4dwH4hTRJIy1PRBSii8LLswxwZdOnhAUFmaCft9eqv5Leaju9ndSJ/zuD61q5CB39V2MlMocg/uLY6jK3NvJfKGqBhRx9RxswePXrE4z5EjmW4gn4tiTa2bymdrpPJlN7STHfF2Unr8nwxL29SvFb9iQOJbwytBO5RN9PtA1hmc38EqOgzUXDN5jMrBnuW6YMZnGmaovZKWnSC4+hNAJP5vZ5Nkx4dOZ01n76aRaU7U7IKgfJFsp7kcTKVOFm7iovG+amViuRBzb8t+dJDxrJ5sJmC7fgGBY5no31MyOsbCj7nLwyCZNL4mwTXCPwNUoZZByG3N50Bfwnxr6sJ7SHc1uQXQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(261026140227099003)(10067099003)(261026121527099003)(261028144727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261022075727099003)(261009223027099003)(261102123227099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?zOHT3Furj+BPcO8q76VQiPnHl4vH7qKQ6AToDXUXW4tDvE5MPXoY970Slq1z?=
 =?us-ascii?Q?uGxJ7U9j3TwpjjeqMx2HP+qu8uMWKuiVbLIZsE4CR4cbFvcpUqNR2bUaMygX?=
 =?us-ascii?Q?EFRy52f5jXZ9kSfOzsFDFvCl0rdTeHpFfG01IWcEWwq8wKzm90GTRZmFsOSo?=
 =?us-ascii?Q?H1nhV8U+h7t1CeiuVwgHLmjHjejkJeoFC7ymgAHsz24duxYfGc16e10j6flz?=
 =?us-ascii?Q?b93VD+U8OiwESQg8d4keZasYXBA1rqN9/Oz9mWRR3yPY6cHeCgik5VHuTabg?=
 =?us-ascii?Q?f05F7SP5A3OtWbmOWCW28LYSGV+TgOF5ShzoydNOPZPmH/jxNf2GxY8rShVo?=
 =?us-ascii?Q?25DbLSstLr1ZY7/T5JaqOsx8WYN0hVylwsJzDZeI8k7VA1Q1YVlb0vMbci7g?=
 =?us-ascii?Q?yPcvVQI+n7q3js7gTTSXwwa5hPwfWAVBTpaClicLrVzdq8VNaLDGmouKBrrp?=
 =?us-ascii?Q?/dYXcBdssVZYK6scbezax+3SNrsyKQP2lUirf/rF1Hi0FQ3Dgg+EfwzdMMSO?=
 =?us-ascii?Q?PhW8TIMy+lKcmTT31w8nMU4XbWTBte9albOEv7RyVhqwHB5qOa7rs+Sl9d4w?=
 =?us-ascii?Q?9muGJDS+XmckQKEA5x+3EJaLXc9M42PkociRimsje3d0ftpWIVVU8D5+fR7E?=
 =?us-ascii?Q?QpBSgo0A//V4NZCailrcqt6Vp0iPzi824l8ZxZNI8kJjXbN1db6fSrXaq/HD?=
 =?us-ascii?Q?BgVRbegJ7sXbHZCygMkhUhezG9KK1+6EHusxqazgWWdnHKk92pxXpUPNXxUD?=
 =?us-ascii?Q?KY41WL1wjrJCUVvDVxP8K1kCQqJP//otLjoVLaOUd0rPzGslvHeitduQSSag?=
 =?us-ascii?Q?6FBBovcgv02ma4z0fI3gegpoMEotiMVomiLQ+2gGAA81H8Jvr0ukOfhtLCe8?=
 =?us-ascii?Q?pDySrpBo5ljQzUDbWWZZHNUVdhC6xK6UuUmUAsd7P8aRt9FOvAMgtl18aevx?=
 =?us-ascii?Q?JyVro5OOX938jX+VAUaagWB0D2y7/sa9c9KJdBUp/3xdTiPXd+CiHe7YZbVX?=
 =?us-ascii?Q?A6WAJWrzVRjtzD2reMESKGFLIKglIL2qig379NCFYxJCut4MohCPsZ3NKv3h?=
 =?us-ascii?Q?WTFDXOlaYXG0CF4X1r5IA+6UJW1MbOy5N6HEwHM9w5o0TV8dHaJWFh1mUGxH?=
 =?us-ascii?Q?//YkQKW54fFlxxjG4kHD4aKQaYWWrBnhP8LQQfdEEdIcLY7hgIDH2+wkSWCD?=
 =?us-ascii?Q?iiP8vHqaxF5gG8k3Pl7eekTLF1efCqVloiX+OOQxStPPavIXCo1E/VomAybt?=
 =?us-ascii?Q?MykzVZIRwyao49Oz6qCrCDzotmH7qeEvaRCxj4IvwKBPl0j6inbkN1SOtkjQ?=
 =?us-ascii?Q?/NQ2u/0CQOBl6L0KKW6cXCkdsEKh50xUaMkloDSrDwkwS3VNcTQVjvEh2VjE?=
 =?us-ascii?Q?/S+EVu77odNXyTokG9XXLWASrA6S50tPEMjMiGv4HMdeJTngd0tH+v0X1YCa?=
 =?us-ascii?Q?tn5n9em3YX7y/O9pZqZAJH//XrJttmKPRLeYV6lGS/WVY3pxN1QXzGxMMmsp?=
 =?us-ascii?Q?DpV3ykIE9zvggVZbvrAS2wlfxz10YhLk6aNy2U4awFsSnM0irs1uayjmBEIx?=
 =?us-ascii?Q?EgfESk305NvoCJBsuQb+nQnn4RHIueFTMSEez+3PuWQJL1OBkPK7fbPg3qnX?=
 =?us-ascii?Q?bYI83sXSn1Kpb0evsbLFgE1Hvq5lxkP6xfI2KlKbnCvehm7C6u8MwFXgxe2G?=
 =?us-ascii?Q?vmh75ChQw9T3eKix0IH8QVt9MQ4EatNBRTry7sQeEDHJJY1R?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 01dfcaae-8e19-4fc6-a7c0-08df5f7f9326
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 16:29:24.5956
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6SF25HMj2wMBghRlfDjHJ/H/z4zdqDcqW1WFPLbSGLmGb6eWL6kSot61DAVsOCzYrjsmtN9xqNYnm8NM8/35ag==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8976
X-purgate-ID: tlsNG-bad1c0/1797870568-BD8C1034-1D45F69B/0/0
X-purgate-type: clean
X-purgate-size: 3684
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pdx_is_region_compressible() is not consistent for an empty region.  With
mask compression pdx_region_mask() takes the last page of the region as
pfn + npages - 1, which for an empty region is the page before the base.
The region can then be reported as not compressible, even when its base
is.  With offset compression an empty region right past the end of a
compressible window can be reported as compressible.  A page at that
address is not, and the address does not translate to a PDX and back.

Handle an empty region as the single page at its base, in both
implementations.  This changes the result in the two cases above: with
mask compression an empty region at a compressible address is now
compressible, and with offset compression an empty region right past the
end of a window no longer is.  No caller is known to pass an empty region.

Add checks for an empty region at the start and at the end of each range
to the test.

Fixes: 63d077ede470 ("xen/pdx: Standardize region validation wrt pdx compression")
Fixes: c5c45bcbd6a1 ("pdx: introduce a new compression algorithm based on region offsets")
Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
Changes since v4:
 - New in this version.

 tools/tests/pdx/test-pdx.c | 17 +++++++++++++++++
 xen/common/pdx.c           |  7 +++++--
 2 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/tools/tests/pdx/test-pdx.c b/tools/tests/pdx/test-pdx.c
index 6728ffc7a5e8..abd7e043251d 100644
--- a/tools/tests/pdx/test-pdx.c
+++ b/tools/tests/pdx/test-pdx.c
@@ -263,6 +263,23 @@ int main(int argc, char **argv)
             if ( !start && !end )
                 break;
 
+            if ( !pdx_is_region_compressible(pfn_to_paddr(start), 0) )
+            {
+                printf("Empty region at %#lx should be compressible\n", start);
+                print_ranges(tests[i].ranges);
+                ret_code = EXIT_FAILURE;
+            }
+
+            /* An empty region is handled as the page at its base. */
+            if ( pdx_is_region_compressible(pfn_to_paddr(end), 0) &&
+                 end != pdx_to_pfn(pfn_to_pdx(end)) )
+            {
+                printf("Empty region at %#lx wrongly reported compressible\n",
+                       end);
+                print_ranges(tests[i].ranges);
+                ret_code = EXIT_FAILURE;
+            }
+
             if ( !pdx_is_region_compressible(pfn_to_paddr(start), 1) ||
                  !pdx_is_region_compressible(pfn_to_paddr(end - 1), 1) )
             {
diff --git a/xen/common/pdx.c b/xen/common/pdx.c
index 2990bed05110..a4924c760eed 100644
--- a/xen/common/pdx.c
+++ b/xen/common/pdx.c
@@ -231,8 +231,9 @@ bool pdx_is_region_compressible(paddr_t base, unsigned long npages)
 {
     unsigned long pfn = paddr_to_pfn(base);
 
+    /* Handle an empty region as the page at its base. */
     return !(pfn & pfn_hole_mask) &&
-           !(pdx_region_mask(pfn, npages) & ~pfn_pdx_bottom_mask);
+           !(pdx_region_mask(pfn, npages ?: 1) & ~pfn_pdx_bottom_mask);
 }
 
 bool __init pfn_pdx_compression_setup(paddr_t base)
@@ -324,9 +325,11 @@ bool pdx_is_region_compressible(paddr_t base, unsigned long npages)
 {
     unsigned long pfn = PFN_DOWN(base);
     unsigned long pfn_base = pfn_bases[PFN_TBL_IDX(pfn)];
+    /* Handle an empty region as the page at its base. */
+    unsigned long last = pfn + (npages ?: 1) - 1;
 
     return pfn >= pfn_base &&
-           pfn + npages <= pfn_base + pdx_region_size;
+           last < pfn_base + pdx_region_size;
 }
 
 static int __init cf_check cmp_node(const void *a, const void *b)
-- 
2.47.3


