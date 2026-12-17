Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE18F606A32C
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PDMu/TyW
Received: from list by lists.xenproject.org with outflank-mailman.1538158.1717405 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZw-0001du-0u; Thu, 17 Dec 2026 19:55:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538158.1717405; Thu, 17 Dec 2026 19:55:51 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZv-0001dZ-RR; Thu, 17 Dec 2026 19:55:51 +0000
Received: by outflank-mailman (input) for mailman id 1538158;
 Thu, 17 Dec 2026 19:55:50 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHZu-0001KW-H4
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:55:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHZt-008Z2Y-UA
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:55:49 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e31-bab6-0a2a0a5309dd-0a2a4507b736-20
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:49 +0100
Received: from [40.93.196.29]
 (helo=SA9PR02CU001.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e39-b4ea-0a2a45070019-285dc41dc1f1-5
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:49 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV0PR12MB307006.namprd12.prod.outlook.com
 (2603:10b6:408:3b8::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 19:55:43 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:55:41 +0000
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
 b=oJG1KxY3sWFBExUPG9NfGO8OuOeEY5p+QLYAwB5b+Za6ZVOYRYsRDBkBWTISZt56Ig0dea5qBR/C+0ZnYbKuVLVh8WAbtlW5JfSxC9mk9SO+0LfH3aTXoiMEdjz6JJ/WYKwtLvaEmQBtac74r68WCVbEih1MCZHFNVcD2a58BRb7nppNYEZ71kpZXgQ68SNVK7KDyNHFXlSmR6gtgl5kyz26jiboHm8I33/Xrg2szKTILIKW6vYOoHDlrFK7bYPvjHkJVK0Oa/HCKpf2r0tRUnxJ1wVKxzQGW/s7ibDczQnggc85IreO54Zgrrm0SXZn304eyTkxANehOmzbttEXgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+P8uw5fswXJsVNb1MECSlIgACciJ7BItK/dzyDMMe4U=;
 b=CxWuHOBe9lkFiwEdJGSC5C/E3c4HFstnNSXL7Ir0lNgnuXdbtr6+0Gy5K9c5JFgr2nyzai/kO/YKyZY3zb3bvpAnqe+gwgn8V6PA/uO8EY1rjV0CZj35qivkwt599wUQ8gnhLo/XjR83gAHgjDb6Y2DPQq3Pth9gCYsiSg21XZD/MPpm8EYJUOsgLSM0pAnyQ5Ugvt8XQKgJCvW3kF5pgh/MG0S+IMsiyk2MT9LyruefivdEienwz8OxwTQ+yEgZBk0znYONemlFrnOpW8FKpbQJsItEcQzZlWJUcbLAi0v0rPOUH6gFe5dLJQSh58VNksy3Bfh5rCMLdv6+5QkoLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+P8uw5fswXJsVNb1MECSlIgACciJ7BItK/dzyDMMe4U=;
 b=PDMu/TyWJfsF1Dzl7GX502KfjckSgwt1pKZ6eUkev+8r8uSm+Mdo1g7qFVI/MRd5qAl1XbvWSHLcBi5ulFaLQaegKafgb9GcMBCJNrfydFs/jZp3Dh9FtTYG0D5nZR9NFPX//o1bREMgxXzxM/MTCc07l3NIDlbhEiPjfN040Ns=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 18/39] x86/p2m-ept: only write back the entries of the host p2m for the IOMMU
Date: Thu, 17 Dec 2026 20:50:40 +0100
Message-ID: <20261217195101.15369-19-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MR1P264CA0183.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:58::17) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV0PR12MB307006:EE_
X-MS-Office365-Filtering-Correlation-Id: 70d2fbfe-45fd-495a-86ce-08df5c77ba77
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|261021121427099003|11063799006|261026140227099003|261021123027099003|261026121527099003|261009223027099003|261022105027099003|22082099003|18002099003|56012099006|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	cC/3S0kI5KiU/VaMPm9U4sG/quyZ/pSX0kkb2+wTh16DUuYkuHOWefV+tOdu7n0VganNhk42p+d5Te5x2IcMPWKSCY8BR9DZoHhU5OWl3ySPSNi4aYgo41VwIqRXcSBFG7CXMg5RxPCHfA30T/MkS7XPqfdrBk3uhkmZM/VkZIBcm4gMAOe+MK9eeukBQZHopbqLp+3Y3YLM9k3JY2BnXEz86qCf1+teimPp4O1FPFjH+yeVNHVedULUypRORfhMMUSdEZt5efpw4SgOxWX0ZU4vBPz3oCZ4FRWOOQkoaCn1TrA29UIrI+CukNU25LvPfRuXyzcdoJqs9yAQnboMTTFXeVyCNnYiFAWlx+dViAkS9LUQFlEYbl7A61GNX78HwgKaChBjMB7lRknWh2tnp3AVnln3yYPtUY3n8o5lleh8GLvQJ517CDW7k06bDngHpk2NTZ7Gv6tCq8JbEnU2nBI58lcYfuF99DOLItf6ESz5nVTby89Tv7myfy41OjnNbfbAkezwnikueOowt3Fvt5369QdBlfG+1C+AlUY7bpSSimZ9mJfcI5dJHIKFUFnjZffrS7IytIj3BTpieN8vZm5BeLphtGtOcpyx055Kn4dl82pxnCtRDj1hnYn2aGxWGtXHnJpCXbGE6iAPLnYDQ55lMf0z+gW2neyjGqZIZls=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(261021121427099003)(11063799006)(261026140227099003)(261021123027099003)(261026121527099003)(261009223027099003)(261022105027099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?kteAiT6o/p65UimPaHe9TlCYwdMx/xohUCwMc9k6b1hoM5dRSpL/FsqgiITt?=
 =?us-ascii?Q?d197u+DR73o5tcGCPnPUURLovvAsTzsHDnSsC/IKZCt1bjOOpTvs+JnZa8hz?=
 =?us-ascii?Q?VERvGGjdqgsCsOKXfURqA1GK4mTQMZc9Ljryq4Zjf3I3DJ7rRDZTSho7n1dE?=
 =?us-ascii?Q?wauAyp/QdsYX4efGUtYF//Za6emIxYRiKjwwHWdkALP75cJtPvNIVj5bJqRv?=
 =?us-ascii?Q?ryD0H0lrlc7Jm8KrZZfxAGtjJlI2xgcpyUMITkdOb4dTzOb3a9czFmRA7rmF?=
 =?us-ascii?Q?1IHmgbsykQo0j1OGlu7jPCejqX9nLY+IYUM3W+lFwKPeQ1BS5hB9SU9wzcST?=
 =?us-ascii?Q?HP4kuEXy+zxloeS/p6jV1dNT1un85Xc5gjoShcZK2bZqtvPzDr445V8UkVwx?=
 =?us-ascii?Q?p6gYsG0V4AAL8yd3j54oySqPdm5ThfM/BmrFriAw9YGXaayypCKvOS0T34ZI?=
 =?us-ascii?Q?O8nWS7kEXgYuuE6sVkMZz3NxzxryfDwsmjSZPKVhEOVd7PkbHwgJfgmCB8Yr?=
 =?us-ascii?Q?szaSI+kGwh5WEP1mLQVHRUK8GVSvlNCRjepW97+APEcIBNItOm+qacwS6+/0?=
 =?us-ascii?Q?D7e1eyDg/jqvlvw/E1ONsQJis25JhO4G7K6gwoMeRAQs+z9q9Fch9qhSceGw?=
 =?us-ascii?Q?NHwEFx5V7qApEtrRfyt912glS4v5D2lWA3N9Tn9s3j9bYscmS867WjW/1WaV?=
 =?us-ascii?Q?RQGPM/99VMt8RW5DUUDHMubkTk38l/YU3TVhrXVeG4NHobRKmMgFE7dmiwgb?=
 =?us-ascii?Q?2JsDngnagwWTfTw29Z89QokjVQC2x+w7KPAS8lAuFdAwUUC3wQRHO8pGEyOA?=
 =?us-ascii?Q?H8VuH/lrQkniuAAkf9EhOzkLYkTJXfEsh5MIvXgmTQk1BixHqRN3RkUeM1Ss?=
 =?us-ascii?Q?/JwZT7PmCa/ROjaOFMw5A3FXp7Z5IOKqm04hd44u/ACO/Dmw2V6FYit7bJow?=
 =?us-ascii?Q?XQaVvvnw/7ZshnqnAxl9kkWt4lCf8LGdplv8ZmuVm3mE+drAFelny5Pbhzfg?=
 =?us-ascii?Q?WUu35ohxdLp1B/Pek6u1ZTMZwNa4KH6ojbxlTlB9/1+K93CLsObBn77r5G+9?=
 =?us-ascii?Q?PoZ5Of/QR9OW/qOaV5fJ65eFh2r4IbWrsm5lYLvoCWEP/7WvaFc5duSiMGaJ?=
 =?us-ascii?Q?raTQ9IMMQkySwqIUE91r/y4RuUHxbfqo5Bs0oTSUUnSPKDpxyJCLw9MXN1Gd?=
 =?us-ascii?Q?w7jVPx9CHj5fHq/ptRujZBmptozemBLy1J/o9W6liz/x9nXs+mLOyzZhNBmT?=
 =?us-ascii?Q?PLsOgWqY9cD4TRmM1tRInmiO5gJxYQYk+T1jMnBL2Hsm9AP0vTv+v0S+WrvR?=
 =?us-ascii?Q?pzRJbIQIRSZZWMzuXpgQ25uq31EVVuDPeC4DLbP/6pHy95oK9eXE3uuYmZrA?=
 =?us-ascii?Q?1y0TIbBD1n1wqjTmb/9PSKWdnSeJkVzQVPzzwzf8CLsIWdhfNbTleWxGMs40?=
 =?us-ascii?Q?iG0aLfEkMoYhR+pkDUJX16iJEw8YwzPIGzWD+SNfREwcZVJf5R4ga0DSm+iG?=
 =?us-ascii?Q?JBo8rOovhjJWtA4ynG00jNb4esdKVQ7Pihy3omuGuKKV1W7qhZVy4hLpTY+W?=
 =?us-ascii?Q?Do3xBRC2gTAr3lsBEGeYCw/uR+Ms1rieevuo4m2KVLY5rlWNWvZAb82fk6Aw?=
 =?us-ascii?Q?cMfM18pZO3y5fzo/nTER+9GNZRPCQZU07eiOL260khbxS7wV9jtUnZkIgAZz?=
 =?us-ascii?Q?Gp3HLOzTmO8V7rlibSEIko/JNy+ZrZCQdWuOTN6QfnLfygVq?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 70d2fbfe-45fd-495a-86ce-08df5c77ba77
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:55:41.0690
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aFiW5juawEmxNLZdp7/fgSZA0P7PQMGlTa/KSIGYnR8ZmdMxMK66LyesrEFtqrJ1EJFtW+dFFvZJtq+K/cd4xQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB307006
X-purgate-ID: tlsNG-ef75cf/1797537349-A74D3AE4-805D0C70/0/0
X-purgate-type: clean
X-purgate-size: 1883
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

EPT writes entries and new tables back from the cache if the domain has
an IOMMU that shares the page tables but doesn't snoop the cache.  The
check, iommu_use_hap_pt(), is per domain, so the alternate and nested
p2ms are written back too.

The IOMMU only shares the page tables of the host p2m.  Restrict the
write-back to it.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/mm/p2m-ept.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/xen/arch/x86/mm/p2m-ept.c b/xen/arch/x86/mm/p2m-ept.c
index 29c8a51208cd..266438610a33 100644
--- a/xen/arch/x86/mm/p2m-ept.c
+++ b/xen/arch/x86/mm/p2m-ept.c
@@ -83,7 +83,8 @@ static int atomic_write_ept_entry(struct p2m_domain *p2m,
      * before returning to guest context (see
      * XEN_DMOP_map_mem_type_to_ioreq_server).
      */
-    if ( !new.recalc && iommu_use_hap_pt(p2m->domain) )
+    if ( !new.recalc && p2m_is_hostp2m(p2m) &&
+         iommu_use_hap_pt(p2m->domain) )
         iommu_sync_cache(entryptr, sizeof(*entryptr));
 
     if ( nestedhvm_enabled(p2m->domain) && !p2m_is_nestedp2m(p2m) &&
@@ -320,7 +321,7 @@ static bool ept_split_super_page(
             break;
     }
 
-    if ( iommu_use_hap_pt(p2m->domain) )
+    if ( p2m_is_hostp2m(p2m) && iommu_use_hap_pt(p2m->domain) )
         iommu_sync_cache(table, EPT_PAGETABLE_ENTRIES * sizeof(ept_entry_t));
 
     unmap_domain_page(table);
@@ -386,7 +387,7 @@ static int ept_next_level(struct p2m_domain *p2m, bool read_only,
         if ( !next )
             return GUEST_TABLE_MAP_FAILED;
 
-        if ( iommu_use_hap_pt(p2m->domain) )
+        if ( p2m_is_hostp2m(p2m) && iommu_use_hap_pt(p2m->domain) )
             iommu_sync_cache(next, EPT_PAGETABLE_ENTRIES * sizeof(ept_entry_t));
 
         rc = atomic_write_ept_entry(p2m, ept_entry, e, next_level);
-- 
2.56.1


