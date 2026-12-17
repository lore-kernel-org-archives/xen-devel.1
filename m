Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43813606A323
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FPNH9HpI
Received: from list by lists.xenproject.org with outflank-mailman.1538167.1717432 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHa1-0002fn-Gv; Thu, 17 Dec 2026 19:55:57 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538167.1717432; Thu, 17 Dec 2026 19:55:57 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHa1-0002fc-AY; Thu, 17 Dec 2026 19:55:57 +0000
Received: by outflank-mailman (input) for mailman id 1538167;
 Thu, 17 Dec 2026 19:55:55 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHZz-0002Rc-N5
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:55:55 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHZz-00CNpo-2e
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:55:55 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e3c-8faa-0a2a0a5109dd-0a2a4506e8de-14
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:54 +0100
Received: from [40.107.208.57]
 (helo=PH0PR06CU001.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e49-195a-0a2a45060019-286bd039e998-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:54 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV9PR12MB9831.namprd12.prod.outlook.com
 (2603:10b6:408:2e7::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 19:55:49 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:55:49 +0000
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
 b=UYS8h9GN8AtOETSm3GG3z6bO8q34d9MeorNIJWQLfx3wb4WycCOSK5PmBblBMWfQozOsPeG7oahG5m0P1s8VYfY+e8lTu4uNfuuam0h4gn3mP4qgSdsEsVmJu4mUBipdCJ0yrieJt4dm8nTna0kMpvgidD5VoeFP7vubcxcql4wNgULaRL0WvLf3c/fEASFJZBn/sfBeWBg913TjvtAuo0Wy9zy5pm6DxqwpyWD6Sw9WF8/bsXlU6Yzr6mGganWkGIcO1hyqBeM0vba3nFDEfaoy2vwm6dPBNyz8wUQfpoezlKKKG3J4rzDPu3CYEKu3Ad1SmHdwsSFzldFDQrqgHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8hy6JJUsG+efsjAHNmjB81+G855piAGTG+LrCs2Rmuo=;
 b=nLgDUsN+wxR2R/WjWsrUYD2kndm640TLeypXkygXYbeSCgFNcKCW7cvSg3ocArgSIyexFt15FgPs/nMQQd2im2BhHm0MCUk1RfRGsDd7krT3NOJtXKgZ99ce3ua0iSYOIygThYZY68PJ/D/V7uSIi2Ad5IZBDyQtwokDeRpPjZVenj7dskzowZ8EfQ6G13znLPAPoRFM484U1Z0/EiFfiunanCOfcTCjRtLfleyaOs2Pp5A2w/nNUMWrnD0nLo+/yt88wruMg1kcubDyztBYHNMujmyRascF3pSr8rpGTIK9dLVJSH7IM5eg2ImTr0Il2HUgSS1K7bUXCS9+ulIgkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8hy6JJUsG+efsjAHNmjB81+G855piAGTG+LrCs2Rmuo=;
 b=FPNH9HpICrX7gn2LCbFc5mrudNhwHi6BqfWxblhHUgYn3Mt5Jsh3ApYI26Q6Nlnpt41fnu5FxXBRddNPHf/C2YWZSCr2BPX6qp9UAi+7KNL6U1OP4q4I8t8NFbUjRR73bdRuL1gwOKZZ4iqc9/r6ZobWkex+uo205PwgVZYyfcM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 21/39] x86/p2m-ept: walk the EPT with the shared index when dumping it
Date: Thu, 17 Dec 2026 20:50:43 +0100
Message-ID: <20261217195101.15369-22-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MR1P264CA0180.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:58::13) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV9PR12MB9831:EE_
X-MS-Office365-Filtering-Correlation-Id: 55859644-19f8-46f4-3b5e-08df5c77bfa3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|6133799003|18002099003|22082099003|261028144727099003|261026140227099003|261022075727099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	SllGBWvqOUDtZHkCl+8Y7jONHc8udcLCQ7uaHK8KRUpEwypMb6RrZwsv8/VUbVVjo0ekLqw0xPAPamO+NYP75LxA+fl+tvcC5Kx/aVi6SXgzFhfD6oxpwFJIKjK3MbmtRk8vlanpL8OCnESo62sLmM7k6RPs2W5KspOmU3f/f4U1vSVBrZko/CdN8F87eMcnZLC/fAJJGrqBXFaI/A+Dw1mgKBH3HhS1dNRy5OkWSr7rD/EtX8cO4IlfBtOHqYm3v6gTLlL+FFEFCTNCkEKNRYkYzMgzAtexoN/qYiDmCrvKWcnyAh5vSpDpPF4NV/Zhjaw4/cuLLTZ/016giXNkBLqSan6OxI3+EEnxUi+gcS7PB3gFQWgNtU+MuTQ8CnQP884IJSXi5xoFvb17eAWNnoY4IwHlzeOYteswenKBFqAVYYGxUcIqdKWz22t42LFeuvi126RE2KTQKAyAataA06Ey5dLWAt3QBgumddIvLBVlgYIAvN/+B0ItfLSPeO6MAE62x37JLqg4XlptDn/sNmhsRm3V0qBw4jKDgPAtj2ia28d4iUBVt4wPqnI+lFwwuCvUE3VxKFfNTOsjd0p58zYBHXGvXSTh5AAKThzsnEFJax0Jt2BdQOyNWHq8OeCOwGRbQaOwFuJV5DQMwbtxzCNs0egFHmuJrkdV76pEQ/U=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261022075727099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?5b8NqXRcg4x8vYKjzlhGoJj8nQYXTQ1KC0NvtciMa2JWz9csm7CGnjW0woUw?=
 =?us-ascii?Q?6eBV1Xt59qV6MZKYm5LzMh8plMWMTNP06ob0prLQxHq+bgAlLPx7bm2SwW05?=
 =?us-ascii?Q?KrwiMoEJwfV60TVWs81zQ+1ng2A2qA/jaAQcnUjzRWFXoT1ikc1S6uqE5/zk?=
 =?us-ascii?Q?f811sPr2FF1sJqSfs+7K0slfkqGKYs3rFzY4oYWusUxxc9QvwpVDjasOjvl1?=
 =?us-ascii?Q?FclGiSL7RzZpkfoVxiSGWiuga+xm2AiGJoaVNWrbfqveCT9c/9/NZcaN75Qg?=
 =?us-ascii?Q?BV/L/FBjX7YKl5S0mjlWPGbVSQWP0O2+a/bBZ/R45DhBOg6U9QIoOvNTbDt2?=
 =?us-ascii?Q?k8bhnT76b+2pftA/QiluhMr/EmzY7W8J5YuJzfSuD2gi+jmwAdC2+uQBUfzK?=
 =?us-ascii?Q?gEphc67kiRbysTO/qhyLOcklbJLPE+cV1j2XiRIG4yhmlhDfHQNVu/ustnsB?=
 =?us-ascii?Q?RpcBqwwUXUlqLTn/HOQOBLaKnZFlaa+VaUuT+RZ/LxKgJfV6qCd0dTUCc390?=
 =?us-ascii?Q?yZtu9q5xEEZ+BX4tVAK1cylsLy5BVlqDS63Bo3DN1LXSdvHdHCwiQ5MWbqYI?=
 =?us-ascii?Q?GtIAkRpm5GQkPgoouPsnyPjPqHiyOAhDJL4w/qWh6Pe3u9Z+1zfDfHcsuGF2?=
 =?us-ascii?Q?8pse4UExRJb5pYEm8nySCbKRN2VNPWiKtT88mGXBfp97wMvxFX5+5bvNjUJ2?=
 =?us-ascii?Q?6gjbvs3iKGtd/iMt+QSxvpvrc225fKkDGa2y6B0w4IMFadsW7Ba4YAx0wmoV?=
 =?us-ascii?Q?sP7fdCI6IEjYBXC115caDjHI9M6wweDhZt9hbe9UuCreli6KKz9rZG6o6d3b?=
 =?us-ascii?Q?U6I7esP93nQbXpMF4R5mYCy106PjLI40k3GSQL7GFtI2XqPZicGHZ7pU+RiC?=
 =?us-ascii?Q?jjqiTIHSll+elgeQb7X+6CdFLFtg1sAeOVz0lZQG3agyB136T/s2Pwtd0bGh?=
 =?us-ascii?Q?IQ8JXhlXr+VDnWCmsd7YrIXhpmLXuKYamaSwBYtyz0v6POvpmtwGVpC4pqcM?=
 =?us-ascii?Q?AcpkRvPYzrvG+5maWMh0Yeo51bPJD6L1IbYRXBFjADYWg93bI8fplnj5TKSF?=
 =?us-ascii?Q?VGmLZO1PN3j4u1CUqOKGpsUciNxSxvA3539FdVHblHctcfedNtMTf+BU9kTX?=
 =?us-ascii?Q?1VXROECudEC7ePxXd34XdhGTgKh5B9n6pji/NCiI6UzCvzaLFsp+DQ2CmPId?=
 =?us-ascii?Q?QDQsOlWuueDgtE6A7iMteH5h8wdo52ugeIkCCCZI8e8BncgUF7gTh/R9qJxp?=
 =?us-ascii?Q?vxOkuroHEv9Hov5zQzEXQSRZhn/Wc6++2hAtn3r5w83fGP21d4iTFozuCxlX?=
 =?us-ascii?Q?0znLxAZUQ4kstHLuj+pkY2/q5RcNmaUmFV2HBOZBlpU+8heyu5gFjh1kb2bH?=
 =?us-ascii?Q?tPL0VZy3KXzhhIXtp9xxZ4Z9G5tjfMOsN0FpBrzrRDo9vIuuI3SM3dwdnwer?=
 =?us-ascii?Q?Y6u88EFogBJKvkwXb8JTAV42GOoCb7dxW9neh0+GXkCKQ5tzAg1/xRXU518o?=
 =?us-ascii?Q?r9r2Ezp+EGQYyu/0gNAghanP4XQkSEWeL7sFDNvJWoAUD04CesBxFJ3Ah0Y3?=
 =?us-ascii?Q?Jh2kY7o+IaqurldTXsPe2bx6SyiwhHJcYgFA69tPE26f538/3L0IfI5XvRbJ?=
 =?us-ascii?Q?gskh+S1JqolYzDQEFX3a0KH6eJr5SxsG7NgyfMH5vUYP5pM7xQQx2m3Izvrz?=
 =?us-ascii?Q?YEy6m8y9GMipCMVzLh3J3CaCwT/I37DS3Q71nAQ2FRj+Uwim?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 55859644-19f8-46f4-3b5e-08df5c77bfa3
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:55:49.7611
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: d4rI3QLBfzy0GxYZZqpFG5vt2YHsLEf9iK1Atj8QJnHkKkjnQYiboIBuyYH+IUKQEIpXp7E7/7RZCZPUwdSI/g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR12MB9831
X-purgate-ID: tlsNG-16d1c6/1797537354-F520877B-02BA3DBA/0/0
X-purgate-type: clean
X-purgate-size: 3834
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The debug key dumping the EPT walks down to each gfn with
ept_next_level().  Walk with the shared index instead, which leaves
ept_next_level() to the code updating the tables.

