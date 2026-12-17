Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB870606A329
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:55:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pTqqBYPY
Received: from list by lists.xenproject.org with outflank-mailman.1538155.1717396 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZu-0001MN-Nl; Thu, 17 Dec 2026 19:55:50 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538155.1717396; Thu, 17 Dec 2026 19:55:50 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZu-0001M7-Jk; Thu, 17 Dec 2026 19:55:50 +0000
Received: by outflank-mailman (input) for mailman id 1538155;
 Thu, 17 Dec 2026 19:55:49 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHZs-00012O-TM
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:55:49 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHZs-008Z2Y-A6
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:55:48 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e31-bab6-0a2a0a5309dd-0a2a4507b736-18
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:47 +0100
Received: from [40.93.196.29]
 (helo=SA9PR02CU001.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e39-b4ea-0a2a45070019-285dc41dc1f1-4
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:47 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV0PR12MB307006.namprd12.prod.outlook.com
 (2603:10b6:408:3b8::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 19:55:38 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:55:38 +0000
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
 b=Mx3cJ0AB22iO5y9BCmX8bUlSSeVVCARLwyJcb+vLfXOEv8g/Y2GeO6xwCGah0F5Zn0ob6u9Yf3eaGKTaoV5kN3WSmLdLWCK2G0yLohuhIBh10v9W5lOT1wALcZEmVJBhbTVYvgXOrkqywamWK7wZUCPxuCvTBG1JryOhTb+3dtGKlIZdeMAGp2KF2PRCBo+ttF+7ET5+baM8j3lnZkC3rg+hiYUbbu8RghemoxIdKU1ZVWDCsrCx8v4fc19+f/O6bmZ9pU/qv1o0nfB4F+J3HacSMBuDaWBCKqnTPePMlMNYmIyBrpZbU6Y+qiLaAje5IHEQvlXgS8pxmwG3KpBWDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bebTGebhaED6TnB1Ec3Lgt1E0+PQjeCI1+I3HxWytjY=;
 b=TpoH1q64hWYrulOBiZztqQCXjexRb25pFQ5Gjz9SdWW8rU6X9tj2D/HQQ6AyrZv9jJ8PvI+el/LxqQITCntCNkdUpRykIx2uK9pPCiZCSKyAQ36f1AFnl3scoqKSpcNhvT1D8SBGRElvTw4yDlIlyWqzusq3cI7eIlGFEKavP1caSdUfu+XD987vI/l+V0PZIh+QzlHTLVi4MubWA0YjHrJLjvcPEs9wAbrlP91nPs7Ziy3CvcIzQUf0tUfnGFjkGO3ILJS2RKfGTFfjMiJgxJdKGvARWbI8PWG69K9Zz8C9VHnNcyHJE+1H55O7gKGmKFkuwfmK9Gnd2/55dmedLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bebTGebhaED6TnB1Ec3Lgt1E0+PQjeCI1+I3HxWytjY=;
 b=pTqqBYPYmewBSGLyqxJPq8J1PTKt0jk2VU0YpdQ0cWELRph7Ss5d5FtuwJm6B4xTcCJJFCEu9W0i0X7ZI5gc/Bsa0gif2uYnYNMprvIVFMIx+XLUaYdFYR/dDEvI9hkoQKjgyC5jkmvYUHfCRZqtwHFzIoedGYUxA73AXtdBy3A=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 17/39] x86/p2m-ept: only flush the nested p2ms when a write makes them stale
Date: Thu, 17 Dec 2026 20:50:39 +0100
Message-ID: <20261217195101.15369-18-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MR1P264CA0025.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:2f::12) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV0PR12MB307006:EE_
X-MS-Office365-Filtering-Correlation-Id: d10bd4a4-539f-4922-7c40-08df5c77b8c7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|261021121427099003|11063799006|261026140227099003|261021123027099003|261026121527099003|261009223027099003|261022105027099003|22082099003|18002099003|56012099006|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	g66jYdGACTRxzkvfDuWZQTFybVDhvUSYJRo0Ih6qPfmg1FtkuZT/jCu5dJuu6i5OQw0v4cegC+3qSSarX2G9WO6usj1BKyWTM5ISgYZpn+DNMTJpGB28uBnP5gjeEEoSh8WjXfbige9xjvPc/PcZotoc8/ImW3Nj0jZIBLvOo6assJho8UmMCqw8/g4+w1EOFTMULzNbbplLOu822HD9rnNsD0jeQem20BjaVGkYCocZjftSuL1zUKFg/IbRUsDV0AXURGyYSrHlpj/dpUN02de1XUXwn2B6yroqkLsCXWpwcF8Ax8qxduKpwgG81ZqCPG7Eyy3x04YecQap1OtQRbcKdu9rOwj6hWg59ZMShl8fJZk3jnkaQbAyjE08HrkLN1HslY1FJBZbp/XjiS5VFxedwHzkBirK6BEgzGRVNh9b7iGr/nUE5uwlsqy+ofN29PJuKT8Dk6GqMtg9QLfHcjf/icl06Fsg0vKtdjyg3XSY/uUf+vB37eLDTsVMjTmW/7DWkFN3dofgUDU8klMOtJLEAny4VcO9/yATdjkyg1xj5YGewFIj9p7LsY6olRJJQCWau/UF29mwLpqaL8OjCUmKPShguWWf5si93w/gcPIIfUIYDhC6sDmwGhxXSOwWWBKTZrqZZaKt/WZNM/XX8mG/e8UN7Sm2PGpI77nD10c=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(261021121427099003)(11063799006)(261026140227099003)(261021123027099003)(261026121527099003)(261009223027099003)(261022105027099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3ZaOPmi4Yb/1dqLL3c6LNXNoMSnq2aYhym9+xb9AuuwYO5lFdD4WHW/Vs2FO?=
 =?us-ascii?Q?yWclMNKZYx8TYUPHPAfesxd390ExwKVKjaz6ParUhqW9hmyreuDKRcekxrw5?=
 =?us-ascii?Q?6H3BDq0nrwstv7zSl2DpmRq+zDxmyZ4ik8oQ8Dnv+1JL4b6Lm4j1CsejL3y9?=
 =?us-ascii?Q?zTqijBZl6ZYTaaNeWawP86Trdgxbec7T0N/w5ZdD9CtxYASQNV+phT4pC8qL?=
 =?us-ascii?Q?tN+RTK+38FXQKnz7LtM+pMPCh6+yXeEQZd+H24xyhl6M5/SdQ99PYm1oRVhO?=
 =?us-ascii?Q?44ClhM0ONM847v2LBXUCNMORULFbxnjtYoey/XJsrChwRX8/8e8hunC+ch6i?=
 =?us-ascii?Q?esFCFiY9cBktv/DQDM4tp/j2ePa4boiiJQJrHetVwW+SwKyjwJYipsqeu+ck?=
 =?us-ascii?Q?UNzn3xebW8gVOKAqmGjUhSvQctwMxaNpiZTG63UhsbFeQN9dQHwe90+59Cna?=
 =?us-ascii?Q?np8UjMqpLHmVc4DSKi+/xhUWzWrSi+bAspeu3f3VsCbTeHiQuepCHNLQ7F5Z?=
 =?us-ascii?Q?UNvctwSM4gVb3oMnlQ4Q6OWMYPAOsOOCIi1E6W+7NfzjQeyGY/5IeRs8Gqxi?=
 =?us-ascii?Q?2pTDUyrTfu2aKfOmqN45jVrr9ZAbffhtiPoHVOgFKuu2/InleB05vlHbAOxb?=
 =?us-ascii?Q?59cchVEhOUL9s+nifKYuSMHbpaXfc2I22rcAq4SNBjzGyhRtvGYgr5079n5E?=
 =?us-ascii?Q?bL90O2gj53PqOygNcVDioy3+wJI5qqmLBaxTWBBt3KsExCZQb0MP/kAfnCb4?=
 =?us-ascii?Q?EmBg3je8FKZRLYPe7MsQzenYmtyFqDe2yW5oyDKhlplNxfijEFrKADFLcetI?=
 =?us-ascii?Q?0QDHZVNjSW0AlX4158cVI0UUs28MXmXlAfl0gc31BA7ej8p0eZeplzxexKmA?=
 =?us-ascii?Q?cVd3WZy87rFIw/n40mnxq4+A6JhxMK4f7XB6zgp3dVGpivEJ94S1tN+todhf?=
 =?us-ascii?Q?NnW5sb9bJZgkQoSnRDKODYwDM5UbERUPfucv8eQ6qGqfRSw27X6RtewhmEDf?=
 =?us-ascii?Q?FhM+n6YF23i6qDmE3Jf9mFnSiSMO38wEj+oTBtbQ76nW8vcbgsiXp+bWosx3?=
 =?us-ascii?Q?9CwXW5DyhBNqJny5jkaa+C0oeulrzAgKr0bu1f/T4+EjtxN/SYgxohGxFaA1?=
 =?us-ascii?Q?klAmjztMN4Z1nFj14lAYh7yTUHaiblWs7OzFJxs/sVp58PbT85NQhNavwSAs?=
 =?us-ascii?Q?uiOxo4M+NjVwWdn2jU0bl6tUFvyh+8XaGIucXIVF8IoV8Z9oFFpWtMaQoisM?=
 =?us-ascii?Q?5gfnDEvqgcW4fYXgc+CSvwOrj8cdoym2hIRbB+cBtAPDCqwwHq0nUzqsu5Yq?=
 =?us-ascii?Q?fOBZ9QtpaQrEReOPlZgnvq2qwbMw++iHJVWaeO2Q7bKp1XI48idzWz2BIBo0?=
 =?us-ascii?Q?ASWy8+SNO3CeBArQc7DWxHzjxE1eCVOO3bumshaakNQYGwIXiEqLSc8kyn4D?=
 =?us-ascii?Q?fFxSoDRq0D4qOhtnypmtH4C4X3LewzK3q1nRO3jr3zKInqIDGRyCtIDuvLbv?=
 =?us-ascii?Q?/5waf4qXo9Rnk1AMX0HTL/pyx05ayRXJbXjXeZSUa6lUaUua16WQWHOzfB0u?=
 =?us-ascii?Q?3+6YbxeQeJVhbG3GIlwhCXK2nfdP8ej0qIlj5l6W/57GNs6dij7IVQo5mysv?=
 =?us-ascii?Q?HLLtbtoVd5INrqW+PWc6bYjjPQO6PXHXyswp7U4trz9O3wYLbFCCec2ADMoe?=
 =?us-ascii?Q?pGCXSJRtwJtYayJlXA1tm1Uy400cqdcn7G/NCuzKrIyT9gUE?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d10bd4a4-539f-4922-7c40-08df5c77b8c7
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:55:38.2594
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uFsKCovQAEy89qNCZ9YpX3a898WjdojPUJkYhyw7SY/m4BZ4lzn87MX22FqbqZJ1/vWj7UeJAP4t0ogLRqEC7Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB307006
X-purgate-ID: tlsNG-ef75cf/1797537347-A78D1AE4-5296B250/0/0
X-purgate-type: clean
X-purgate-size: 4022
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The nested p2ms hold copies of translations of the host p2m, and have to
be flushed when a change of the host p2m makes a copy stale.

EPT flushes them each time it syncs the domain.  NPT only does so when
the write of a present entry changes the frame, removes a permission or
marks the entry for re-calculation.

Use NPT's rule for EPT too, in atomic_write_ept_entry().  Both vendors
specify the same rule for invalidating the TLB, which relates to the
page tables like a nested p2m to the host one: an added permission and
an entry that isn't present need no invalidation (SDM rev. 093 vol. 3C
31.4.2 and 31.4.3.4, APM rev. 3.46 vol. 2 5.4.1 and 5.5.3), and an entry
marked for re-calculation can't be used by hardware.  EPT also flushes
when the dirty flag of an entry is cleared: with PML, log-dirty clears
it and leaves the entry writable, where NPT removes the write
permission.

