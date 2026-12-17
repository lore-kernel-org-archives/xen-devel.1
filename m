Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30423606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:55:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dXrYdAA0
Received: from list by lists.xenproject.org with outflank-mailman.1538085.1717307 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZJ-0004rI-D1; Thu, 17 Dec 2026 19:55:13 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538085.1717307; Thu, 17 Dec 2026 19:55:13 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZJ-0004r3-70; Thu, 17 Dec 2026 19:55:13 +0000
Received: by outflank-mailman (input) for mailman id 1538085;
 Thu, 17 Dec 2026 19:55:11 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHZH-0004m0-KV
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:55:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHZH-008Yrs-1P
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:55:11 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e19-bab6-0a2a0a5309dd-0a2a4506b8a6-4
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:10 +0100
Received: from [52.101.61.6]
 (helo=DM1PR04CU001.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e1d-195a-0a2a45060019-34653d06c3bb-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:10 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV9PR12MB9831.namprd12.prod.outlook.com
 (2603:10b6:408:2e7::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 19:55:07 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:55:07 +0000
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
 b=R0n3k6rsRwCtC2d/9jC1gJbnZi115Tkki8Gi6nRcGkydftz80Q2i5pt9hA22wlP6QTlrPUCZh8yxP312AjQsIfvSMGsd7z89LH6m9gUfzNMvAfB5B2Qo1Ke9kTy7NscGPy8OsebUJiNPFXvj0MFA783v0zekmDmKqJfhSFXiNDnNmQzeeX8p9ak3b526k4OaBBnmDwuavwB28aixIgjU7rgfB62VutErntP7sksD3O9gtrrl+xs5+oGI9ilQJLurtrdVdeCx6JotXVsuGF+fwX79hTy5vllmsCA3DZpM1ACDjqE9BkMmxW9POc6UhfOciBydmO7q+OLsqod4VTmEHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C/iyMIPD5B4Jph7a+lzreC6/eVCRXTVWDb38MS2kOPw=;
 b=R50rTje2HcJm5LvD5+AkKzYDg8jAEpGt4uxIbkTtmZmuAb+jd0bRxYyK9Es9/61/kgBNkkgax3yUm7qPbIZUlV2KFGlex6BdjtJMfoa6L/HL69dvTTGYKoYYsOBNHlfppEdbGK2zqsgd+TC/kaXb491q8QlUtOPBDoAuqfrtZWJiHC8mgkJTCRSyO7LNKOHG47/WT2ap/XhRluh61Kbu8brdPOmKeD7/WWtWKBnXIpcLwaLyLrVHZ5qlZGmN/IZJjX5jeCMtSzWzgsSVw3VrxVGtI3AEvdrMOFNkw4cy71Y/cidPoBtL3cPsOaVe09otnzbTYRv4M2g1rjK5HGm//g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C/iyMIPD5B4Jph7a+lzreC6/eVCRXTVWDb38MS2kOPw=;
 b=dXrYdAA0IshQBsjV+I18IPlp7tLhY4k/vqzbH/Bivmx7YPHDDwnjWlmeaWzR445QbaLTz2Q6673QxEqEDDP+pNUywThkiXRbwu9acVNMnBKHned25clbjXFECZUBHyxgw902IIHlQHXlO0DS5PVQ+OlGr4OLzDvbjTcddVMVGn4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 07/39] x86/p2m-ept: look a superpage without permissions up as a mapping
Date: Thu, 17 Dec 2026 20:50:29 +0100
Message-ID: <20261217195101.15369-8-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MR1P264CA0027.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:2f::14) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV9PR12MB9831:EE_
X-MS-Office365-Filtering-Correlation-Id: e4ec20e5-2054-4f23-1090-08df5c77a659
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|5023799004|6133799003|18002099003|22082099003|261028144727099003|261026140227099003|261022075727099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	6H4A17ANLKf/oUjwtJxTQ5qv3Qlhq/ztDbFCJONkKNWLniOl8xh893oSVg/fU/A1sPpxRezYbfJ2Ie1uE3p20e7peYbCy/NasSX2vC3TcxdOGxYQixFxIXKVG0Zkd6pV2+tJKAEwWS1swEbQ/7GxBVrq+tCKQbcfUFIbcPZK3gVXxWuOoLdNWCiB1gKQPDi7buvWvSdMwfQh8eqeirOWVwKjju/0OeTYTPkcrJvCuI6UaJLrDKzjsUgwAVOQRgyIIDtOiRipt9hggzXWRYyWQXOOSRMe16NZrJCEt0UIDYhtA303fZ0aXf6X9mh9wQOQk5oOKdwotKvEzCsbckn687sabioxjKysxBgwwks8k3r0zSIzkm4tfeu2IZO7Tuy11hp1ETL+axZHZclRGXDcIMksHLjds3V7AhDYx45XLKguTsnoQHzzi0v58A8Rk3gCE1sj3iby/u001EefW6Qgdd2hC+RbuQve4x4kf6e9jfTWs9tqUFzrvgpWvofbb9UMx6t9VpfLQ8QP4BY1wUJeiAnlzaeh/eP+61F6LtrylSq1Ui3svsBcaKgX6I3Ybj2MZ68z3Jq5PeVb4S9sG7XMOSSJDcN5V8d0c25/DLP50PiEhT+qwGrtJpSWM7WDo3u74tloVa8mtF51huQvHfc8Nfs/o4raAZxoY3V1kSnZs5Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(5023799004)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261022075727099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ht0QaYbmO0cZKqQYmn6VszpKv3Go/mmAwIFQOo7Gr+N6Qfhu7gC5YoF1VDsp?=
 =?us-ascii?Q?3KoZWCxi353t4xxY0052X8lyGsG7fqZSh4QTSh9Q+UbixgwbQgSyp9Aaw1Wt?=
 =?us-ascii?Q?MYw8ovtJijpqqUCe9fZPf0X+WCjOtA0RWa5gLoplgpG3nz0rMw05twVXyNsp?=
 =?us-ascii?Q?f5v9T/hvBSXn17Q4KwDZmcJDGLuiWVTl3HSKF0TnZqgqaNkGqihJWEi/tS/G?=
 =?us-ascii?Q?yLpadIYTQTk3152GRP7LqUs2+S9WPlJyGSaebuaB0llrIvQEGnPC292iNUgU?=
 =?us-ascii?Q?RhO3haNBLRAEU+oDOZ1G2cCfXcGnM7tkoc8uzfVhce344pIwx2shR93wz+2L?=
 =?us-ascii?Q?y9uL0AuMHpw3zZg2Ny7VAeWP+Su2nElXMT5uLYgfXoYCrJqu6hNgTlvZPd7A?=
 =?us-ascii?Q?lYiUAdXy4WdgInKXwM4n/1s/d/VtNIFkdf904E5z0YBhU4Puo1pppYRWF9H0?=
 =?us-ascii?Q?wegutjttHuP/M53RqfD9h6aEnFTOl4Oq0vK4CNHrxuyc9VqNPy9pt3cthrcC?=
 =?us-ascii?Q?J0ol7vAowol+WOAXrGxOFO8853tr8Xq/Bmr6U7Qy1/mmxZmGcwUOnhPSmvPw?=
 =?us-ascii?Q?kKV/2hv1p1oDXpYRZwpu05wkoyffVkceUZpiVH9vF6t6llfy4LOx4k6LcI9U?=
 =?us-ascii?Q?7TeYCnRll8ylBbfTJMXwcRbxsqb4/FB+Fn/35QSdRcWYuJ27RIbaTQ2Tygc7?=
 =?us-ascii?Q?vcK2s1XbtDraGK7Ts+CFIdc5WAVPbUyoN5BhUfwlGxV7oFTOBjCpvUW/wqcO?=
 =?us-ascii?Q?SYkgsr9fRuAloX8IxQywrcT8r70ukHIN+h5tLacDHGRwEjXpNljhhiITFylr?=
 =?us-ascii?Q?kGLWoQbYw0skSg5MgVxNjWeEEX6Y6kQHDD/VkYugLWvLT80j1NPPKIatz8fB?=
 =?us-ascii?Q?bZrGr2IYG3djM4JugAvyM87/VYHZMncYhJWJNUakOopSkkiZng3WyIqatbb1?=
 =?us-ascii?Q?XQILPiv8Adnl3vx+H8qTZPblaLLYk6dWtolE+qA+cKjuCGffXWWx/PvjalDR?=
 =?us-ascii?Q?+KHsahHpzGFCUtMAhiRkflEocoqLyUud4zmlk5OnaIusscpG0Lla+1ZNt0Ym?=
 =?us-ascii?Q?aFzgniV4legHsbKiOQMV0rsEGBf+QqK3BDerUIp57dX5+6/9WlO/lJhg+52I?=
 =?us-ascii?Q?i4t9yDzVPuKjuNkV1e5cHi7GJBkd72Jw9ta77V851C3+z1pL06tcyWPTO81s?=
 =?us-ascii?Q?xrk1gsAmYhLqKvOqqkOIuIZIHVCMANjIf1VHv1yFwy/lCGtCGKWXtELUry+3?=
 =?us-ascii?Q?nVNbkDc9sq6Gfychssx4qCam4Rq+Rsr38gKjot9gcqxFF26I82GNnSsvQoay?=
 =?us-ascii?Q?nycB7/P0feDTAylHeHX1hphzyljU9u0jOYrv9BfqejRvLmk8hJqN+bnCY3I/?=
 =?us-ascii?Q?zwDHh2yXb7rVNHx/Yvw1j24ZFg+IMIK/1ZunCpPIA4363im2XcoulXIASDlw?=
 =?us-ascii?Q?9mIn+LIerNEfMR/XMYz87NrZmC5Fy78VXYXEuL00LPflkFUs0o3mZlTNqQYN?=
 =?us-ascii?Q?/NNTZhPPTnmkoerBKYfkXXIDnVCQBeHRgOYNnyO9mPjImQlgSHR/UuVF+lwn?=
 =?us-ascii?Q?7cbX/0VAJ+0kA8R5TWnkNaAl58qbgm2M3JLaiqwiQi3n9Qt4Elbpg6WqwkRr?=
 =?us-ascii?Q?HmJoAbnE/3RP8vkFT5/WicvhEL1tK0N+bNOPuoXjItKrgRUmpO5sjqOQmX11?=
 =?us-ascii?Q?B7F8MLHY7+ihmkD5980G80FOwyRMbJxzGI0uQHzp48ya1FNu?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e4ec20e5-2054-4f23-1090-08df5c77a659
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:55:07.3792
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wCm1F2wgKkv4PHHphMGfsHZgJFo/1YizIW9GZeKITKvQavg0217ymkQd3nEm3T/081Jzqr38BQCvSJCTKVCXzQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR12MB9831
X-purgate-ID: tlsNG-16d1c6/1797537310-FEC7777B-1CFA8B38/0/0
X-purgate-type: clean
X-purgate-size: 1784
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A lookup reports the frame and the type of a 4k entry without
permissions.  A superpage without permissions is reported as a hole
instead, as ept_next_level() fails on any entry that isn't present and
isn't populate-on-demand.  Such a superpage is, for example, one whose
access allows nothing, or an execute-only one when executable
superpages are disabled (exec_sp).  p2m_add_page() then leaves the M2P
entries of the frames it replaces in place, and the audit of the p2m
takes them for stale.  set_mem_access() writes back what the lookup
reports, so changing the access of one page of such a superpage unmaps
that page.

Report such a superpage like a 4k entry.

Fixes: a6cdb9545035 ("mem_access: introduce P2M mem_access types")
Fixes: 59e89cdabc71 ("x86/vtx: Disable executable EPT superpages to work around CVE-2018-12207")
Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/mm/p2m-ept.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/xen/arch/x86/mm/p2m-ept.c b/xen/arch/x86/mm/p2m-ept.c
index e97ba681f8fe..58bdecfcf90e 100644
--- a/xen/arch/x86/mm/p2m-ept.c
+++ b/xen/arch/x86/mm/p2m-ept.c
@@ -1063,7 +1063,13 @@ static mfn_t cf_check ept_get_entry(
             recalc = 1;
         ret = ept_next_level(p2m, 1, &table, &gfn_remainder, i);
         if ( ret == GUEST_TABLE_MAP_FAILED )
-            goto out;
+        {
+            /* Report like it's done for a 4k entry without permissions. */
+            if ( !is_epte_superpage(table +
+                                    (gfn_remainder >> (i * EPT_TABLE_ORDER))) )
+                goto out;
+            break;
+        }
         if ( ret == GUEST_TABLE_POD_PAGE )
         {
             if ( !(q & P2M_ALLOC) )
-- 
2.56.1


