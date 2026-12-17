Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E2A606A323
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CTvxI/aE
Received: from list by lists.xenproject.org with outflank-mailman.1538108.1717342 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZU-0006Y9-La; Thu, 17 Dec 2026 19:55:24 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538108.1717342; Thu, 17 Dec 2026 19:55:24 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZU-0006Xt-GO; Thu, 17 Dec 2026 19:55:24 +0000
Received: by outflank-mailman (input) for mailman id 1538108;
 Thu, 17 Dec 2026 19:55:23 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHZT-0006Ru-CZ
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:55:23 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHZS-008Yrs-Pa
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:55:22 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e19-bab6-0a2a0a5309dd-0a2a4506b8a6-26
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:22 +0100
Received: from [52.101.61.69]
 (helo=DM1PR04CU001.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e28-195a-0a2a45060019-34653d45cbeb-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:22 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV9PR12MB9831.namprd12.prod.outlook.com
 (2603:10b6:408:2e7::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 19:55:18 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:55:18 +0000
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
 b=QAzdpR6FyKxNDmDkOFvSNDyzHRi2IjdBPSy673WfdHRMgyT53RX/pVOHUpPMVgOOtOo82N3zIHnW0OrUOodKnsYiq0Puob9xtV3XvuplYShDdJGEx60W4QHbbcP6ToxUTLLdpo+eFGRINjJjoBCg7RMAKzskDvGb8NxoI+HL5cVvFTKY5fQ8S3pAL1lwqjyoRnnmBSiCh9erxoI6qSInbuIUeAdeOv2wNhqidx9EEneExZ0y6ZXhKdgIT7E+k1VrO5lXpbwVkOrGTdqPM0Bm0k2cp9SSWaGQZMUgPYFbnJlsRr2VO5OWpTkAMMJJI3GWy8fs5A0+JUnR6DSaekbMCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/4Qa7d3VUpjBmqnx0T7Lm6PSWKa0kFH0+v9On4e2gyA=;
 b=F3sjwsEBW3TRGJcuJ2zS3w/tbfm9HC5IF11cRGh17ihgtX16AZ0RSf10quKiGuFMQFM2sxCa70YpVStO0NHZQmX2jSt4zR6xANx6wlRkMKMKJwnuES1zx4g3Kth2Pp2qj06bosrQx5ENAz4KL1pPlkpu7UEFK5LaYI1ztBFPTpy0HqW3dGK6PinYXpAiFm4SblgH8VuCjx6HyQN/nsTA5w7BfGeGjciz52+z3vwH4V6DLAH8v/PHbrL1RGqIC4a6zXzunR2s8Sl8XAeWu3ul3avaFyr/3WNJt1Ruuj7Meu1dMx8d0BZKoFa3p/8xUU+dLj3iKGMAJR1uSJz3CaqLXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/4Qa7d3VUpjBmqnx0T7Lm6PSWKa0kFH0+v9On4e2gyA=;
 b=CTvxI/aEYEacEjwO6upat1wHGZLpVK9t8Xu6HhJKr0V/XUSTGEqJfM9Y4nI3dVwa4fqFI1jbJ3PAX6P3VXgVRRXOQZ4ZUZdrX3hvIsKVOr2CLTiq1CNdjBJ/n+DXb8+HtbcHs8g5+ffd57U2h+wNYOyX2i7+4OpWdL8Pw0cYkJc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 11/39] x86/p2m-pod: defer the nested p2m flush when marking entries
Date: Thu, 17 Dec 2026 20:50:33 +0100
Message-ID: <20261217195101.15369-12-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MR1P264CA0033.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:2f::20) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV9PR12MB9831:EE_
X-MS-Office365-Filtering-Correlation-Id: 844ae370-0d73-414c-64d2-08df5c77ad26
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|18002099003|22082099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	1Mf+0xOApSnnj4fk84QHku3olAPRLjEP8SN+SmKWWhrcCGsLuriowyYje4/DXS4DPqI6uS8t5EyoKcsMbO+bp9mXPiJWC2hOS3+7Mzw9cm/xmWuvYCJsHt2022dXJiGMy9lJV0OfIvsWv9nytjYElmDIB5mYGxARCTZ0wh41Z57KnwZPNzy1BPh1gMA/aiQP4pm70xQ/V+h23X14Jw49QPokeVey3DK8xX9Tl+ThNw6E0u/Hwhy4DZCeM29HEmWFCXu8+Dw+QfdRIGUSfUiyNeHjt5TMd0Gc17Z+LLs0b3eB2ewSUAVKqqDJvgXa9b+u7qXUB6Iz04ix/OHbiikX9iNdX7Q2DxEFgSluXO0y8M24kSsCDNCZefOyxyLD4Wk3NxKNOZkJX/JXGW66ufrPNSvSE8QS3ba1zYYFans0pN05Nyh8WIrCZCUNhBzSXSVHf3OOZFZ3to7FXpOcHr+17yaT9bAwImkBFWESMX4mp0Qsibo/NPmG2Mpl7UKipZp/msMfUkyU0VzyzBQKI3OPzDlW1ttF6JTq7poTNHWx06ysqPnlsVIgxwd2VNlgD2F0HEgINDwmhUnP25d8H93r4/pmBjAU+lIpvTQ67pszLVNujv4SdP7ge+DbCeyHpH1n5r8d+QHbb69nZ3H+WxK24afGJjSpIDVKPJPW9FLFizE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?9MuyeotY2h4zzLcJiQDTy/TRWgyBwLDaxoJB9+JiQRFX7MxqP2w6xntyl5L/?=
 =?us-ascii?Q?CTDiniob7/HOYrha5ZIfeUbA/yyKtEwqWZG4uuNAsHK5ZGkjeSgWP1rBMs2Q?=
 =?us-ascii?Q?BplaijFc4Xh/gyqK5KZEtEqI1ft89P0QU7WALLg6vV4i38GYHTMuYgCff7fy?=
 =?us-ascii?Q?WPUeBfF7Y4Cnl72Fn3sjXFTF5MVCeQzKAb8qxX6qRxqyM+wqOzWeP1YVm3Ai?=
 =?us-ascii?Q?nWBB0gvml1PCJ4gUKDtQ7LXzG501xWXPw5aLU7tvYNo4l24bmfE8ciH6O3a9?=
 =?us-ascii?Q?xO1iO8lnTuacWolnjN2dOeWi4fu0yaGBR+K83iAJS5PGTkFIpOUlRveYUPS+?=
 =?us-ascii?Q?x9oN5ySvzMfGZB+ymrIbwidl+lMRFJW1A6PsTbkSnFa0T7tH7aoWRhP/C5gs?=
 =?us-ascii?Q?fQb/rvREHCBTcxRp+yQ+cqY9bD1v+nKUbzQ0nxQ22OSnSZl05gSpYv05SLwh?=
 =?us-ascii?Q?E8RdVbZfZMyCapkCij0Lpw1JC9ZNPtOwsSiX5uDlk1VJtM8T78Vfj0HsHAoh?=
 =?us-ascii?Q?t2j/dE1zMwuU75+a1iXB9UPa4rZchU+tJRHllE0sjdRHmB4Ui0KiUlKcoL/I?=
 =?us-ascii?Q?n2hYXd1lg1oRRtdSLM5gTLFHIpPKE4BGqPWHryVrBGq1V6fJTcZxuVufmwW6?=
 =?us-ascii?Q?bTzMkRWYAXVFR+5Fx5gpPMuuoaaXQ7157dnqL/2vtKVyLasmaUQHKB5SkiW3?=
 =?us-ascii?Q?a+FvX2iuTeErVC59Ap0Lc34quJY4HJfk6JoAhLYPrLIVbhYqqTyI+JIHrcvL?=
 =?us-ascii?Q?RJJg3+5eKrDfaKpSwYAbjbq4C4tRWBHj9VWLUchnLiQSTpf+VueI33shiREV?=
 =?us-ascii?Q?vPzJRxApP4TOYMB939iYt1xO9+6ZKnzxWWksma2CE5GnrXGlBW7EEtrmUolX?=
 =?us-ascii?Q?Bko6QTuo+r7mcr4GntZlP1oH19oGqxeDEhVo1lSkD8VUxIMIrosGCbYx22hj?=
 =?us-ascii?Q?JtViSbbszvj4LvkLTGzGdDASj0c8IkzLouwYe57UvYy2Vc9dHDeiiq2Vdb2q?=
 =?us-ascii?Q?dWydRBdSMmTv1B0WbaEn9W0bIFU2eRkQ4E/2AMEktAQk18nIc/0FXqbgbn7V?=
 =?us-ascii?Q?bFb/tmj+8b5+XaUko7NKQqp6+UF1L2/fDeW1L3qBLMGx6E/YCs2YA1KAOVqe?=
 =?us-ascii?Q?l8JJwSY5PqKDBSiTs1Q9+8UBC5PFc870sSuth61dHYNfxOmF9Nhm5zYPMH9B?=
 =?us-ascii?Q?cR4QsUbHcWl+QjuCEXTIVPSQ6Jfg2Ipbz9M0YKbTaYA2ApbO+zqHVCrDfThZ?=
 =?us-ascii?Q?thwDDEisHVuoH8uvddxGas7jjjJePZjPrbK98goY5e/704x4NnOEnBfK8anH?=
 =?us-ascii?Q?868fDXnsmh+pq9Bxzzy8NQ3XKr2XACkn0lwaeIdyNXti16rDEhE9IWMHODe8?=
 =?us-ascii?Q?/2fNIvvypDZ0OhTWrCwog/RJdhwXCHo1lmZehPfO4buxIcPMQHVGvRyxgSXo?=
 =?us-ascii?Q?LcH0ZUg5dqd8eY03KvUojSLg0HzDdJmc+PX0bjZ17rpDDMd23cyF6aNNVCbP?=
 =?us-ascii?Q?JdPObGykzzC7KYZBYkIiQVCi4qvnoMAan6ozvTRiq+VemM4zEER/k6jPhHeG?=
 =?us-ascii?Q?rXYowzTM/OmGhU5OXpkyGN7R9gzZxLsuQrD0kRGF/e4BnCxS79KOWl3WrzbO?=
 =?us-ascii?Q?6UXVAiMToiOjJPEl4BfC/DLWSsuKSCCn9QK1KTI+XLj1AYV1OiXBB+Rr+RXO?=
 =?us-ascii?Q?AhPhl5g6LCom/5NePFArclhW0CFy0QGd8EifrsXxUertSGbx?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 844ae370-0d73-414c-64d2-08df5c77ad26
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:55:18.7731
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lRDlxmkvJ4IGFe0yqhMmoHYS0ePvhwskOLZUDZSIwA+//G36RIuCfH6gaECYe7h8pS3GaEGHl2zk+iNR8KSXYw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR12MB9831
X-purgate-ID: tlsNG-16d1c6/1797537322-F460277B-D11CEAA1/0/0
X-purgate-type: clean
X-purgate-size: 1479
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mark_populate_on_demand() calls p2m_set_entry() with the PoD lock held.
The write can flush the nested p2ms, for instance when a re-calculation
pending on the way to the gfn passes its mark down to the entries of a
table.  Flushing a nested p2m takes its p2m lock, which mustn't be taken
with the PoD lock held: the lock order check then calls BUG().

