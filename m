Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B97606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 18:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=312I8FLp
Received: from list by lists.xenproject.org with outflank-mailman.1530576.1713217 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdBCo-00009Q-Pm; Mon, 14 Dec 2026 18:55:26 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530576.1713217; Mon, 14 Dec 2026 18:55:26 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdBCo-00009J-Mo; Mon, 14 Dec 2026 18:55:26 +0000
Received: by outflank-mailman (input) for mailman id 1530576;
 Mon, 14 Dec 2026 18:55:26 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Alejandro.GarciaVallejo@amd.com>) id 1xdBCn-00009D-TE
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 18:55:26 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdBCm-00FXQR-Us
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 19:55:24 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Alejandro.GarciaVallejo@amd.com>)
 id 6b203b76-e002-0a2a0a5209dd-0a2a4507a9b8-36
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 19:55:24 +0100
Received: from [52.101.201.52]
 (helo=PH7PR06CU001.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Alejandro.GarciaVallejo@amd.com>)
 id 6b203b9a-b4ea-0a2a45070019-3465c934112b-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 19:55:24 +0100
Received: from PH8P221CA0063.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:349::15)
 by DS3PR12MB086197.namprd12.prod.outlook.com (2603:10b6:8:60a::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 18:55:19 +0000
Received: from SJ1PEPF000037BB.namprd05.prod.outlook.com
 (2603:10b6:510:349:cafe::1d) by PH8P221CA0063.outlook.office365.com
 (2603:10b6:510:349::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 18:55:18 +0000
Received: from satlexmb09.amd.com (165.204.84.17) by
 SJ1PEPF000037BB.mail.protection.outlook.com (10.167.244.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 18:55:18 +0000
Received: from espagarciav-lx01.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 12:55:16 -0600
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
 b=BJcQ2QnYAQ+Wj4XeJI7D/kgE1awF8MeVdVregLZiN4M+RxJ6b5nByXPpSY0AwprRs/wBOxHujofduY8J9/93q91zhR9Iya5aOgwPTAploCZ96ZWtZKcjx7KiMzcaMRJePCLLwo+6TJQQaRhyZQCo4wkUneo8ATAU9JEWDiOIWQAO7HWRwoZNm6yecaqbNz/NKN+cNluoevZc+YD1qwxfho8W/ujHwb2AgoTq3nGVToskTe/CKWE4p7+HzGjhiAZyPExN7MaMgD+YKbKkXEt8Tp7doLIyGQgCqtkQBZO5Ts5cMeLub5Sp1lEapxaJ9KXqD49AYXbiAOlIMOry7t4xWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TBm/d+ovxAOHORCJkmkcCt+UHcKZXjkkn2ALcvNjc/s=;
 b=BR1x8gxx4c5GrzPjYd4jlbQP1ASPZkVnTGA8ZZfhl6OWMtnnf+OZqhgnd9JM5blaaKrlOSPFwdR5C3TVQZ4QkVrrbaX/H5e69tx2jXiWOgpV+k9n2+KLq6D2IxQofiUwJ5n4UpSRkk2zryPHdQC06M9JxRxEnNpKSSEnbHFsGMc4vohox6XuEGqMmLtIsJYWf6GKth+wmDTEXffr5jpZVyLDx2fC7UzDsypiUQgDc+37ana2/YYtf1c0g/W4HpuBDxHTwOjwbLtrOmXAusnAU30OPROsD+xfwIPtFvUWpCLd2i59DzDY/M2y1Qx9se5uk+Lm7QoPNA9q298hw9UQlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.xenproject.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TBm/d+ovxAOHORCJkmkcCt+UHcKZXjkkn2ALcvNjc/s=;
 b=312I8FLp744qZ1p+12we+dHdlZW334PC4uzNk6mV4VmSQT9yMHEmXTnrv7zxQQ+EfYU3+fCaho1MRgAy53j6SlwaHECZL8AXxCb7gJn1zZgOkgnWEXmgwv6fNGwfquHoZaxa2aQbxCLI1kGQivItPSNeieuGcUVyiCvvF0wxNd0=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
From: Alejandro Vallejo <alejandro.garciavallejo@amd.com>
To: <xen-devel@lists.xenproject.org>
CC: Alejandro Vallejo <alejandro.garciavallejo@amd.com>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>,
	"Julien Grall" <julien@xen.org>, =?UTF-8?q?Roger=20Pau=20Monn=C3=A9?=
	<roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH v1.5] gnttab: Ensure page references are kept while holding pins in map_grant_ref()
Date: Mon, 14 Dec 2026 19:54:33 +0100
Message-ID: <20261214185445.244910-1-alejandro.garciavallejo@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214184057.237871-1-alejandro.garciavallejo@amd.com>
References: <20261214184057.237871-1-alejandro.garciavallejo@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037BB:EE_|DS3PR12MB086197:EE_
X-MS-Office365-Filtering-Correlation-Id: 17795aee-ff62-49d5-d9a5-08df5a13cc21
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261022105027099003|261026121527099003|261028144727099003|261102123227099003|261026140227099003|56012099006|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	nzzT9BCI4nbo7TVThCEqZgrEAMAc+53uF0M8gePL2uxapG7ZoBs2BrifP42AY+SdUdgr5lXH0y9NyO1ZS54CAhOstWsTbqfJw8jnUeOLZ2eAagllFeUla8q22OQ6TA+GQIwqsVZtr/kpgAHlJX7M9OTdjpjqC1ccH0xLEToi7vENc5lWRGq1EYhvC/A0N/5HFsUmYXjQFwymDnezD7javRQInJ6Q73gv1YTAleXcfOGxAO8CgqLF9ApYtrXmJ9c6kditw0PHokWM3T4KCPRxZmHrUcn9DGwBRGM80T4wFhjvf6fgj56xtyuQy365aqnwoVM0bdlyKy5mV4fdbFl+psy918eLzdOtg2iCBgq2/QjT07fQswG1QF6k4dbi+5ymJHh1pFurs9S6ohhiHpNjCe2XKXo4ClkzQz9ljGte0bjY+jRm6E5hS9W3jJOZaZhggmLecZLUPS73QWt65SdXKgaQgRh26P6vvM+LmOaQE32kFPtU/NT0865UqVaEEUkIZHmyT28FKM/PJAvNKX41dplsqBBFncg28uTaAKYiUMGZ5Zequw0kqPf4R0doZdUvwGIp8aaedVntkPQlZFX9f7htMn7QZ6+oLWodVbCaAMIY/25VHJBtE2BKq+6kcrNx64kA18ig+cLsz8woEP3uGJ7T8aFfB0PTVnAaai0pLtN9BHo/NWUOEUqWSrXdGrjnEPyjh31tsJT3VaHyfdCzLA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026121527099003)(261028144727099003)(261102123227099003)(261026140227099003)(56012099006)(11063799006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	4xFhn8kBB7f6ot3nO7bI4xUPbVSJ7AkOOn/tAj6VBQx7H6JZwF1zvNJgrV8UmKirUfb/6A+XSCDDy0Z3/Ml6CsWLNEzeBfpGg4NBY8MzEdSnhoZrW6HrywGYxUIF6eL9fyIAr4THH8AsirViFha7oq84r4JCpENmwE7Ohf9xg1KzHV01LwkEZfZzf0g9yCr+Szb0AknIMJUkDpsDmAGg6EpylolLiXDwxG8iedtTNRjqpMtQ+f7JjUkDM9QSKwAJSS6721Yu1mOzOJVHOm9isXGG2Ci74sQUKlLD4IMrfcaY85uXNP8Zv7CKPseEj6Yc2QFskl+R3fDW2E9LWBmxTBAT7fwpMq9D2/CA6QD98C1P+rPbTRc0EQ8sVluEb+Fu6mmPNgj20t6d8x5IpJFmi4H/dvN0h4IM3jOnyB6VQaxRNHdE0arPAR3Patzeky7G
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 18:55:18.4206
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 17795aee-ff62-49d5-d9a5-08df5a13cc21
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037BB.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR12MB086197
X-purgate-ID: tlsNG-ef75cf/1797274524-A68D9AE4-6687D679/0/0
X-purgate-type: clean
X-purgate-size: 3461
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
I can't claim this patch leaves it 100% perfect because
"straightforward" ain't the word that comes to mind when reading this
function. I'm fairly sure it's better with this patch than without it.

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
terminate, it's just very hard to reason about if you want to make
guarantees about M and X not interfering with each other.
---
 xen/common/grant_table.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/xen/common/grant_table.c b/xen/common/grant_table.c
index e50057d92a..e1bbbf7686 100644
--- a/xen/common/grant_table.c
+++ b/xen/common/grant_table.c
@@ -1145,9 +1145,6 @@ map_grant_ref(
 
     cache_flags = (shah->flags & (GTF_PAT | GTF_PWT | GTF_PCD) );
 
-    active_entry_release(act);
-    grant_read_unlock(rgt);
-
     /* pg may be set, with a refcount included, from get_paged_frame(). */
     if ( !pg )
     {
@@ -1161,6 +1158,9 @@ map_grant_ref(
     if ( owner )
         refcnt++;
 
+    active_entry_release(act);
+    grant_read_unlock(rgt);
+
     if ( !pg || (owner == dom_io) )
     {
         /* Only needed the reference to confirm dom_io ownership. */
@@ -1349,12 +1349,6 @@ map_grant_ref(
         gnttab_flush_tlb(ld);
     }
 
-    while ( typecnt-- )
-        put_page_type(pg);
-
-    while ( refcnt-- )
-        put_page(pg);
-
     grant_read_lock(rgt);
 
     /*
@@ -1390,6 +1384,13 @@ map_grant_ref(
 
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

base-commit: 8deb1ca947a01c1c2117a6a5736efb4e29046ac7
-- 
2.43.0


