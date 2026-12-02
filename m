Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A539606A32F
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 18:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=AexqTVsK
Received: from list by lists.xenproject.org with outflank-mailman.1510915.1703470 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYp1i-0001zq-DQ; Wed, 02 Dec 2026 18:25:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510915.1703470; Wed, 02 Dec 2026 18:25:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYp1i-0001zb-7u; Wed, 02 Dec 2026 18:25:58 +0000
Received: by outflank-mailman (input) for mailman id 1510915;
 Wed, 02 Dec 2026 18:25:56 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <kevin.lampis@citrix.com>) id 1xYp1g-0001yQ-LX
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 18:25:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYp1g-00BDE8-1o
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 19:25:56 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <kevin.lampis@citrix.com>)
 id 6b1062b2-8faa-0a2a0a5109dd-0a2a4503a294-2
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 19:25:56 +0100
Received: from [52.101.57.63]
 (helo=BN8PR05CU002.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <kevin.lampis@citrix.com>)
 id 6b1062b2-fae8-0a2a45030019-3465393f5db4-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 19:25:55 +0100
Received: from BY1PR03MB7996.namprd03.prod.outlook.com (2603:10b6:a03:5b2::8)
 by IA3PR03MB7547.namprd03.prod.outlook.com (2603:10b6:208:507::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 18:25:53 +0000
Received: from BY1PR03MB7996.namprd03.prod.outlook.com
 ([fe80::5068:e1b5:b478:8d07]) by BY1PR03MB7996.namprd03.prod.outlook.com
 ([fe80::5068:e1b5:b478:8d07%3]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 18:25:53 +0000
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
 b=ITXacYt9XAbQKppeg5qwg2WIp4iZBaX2IhTdZYVWhpGmQwB8mkYN2AUT9dNT1EqSjLqQWaGlNv5zq+uY+frWTJTsPUTpws6fe2mMJHhHfIGsLErxkKeNyQ0zQqdmZnIOksGITxo+oPtaaFB0AiogemWcpZ4xK93Il8Y6VZa3EbiFIdoPsy7d7HbYTQ4elFVVa17njho7abGovXg9EoeNqEzqetgEQD7ko/owMrfl0VttOchcmbFcRXaKepHdOHRSv2uENm1488Ki8opPsI8VPvY59ny1i2/MybkQgSmpGI1v1lI8GsNoi9Q6hqZ4ZpUld9BXpuwKQxm5Aami8ODz6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sqamNH5nYe11RI2JrIHDQ4nX5vq9rk8V6iZWmZ32Ks0=;
 b=JoqccymMFyFVRkaoPHq/WYEGvPuk4rJrcupc1A9HIjredz8bJ4DLb9T04NpafgIiiK9u3LyD1jah0J6HEy0eMU3sd4h4Qt9DOddneMCnok1Nd44EfqT7h1wHg9WUAIeL+8qFyzfV35zCJkj9B78mlD2EZOUoLxtKVhZ69MAighHHpXG8tcgoIiIPvLv3VI4muZJeVUGEOmAmv3gwDeYzpmOCTnM+wSiHnnjsewAJzpxyayJONx5o4U4ISYeKyyRX28ZQD/bEAv/sJynWjeDzLkFNJP7uf0qJMxhwLbiFBXf6fXRQv6OI/AfA/RODlhmu6RDfvsrhkDq3yHboTwdq9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sqamNH5nYe11RI2JrIHDQ4nX5vq9rk8V6iZWmZ32Ks0=;
 b=AexqTVsKhKIJdOVN/fYBfQ5drUbYXRQGjhliEo91dqyBLGW6xzQ5iMZMmDFQrlkMJXA412y6UWtLcQc2tnJWexuojU1TUcvi1ViXEvXdTGeKk+2D5cis/L5kmrNn3WK9ngLj1U15wboSNZ6D3nR1ViAeYWpxds8vUk/GpTpj2dY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Kevin Lampis <kevin.lampis@citrix.com>
To: xen-devel@lists.xenproject.org
Cc: jbeulich@suse.com,
	andrew.cooper3@citrix.com,
	roger@xenproject.org,
	teddy.astie@vates.tech,
	Kevin Lampis <kevin.lampis@citrix.com>
Subject: [PATCH v7 2/2] x86: extend do_mmu_update() to support returning the old PTE value
Date: Wed,  2 Dec 2026 18:25:34 +0000
Message-ID: <20261202182536.2452477-3-kevin.lampis@citrix.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261202182536.2452477-1-kevin.lampis@citrix.com>
References: <20261202182536.2452477-1-kevin.lampis@citrix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P265CA0117.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2c3::20) To BY1PR03MB7996.namprd03.prod.outlook.com
 (2603:10b6:a03:5b2::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PR03MB7996:EE_|IA3PR03MB7547:EE_
X-MS-Office365-Filtering-Correlation-Id: 403025e7-b4d5-4aac-9deb-08df50a1b311
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|22082099003|261009223027099003|18002099003|6133799003|56012099006|10067099003|261026135527099003|261021121427099003|261026130827099003|261022115727099003|261026121527099003|261021135927099003|261026140227099003|261021130227099003|261028144727099003|261102123227099003|261022105027099003|261021133027099003|261022075727099003|261021123027099003|261022113327099003;
X-Microsoft-Antispam-Message-Info:
	sGRjx1zv/vWwgVx7MTwoGd16R9dWLmy4RZLnrArCbgVXTjx98oQm9VjGmzAWqPnRotOZoYciJuCAmsBozXhIKPqLRCggjv0pUDRD12ICTKrdS6U6+j4GutO9W4JibQ+CCXW3ywD2z6qbKXCunNujan3TIjJTXcCpylg0gYs7chqiVN77R77so/S9DWN9v+3H13tuBqo78slU1cohQ9NC2M1QOyJqwxMvn1GYj+ZiQtKfwimI4E7pDdvQyZX+6cueHZvJsZbRzCKU9SHEgHVKaWnyD89jadHTNOq/PNueVZKL9xzZ9EjMQ6EJaf9hWw6SqQOokkVu7b0Fh5jQMpH8bwfSeO04+Ua4f29HZNCl9whVm5s5lpzpH091JUfB7B3mfNVltOZezmh9Aw3bB3nxVac6PA1yW0O8QBW1DwxBEAgkpvX6jTe7KiFDWuaGYDnewqBqN71U0tnd+hEz9hXouzCJ8AV+x7j4i3pw4TWX63EPTml7jmjceZonJuej85sTgqD0TV0VXVpZ4Kmasi4wKU14klnWZ9L0N7znlTTp27eNMpup94uIv9oTTs/rX/QlZ5FlDOecH0O+/5vhXIuQrmoV4csbONda1Z24DtXSYlfj6SQbHcHIBokyU3u7oOHWhpxhyWRVgoGC9Dt2K+64rdhC5Ez8cvOYpOG0XGQaPek=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BY1PR03MB7996.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(22082099003)(261009223027099003)(18002099003)(6133799003)(56012099006)(10067099003)(261026135527099003)(261021121427099003)(261026130827099003)(261022115727099003)(261026121527099003)(261021135927099003)(261026140227099003)(261021130227099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021133027099003)(261022075727099003)(261021123027099003)(261022113327099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?G9aMst6Z+5j2ySIvdVp0FwhMhyXGXW/Ts/VGu+qdQ307y63zUoZ78PmogCox?=
 =?us-ascii?Q?X7ZZQtsHSLEvi/zoJZd80LFhVcqBAuk0fCaXMiwbVseTUl46gAlgCqqHbPcm?=
 =?us-ascii?Q?KbaKdZgIoWv6Mtueii5/hDJryWUm+awymAFrWFXNqEFPdYN3OI5LyduOzFEo?=
 =?us-ascii?Q?xFHXXwUpD9Jk8YQTjyeNYJCZN/V0sJ/+1jS65mnUMJ09NPCGhLwrU4qviNod?=
 =?us-ascii?Q?Z0M7tl03uT+vtK7CyMcfEc5jgExgZKTwgbXWUUL6Vt4p2/9BhUjiuRJTzz+G?=
 =?us-ascii?Q?/46usf6U94yTtm7GUB7ZGi1oknx1KF2GqsLIR859U1YmfdDWeg+bQd6THDTx?=
 =?us-ascii?Q?TaGv8smLm3FKMZF8oDBI9rFKTD+ve8uDuxtaAt6yxvY9MHbCsFJCiBW2dmaM?=
 =?us-ascii?Q?cebQtgpDTx6q789z7ijkPsbtQC4QKhCEjpNWXm/hPPs8eilk2EV6EvhRkqNA?=
 =?us-ascii?Q?wB0220YMrq6edjI7elVN5n4OxR9dniEbnsd79fMJ6a3tpZCqBDljZyLvughy?=
 =?us-ascii?Q?GnbMBQQCvaVVoZ6tz9ZK6tMl0uywKqTMJwQThWMwNgr67mudo7ryE2klU5SE?=
 =?us-ascii?Q?sfzeDxstMAeyGu2LBmZLlEp1rznRyHnLocfdqNcveXkYDUafoVAqtwouLdo9?=
 =?us-ascii?Q?V+Pw6E6l7BsjPpIUgAaqNt1G0OW5/06dLUpeKWRo2xB8mfr0wS4vDIDwjQcC?=
 =?us-ascii?Q?6KdUzKBZuBIEFwmPxWdcp0HjktuCISXukE7vBlR7QRVo4IqEUtnkBsX/bEDG?=
 =?us-ascii?Q?IOSw57JFqd5sOzuafDGTfS2rZ6SNhpueGxKaml2xTITERnT3g9pNvTsa8DvS?=
 =?us-ascii?Q?vkm4lDORYqFu6Q4MvwwtV6BwCl3cojuBwdIUGW1v6gcnA84HhmZ/CweXz5jO?=
 =?us-ascii?Q?7hUCR/MdczYDIvfTFW0AHcaaNCgCVqW+LR/4pkoY1T+TNwEalkrEW4FaP4cQ?=
 =?us-ascii?Q?WgILeNTQ3XxlM1PS8CVIQ1cP5HVuggM6j7ow/rfX51TR3JCypjnA+DgNJrgC?=
 =?us-ascii?Q?g+R+VrJ0EiGKq6TZUIgJQciGbzwHbwT7VgYnJNHkRRopHDC30/2/caC4rk3T?=
 =?us-ascii?Q?cazVShAX372Li4Iz4PNhFaadDwy8LoUPsQQYo25j9JoJ3mJoBwXc045lDNBr?=
 =?us-ascii?Q?B2REhITc2nS8ruEkdpsqo6guTWnuCk/qPb10+YTy/5SpqzeGFsLOFg8n5bEO?=
 =?us-ascii?Q?v2p2KO9mtHSRdweYzFP3LUJWubTy2iy3jYGd1X4UIbNCFfpFj9sEQyYBRhHP?=
 =?us-ascii?Q?STZHFkvojZ1iDQ4WQ4vFRevzribzDkC3D4LTAOJpLXMnElAPvQyc252UAuOb?=
 =?us-ascii?Q?mOQiVAKpKifE4LbR2VKtHEyQKdwJWwn8wk5DHtsEor5rYspkUaQyXT38YY86?=
 =?us-ascii?Q?8XrAg9bTndGtFyb7BbozLvSPSIniZb2SNJ+0L5xRGsjcZFa6bI5di92mRXrW?=
 =?us-ascii?Q?w34EjldZ2MD9ZB5FSlqR+C7wcJ6pXBUgq9pDt9PYztkvHhQ8EbXt/+cnDMhI?=
 =?us-ascii?Q?OyGpsc/tcSq+gm1qBmV9Ny27ebnDqbCfqGtl2wK0nE/xZpJTtjrp5MRGHF+Q?=
 =?us-ascii?Q?X7rMH8m8zjgM0UiF930kPg6G6K8AeL02nM1MvdBsHysEDpT/Bxf6yjn+PooW?=
 =?us-ascii?Q?29eydXSatsk8uWmIuaS1mdNvYnMzJfM2Nzuz+YJ71FBc8FPcFtjeEUNBDDup?=
 =?us-ascii?Q?7vd2nVWayb6bxD1SMHn50Q7nnU8ciQBJJqComxekZ5zlGEmZ95puO+USSE1m?=
 =?us-ascii?Q?+fC7qRVPoA=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 403025e7-b4d5-4aac-9deb-08df50a1b311
X-MS-Exchange-CrossTenant-AuthSource: BY1PR03MB7996.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 18:25:53.6120
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UeSBjCPOfPFIn48zlFQbDfFvKRbOV+Qp9a2dzc2wZRGWgPOoUIm7ZOT+Mg8VT+TfGc99/wqBvj+X4pRApqOeGw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR03MB7547
X-purgate-ID: tlsNG-33051d/1796235955-6CADC4E9-D0D2F119/0/0
X-purgate-type: clean
X-purgate-size: 8741
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A new sub-op MMU_PT_UPDATE_SWAP when used will do an atomic swap to set
the new value and return the old PTE value through the req.val field.

- The old PTE value is passed back to the guest through the req.val field

If MMU_PT_UPDATE_SWAP is not set then the old behavior is preserved
  do_mmu_update -> mod_l*_entry -> UPDATE_ENTRY -> paging_write_guest_entry

The new MMU_PT_UPDATE_SWAP call chain looks like this
  do_mmu_update -> mod_l*_entry -> UPDATE_ENTRY -> paging_cmpxchg_guest_entry

New feature flag XENFEAT_mmu_pt_update_swap.

Signed-off-by: Kevin Lampis <kevin.lampis@citrix.com>
---
Changes in v7:
- Use __copy_field_to_guest
- Put missing newlines back in (smaller diff)

Changes in v6:
- Use l1e_get_intpte instead of accessing fields directly
- copy_field_to_guest once at the end of the switch
  This removes duplication but keeps type safetly
- I didn't go all the way with passing &req.val through as uint64_t
  I hope this is an acceptable compromise between type safety and
  de-duplication.
- Blank lines between declarations and statements

Changes in v5:
- Add braces to the case statements
- Move copy_to_guest to the end so it doesn't interfere
  with things like flush_linear_pt
- Use copy_field_to_guest instead of copy_to_guest
- Use the raw form of __copy_field_to_guest because
  bounds have already been checked
- Folded x86: New feature flag XENFEAT_mmu_pt_update_swap patch
  into this one

Changes in v4:
- Refactor how mod_l*_entry() is used
  Checking `if (!rc)` multiple times in a row is inelegant but reduces
  the diff size. Let me know if that's not the right tradeoff here.

Changes in v3:
- Do swap for l2, l3, l4
- Allow all values not just 0

Changes in v2:
- Add a sub-op to mmu_update instead of new hypercall
- Rename to "swap" instead of "clear", although only `0` is accepted
- Remove spurious curly brace from `case PGT_l1_page_table:`
- Restructure `case PGT_l1_page_table:` to avoid diff churn
- Add missing `MMU_PT_UPDATE_SWAP` check for the second
  `PGT_writable_page` block
---
 xen/arch/x86/mm.c             | 54 +++++++++++++++++++++++++++++++----
 xen/common/kernel.c           |  1 +
 xen/include/public/features.h |  3 ++
 xen/include/public/xen.h      |  1 +
 4 files changed, 54 insertions(+), 5 deletions(-)

diff --git a/xen/arch/x86/mm.c b/xen/arch/x86/mm.c
index 7ee71e5cc61d..833034944dac 100644
--- a/xen/arch/x86/mm.c
+++ b/xen/arch/x86/mm.c
@@ -4105,6 +4105,7 @@ long do_mmu_update(
         case MMU_NORMAL_PT_UPDATE:
         case MMU_PT_UPDATE_PRESERVE_AD:
         case MMU_PT_UPDATE_NO_TRANSLATE:
+        case MMU_PT_UPDATE_SWAP:
         {
             p2m_type_t p2mt;
 
@@ -4161,42 +4162,69 @@ long do_mmu_update(
             if ( page_lock(page) )
             {
                 unsigned int update_flags = 0;
+                intpte_t old_pte = 0;
 
                 if ( cmd == MMU_PT_UPDATE_PRESERVE_AD )
                      update_flags = PTE_UPDATE_PRESERVE_AD;
                 else if ( cmd == MMU_PT_UPDATE_NO_TRANSLATE )
                      update_flags = PTE_UPDATE_NO_TRANSLATE;
+                else if ( cmd == MMU_PT_UPDATE_SWAP )
+                     update_flags = PTE_UPDATE_SWAP;
 
                 switch ( page->u.inuse.type_info & PGT_type_mask )
                 {
                 case PGT_l1_page_table:
+                {
+                    l1_pgentry_t ol1e = {};
+
                     rc = mod_l1_entry(va, l1e_from_intpte(req.val), mfn,
-                                      update_flags, v, pg_owner, NULL);
+                                      update_flags, v, pg_owner, &ol1e);
+                    old_pte = l1e_get_intpte(ol1e);
                     break;
 
+                }
                 case PGT_l2_page_table:
+                {
+                    l2_pgentry_t ol2e = {};
+
                     if ( unlikely(pg_owner != pt_owner) )
                         break;
+
                     rc = mod_l2_entry(va, l2e_from_intpte(req.val), mfn,
-                                      update_flags, v, NULL);
+                                      update_flags, v, &ol2e);
+
                     if ( !rc )
                         flush_linear_pt = true;
+                    old_pte = l2e_get_intpte(ol2e);
                     break;
 
+                }
                 case PGT_l3_page_table:
+                {
+                    l3_pgentry_t ol3e = {};
+
                     if ( unlikely(pg_owner != pt_owner) )
                         break;
+
                     rc = mod_l3_entry(va, l3e_from_intpte(req.val), mfn,
-                                      update_flags, v, NULL);
+                                      update_flags, v, &ol3e);
+
                     if ( !rc )
                         flush_linear_pt = true;
+                    old_pte = l3e_get_intpte(ol3e);
                     break;
 
+                }
                 case PGT_l4_page_table:
+                {
+                    l4_pgentry_t ol4e = {};
+
                     if ( unlikely(pg_owner != pt_owner) )
                         break;
+
                     rc = mod_l4_entry(va, l4e_from_intpte(req.val), mfn,
-                                      update_flags, v, NULL);
+                                      update_flags, v, &ol4e);
+
                     if ( !rc )
                         flush_linear_pt = true;
                     if ( !rc && pt_owner->arch.pv.xpti )
@@ -4221,19 +4249,35 @@ long do_mmu_update(
                                      mfn) + local_in_use) )
                             flush_root_pt_others = true;
                     }
+                    old_pte = l4e_get_intpte(ol4e);
                     break;
 
+                }
                 case PGT_writable_page:
+                    if ( unlikely(cmd == MMU_PT_UPDATE_SWAP) )
+                    {
+                        rc = -EINVAL;
+                        break;
+                    }
                     perfc_incr(writable_mmu_updates);
                     paging_write_guest_entry(v, va, req.val, mfn);
                     rc = 0;
                     break;
                 }
                 page_unlock(page);