The other paths that write to the p2m under the PoD lock set
defer_nested_flush, and flush once the lock is dropped.  Do the same
here.

Fixes: cc950c49ae6a ("x86/PoD: tie together P2M update and increment of entry count")
Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/mm/p2m-pod.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/xen/arch/x86/mm/p2m-pod.c b/xen/arch/x86/mm/p2m-pod.c
index ee5a7aa0f6ad..0935ee8c4796 100644
--- a/xen/arch/x86/mm/p2m-pod.c
+++ b/xen/arch/x86/mm/p2m-pod.c
@@ -1348,6 +1348,7 @@ mark_populate_on_demand(struct domain *d, unsigned long gfn_l,
      * invocation below).
      */
     pod_lock(p2m);
+    p2m->defer_nested_flush = true;
 
     /* Now, actually do the two-way mapping */
     rc = p2m_set_entry(p2m, gfn, INVALID_MFN, order,
@@ -1359,7 +1360,7 @@ mark_populate_on_demand(struct domain *d, unsigned long gfn_l,
         BUG_ON(p2m->pod.entry_count < 0);
     }
 
-    pod_unlock(p2m);
+    pod_unlock_and_flush(p2m);
 
     if ( rc == 0 )
         ioreq_request_mapcache_invalidate(d);
-- 
2.56.1


