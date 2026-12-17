Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86389606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FjPzsP+X
Received: from list by lists.xenproject.org with outflank-mailman.1538249.1717546 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHaZ-0008Ip-9m; Thu, 17 Dec 2026 19:56:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538249.1717546; Thu, 17 Dec 2026 19:56:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHaZ-0008H5-19; Thu, 17 Dec 2026 19:56:31 +0000
Received: by outflank-mailman (input) for mailman id 1538249;
 Thu, 17 Dec 2026 19:56:29 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHaX-0007p3-Au
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:56:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHaW-008ZEY-Nf
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:56:28 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e40-bab6-0a2a0a5309dd-0a2a45098b10-22
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:28 +0100
Received: from [40.93.196.69]
 (helo=SA9PR02CU001.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e6a-be1a-0a2a45090019-285dc445edd4-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:28 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV1PR12MB049288.namprd12.prod.outlook.com
 (2603:10b6:408:511::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 19:56:25 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:56:25 +0000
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
 b=OSzU2FnovIVOl22ttbNfT9WtBzNwGUe5qXFL87Mkvq7kTx3xa0hpCrdDATwUO4T2VwHVnYcAfFDYaec30McktCLzP1IbFu4+JJKHjsu9cpGLjdVi6c2EDTQgjHsGu5ca4PLuFrrA8EZncMsViT+nezfavrgyN/xibREwXQ9phlcTcmP58QlkzBBY4jlKcNFkIc2fh0tkIWiR+uukWNnpY1o+6BDkji64U4eZuZZttrKRb4OQCIze7+cblAiy7MK2zDzeg0sM4xA4qXCiGkSxDIxxEcom0qcolKAc3xTZvXDPu4yt+dFmqVTWj41D21IiISLh0OCOprSCkOZGe70KJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nwzxJ9b4AOqijA1xLTrW9mTSWkt42TjsGVz55EqY+qs=;
 b=aOa3rGnoScAuzmZ7RmN0M8HkL6Ui41YjfGRYius/DNCWVN82Xvw1J8eT50FW5Fsu2EC6QUwf1sAfciXkDa21SQwnHO95VqRKksX017WVr/3YnEAvttm88tHj6EfFJgyRG5BbITwNWul5EYBQ4uhTZ4uJTtga/anTvsu1uCWbt1RqaX9PUGpYX8104xLkAVx2eD7AcQQTLUiMP29vd8QorPaMHF2/gVmQcblacmPBPdiIZU4HYZE53WZkPXT4zhHRCNCO3JsmxboVIGbzZVx37KT+DXyjP8QIZERSBdrdooNjrSO/6Wj6/4TNkbkz3MM2lgXgB24o5POXLc22nMZQxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nwzxJ9b4AOqijA1xLTrW9mTSWkt42TjsGVz55EqY+qs=;
 b=FjPzsP+XvxjJ13WYTuTvyCex5TK084NKYrNA3dtdCpBg/yb+yRHeVzWsFtPNtgX3/nwrf79eXOaBz7d7IMGMop0MljLdLdlMLWxPvMiY52PA78XzSj6lCRrDSqpt7XDNxjM0Zb2uhvNIlfVqaEzqc0n1/lB5lkc3KdkgHREd5GQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 34/39] x86/p2m-ept: switch to the shared re-calculation
Date: Thu, 17 Dec 2026 20:50:56 +0100
Message-ID: <20261217195101.15369-35-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MAD0EPF000008ED.ESPP292.PROD.OUTLOOK.COM
 (2603:10b6:140::319) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV1PR12MB049288:EE_
X-MS-Office365-Filtering-Correlation-Id: f9b785a0-42d5-4ff9-67ff-08df5c77d4f4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|6133799003|18002099003|22082099003|261028144727099003|261026140227099003|261022075727099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	V3Ff2Z+ZsWcOUbgMWfHepSLeAYBTBw8pt+kUEA+z70jZXPfDGUZnt8L2oam+zXQztWjzvkRhPpjnNoLkiMAI+aV+QEDfvUX/g40ZMICb50FdQoRFxTkTSrXZv7puMOyw1U32ZG1b2fi2v0jJFy6YsM6d3Y6jyaicwR3RKCBK58+6x4DfUlA7Sw0Pt6n+S8IDznV0bHNtPaPfIJ9PgCiX5mQQ5pdIPwT8AAFTg96UCGjNQGVJjQTTxTZXgvO2nAP1Go1bN++SMupEj9g8SlToN5U6OiHrpCGvSNJof8CGEaCVySRnccpXhxx2d2b4byyzWAd8W9XKQbOGo5NsCSLgjrjmDpG2N25lXmU6LdWaNLxOYStK4GQJL08oDb0mVmvl0Kk/wLqkr2LWqUv/g5UmulPftEl7xCwQ/BngcTBdn5wmmg303HDkdj1WmzgX01PuMmaoX2RATu+b9adXGLh+FTC7dEYeT0Fo4NRCiK0BsygivOw+NBqKDZc1FLJ76RUAH0/FMjHo+JBq8v+sq6ApGNMK5kxnm61pyjqLHpoOL9EJY0udhpbUhPBS4B1p/GcVnZBpBIIG3NCpG3zpnwQbSwjKbBJpu1yIrANyXtmRIrRSCM5dh9/fGTsiVJIc4ZsJAoDU2m4lNEXnlDkCnBmW5zmIWCZBIvBmhXdxLYhiY8g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261022075727099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?I6viWErfg0MXjYB7C2TC9a+JIBw1XuBgUzX+3ckHlgft7VFYiEECkHChTBu1?=
 =?us-ascii?Q?liG6ja8ZlPtzCKdHIUOkXi0yGrbOi1Lw84Taz4+jG6AnzmzHMKr4ylMiQu1D?=
 =?us-ascii?Q?Hj2/9bjFRn3Xh8x+943bUbqS9JRobcgN+55wi+Av6ULV6Dav2V/lPGSYdC38?=
 =?us-ascii?Q?3jg/8NkqfGbfnO2KTg5NRiQZV6ak0H9HfbiReXTvBbFYDc91HYrl17xXha99?=
 =?us-ascii?Q?LsAZL9L0elzWKP74Td3qixRd/s8+9cK+LA1Kw6fCrdswUfbHhK7XKQAA3b5u?=
 =?us-ascii?Q?r5skCRguryFvEd1P66uWSnIxUDbOtDfoVGR0zkDMteRgof8ItYrgQxdQZhi6?=
 =?us-ascii?Q?Lj458LX7VXZQEtVcD8EyN+i94OsobWEYyyrsMZjHO3gIYU+ys/MPsgrC1rjG?=
 =?us-ascii?Q?8r811jgxnWk3pe1giDfg4HRI3hbi54fGdNrxYmtHKrGtPECg1pmgnNRFCnaZ?=
 =?us-ascii?Q?yChjMPCuYeqaopv9vsuwR6DzR5VszwGgdysOiceF0wmpuiSDTenICF7Ac9DG?=
 =?us-ascii?Q?rz7P2R0ltaOOfb+CgzAi3LubN3Fl+F+20GN4YMIKujEU7aCcJVuJDvC0dmCl?=
 =?us-ascii?Q?x6kvAGNs/MCL6+/qhQpDuDLGG0O9UMTzlCkgL0Drx74LNvQcVH5loQSbKTTO?=
 =?us-ascii?Q?Ry8m2IyLVmYu/iQ+dwjI6LKY1Y48NVZHkm6JdRelQ1d4Spe/w6oFLemNvL+2?=
 =?us-ascii?Q?lGofmlqllVmShnY3fkjnuameF5ZTwuZPmfk7ATxRdHLFVy6snSXJ9f4qUScN?=
 =?us-ascii?Q?3Dla7R3bB47yjpWoYUWXeQIHUhZklXjYWEdf2hGIKjmli37LTJdEJsJMy+NA?=
 =?us-ascii?Q?mFtHhJMR4ljm+FjCU4flIZeh3hVcde036rpAojnB/DFTlg33pBBGU7cme5f8?=
 =?us-ascii?Q?4h2lHyXgPh2L0WAJE0t5NxvMoSj4dft0nTMTw3Kh793/a02TgbHwZtJ0i/Me?=
 =?us-ascii?Q?rZvBN5MQP2o4768rg4xTpqfE2V4sXsDVuDKTQqI2dbsw3MSsOf4zWVMTG2w7?=
 =?us-ascii?Q?LMcJlMIvwz8rOf3C7cenVVYLJcGOGBuQFXD55cBUvri4tObn1AceWuJW9Tld?=
 =?us-ascii?Q?Lki4mNhwCsKvmFd5jQVxcaqeqTVNWaXNhlBry3Y0pp3V+fyCdjprIkhBM30f?=
 =?us-ascii?Q?DCqechm63//xqd7TTHTP6lM5v/IHGd6r0rlRv1TF8h72IXQ7q0nMaDWiGoh4?=
 =?us-ascii?Q?FJ1cTC+94ZYyaW0LALTfXkJV61l8E1fQFHr7BnpE6lYuulN3u0zg5MwAwOK9?=
 =?us-ascii?Q?mRadk4+xv3D85oWWux2W/VzklT2bUmXwbbYINdYMB/FDq5Gvxa8EAvZQbqoH?=
 =?us-ascii?Q?K30m0y5xaSsXqV8yAOEujXP7kVai4y1HJehshkqTAzPDtO9EPgpV06rt9/vj?=
 =?us-ascii?Q?aFeLroLHZIxhMeTVRNvdbtY+UOTyi00+dC5zmbv0msH19QKjmKSulNWHVNAg?=
 =?us-ascii?Q?u6WCAy8NgCeRfxUHwUCRatyARH36/vmR9/RG2Zeydn0hFAiS5SY3AC/Hbn33?=
 =?us-ascii?Q?lxDap98RKlyPqEG2tPt64KxzFtBGG0K3lc7mCtCwIW2E33ZtzNK0LIngpLr4?=
 =?us-ascii?Q?7rPnDbc3cNFjtxhL8e7xCqIlpfiD04PU7CgtrKjP3bizBQyoyNXBpZh1nnt5?=
 =?us-ascii?Q?5zNxTCCVco19X4eWh6L3lnO9ZVu9yR6nPRSTk8PVcWJeDxkcUdxjDvZAVGoG?=
 =?us-ascii?Q?QSrWdZTA93b27b0ElGrCHIU+lLjzUwsb4paxQ8fabB21Yy6c?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f9b785a0-42d5-4ff9-67ff-08df5c77d4f4
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:56:25.4495
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dBjBXmxW7mvP9F2L1lF2Atf63r8MZmQP7q397u61TyDTXcmSjkcpvCXM6ahUTofiViIzgGFcLwEYVP2/SGX7Vg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB049288
X-purgate-ID: tlsNG-bad1c0/1797537388-FC212034-1B5D0C80/0/0
X-purgate-type: clean
X-purgate-size: 10157
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Define the memory_type hook for EPT, with the EMT and IPAT fields as
memtype_mask, and use the shared walk.  resolve_misconfig() stays as a
wrapper, for the recalc hook and for ept_set_entry().
ept_invalidate_emt_subtree() goes.

memory_type derives the memory type from the gfn, the frame, the level
and the type.  The tables allocated to split a superpage get the page
type of their level, as with the marking.  EPT needs no TLB flush after
a re-calculation: no translation is cached from a misconfigured entry.

Functional changes:

 - Only the mappings of the level 1 table that need re-calculation are
   re-written.  EPT refreshed the memory type of the others too.
 - The entries that replace a superpage split for a memory type that
   isn't uniform keep its type, and stay marked for re-calculation.
   Each then re-calculates its type on its own.
 - Whether a p2m has page tables is told by its root table, as for the
   marking.  A re-calculation pending before the p2m is first put to use
   is carried out.
 - A gfn beyond the tables returns 0.  Its index used to be masked.
 - The spurious-misconfiguration flags are only set if an entry was
   written.
 - A failed write stops the walk and returns the error.  EPT asserted
   and went on.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/mm/p2m-ept.c | 204 ++++----------------------------------
 1 file changed, 22 insertions(+), 182 deletions(-)

diff --git a/xen/arch/x86/mm/p2m-ept.c b/xen/arch/x86/mm/p2m-ept.c
index 6591b3de4877..2790d6575a9b 100644
--- a/xen/arch/x86/mm/p2m-ept.c
+++ b/xen/arch/x86/mm/p2m-ept.c
@@ -240,6 +240,23 @@ static unsigned int cf_check ept_adjust_perms(const struct p2m_domain *p2m,
     return perms;
 }
 
+static bool cf_check ept_memory_type(const struct p2m_domain *p2m,
+                                     unsigned long gfn, mfn_t mfn,
+                                     unsigned int level, p2m_type_t t,
+                                     p2m_pte_t *bits)
+{
+    bool ipat;
+    int emt = epte_get_entry_emt(p2m->domain, _gfn(gfn), mfn,
+                                 (level - 1) * EPT_TABLE_ORDER, &ipat, t);
+
+    if ( emt < 0 )
+        return false;
+
+    *bits = (ept_entry_t){ .emt = emt, .ipat = ipat }.epte;
+
+    return true;
+}
+
 #define GUEST_TABLE_MAP_FAILED  0
 #define GUEST_TABLE_NORMAL_PAGE 1
 #define GUEST_TABLE_SUPER_PAGE  2
@@ -425,46 +442,6 @@ static int ept_next_level(struct p2m_domain *p2m, bool read_only,
     return GUEST_TABLE_NORMAL_PAGE;
 }
 
-/*
- * Invalidate (via setting the EMT field to an invalid value) all valid
- * present entries in the given page table, optionally marking the entries
- * also for their subtrees needing P2M type re-calculation.
- */
-static bool ept_invalidate_emt_subtree(struct p2m_domain *p2m, mfn_t mfn,
-                                       bool recalc, unsigned int level)
-{
-    int rc;
-    ept_entry_t *epte = map_domain_page(mfn);
-    unsigned int i;
-    bool changed = false;
-
-    if ( !level )
-    {
-        ASSERT_UNREACHABLE();
-        return false;
-    }
-
-    for ( i = 0; i < EPT_PAGETABLE_ENTRIES; i++ )
-    {
-        ept_entry_t e = atomic_read_ept_entry(&epte[i]);
-
-        if ( !is_epte_valid(&e) || !is_epte_present(&e) ||
-             (e.emt == MTRR_NUM_TYPES && (e.recalc || !recalc)) )
-            continue;
-
-        e.emt = MTRR_NUM_TYPES;
-        if ( recalc )
-            e.recalc = 1;
-        rc = atomic_write_ept_entry(p2m, &epte[i], e, level - 1);
-        ASSERT(rc == 0);
-        changed = true;
-    }
-
-    unmap_domain_page(epte);
-
-    return changed;
-}
-
 int epte_get_entry_emt(struct domain *d, gfn_t gfn, mfn_t mfn,
                        unsigned int order, bool *ipat, p2m_type_t type)
 {
@@ -487,7 +464,7 @@ int epte_get_entry_emt(struct domain *d, gfn_t gfn, mfn_t mfn,
             *ipat = true;
             return X86_MT_UC;
         }
-        /* Force invalid memory type so resolve_misconfig() will split it */
+        /* Force an invalid memory type: the re-calculation splits it. */
         return -1;
     }
 
@@ -608,146 +585,7 @@ int epte_get_entry_emt(struct domain *d, gfn_t gfn, mfn_t mfn,
  */
 static int cf_check resolve_misconfig(struct p2m_domain *p2m, unsigned long gfn)
 {
-    struct ept_data *ept = &p2m->ept;
-    unsigned int level = ept->wl;
-    unsigned long mfn = ept->mfn;
-    ept_entry_t *epte;
-    int wrc, rc = 0;
-
-    if ( !mfn )
-        return 0;
-
-    for ( ; ; --level )
-    {
-        ept_entry_t e;
-        unsigned int i;
-
-        epte = map_domain_page(_mfn(mfn));
-        i = (gfn >> (level * EPT_TABLE_ORDER)) & (EPT_PAGETABLE_ENTRIES - 1);
-        e = atomic_read_ept_entry(&epte[i]);
-
-        if ( level == 0 || is_epte_superpage(&e) )
-        {
-            bool ipat;
-
-            if ( e.emt != MTRR_NUM_TYPES )
-                break;
-
-            ASSERT(is_epte_present(&e));
-
-            if ( level == 0 )
-            {
-                for ( gfn -= i, i = 0; i < EPT_PAGETABLE_ENTRIES; ++i )
-                {
-                    p2m_type_t nt;
-
-                    e = atomic_read_ept_entry(&epte[i]);
-                    if ( e.emt == MTRR_NUM_TYPES )
-                        e.emt = 0;
-                    if ( !is_epte_valid(&e) || !is_epte_present(&e) )
-                        continue;
-                    e.emt = epte_get_entry_emt(p2m->domain, _gfn(gfn + i),
-                                               _mfn(e.mfn), 0, &ipat,
-                                               e.sa_p2mt);
-                    e.ipat = ipat;
-
-                    nt = p2m_recalc_type(e.recalc, e.sa_p2mt, p2m, gfn + i);
-                    if ( nt != e.sa_p2mt )
-                    {
-                        e.sa_p2mt = nt;
-                        ept_p2m_type_to_flags(p2m, &e);
-                    }
-                    e.recalc = 0;
-                    wrc = atomic_write_ept_entry(p2m, &epte[i], e, level);
-                    ASSERT(wrc == 0);
-                }
-            }
-            else
-            {
-                int emt = epte_get_entry_emt(p2m->domain, _gfn(gfn),
-                                             _mfn(e.mfn),
-                                             level * EPT_TABLE_ORDER, &ipat,
-                                             e.sa_p2mt);
-                bool recalc = e.recalc;
-
-                if ( recalc && p2m_is_changeable(e.sa_p2mt) )
-                {
-                    unsigned long mask = ~0UL << (level * EPT_TABLE_ORDER);
-
-                    ASSERT(e.sa_p2mt != p2m_ioreq_server);
-                    switch ( p2m_is_logdirty_range(p2m, gfn & mask,
-                                                   gfn | ~mask) )
-                    {
-                    case 0:
-                         e.sa_p2mt = p2m_ram_rw;
-                         e.recalc = 0;
-                         break;
-                    case 1:
-                         e.sa_p2mt = p2m_ram_logdirty;
-                         e.recalc = 0;
-                         break;
-                    default: /* Force split. */
-                         emt = -1;
-                         break;
-                    }
-                }
-                if ( unlikely(emt < 0) )
-                {
-                    if ( ept_split_super_page(p2m, &e, level, level - 1) )
-                    {
-                        wrc = atomic_write_ept_entry(p2m, &epte[i], e, level);
-                        ASSERT(wrc == 0);
-                        unmap_domain_page(epte);
-                        mfn = e.mfn;
-                        continue;
-                    }
-                    ept_free_entry(p2m, &e, level);
-                    rc = -ENOMEM;
-                    break;
-                }
-                e.emt = emt;
-                e.ipat = ipat;
-                e.recalc = 0;
-                if ( recalc && p2m_is_changeable(e.sa_p2mt) )
-                    ept_p2m_type_to_flags(p2m, &e);
-                wrc = atomic_write_ept_entry(p2m, &epte[i], e, level);
-                ASSERT(wrc == 0);
-            }
-
-            rc = 1;
-            break;
-        }
-
-        if ( e.emt == MTRR_NUM_TYPES )
-        {
-            ASSERT(is_epte_present(&e));
-            ept_invalidate_emt_subtree(p2m, _mfn(e.mfn), e.recalc, level);
-            smp_wmb();
-            e.emt = 0;
-            e.recalc = 0;
-            wrc = atomic_write_ept_entry(p2m, &epte[i], e, level);
-            ASSERT(wrc == 0);
-            unmap_domain_page(epte);
-            rc = 1;
-        }
-        else if ( is_epte_present(&e) && !e.emt )
-            unmap_domain_page(epte);
-        else
-            break;
-
-        mfn = e.mfn;
-    }
-
-    unmap_domain_page(epte);
-    if ( rc )
-    {
-        struct vcpu *v;
-
-        for_each_vcpu ( p2m->domain, v )
-            v->arch.hvm.p2m_spurious_recalc = true;
-    }
-
-    return rc;
+    return p2m_tbl_recalc(p2m, gfn);
 }
 
 bool ept_handle_misconfig(uint64_t gpa)
@@ -763,7 +601,7 @@ bool ept_handle_misconfig(uint64_t gpa)
     p2m_lock(p2m);
 
     spurious = curr->arch.hvm.p2m_spurious_recalc;
-    rc = resolve_misconfig(p2m, PFN_DOWN(gpa));
+    rc = p2m_tbl_recalc(p2m, PFN_DOWN(gpa));
     curr->arch.hvm.p2m_spurious_recalc = false;
 
     p2m_unlock(p2m);
@@ -1293,9 +1131,11 @@ int ept_p2m_init(struct p2m_domain *p2m)
      */
     p2m->read_extra_mask = (ept_entry_t){ .a = !!cpu_has_vmx_ept_ad }.epte;
     p2m->write_extra_mask = (ept_entry_t){ .d = !!cpu_has_vmx_ept_ad }.epte;
+    p2m->memtype_mask = (ept_entry_t){ .emt = 7, .ipat = 1 }.epte;
 
     /* The hooks. */
     p2m->adjust_perms = ept_adjust_perms;
+    p2m->memory_type = ept_memory_type;
     p2m->set_entry = ept_set_entry;
     p2m->get_entry = ept_get_entry;
     p2m->recalc = resolve_misconfig;
-- 
2.56.1


