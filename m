Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C59C606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qXZYT8iE
Received: from list by lists.xenproject.org with outflank-mailman.1538180.1717459 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHa8-0003oM-RG; Thu, 17 Dec 2026 19:56:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538180.1717459; Thu, 17 Dec 2026 19:56:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHa8-0003nw-Ls; Thu, 17 Dec 2026 19:56:04 +0000
Received: by outflank-mailman (input) for mailman id 1538180;
 Thu, 17 Dec 2026 19:56:03 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHa7-0003j4-ON
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:56:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHa7-008Z2Y-4y
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:56:03 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e26-bab6-0a2a0a5309dd-0a2a4503cc8c-28
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:02 +0100
Received: from [40.93.194.8]
 (helo=SN4PR0501CU005.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e50-fae8-0a2a45030019-285dc2089bc8-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:02 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV1PR12MB049288.namprd12.prod.outlook.com
 (2603:10b6:408:511::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 19:55:58 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:55:58 +0000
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
 b=DefcUIBcfsm7sbNY5kqHZ1+pD8rHAUMtQFE/9ngFpER/vLfmsc3jSl3Cae2gVvCBVOXZyqu8TBDV76mbgf7tqHUJdwCsoHnOCAZh9TBTNnhjnFZlo1aojMR3tKUUIplZwOCh5sWkbZYIgMD9vgE48ag2Bn20e81iXiRSeoJ8n6/mjsj5Ze23fZE07pyk4luljJTJV/GPokYpp/e62u3l+rpbqBnUlZ2w4igLtLBM5B2e4phH4Fg+2aeVHhrmgRlMpSwFMH1nVB38kLm8V6hqklndgb+LlHpQPBjx3ooXyk5mHNz/ATs3Qid1AN0RZoXl6k76V6UEdBcd5e1BROsNNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B6ue0ekprFwoFehKtkE1EAHrHc4GVpyHN2D84K8eFJ8=;
 b=NhIUpY4W78VYbyt+fHNuhKLcOKr7g/H8qHItZeDvqjKCKvQ5fkRrQmegZ6ZD/lJoJKrwOzz3upbuzONVqH+16rTiA7lk4sutZciRYO0axZpY9ABQ3Ii0yRP2yrh0AxP7EW9pQ22Q1ao3Ea2xyFAHrf8Sp1UodqMlm0JDgT5ojGYxm9aoZS9MMpgoKvKMpOq7O7S9wmu92cNPNLk/xawHcwg5/3ghNiMXRg5NuSDfe7M9ijaHQd+BxfivdvCJhQGvwbWJ4h+FbqQPXEtjpWqTLk1nGi7bgCZvXwoYCkV48CI373d1y3LBTOYFP64+D94h7g/n3WgGR0becqAbxZrSjw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B6ue0ekprFwoFehKtkE1EAHrHc4GVpyHN2D84K8eFJ8=;
 b=qXZYT8iEef1RrRJby8vOUOEWxqqHn1Ds1F4aeMFIhQOIIG3VcVuxeXu73BVid0tsRbuGfKsF1cHEHaVZnCsuNr2amvATeLbwiYb1hhw0Q1WWgE5kzpL0h3bp+X4odlS0DyIPZl9eCIW2yBI2/6zqmOmia0R3xd0dnPY8YD7MWWs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 24/39] x86/p2m-pt: write the entries of a split superpage directly
Date: Thu, 17 Dec 2026 20:50:46 +0100
Message-ID: <20261217195101.15369-25-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CPCP307CA0011.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::6)
 To SAWPR12MB999315.namprd12.prod.outlook.com (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV1PR12MB049288:EE_
X-MS-Office365-Filtering-Correlation-Id: 8805da56-1f40-4490-013c-08df5c77c517
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|18002099003|22082099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	MDPQQIuQRe6W2E7Jj15p3OCtUOVvDNKSrduuv6eUIV9kqIWk103E7pYbpE7TilYU1eMXJImyHIglGrCzBeeVpcYmXwNeK+MsIUWJTDAVmaPbnivhUtDO9EOvXlgNIMk6eAg1/6dDZMUxlsGFN8NMysJcdCCB1A3lU05oMg+1cjbFB1Z/ymL9rGAT3GTKaFgH2lDfagn8pkbNm2+pEnIP69g8pk0EVgXrO41vcPUp0uVQnmgw5WbQx3yNZRzza1hMqs4OfvYUxRzOYGdfn2L2PpVS+3krEpN4XiBN6F/6aRVcTI9jGDs5BhRZMLgiaDYTxo2N2NMWukOMjCs+z9ExTUIZW6+L4qFmBtJYZGf+lohqbisv9A+qA4UV4Ow2HwUSPnW/ZDJnrB1I3veuKuVwxY1Uviw4HbHVgc1E3iFsYPe0ZdNZin8B7tNLw9Ro8W7Nd1DZNZlAqd7q+2ZdCj5C0xyCSEnaw7d/1sSCsNl28PLIVf9jJZ3TTdawgTp/IQ0RBFPkkPKxZ7PGNEtrc9wY8RUNDgBWjbWiNOXZSY4FMBhS5b0z52gF9GoLu+eYVxjDad4UH4KGarL7hNtAxYZjX7wQavBkBEed3XpYhvuSoax71XasFA2X0DVhk8g5ioTFn9EeBXsusnARRzL604Dq2ONc9UTxxICEf/t4MVl9yeY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?SrnIDCQLbKhM6XZC5S9tp8Tx7AbBXLHG/zy5L+ZnwBpH2aUBW8CiQxu+oa8O?=
 =?us-ascii?Q?eP/u40Sdync8khhn2+oy4LOqz0Os56CdvYAIyu64IhAz2MR+EF5YNzNsRfuK?=
 =?us-ascii?Q?dFOaCg9ZYw8xgyICMDALEuKNFFaIRZMvF1ihdz+PJDg3fxq3Tnnm+5DuYKGh?=
 =?us-ascii?Q?SLlaxPjuG1Ml7y7GexD6c80d37mYzfxlEkTOlN3swXbsSnKhhZkthHRex/K7?=
 =?us-ascii?Q?gR5JDsk0YcoFC/RTvdkXfe8QgOj5K9FUGr1P8sk7wuvvslhmFri7gzYNNWhO?=
 =?us-ascii?Q?3wuLFnWx6ySM0v2Pr5GPo22awoOEQGgcxxsDT+O4adgcvSy6z7kAegbl4nYT?=
 =?us-ascii?Q?U+ZMa9YqaUgW7FHH47oFPwRvmXglBcIUcbHtvRLHkymAaMrBwcjPyFtsULvx?=
 =?us-ascii?Q?3o+yP6ZBC9He3iQZP1Mcp5/WkG5PC/89gKajh9cHp00nGP6b9Hg3khWJvVC1?=
 =?us-ascii?Q?ZTs7OJjvUXexd0cwtWUvbYLSNYiIQHPPRJUrw2h/72EuSCnuqO5auphPDEZn?=
 =?us-ascii?Q?qdKoE2HjbUDjvWk9mP0pwFa2qyrB5UXjFaFDMNGQOZhNXCTx7RCTU790GGR8?=
 =?us-ascii?Q?/phXT043vmk6lar05QBALwxOUocIi9ua2iu8yDrhGwhP6xrrSCOFc7eIX44A?=
 =?us-ascii?Q?uZaMpH2DC1jDVNBQ94gao6VVjFIW2zksDz/qbYCiFqeZnVMNPeJJYwGm3MFF?=
 =?us-ascii?Q?WVYxpGBfN8vMkr9+FN8LOKfdy8zAD4MUh1Zpa6cK7AlOSQqJ6DoSUgsUvxab?=
 =?us-ascii?Q?UFlvM+dWHmw/xdAEp5pA4s/PtbIKMQKFpgz2MOHHHahnXCmX58KsSqg1V6O5?=
 =?us-ascii?Q?oJ+jo9akpnjciEvrijpTMHwjg+WA09LiuBC7kjlDibtBzA8MfRJlLU1SfcUd?=
 =?us-ascii?Q?tlGusdztXdIcnTCOrK9ZmN8wsA0n13AUkY2/ypbyt/JQkVuabAJ7SdSNMPbd?=
 =?us-ascii?Q?jZombyI2wAzmf7XP/UduZ4oGMTneV2VL6IoMQiSlK4rf1C00f40bxhOVmrEr?=
 =?us-ascii?Q?V69gDe1SkOQt4Um2UaqIx93t1UnXVOvhcLTDgrdw5r/K/NDjs5XPEU4wrjYr?=
 =?us-ascii?Q?gI6BwbDEGXWlbmmeEKCTdhPpixvDQsNULTLLA/0xBGa+eMNzkpfrcaSmjnAw?=
 =?us-ascii?Q?mQTjklUKgPFVO7Yo9KasPBa2/gmhWI4F4JKOppa66eCwXL2o3YOW+AzFSUPj?=
 =?us-ascii?Q?365/QwkLo1ZeRfb4ExKLfHLIoZNvAN7b6qU1TY2DWZFHca2g3hhW68lCbbuI?=
 =?us-ascii?Q?mGSA6k0Oen96AcQlVgzRm4lRZng7p5wH+k6XfxLiORJWNTODA1EgvTjzCU64?=
 =?us-ascii?Q?UcUGXPAG1gkO/X4ej2oodRigUu57B7Z/+I6kkqXCMzLH2RBD4UFK/2+XGDPO?=
 =?us-ascii?Q?e3aq+evbD+NYxOTVwCGlRdTuG3tMa4Op93Ku8p/namU9MhX+JoWKr1RMRSPV?=
 =?us-ascii?Q?ku64GrVaGziCw/CGSgnpfnxCwDwROy1+7U3ix6pcydjpg/58OetqLJhoG986?=
 =?us-ascii?Q?NFc+tbz22HvBtwStROnrvqZ6/x/Mm8qq8dJLP6TT1Q4DAH/s8vcf0gMpIdpr?=
 =?us-ascii?Q?iyAnK0Y3WPYVteD+2h8y4eCjlS+8NyNTd+rUVE274MriumCXHtzGDu3xgj20?=
 =?us-ascii?Q?wmEOjwhtZLOJC0/AkFH7KUt6SHRj/uQV2WudKNdcHdIwd0BFrFbfBjqF0OW1?=
 =?us-ascii?Q?gA0vB8ZGZ5zEbE+UtunvpN+KrQHwRNGaiGI7ArP9CxixVNyi?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8805da56-1f40-4490-013c-08df5c77c517
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:55:58.9053
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fEQ3o+2AyKr2Jxb5q/oPtp3vwHmuzzl0CchFv98AG28ZHpbmYDCwxD5kt6EZSiTIIQLX4H1LFT5JqUUqlzHoqA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB049288
X-purgate-ID: tlsNG-33051d/1797537362-6D6D64E9-C571E3FB/0/0
X-purgate-type: clean
X-purgate-size: 1779
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

p2m_next_level() fills the table that replaces a superpage through
write_p2m_entry(), one entry at a time.  The table isn't reachable yet,
and its entries need no bookkeeping: the types with counts are never
mapped with superpages.

Store the entries directly, as EPT does.  The paging code is then only
told of the write of the entry referring to the new table.

No functional change intended.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/mm/p2m-pt.c | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/xen/arch/x86/mm/p2m-pt.c b/xen/arch/x86/mm/p2m-pt.c
index 09f2e50c5abc..e91029b29c32 100644
--- a/xen/arch/x86/mm/p2m-pt.c
+++ b/xen/arch/x86/mm/p2m-pt.c
@@ -268,6 +268,10 @@ p2m_next_level(struct p2m_domain *p2m, void **table,
 
         l1_entry = map_domain_page(mfn);
 
+        /*
+         * The table isn't reachable yet, and its entries need no bookkeeping:
+         * write them directly.
+         */
         for ( i = 0; i < (1u << PAGETABLE_ORDER); i++ )
         {
             unsigned long epfn = pfn | (i << ((level - 1) * PAGETABLE_ORDER));
@@ -281,14 +285,7 @@ p2m_next_level(struct p2m_domain *p2m, void **table,
             if ( (flags & _PAGE_PRESENT) && _needs_recalc(flags) )
                 pflags &= ~RECALC_FLAGS;
 
-            new_entry = l1e_from_pfn(epfn, pflags);
-            rc = write_p2m_entry(p2m, gfn_x(INVALID_GFN), l1_entry + i,
-                                 new_entry, level);
-            if ( rc )
-            {
-                unmap_domain_page(l1_entry);
-                goto error;
-            }
+            l1_entry[i] = l1e_from_pfn(epfn, pflags);
         }
 
         unmap_domain_page(l1_entry);
-- 
2.56.1