The nested p2ms are thus no longer flushed by a write that only adds
permissions, nor when vmx_domain_update_eptp() syncs the domain.  They
are now flushed by resolve_misconfig(), which didn't flush them: when
it passes the mark of a table entry down to the entries of that table,
when it splits a superpage, and when the re-calculated type removes a
permission or the dirty flag.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/mm/p2m-ept.c | 34 +++++++++++++++++++++++++++-------
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/xen/arch/x86/mm/p2m-ept.c b/xen/arch/x86/mm/p2m-ept.c
index 41ae1d0fa68c..29c8a51208cd 100644
--- a/xen/arch/x86/mm/p2m-ept.c
+++ b/xen/arch/x86/mm/p2m-ept.c
@@ -39,11 +39,32 @@ static bool is_epte_valid(const ept_entry_t *e)
     return ((e->epte & ~(1ul << 63)) != 0 && e->sa_p2mt != p2m_invalid);
 }
 
+/*
+ * Whether replacing 'old' by 'new' leaves stale copies in the nested p2ms.  A
+ * nested p2m entry copies the frame and the permissions of a host entry.  The
+ * copy is stale if the host entry changes frame, loses a permission or its
+ * dirty flag, or gets marked for re-calculation.
+ */
+static bool ept_nested_stale(ept_entry_t old, ept_entry_t new)
+{
+    const ept_entry_t perms = { .r = 1, .w = 1, .x = 1, .pw = 1, .d = 1 };
+    const uint64_t allowed = old.epte & perms.epte;
+
+    /* An entry that isn't present has no copy. */
+    if ( !is_epte_present(&old) )
+        return false;
+
+    return old.mfn != new.mfn || (allowed & ~new.epte) ||
+           (new.emt == MTRR_NUM_TYPES && old.emt != MTRR_NUM_TYPES) ||
+           (new.recalc && !old.recalc);
+}
+
 /* returns : 0 for success, -errno otherwise */
 static int atomic_write_ept_entry(struct p2m_domain *p2m,
                                   ept_entry_t *entryptr, ept_entry_t new,
                                   int level)
 {
+    ept_entry_t old = atomic_read_ept_entry(entryptr);
     int rc = p2m_entry_modify(p2m, new.sa_p2mt, entryptr->sa_p2mt,
                               _mfn(new.mfn), _mfn(entryptr->mfn), level + 1);
 
@@ -65,6 +86,10 @@ static int atomic_write_ept_entry(struct p2m_domain *p2m,
     if ( !new.recalc && iommu_use_hap_pt(p2m->domain) )
         iommu_sync_cache(entryptr, sizeof(*entryptr));
 
+    if ( nestedhvm_enabled(p2m->domain) && !p2m_is_nestedp2m(p2m) &&
+         !p2m->defer_nested_flush && ept_nested_stale(old, new) )
+        p2m_flush_nestedp2m(p2m->domain);
+
     return 0;
 }
 
@@ -1263,13 +1288,8 @@ static void ept_sync_domain_prepare(struct p2m_domain *p2m)
     struct domain *d = p2m->domain;
     struct ept_data *ept = &p2m->ept;
 
-    if ( nestedhvm_enabled(d) )
-    {
-        if ( p2m_is_nestedp2m(p2m) )
-            ept = &p2m_get_hostp2m(d)->ept;
-        else if ( !p2m->defer_nested_flush )
-            p2m_flush_nestedp2m(d);
-    }
+    if ( nestedhvm_enabled(d) && p2m_is_nestedp2m(p2m) )
+        ept = &p2m_get_hostp2m(d)->ept;
 
     /*
      * Need to invalidate on all PCPUs because either:
-- 
2.56.1