+
+                if ( !rc && cmd == MMU_PT_UPDATE_SWAP )
+                {
+                    req.val = old_pte;
+                    if ( unlikely(__copy_field_to_guest(ureqs, &req, val)) )
+                        rc = -EFAULT;
+                }
+
                 if ( rc == -EINTR )
                     rc = -ERESTART;
             }
-            else if ( get_page_type(page, PGT_writable_page) )
+            else if ( likely(cmd != MMU_PT_UPDATE_SWAP) &&
+                      get_page_type(page, PGT_writable_page) )
             {
                 perfc_incr(writable_mmu_updates);
                 paging_write_guest_entry(v, va, req.val, mfn);
diff --git a/xen/common/kernel.c b/xen/common/kernel.c
index 499023fae6fd..dc3cd9c3321b 100644
--- a/xen/common/kernel.c
+++ b/xen/common/kernel.c
@@ -690,6 +690,7 @@ long do_xen_version(int cmd, XEN_GUEST_HANDLE_PARAM(void) arg)
             if ( is_pv_domain(d) )
             {
                 fi.submap |= (1U << XENFEAT_mmu_pt_update_preserve_ad) |
+                             (1U << XENFEAT_mmu_pt_update_swap) |
                              (1U << XENFEAT_highmem_assist) |
                              (1U << XENFEAT_gnttab_map_avail_bits);
                 if ( IS_ENABLED(CONFIG_PV32) && VM_ASSIST(d, pae_extended_cr3) )
diff --git a/xen/include/public/features.h b/xen/include/public/features.h
index 880193094713..227f1e408e41 100644
--- a/xen/include/public/features.h
+++ b/xen/include/public/features.h
@@ -128,6 +128,9 @@
  */
 #define XENFEAT_dm_msix_all_writes        20
 
+/* x86: Does this Xen host support the MMU_PT_UPDATE_SWAP hypercall? */
+#define XENFEAT_mmu_pt_update_swap        21
+
 #define XENFEAT_NR_SUBMAPS 1
 
 #endif /* __XEN_PUBLIC_FEATURES_H__ */
diff --git a/xen/include/public/xen.h b/xen/include/public/xen.h
index 2149b8dd3808..2c403ca47ed6 100644
--- a/xen/include/public/xen.h
+++ b/xen/include/public/xen.h
@@ -349,6 +349,7 @@ DEFINE_XEN_GUEST_HANDLE(xen_ulong_t);
 #define MMU_PT_UPDATE_PRESERVE_AD  2 /* atomically: *ptr = val | (*ptr&(A|D)) */
 #define MMU_PT_UPDATE_NO_TRANSLATE 3 /* checked '*ptr = val'. ptr is MA.      */
                                      /* val never translated.                 */
+#define MMU_PT_UPDATE_SWAP         4 /* Update and return the old value. */
 
 /*
  * MMU EXTENDED OPERATIONS
-- 
2.52.0


