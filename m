Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2FDE606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:56:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IlqsQ1ql
Received: from list by lists.xenproject.org with outflank-mailman.1538286.1717576 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHaq-00020X-6u; Thu, 17 Dec 2026 19:56:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538286.1717576; Thu, 17 Dec 2026 19:56:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHap-0001zU-Ju; Thu, 17 Dec 2026 19:56:47 +0000
Received: by outflank-mailman (input) for mailman id 1538286;
 Thu, 17 Dec 2026 19:56:45 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHan-0001YU-5p
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:56:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHam-00ARBJ-J1
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:56:44 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e6e-2eae-0a2a0a5409dd-0a2a4508baf8-16
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:44 +0100
Received: from [40.93.194.51]
 (helo=SN4PR0501CU005.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e78-f659-0a2a45080019-285dc2331222-6
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:44 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV3PR12MB9233.namprd12.prod.outlook.com
 (2603:10b6:408:194::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 19:56:35 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:56:35 +0000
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
 b=pwubHEuluMRbZMBBm1nBW3TAZoXKsuipW0h1c098iknBhCjT0IBPsXhbZDhTzzSXJDfEwTL88Aj5SfYCXVGX2QlrGQY4eT8Yoav5WFaceKNAFy0PsLgsXtVWF7MsIaBOsQZz0U843paQLe61QOvVdqcMQbyWPlFOeaWhzegWwJoI0C7byOhjz9KaiHd2I7bVIudC0NUkAxwMoJ6jQipFEfy+R2qvNHrDg6CDaMklZ/cdTBGc0cyU+nL7LtBqpmjTMFQFJ/pqRrd4udyuDZnIg0RUzPHhVUcKh2ZWL4daIQWm/3YYPje/HsRDXvWnbQVRdc4NKVnztE4RiXHg7ZsDLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=quiVqSPYIwexrvVcgGcw9MYNnf7eBLmTOHEJL85U06Y=;
 b=M9/C1eNoLlnFFhrxce8Tc7UK7PNtOBNPDs3qAYo5d0tdB8ytrYI7vhcjAFPm7gAzAKWPgvAQEO1TXEhfxfCL1SoGTmrfoy4SisSd14qenDBsdP/YYHHBzpcbMptQtPCBEEwFnnSMCoQpZyqOaFQvUjt9myfbM78Ig8+h9Ae3CJpNPvS0q8ugT8GO24OUFoL8Bp0XgZEN4TpFpsAEc/oxuhqi+AeBVt+0+8bH47vQDPYixY03LBYp4ukVDR0/w5WwEX0HJa0T41wkYK+Er/kt2MPqtPVaWf/bYbrjbHs69mExbffZdm+CHigUIA/Iew9dyeYmxUqOlb3kYsvnB98qZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=quiVqSPYIwexrvVcgGcw9MYNnf7eBLmTOHEJL85U06Y=;
 b=IlqsQ1qleq/ebP3rx2LuZkUYMAfgPC26Rb1+BiQVc1WhtDqnEtDWvC4C7xkv0XjUMRKDpjAWf72Dd+kE3KUFQr6XcHR4u/C7k++UM9t++2oK3nGK1YG422wJpJI1Eux/37PkOrZF8gi8JTi9/XEgo2iAB7Fm2jAQMN0mZFG5ljc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 38/39] x86/p2m-ept: switch to the shared set_entry
Date: Thu, 17 Dec 2026 20:51:00 +0100
Message-ID: <20261217195101.15369-39-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MAD0EPF0000090A.ESPP292.PROD.OUTLOOK.COM
 (2603:10b6:140::332) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV3PR12MB9233:EE_
X-MS-Office365-Filtering-Correlation-Id: 831dd07d-5600-47c7-0438-08df5c77dade
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|56012099006|11063799006|6133799003|18002099003|22082099003|261026140227099003|261022075727099003|261028144727099003|261026121527099003|261021123027099003|261102123227099003|261021121427099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	FtJIBKG9utwdSD6c3VXq9qaBog5hutKsJs/pV/bWFswauR5/4JRgKyjKsSftX/FZ/hM8rS+57u19SbvghJRUTUGZ2/8hb32q90lDjlGU/iwIjach7Tai4uuM6wTzPLlMdI+WUCKZnIw0bhISXpspXw7LmS5H4F/OZQmyi3E68YLlBHcDg2bv/sj6ND24O7b3u4v3/XrYqIY6wQUvYw5alQ/J4ZqAqqgNHTbBpqXZzch/fx80/k3t/X0m7Bd/BhXV0pKSFnqpF4b50XwNwWRuwvwEsO7Ipx9eGTaNWuC3bU+1ugjcNffNZlAoQukqCnqKz5IjrTpymx5fvwkljSL9sWfYAqyml83XgY+y1ZG5yJK4hYX204+xNnUoJikpP1BkWhgmYpuQhrbyZL3bNlr88Wz1Yx7Y4eTZxzVXhJhimFNaNWPiH3DoVFrsIsH3Q5wNg83MCQxs5guy626ZlcqfUCt3iP6RAgIvRSM2Ddr2eriCAjBMOn3kV3U5g27iH6xVz7J2d9EEEf/O67hromfmv1u37l29mqMusgmcCQlP1+iFtc7+BBT0kAXnhL6CT1ekD7Gr1IrqqLojbl4fWmklcyJESizrmspVaAXty4Nxnjevjt4bP090rX6Oy32W340RiRQobrGHqCSOMDZeGS5vQQ1SOvQW4pY7toLNJmoVioE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(261026140227099003)(261022075727099003)(261028144727099003)(261026121527099003)(261021123027099003)(261102123227099003)(261021121427099003)(261009223027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?7ToKz41pI9j+vfUqPsWX4253CrMrNnNghtSNdaL5PEica7Tax6EDkHn5iFAc?=
 =?us-ascii?Q?otBrppvLA7wTrFyaShhGZdF75RoU0h8gKoLf1eCm1dI4IPovuZRiUrlVpUcI?=
 =?us-ascii?Q?HlkSDSM5C8iIdHE8YPd5eR6xt4Tf0UfFgprjSwxpxE6zheg2y6U8R0E2aZi5?=
 =?us-ascii?Q?zgXmtSGzJlWmJoBlrApqOluifLNj5i+bhJLzi7N/SRjGVuY8K1IbaDq6CYNk?=
 =?us-ascii?Q?HLLGaCMuhtPqa7VaxMV6c5qAeY2vDXdW4rvLx0Dip/POKLRYV9QtPGgR6nIz?=
 =?us-ascii?Q?Msip3jbbqcxMkiz9RaFihxkvCwGckpR+92LWqQ7jI2v5bpeAAmyqpnspWqst?=
 =?us-ascii?Q?a0OWr3PUW4RvvccaIyQ0/jiXaMEiT1P6tn1L1MQiUBsMQvFN1VmtLApdWnVg?=
 =?us-ascii?Q?jpG7wXTCuqkigNlFstoQM/PO4pizJDqfz6xh5oQT5LUe24d+vHXKbXSc61Du?=
 =?us-ascii?Q?b75v3ya0vAEj53u8DTIc90TSFLd6kulU5L6VFqPScCtUKyNaZ9MTNIIjB0Lv?=
 =?us-ascii?Q?JC3SuSx2ovbpk5zuIh7uYyRQfZef6nxe+piq4+TpLki11EM2Oa17LIIduKTP?=
 =?us-ascii?Q?7zB3SciIVTpv6ehwsGAxGL5PGkV8wMJ3VXF6xpXfhQ206aVGq2vzY6vpNemc?=
 =?us-ascii?Q?t5n5r6XnlQ7ZyzLi7QDQRV8yTV7h1EQhAc42DmdoPKnpDbNs3XCrVBCuvYnP?=
 =?us-ascii?Q?PzujJcWrwtBNJcvtV57Qpv7qFzOYMA6vGaLYtLiuXnTFz1ictz4WwUnIVR7a?=
 =?us-ascii?Q?k1HHbLkz5+jItLOIVIwYCqLgq1WsI3DCnumNK95Cc+UYJEbJhPFg+WT/Fx+2?=
 =?us-ascii?Q?f4j+zUTzGBC52B28WN7gFLVbHc0i++exZv7fvjNOTYcTb4zgMzy5qYByIrPw?=
 =?us-ascii?Q?/N6BxqcskSImHV++LHd/UtF70Mei5SCZY4HjPP97FIKkZXmiHag8MrRwwQJd?=
 =?us-ascii?Q?rkx5lx4gVGE6ZKqI0jdUGtASl0wk+x8QIqkfOVErt7dxwGo90E0i51C5KjUl?=
 =?us-ascii?Q?wUEEbdZ/VbSKvVg3ztKnvT3GZwzvwHQfYiWYaqMow3tXbEXB/91P7oHXwJvT?=
 =?us-ascii?Q?+Dir6Meg3BjGAMgRv8v/5n3j61S7auybj62sEo8C4sBO4UJgyvdYQZ6Vzd5v?=
 =?us-ascii?Q?49vpJKNPNbviniXakjoTc12kBnCnWVcDN0I4hRHT1RWGO4j4UgU4t63Yy33G?=
 =?us-ascii?Q?TOq4rHR7MQuLoo/+qFdywi7yHjR9OgVw4bERoUtyw8PmeNr79LM5rzcputG9?=
 =?us-ascii?Q?FrnO/skZvSFvLY5Lvvxd9FXOgwJLS5Qex9s6saPgPF/GpCoMN98QnEVANEj5?=
 =?us-ascii?Q?KKtk0ayuVXynediwCQ5gQPDu1GGVzu5GBBGF+dLLb+qMQ0tg+TohVTaO/bip?=
 =?us-ascii?Q?hv7WV4z+CwsuMym4vmBb9yyjuA9F9xGig0PSkTtVjO0WpiLeMiYC8xaCgzeI?=
 =?us-ascii?Q?KuBbAXc/G2YUk7IY7SeKyYzo/vYDik6PP36ADBU7KOGxCapyNeAKzdI7oyRf?=
 =?us-ascii?Q?XUJRqI3RTC5ZauUhb12svv6cAlWb5cu2zY/qQ/F+Cwtc50+geyi2MOmZQTkc?=
 =?us-ascii?Q?X1ktbg9PW15bSaAt6XtwiqM3N1rWhN0kwU/pfU+AP1fGQC7VTxhtlXnoLtqQ?=
 =?us-ascii?Q?y2aneGniEB0Wf6nDNrmiNi3PCIrG4Iqx3Cg20EE1+lcl+0zKtDU9xU8o/y2g?=
 =?us-ascii?Q?KN28C26B09wW9ymvWOlQ6DpygFoi/0Wk/rBK/hi1Rs0mav2u?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 831dd07d-5600-47c7-0438-08df5c77dade
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:56:35.4714
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3qFyFzvaUE1hErDAagSf/hjWrRanjIUdk3W82SP9luOudrqfK0o7lZfniXGmQoyGHNABRV4LUdLaYeFiFRuhlQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9233
X-purgate-ID: tlsNG-c1860d/1797537404-D694287B-F2DEC75D/0/0
X-purgate-type: clean
X-purgate-size: 25627
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Populate EPT entries using the shared logic.  Set the snoop bit when
required in the leaf_mask field.  ept_set_entry() stays as a wrapper,
for the set_entry hook.  ept_set_middle_entry(), ept_split_super_page(),
ept_free_entry(), ept_next_level(), atomic_write_ept_entry(),
ept_p2m_type_to_flags(), ept_nested_stale() and the GUEST_TABLE_*
constants go.

Functional changes:

 - A superpage on the way to a mapping is split one level at a time, and
   only along the way, as on the way to a range.  If a table can't be
   allocated, the levels split so far stay split.
 - With nested virtualization, splitting a superpage more than one level
   down flushes the nested p2ms once for each level split, unless the
   flush is deferred.  It used to flush them once.
 - The request is traced, as p2m-pt.c did.
 - An order above 1G fails with -EINVAL and an assertion.  A release
   build used to write a level 4 entry with the superpage bit set.
   There are no current callers that can pass such an order:
   p2m_set_entry() uses 1G at most, altp2m_get_effective_entry() passes
   the order of an existing mapping, and the other callers use 4k.
 - A debug build asserts the checks p2m-pt.c had on a superpage mapping.
 - A new table is freed, and the error returned, if the entry referring
   to it can't be written.  The walk used to assert and go on.
 - A walk that fails without having split a superpage no longer flushes
   the TLBs.
 - The IOTLB flush of shared page tables reports a modification when a
   superpage without permissions is split.  This over-reports,
   harmlessly.
 - The snoop bit is calculated once, when the p2m is set up.
 - Every table below the root now gets the page type of its level, as
   with p2m-pt.c.

When the TLBs are flushed and when the VT-d page tables are updated
doesn't change otherwise.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/mm/mm-locks.h |   2 +-
 xen/arch/x86/mm/p2m-ept.c  | 587 +------------------------------------
 2 files changed, 6 insertions(+), 583 deletions(-)

diff --git a/xen/arch/x86/mm/mm-locks.h b/xen/arch/x86/mm/mm-locks.h
index a695a28324d1..9acdc3f47bc9 100644
--- a/xen/arch/x86/mm/mm-locks.h
+++ b/xen/arch/x86/mm/mm-locks.h
@@ -256,7 +256,7 @@ declare_mm_lock(nestedp2m)
  * is found there.
  *
  * Changes made to the host p2m when in altp2m mode are propagated to the
- * altp2ms synchronously in ept_set_entry().  At that point, we will hold
+ * altp2ms synchronously in p2m_tbl_set_entry().  At that point, we will hold
  * the host p2m lock; propagating this change involves grabbing the
  * altp2m_list lock, and the locks of the individual alternate p2ms.  In
  * order to allow us to maintain locking order discipline, we split the p2m
diff --git a/xen/arch/x86/mm/p2m-ept.c b/xen/arch/x86/mm/p2m-ept.c
index fc6f04dd8a9e..1f8ab281fc25 100644
--- a/xen/arch/x86/mm/p2m-ept.c
+++ b/xen/arch/x86/mm/p2m-ept.c
@@ -22,8 +22,6 @@
 #include <asm/p2m.h>
 #include <asm/paging.h>
 
-#include <public/hvm/dm_op.h>
-
 #include "mm-locks.h"
 #include "p2m.h"
 
@@ -39,185 +37,6 @@ static bool is_epte_valid(const ept_entry_t *e)
     return ((e->epte & ~(1ul << 63)) != 0 && e->sa_p2mt != p2m_invalid);
 }
 
-/*
- * Whether replacing 'old' by 'new' leaves stale copies in the nested p2ms.  A
- * nested p2m entry copies the frame and the permissions of a host entry.  The
- * copy is stale if the host entry changes frame, loses a permission or its
- * dirty flag, or gets marked for re-calculation.
- */
-static bool ept_nested_stale(ept_entry_t old, ept_entry_t new)
-{
-    const ept_entry_t perms = { .r = 1, .w = 1, .x = 1, .pw = 1, .d = 1 };
-    const uint64_t allowed = old.epte & perms.epte;
-
-    /* An entry that isn't present has no copy. */
-    if ( !is_epte_present(&old) )
-        return false;
-
-    return old.mfn != new.mfn || (allowed & ~new.epte) ||
-           (new.emt == MTRR_NUM_TYPES && old.emt != MTRR_NUM_TYPES) ||
-           (new.recalc && !old.recalc);
-}
-
-/* returns : 0 for success, -errno otherwise */
-static int atomic_write_ept_entry(struct p2m_domain *p2m,
-                                  ept_entry_t *entryptr, ept_entry_t new,
-                                  int level)
-{
-    ept_entry_t old = atomic_read_ept_entry(entryptr);
-    int rc = p2m_entry_modify(p2m, new.sa_p2mt, entryptr->sa_p2mt,
-                              _mfn(new.mfn), _mfn(entryptr->mfn), level + 1);
-
-    if ( rc )
-        return rc;
-
-    write_atomic(&entryptr->epte, new.epte);
-
-    /*
-     * The recalc field on the EPT is used to signal either that a
-     * recalculation of the EMT field is required (which doesn't effect the
-     * IOMMU), or a type change. Type changes can only be between ram_rw,
-     * logdirty and ioreq_server: changes to/from logdirty won't work well with
-     * an IOMMU anyway, as IOMMU #PFs are not synchronous and will lead to
-     * aborts, and changes to/from ioreq_server are already fully flushed
-     * before returning to guest context (see
-     * XEN_DMOP_map_mem_type_to_ioreq_server).
-     */
-    if ( !new.recalc && p2m_is_hostp2m(p2m) &&
-         iommu_use_hap_pt(p2m->domain) )
-        iommu_sync_cache(entryptr, sizeof(*entryptr));
-
-    if ( nestedhvm_enabled(p2m->domain) && !p2m_is_nestedp2m(p2m) &&
-         !p2m->defer_nested_flush && ept_nested_stale(old, new) )
-        p2m_flush_nestedp2m(p2m->domain);
-
-    return 0;
-}
-
-static void ept_p2m_type_to_flags(const struct p2m_domain *p2m,
-                                  ept_entry_t *entry)
-{
-    /*
-     * First apply type permissions.
-     *
-     * A/D bits are also manually set to avoid overhead of MMU having to set
-     * them later. Both A/D bits are safe to be updated directly as they are
-     * ignored by processor if EPT A/D bits is not turned on.
-     *
-     * A bit is set for all present p2m types in middle and leaf EPT entries.
-     * D bit is set for all writable types in EPT leaf entry, except for
-     * log-dirty type with PML.
-     */
-    switch ( entry->sa_p2mt )
-    {
-        case p2m_invalid:
-        case p2m_mmio_dm:
-        case p2m_populate_on_demand:
-        case p2m_ram_paging_out:
-        case p2m_ram_paged:
-        case p2m_ram_paging_in:
-        default:
-            entry->r = entry->w = entry->x = 0;
-            break;
-        case p2m_ram_rw:
-            entry->r = entry->w = entry->x = 1;
-            entry->a = entry->d = !!cpu_has_vmx_ept_ad;
-            break;
-        case p2m_ioreq_server:
-            entry->r = 1;
-            entry->w = !(p2m->ioreq.flags & XEN_DMOP_IOREQ_MEM_ACCESS_WRITE);
-            entry->x = 0;
-            entry->a = !!cpu_has_vmx_ept_ad;
-            entry->d = entry->w && entry->a;
-            break;
-        case p2m_mmio_direct:
-            entry->r = entry->x = 1;
-            entry->w = !rangeset_contains_singleton(mmio_ro_ranges,
-                                                    entry->mfn);
-            ASSERT(entry->w || !is_epte_superpage(entry));
-            entry->a = !!cpu_has_vmx_ept_ad;
-            entry->d = entry->w && cpu_has_vmx_ept_ad;
-            break;
-        case p2m_ram_logdirty:
-            entry->r = entry->x = 1;
-            /*
-             * In case of PML, we don't have to write protect 4K page, but
-             * only need to clear D-bit for it, but we still need to write
-             * protect super page in order to split it to 4K pages in EPT
-             * violation.
-             */
-            if ( vmx_domain_pml_enabled(p2m->domain) &&
-                 !is_epte_superpage(entry) )
-                entry->w = 1;
-            else
-                entry->w = 0;
-            entry->a = !!cpu_has_vmx_ept_ad;
-            /* For both PML or non-PML cases we clear D bit anyway */
-            entry->d = 0;
-            break;
-        case p2m_ram_ro:
-        case p2m_ram_shared:
-            entry->r = entry->x = 1;
-            entry->w = 0;
-            entry->a = !!cpu_has_vmx_ept_ad;
-            entry->d = 0;
-            break;
-        case p2m_grant_map_rw:
-        case p2m_map_foreign:
-            entry->r = entry->w = 1;
-            entry->x = 0;
-            entry->a = entry->d = !!cpu_has_vmx_ept_ad;
-            break;
-        case p2m_grant_map_ro:
-            entry->r = 1;
-            entry->w = entry->x = 0;
-            entry->a = !!cpu_has_vmx_ept_ad;
-            entry->d = 0;
-            break;
-    }
-
-    /* Then restrict with access permissions */
-    entry->pw = 0;
-    switch ( entry->access )
-    {
-        case p2m_access_n:
-        case p2m_access_n2rwx:
-            entry->r = entry->w = entry->x = 0;
-            break;
-        case p2m_access_r_pw:
-            entry->pw = !!cpu_has_vmx_ept_paging_write;
-            fallthrough;
-        case p2m_access_r:
-            entry->w = entry->x = 0;
-            break;
-        case p2m_access_w:
-            entry->r = entry->x = 0;
-            break;
-        case p2m_access_x:
-            entry->r = entry->w = 0;
-            break;
-        case p2m_access_rx:
-        case p2m_access_rx2rw:
-            entry->w = 0;
-            break;
-        case p2m_access_wx:
-            entry->r = 0;
-            break;
-        case p2m_access_rw:
-            entry->x = 0;
-            break;           
-        case p2m_access_rwx:
-            break;
-    }
-    
-    /*
-     * Don't create executable superpages if we need to shatter them to
-     * protect against CVE-2018-12207.
-     */
-    if ( !p2m->domain->arch.hvm.vmx.exec_sp && is_epte_superpage(entry) )
-        entry->x = 0;
-}
-
 /*
  * Adjust the permissions of a type for EPT.  With PML a 4k log-dirty page
  * isn't write protected: only its D bit is left clear.  A superpage is still
@@ -257,191 +76,6 @@ static bool cf_check ept_memory_type(const struct p2m_domain *p2m,
     return true;
 }
 
-#define GUEST_TABLE_MAP_FAILED  0
-#define GUEST_TABLE_NORMAL_PAGE 1
-#define GUEST_TABLE_SUPER_PAGE  2
-#define GUEST_TABLE_POD_PAGE    3
-
-/* Fill in middle level of ept table; return pointer to mapped new table. */
-static ept_entry_t *ept_set_middle_entry(struct p2m_domain *p2m,
-                                         ept_entry_t *ept_entry)
-{
-    mfn_t mfn;
-    ept_entry_t *table;
-    unsigned int i;
-
-    mfn = p2m_alloc_ptp(p2m, 0);
-    if ( mfn_eq(mfn, INVALID_MFN) )
-        return NULL;
-
-    table = map_domain_page(mfn);
-
-    for ( i = 0; i < EPT_PAGETABLE_ENTRIES; i++ )
-        table[i].suppress_ve = 1;
-
-    ept_entry->epte = 0;
-    ept_entry->mfn = mfn_x(mfn);
-
-    ept_entry->r = ept_entry->w = ept_entry->x = 1;
-    /* Manually set A bit to avoid overhead of MMU having to write it later. */
-    ept_entry->a = !!cpu_has_vmx_ept_ad;
-
-    ept_entry->suppress_ve = 1;
-
-    return table;
-}
-
-/* free ept sub tree behind an entry */
-static void ept_free_entry(struct p2m_domain *p2m, ept_entry_t *ept_entry, int level)
-{
-    /* End if the entry is a leaf entry. */
-    if ( level == 0 || !is_epte_present(ept_entry) ||
-         is_epte_superpage(ept_entry) )
-        return;
-
-    if ( level > 1 )
-    {
-        ept_entry_t *epte = map_domain_page(_mfn(ept_entry->mfn));
-        for ( int i = 0; i < EPT_PAGETABLE_ENTRIES; i++ )
-            ept_free_entry(p2m, epte + i, level - 1);
-        unmap_domain_page(epte);
-    }
-
-    p2m_free_ptp(p2m, mfn_to_page(_mfn(ept_entry->mfn)));
-}
-
-static bool ept_split_super_page(
-    struct p2m_domain *p2m, ept_entry_t *ept_entry,
-    unsigned int level, unsigned int target)
-{
-    ept_entry_t new_ept, *table;
-    uint64_t trunk;
-    unsigned int i;
-    bool rv = true;
-
-    /* End if the entry is a leaf entry or reaches the target level. */
-    if ( level <= target )
-        return 1;
-
-    ASSERT(is_epte_superpage(ept_entry));
-
-    table = ept_set_middle_entry(p2m, &new_ept);
-    if ( !table )
-        return 0;
-
-    trunk = 1UL << ((level - 1) * EPT_TABLE_ORDER);
-
-    for ( i = 0; i < EPT_PAGETABLE_ENTRIES; i++ )
-    {
-        ept_entry_t *epte = table + i;
-
-        *epte = *ept_entry;
-        epte->sp = (level > 1);
-        /* OR, so that a frame of INVALID_MFN stays all ones. */
-        epte->mfn |= i * trunk;
-        epte->snp = is_iommu_enabled(p2m->domain) && iommu_snoop;
-
-        ept_p2m_type_to_flags(p2m, epte);
-
-        /*
-         * A superpage that isn't present has no valid memory type.  Make
-         * the memory type of each new entry that is present invalid, so
-         * that it is calculated on first use.
-         */
-        if ( !is_epte_present(ept_entry) && is_epte_present(epte) )
-            epte->emt = MTRR_NUM_TYPES;
-
-        if ( (level - 1) == target )
-            continue;
-
-        ASSERT(is_epte_superpage(epte));
-
-        if ( !(rv = ept_split_super_page(p2m, epte, level - 1, target)) )
-            break;
-    }
-
-    if ( p2m_is_hostp2m(p2m) && iommu_use_hap_pt(p2m->domain) )
-        iommu_sync_cache(table, EPT_PAGETABLE_ENTRIES * sizeof(ept_entry_t));
-
-    unmap_domain_page(table);
-
-    /* Even failed we should install the newly allocated ept page. */
-    *ept_entry = new_ept;
-
-    return rv;
-}
-
-/* Take the currently mapped table, find the corresponding gfn entry,
- * and map the next table, if available.  If the entry is empty
- * and read_only is set, 
- * Return values:
- *  GUEST_TABLE_MAP_FAILED: Failed to map.  Either read_only was set and the
- *   entry was empty, or allocating a new page failed.
- *  GUEST_TABLE_NORMAL_PAGE: next level mapped normally
- *  GUEST_TABLE_SUPER_PAGE:
- *   The next entry points to a superpage, and caller indicates
- *   that they are going to the superpage level, or are only doing
- *   a read.
- *  GUEST_TABLE_POD:
- *   The next entry is marked populate-on-demand.
- */
-static int ept_next_level(struct p2m_domain *p2m, bool read_only,
-                          ept_entry_t **table, unsigned long *gfn_remainder,
-                          int next_level)
-{
-    ept_entry_t *ept_entry, *next = NULL, e;
-    u32 shift, index;
-
-    ASSERT(next_level);
-
-    shift = next_level * EPT_TABLE_ORDER;
-
-    index = *gfn_remainder >> shift;
-
-    /* index must be falling into the page */
-    ASSERT(index < EPT_PAGETABLE_ENTRIES);
-
-    ept_entry = (*table) + index;
-
-    /* ept_next_level() is called (sometimes) without a lock.  Read
-     * the entry once, and act on the "cached" entry after that to
-     * avoid races. */
-    e = atomic_read_ept_entry(ept_entry);
-
-    if ( !is_epte_present(&e) )
-    {
-        int rc;
-
-        if ( p2m_is_pod(e.sa_p2mt) )
-            return GUEST_TABLE_POD_PAGE;
-
-        if ( read_only )
-            return GUEST_TABLE_MAP_FAILED;
-
-        /* A superpage that isn't present has a type and a frame: split it. */
-        if ( is_epte_superpage(&e) )
-            return GUEST_TABLE_SUPER_PAGE;
-
-        next = ept_set_middle_entry(p2m, &e);
-        if ( !next )
-            return GUEST_TABLE_MAP_FAILED;
-
-        if ( p2m_is_hostp2m(p2m) && iommu_use_hap_pt(p2m->domain) )
-            iommu_sync_cache(next, EPT_PAGETABLE_ENTRIES * sizeof(ept_entry_t));
-
-        rc = atomic_write_ept_entry(p2m, ept_entry, e, next_level);
-        ASSERT(rc == 0);
-    }
-    /* The only time sp would be set here is if we had hit a superpage */
-    else if ( is_epte_superpage(&e) )
-        return GUEST_TABLE_SUPER_PAGE;
-
-    unmap_domain_page(*table);
-    *table = next ?: map_domain_page(_mfn(e.mfn));
-    *gfn_remainder &= (1UL << shift) - 1;
-    return GUEST_TABLE_NORMAL_PAGE;
-}
-
 int epte_get_entry_emt(struct domain *d, gfn_t gfn, mfn_t mfn,
                        unsigned int order, bool *ipat, p2m_type_t type)
 {
@@ -588,225 +222,12 @@ static int cf_check resolve_misconfig(struct p2m_domain *p2m, unsigned long gfn)
     return p2m_tbl_recalc(p2m, gfn);
 }
 
-/*
- * ept_set_entry() computes 'need_modify_vtd_table' for itself,
- * by observing whether any gfn->mfn translations are modified.
- *
- * Returns: 0 for success, -errno for failure
- */
 static int cf_check
 ept_set_entry(struct p2m_domain *p2m, gfn_t gfn_, mfn_t mfn,
               unsigned int order, p2m_type_t p2mt, p2m_access_t p2ma,
               int sve)
 {
-    ept_entry_t *table, *ept_entry = NULL;
-    unsigned long gfn = gfn_x(gfn_);
-    unsigned long gfn_remainder = gfn;
-    unsigned int i, target = order / EPT_TABLE_ORDER;
-    unsigned long fn_mask = !mfn_eq(mfn, INVALID_MFN) ? (gfn | mfn_x(mfn)) : gfn;
-    int ret, rc = 0;
-    bool entry_written = false;
-    bool need_modify_vtd_table = true;
-    bool vtd_pte_present = false;
-    unsigned int iommu_flags = p2m_get_iommu_flags(p2mt, p2ma, mfn);
-    bool needs_sync = true;
-    ept_entry_t old_entry = { .epte = 0 };
-    ept_entry_t new_entry = { .epte = 0 };
-    struct ept_data *ept = &p2m->ept;
-    struct domain *d = p2m->domain;
-
-    ASSERT(ept);
-
-    /*
-     * the caller must make sure:
-     * 1. passing valid gfn and mfn at order boundary.
-     * 2. gfn not exceeding guest physical address width.
-     * 3. passing a valid order.
-     */
-    if ( (fn_mask & ((1UL << order) - 1)) ||
-         ((u64)gfn >> ((ept->wl + 1) * EPT_TABLE_ORDER)) ||
-         (order % EPT_TABLE_ORDER) )
-        return -EINVAL;
-
-    /* Carry out any eventually pending earlier changes first. */
-    ret = resolve_misconfig(p2m, gfn);
-    if ( ret < 0 )
-        return ret;
-
-    ASSERT((target == 2 && hap_has_1gb) ||
-           (target == 1 && hap_has_2mb) ||
-           (target == 0));
-    ASSERT(!p2m_is_foreign(p2mt) || target == 0);
-
-    table = map_domain_page(pagetable_get_mfn(p2m_get_pagetable(p2m)));
-
-    ret = GUEST_TABLE_MAP_FAILED;
-    for ( i = ept->wl; i > target; i-- )
-    {
-        ret = ept_next_level(p2m, 0, &table, &gfn_remainder, i);
-        if ( ret == GUEST_TABLE_MAP_FAILED )
-        {
-            rc = -ENOMEM;
-            goto out;
-        }
-        if ( ret != GUEST_TABLE_NORMAL_PAGE )
-            break;
-    }
-
-    ASSERT(ret != GUEST_TABLE_POD_PAGE || i != target);
-
-    ept_entry = table + (gfn_remainder >> (i * EPT_TABLE_ORDER));
-
-    /* In case VT-d uses same page table, this flag is needed by VT-d */ 
-    vtd_pte_present = is_epte_present(ept_entry);
-
-    /*
-     * If we're here with i > target, we must be at a leaf node, and
-     * we need to break up the superpage.
-     *
-     * If we're here with i == target and i > 0, we need to check to see
-     * if we're replacing a non-leaf entry (i.e., pointing to an N-1 table)
-     * with a leaf entry (a 1GiB or 2MiB page), and handle things appropriately.
-     */
-
-    if ( i == target )
-    {
-        /* We reached the target level. */
-
-        /* No need to flush if the old entry wasn't valid */
-        if ( !is_epte_present(ept_entry) )
-            needs_sync = 0;
-
-        /* If we're replacing a non-leaf entry with a leaf entry (1GiB or 2MiB),
-         * the intermediate tables will be freed below after the ept flush
-         *
-         * Read-then-write is OK because we hold the p2m lock. */
-        old_entry = *ept_entry;
-    }
-    else
-    {
-        /* We need to split the original page. */
-        ept_entry_t split_ept_entry;
-
-        ASSERT(is_epte_superpage(ept_entry));
-
-        split_ept_entry = atomic_read_ept_entry(ept_entry);
-
-        if ( !ept_split_super_page(p2m, &split_ept_entry, i, target) )
-        {
-            ept_free_entry(p2m, &split_ept_entry, i);
-            rc = -ENOMEM;
-            goto out;
-        }
-
-        /* now install the newly split ept sub-tree */
-        /* NB: please make sure domian is paused and no in-fly VT-d DMA. */
-        rc = atomic_write_ept_entry(p2m, ept_entry, split_ept_entry, i);
-        ASSERT(rc == 0);
-
-        /* then move to the level we want to make real changes */
-        for ( ; i > target; i-- )
-            if ( ept_next_level(p2m, 0, &table, &gfn_remainder, i) !=
-                 GUEST_TABLE_NORMAL_PAGE )
-                break;
-        /* We just installed the pages we need. */
-        ASSERT(i == target);
-
-        ept_entry = table + (gfn_remainder >> (i * EPT_TABLE_ORDER));
-    }
-
-    if ( mfn_valid(mfn) || p2m_allows_invalid_mfn(p2mt) )
-    {
-        new_entry.sp = !!i;
-        new_entry.sa_p2mt = p2mt;
-        new_entry.access = p2ma;
-        new_entry.snp = is_iommu_enabled(d) && iommu_snoop;
-
-        /* the caller should take care of the previous page */
-        new_entry.mfn = mfn_x(mfn);
-
-        /* Safe to read-then-write because we hold the p2m lock */
-        if ( ept_entry->mfn == new_entry.mfn &&
-             p2m_get_iommu_flags(is_epte_valid(ept_entry) ? ept_entry->sa_p2mt
-                                                          : p2m_invalid,
-                                 ept_entry->access,
-                                 _mfn(ept_entry->mfn)) == iommu_flags )
-            need_modify_vtd_table = 0;
-
-        ept_p2m_type_to_flags(p2m, &new_entry);
-
-        if ( is_epte_present(&new_entry) )
-        {
-            bool ipat;
-            int emt = epte_get_entry_emt(p2m->domain, _gfn(gfn), mfn,
-                                         i * EPT_TABLE_ORDER, &ipat,
-                                         p2mt);
-
-            BUG_ON(mfn_eq(mfn, INVALID_MFN));
-
-            if ( emt >= 0 )
-                new_entry.emt = emt;
-            else /* p2m_tbl_recalc_fault() will need to take care of this. */
-                new_entry.emt = MTRR_NUM_TYPES;
-            new_entry.ipat = ipat;
-        }
-    }
-
-    if ( sve != -1 )
-        new_entry.suppress_ve = !!sve;
-    else
-        new_entry.suppress_ve = is_epte_valid(&old_entry) ?
-                                    old_entry.suppress_ve : 1;
-
-    rc = atomic_write_ept_entry(p2m, ept_entry, new_entry, target);
-    if ( unlikely(rc) )
-        old_entry.epte = 0;
-    else
-    {
-        entry_written = 1;
-
-        if ( p2mt != p2m_invalid &&
-             (gfn + (1UL << order) - 1 > p2m->max_mapped_pfn) )
-            /* Track the highest gfn for which we have ever had a valid mapping */
-            p2m->max_mapped_pfn = gfn + (1UL << order) - 1;
-    }
-
-out:
-    if ( needs_sync )
-        ept_sync_domain(p2m);
-
-    /* For host p2m, may need to change VT-d page table.*/
-    if ( rc == 0 && p2m_is_hostp2m(p2m) &&
-         need_modify_vtd_table )
-    {
-        if ( iommu_use_hap_pt(d) && !this_cpu(iommu_dont_flush_iotlb) )
-            rc = iommu_iotlb_flush(d, _dfn(gfn), 1ul << order,
-                                   (iommu_flags ? IOMMU_FLUSHF_added : 0) |
-                                   (vtd_pte_present ? IOMMU_FLUSHF_modified
-                                                    : 0));
-        else if ( need_iommu_pt_sync(d) )
-            rc = iommu_flags ?
-                iommu_legacy_map(d, _dfn(gfn), mfn, 1ul << order, iommu_flags) :
-                iommu_legacy_unmap(d, _dfn(gfn), 1ul << order);
-    }
-
-    unmap_domain_page(table);
-
-    /* Release the old intermediate tables, if any.  This has to be the
-       last thing we do, after the ept_sync_domain() and removal
-       from the iommu tables, so as to avoid a potential
-       use-after-free. */
-    if ( is_epte_present(&old_entry) )
-        ept_free_entry(p2m, &old_entry, target);
-
-    if ( hvm_altp2m_supported() && entry_written && p2m_is_hostp2m(p2m) )
-    {
-        ret = p2m_altp2m_propagate_change(d, _gfn(gfn), mfn, order, p2mt, p2ma);
-        if ( !rc )
-            rc = ret;
-    }
-
-    return rc;
+    return p2m_tbl_set_entry(p2m, gfn_, mfn, order, p2mt, p2ma, sve);
 }
 
 /* Read ept p2m entries */
@@ -842,7 +263,6 @@ void ept_walk_table(struct domain *d, unsigned long gfn)
         ept_entry_t *ept_entry, *next;
         u32 index;
 
-        /* Stolen from ept_next_level */
         index = gfn_remainder >> (i*EPT_TABLE_ORDER);
         ept_entry = table + index;
 
@@ -966,7 +386,7 @@ static void ept_enable_pml(struct p2m_domain *p2m)
 
     /*
      * No need to return whether vmx_domain_enable_pml has succeeded, as
-     * ept_p2m_type_to_flags will do the check, and write protection will be
+     * ept_adjust_perms() will do the check, and write protection will be
      * used if PML is not enabled.
      */
     if ( vmx_domain_enable_pml(p2m->domain) )
@@ -1110,6 +530,9 @@ int ept_p2m_init(struct p2m_domain *p2m)
      */
     p2m->read_extra_mask = (ept_entry_t){ .a = !!cpu_has_vmx_ept_ad }.epte;
     p2m->write_extra_mask = (ept_entry_t){ .d = !!cpu_has_vmx_ept_ad }.epte;
+    /* The snoop bit, for page tables shared with VT-d. */
+    p2m->leaf_mask = (ept_entry_t){
+        .snp = is_iommu_enabled(p2m->domain) && iommu_snoop }.epte;
     p2m->memtype_mask = (ept_entry_t){ .emt = 7, .ipat = 1 }.epte;
 
     /* The hooks. */
-- 
2.56.1