No functional change intended, besides the order being printed as
unsigned.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/mm/p2m-ept.c | 45 ++++++++++++++++++++++-----------------
 1 file changed, 26 insertions(+), 19 deletions(-)

diff --git a/xen/arch/x86/mm/p2m-ept.c b/xen/arch/x86/mm/p2m-ept.c
index 8e7284e57397..ff2bc1146a22 100644
--- a/xen/arch/x86/mm/p2m-ept.c
+++ b/xen/arch/x86/mm/p2m-ept.c
@@ -1458,12 +1458,10 @@ static void cf_check ept_dump_p2m_table(unsigned char key)
 {
     struct domain *d;
     ept_entry_t *table, *ept_entry;
-    int order;
-    int i;
-    unsigned long gfn, gfn_remainder;
+    unsigned int order, level;
+    unsigned long gfn;
     unsigned long record_counter = 0;
     struct p2m_domain *p2m;
-    struct ept_data *ept;
 
     rcu_read_lock(&domlist_read_lock);
 
@@ -1473,37 +1471,46 @@ static void cf_check ept_dump_p2m_table(unsigned char key)
             continue;
 
         p2m = p2m_get_hostp2m(d);
-        ept = &p2m->ept;
         printk("\ndomain%d EPT p2m table:\n", d->domain_id);
 
         for ( gfn = 0; gfn <= p2m->max_mapped_pfn; gfn += 1UL << order )
         {
             char c = 0;
-            int ret = GUEST_TABLE_MAP_FAILED;
+            bool hole = false;
 
-            gfn_remainder = gfn;
             table = map_domain_page(pagetable_get_mfn(p2m_get_pagetable(p2m)));
 
-            for ( i = ept->wl; i > 0; i-- )
+            /* Walk down to a 4k entry, a superpage or a non-present entry. */
+            for ( level = p2m->root_level; ; level-- )
             {
-                ept_entry = table + (gfn_remainder >> (i * EPT_TABLE_ORDER));
-                if ( ept_entry->emt == MTRR_NUM_TYPES )
+                ept_entry_t e, *next;
+
+                ept_entry = table + p2m_tbl_index(gfn, level);
+                if ( level == 1 )
+                    break;
+                /* No lock is held: read each table entry once to follow it. */
+                e = atomic_read_ept_entry(ept_entry);
+                if ( e.emt == MTRR_NUM_TYPES )
                     c = '?';
-                ret = ept_next_level(p2m, 1, &table, &gfn_remainder, i);
-                if ( ret != GUEST_TABLE_NORMAL_PAGE )
+                if ( !is_epte_present(&e) )
+                {
+                    hole = !p2m_is_pod(e.sa_p2mt) && !is_epte_superpage(&e);
+                    break;
+                }
+                if ( is_epte_superpage(&e) )
                     break;
+                next = map_domain_page(_mfn(e.mfn));
+                unmap_domain_page(table);
+                table = next;
             }
 
-            order = i * EPT_TABLE_ORDER;
-            ept_entry = table + (gfn_remainder >> order);
-            if ( (ret != GUEST_TABLE_MAP_FAILED ||
-                  is_epte_superpage(ept_entry)) &&
-                 is_epte_valid(ept_entry) )
+            order = (level - 1) * EPT_TABLE_ORDER;
+            if ( !hole && is_epte_valid(ept_entry) )
             {
                 if ( p2m_is_pod(ept_entry->sa_p2mt) )
-                    printk("gfn: %13lx order: %2d PoD\n", gfn, order);
+                    printk("gfn: %13lx order: %2u PoD\n", gfn, order);
                 else
-                    printk("gfn: %13lx order: %2d mfn: %13lx %c%c%c %c%c%c\n",
+                    printk("gfn: %13lx order: %2u mfn: %13lx %c%c%c %c%c%c\n",
                            gfn, order, ept_entry->mfn + 0UL,
                            ept_entry->r ? 'r' : ' ',
                            ept_entry->w ? 'w' : ' ',
-- 
2.56.1


