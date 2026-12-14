Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E11E606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 18:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AJVGqc7Z
Received: from list by lists.xenproject.org with outflank-mailman.1530558.1713201 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdAzG-000680-Cb; Mon, 14 Dec 2026 18:41:26 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530558.1713201; Mon, 14 Dec 2026 18:41:26 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdAzG-00067t-8a; Mon, 14 Dec 2026 18:41:26 +0000
Received: by outflank-mailman (input) for mailman id 1530558;
 Mon, 14 Dec 2026 18:41:24 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Alejandro.GarciaVallejo@amd.com>) id 1xdAzE-00067j-FB
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 18:41:24 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdAzD-00CWKU-Gs
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 19:41:23 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Alejandro.GarciaVallejo@amd.com>)
 id 6b203847-2eae-0a2a0a5409dd-0a2a4507c942-18
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 19:41:23 +0100
Received: from [52.101.43.5]
 (helo=SJ2PR03CU001.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Alejandro.GarciaVallejo@amd.com>)
 id 6b20384e-b4ea-0a2a45070019-34652b052a36-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 19:41:20 +0100
Received: from CY5PR15CA0190.namprd15.prod.outlook.com (2603:10b6:930:82::8)
 by IA1PR12MB6556.namprd12.prod.outlook.com (2603:10b6:208:3a0::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 18:41:09 +0000
Received: from MWH0EPF000D8953.namprd05.prod.outlook.com
 (2603:10b6:930:82:cafe::76) by CY5PR15CA0190.outlook.office365.com
 (2603:10b6:930:82::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 18:41:09 +0000
Received: from satlexmb10.amd.com (165.204.84.17) by
 MWH0EPF000D8953.mail.protection.outlook.com (10.167.249.219) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 18:41:08 +0000
Received: from espagarciav-lx01.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 12:41:07 -0600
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
 b=TnXyciPPkbrce2D7h4HqjczcltnqV3IJmw/TWEBzJyxr6J/4Tp2GgwvJZELSbKa45bXWovlTWyjSKtS8mWVNtnvYT0Fm+FufULVy1lJzWAkurVVorGhLDI1QkdpiUnNgPxWbuA33cySwUO5BH7GQwq/rvI0I6gSvb/CEWo97U1P0WX5BUhpNMD9IZhdnSJLDIhXoESwdS2BtwCvDheSkZdJKfN//NG9RLLdUYBpQ3CJDWKuB4boPkTkcbVkxzlp8zCzChAEABrIOY4AC3ziM9rSE0TUq849yy93bhM1rN7l+HlAnWPJRqRBDIJlkiaIyEgrWtsKNdi+jwpC8AiK6Mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nWkH/K+Pm08jzeYR3lU9UV3cniMOsg3M7l5xbzk82Kg=;
 b=aQBIxjJWQCA8f6szjVJB+fqm5ungQBTj9noQI/Xj/RrfSMOo0ORZRZJ5M73m2XaxjeMmrdBQsaJHi7gRPs+nojeoKRRHwl/6fhvhyQFp2VAXKT0vKQy/PUYaJblscVV3WHo1PYIJUcHWYPoqR9F6qrLy11OcpGtpEQG8cLcimLfbjmBp9G/d5IFQlR07TBEmtdT3SZBsQg5t3eTRnk5gx2w2hocPEcofecpvrCRqnaYYfyN7axBh7zJjBFE9kBXHVT/e6SU+dA+vV978Lt77HyoAQtHmbjZUfIBF6Bqa/eAvTIvuuPh7Qa6lZ06R5OmaWtSzf8+pMNayAwDnbWnvBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.xenproject.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nWkH/K+Pm08jzeYR3lU9UV3cniMOsg3M7l5xbzk82Kg=;
 b=AJVGqc7Z49Uo0abkxk29r1AwTqP8dpYNrQx/cbApsbT1tZtrYwksrMAd2RRTlHLb+U7Oky/p/4Of2uD2fuzegf9ceNjeBzHIqbd44rD+WgIa7QT1CDadtwSfjAMjteUs34mYkIwEm86lODWrby+Ez9q9Bxm8yYbve9/HoCW2we0=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
From: Alejandro Vallejo <alejandro.garciavallejo@amd.com>
To: <xen-devel@lists.xenproject.org>
CC: Alejandro Vallejo <alejandro.garciavallejo@amd.com>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, "Julien
 Grall" <julien@xen.org>, =?UTF-8?q?Roger=20Pau=20Monn=C3=A9?=
	<roger.pau@citrix.com>, Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH] gnttab: Ensure page refs are kept while holding pins in
Date: Mon, 14 Dec 2026 19:40:56 +0100
Message-ID: <20261214184057.237871-1-alejandro.garciavallejo@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000D8953:EE_|IA1PR12MB6556:EE_
X-MS-Office365-Filtering-Correlation-Id: 5b7028c0-01f6-4e90-d8b0-08df5a11d1b9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|56012099006|11063799006|261009223027099003|18002099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261022105027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	x7cuQpVp6qlOzjyHrqbh0mxuUAMTOvfmVUDjYvSRKGIP5cIRNE+q84fgUixF2bR+0NfHeokqPrWmQjat3tB0xWbrQkP6KWXBI4aeotrSRe75MB6eSwrYERdQifN1AzFU284VufoqGCg8f+PmpyXl8LygNSxlHTK4nZ6jhbHqf5eFEnGC1WSXwSqBx02kk7a/5pPX8UyCpyYS/+f8xF1RL4lRtfzy88x0JNv6O0Pv0DIwGThjAhsQ65GO5AK5TFTktcM3alM5NpIqIQ5ckHK6I7dn2fYsYpM5LXs+Z5aATv071rENKmBYMP7GZaMeiKWkwwgigi8FQKZTPEYqLpXKrsrX1BDSp9Py4q7vwjhgNEZFDYgCCdj0GgOGUqzchSeMginLIVCWlNWHYJwnxXUJH47nnAlhp4BT/Jy+LamrF+nrugOZ24fjD9u2ondS3J4e5T1eKZqln66ipfpMw7LKsPjvzHLGF2vHSsEe8EZAZ+z4jYu02WoyxzISAgg//wqBm/VXQPyVC9bqT3xBHq7gBY1xBpQl2Xc/SHlhZQLED1QQYar34UUrBTaBUmq20wcmXnGzHy3gN9AVieWZ3jCBw19Wg6eWvLITvKtbhiFTO2IVhnMj9YDSSjyIT8J8NwV/t0EgJ90cpbA9Dzwc28QG0Ey6oeS1Gzx7W+tkecv1eJweEVapmR3qlkS8L9ssiKrjNJJ/hopkSGqn77XlhNqr0A==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(56012099006)(11063799006)(261009223027099003)(18002099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261022105027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	NsYrwkiXZ1nuXLNXb3YTC5Vx0tWKQ5S/m+XKB3I67kAaWY2IDPkCB7zHl5KWE7yR5De1CMncTueA5hAYQ1xFn/P8j5Tp3DIJk+tUI7S2LwrcOvp4year7OspF+IMTIBdgze9zma8ml/H2YdbleMSb5ofEKiFnr9Ph4uViUr13YaixRqoqa2kOvomDXrets94DA9SvtXP+Kb/bzemiv0lbBjaXBKxlxhhJBSSB6p+SLNQn+0nphmT3s9vSHsqgsAIgk0qluCO1LgkfsQOg4r55YGWAYo2mgdRvUJUoeBMXEK1mRCW8OJiIsE7NabkrIIz4Lko8zBPAaJAusLITnk8LeKTubnt71DbUKrVA2SkQ11TJ+XiD5Ys/hm18qDMM5FWmA8OelhT1FZdwibTo+i/Sy+WB1BzMYyMWEpQD1majO5aKQmVs7u5fdMPWdvFJRH9
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 18:41:08.8784
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b7028c0-01f6-4e90-d8b0-08df5a11d1b9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000D8953.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6556
X-purgate-ID: tlsNG-ef75cf/1797273683-A76D2AE4-1E540ECB/0/0
X-purgate-type: clean
X-purgate-size: 3359
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is the map_grant_ref() side of XSA-236. Commit e008f7619dcd ("gnttab:
fix pin count / page reference race") fixed gnttab_copy_release_buf(),
but left map_grant_ref() alone while noting it can cause the same race.

Take the page reference of an already pinned entry before releasing the
active entry. The error path has the same gap the other way round: it
puts its references and only then drops the pin. Drop the pin first.

Signed-off-by: Alejandro Vallejo <alejandro.garciavallejo@amd.com>
---
I can't claim this patch leaves it 100% perfect because the code is
quite involved, but I'm fairly sure it's better with than without.

I think it's all benign, but a mind bend. The difference is observable.
Consider the following interleaving: domain G has granted one of its
frames to domain M, and domain X is unrelated to both:

  1. M/v0 maps the grant. The entry becomes active.
  2. M/v0 maps the grant again. act->pin is raised and the locks are
     dropped. No reference has been taken for this pin yet.
  3. M/v1 unmaps the mapping from (1), dropping that pin and page
     reference. The entry stays active on behalf of (2).
  4. G frees the frame (XENMEM_decrease_reservation).
  5. X allocates the frame (XENMEM_populate_physmap).
  6. M/v0 resumes and takes a reference on what is now X's page. The
     owner check fails and the operation goes to undo_out.
  7. X frees the frame (XENMEM_decrease_reservation) before M/v0
     reaches its put_page().

The hypercall in (7) succeeds, but its postcondition doesn't hold: the
page stays allocated and accounted to X until M/v0 gets to its
put_page(). X has no dealings with G or M, yet their hypercalls on other
pCPUs decide when X's page is freed (which can be observed by querying
the current reservation). It isn't inherently insecure because M/v0 WILL
terminate, it's just very hard to reason about.
---
 xen/common/grant_table.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/xen/common/grant_table.c b/xen/common/grant_table.c
index fcfd6592f2..a6e40f008d 100644
--- a/xen/common/grant_table.c
+++ b/xen/common/grant_table.c
@@ -1159,9 +1159,6 @@ map_grant_ref(
 
     cache_flags = (shah->flags & (GTF_PAT | GTF_PWT | GTF_PCD) );
 
-    active_entry_release(act);
-    grant_read_unlock(rgt);
-
     /* pg may be set, with a refcount included, from get_paged_frame(). */
     if ( !pg )
     {
@@ -1175,6 +1172,9 @@ map_grant_ref(
     if ( owner )
         refcnt++;
 
+    active_entry_release(act);
+    grant_read_unlock(rgt);
+
     if ( !pg || (owner == dom_io) )
     {
         /* Only needed the reference to confirm dom_io ownership. */
@@ -1363,12 +1363,6 @@ map_grant_ref(
         gnttab_flush_tlb(ld);
     }
 
-    while ( typecnt-- )
-        put_page_type(pg);
-
-    while ( refcnt-- )
-        put_page(pg);
-
     grant_read_lock(rgt);
 
     act = active_entry_acquire(rgt, op->ref);
@@ -1382,6 +1376,13 @@ map_grant_ref(
 
  unlock_out:
     grant_read_unlock(rgt);
+
+    while ( typecnt-- )
+        put_page_type(pg);
+
+    while ( refcnt-- )
+        put_page(pg);
+
     op->status = rc;
     put_maptrack_handle(lgt, handle);
     rcu_unlock_domain(rd);

base-commit: d60bc156962341e01164e60f7a4bdbc24f48c3a6
-- 
2.43.0


