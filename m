Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58827606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LPU07BRc
Received: from list by lists.xenproject.org with outflank-mailman.1538282.1717558 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHam-0001Lp-3B; Thu, 17 Dec 2026 19:56:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538282.1717558; Thu, 17 Dec 2026 19:56:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHal-0001LV-Tu; Thu, 17 Dec 2026 19:56:43 +0000
Received: by outflank-mailman (input) for mailman id 1538282;
 Thu, 17 Dec 2026 19:56:43 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHak-0001Ek-Rh
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:56:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHak-00ARBJ-7m
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:56:42 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e6e-2eae-0a2a0a5409dd-0a2a4508baf8-8
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:41 +0100
Received: from [40.93.194.51]
 (helo=SN4PR0501CU005.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e78-f659-0a2a45080019-285dc2331222-4
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:41 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV3PR12MB9233.namprd12.prod.outlook.com
 (2603:10b6:408:194::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 19:56:31 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:56:31 +0000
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
 b=x0w78mCJ+0Z5HW5nuAqK6UWs7c9FXRhhkG9OCHXOkcB1Ce6qMfk2vV9qpqZGIhT7xoA3ncjvZArPmSrL84zFYS6ItpFKajnd5e2yLNAU6yhVVdAMWWlbpbTKocI7PU6IH9q7+RAI2r/YCUORKGhsDnoYp7F7tAb+QjIWb5OGl9twPb8ut48A8XV8yxdutWUICT/W0wi6xfUpIl/dCD92lX+3kjMPpKoLtaF/F6/T9WibSjOJjenoqcsq4eg9j3r+aRsXP8Sk16R9TpOR1OapVOJuWcFbMcOsky/jR6gyK5V1S+Zr5+rg3cA7XEGpijhs5vvG7arK0mAQSo3VXK5LuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=exfaPtUOJtCOPYF0aRd/KV9D/3Oi8BgqzbDKVkRcqXw=;
 b=hynhUkzCP8JUqZYkzqU0aGtKw5KKZNrKqQsIKfHzL9mUDNaavSYiaa0+pWMgVf4revJYSs8eTzoHnF5CRZT+vIdiuXSQPURPP6YecRM9+0O4UCXYjf/DnEJR1xKieIqgmEfc8zW6ivsSyN7rxDCvMtmIha9QcXFuO8ySJygnzX/r2mincEBrc96YTX1Cq+eLm+hfOKQUDzrZSShyIT6u7ZvZZndf+e2saDy8NKxDX0PeJkidUU3UoWBTatvNO+M/LbMou1RecnCTF74FZ/w9ZiBXOY89DGr0AM3+5DnynDkvSUgPswuNv1uvtD6/6iR7pjwfU0DK66J/9u8sYmcYmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=exfaPtUOJtCOPYF0aRd/KV9D/3Oi8BgqzbDKVkRcqXw=;
 b=LPU07BRcj7T2ROLDCTpfvI1MKH2ZDktvwa55T7TMDoiXtZ6bIfoBEobcbL3NauQuTV0VmH7cg7Yw1w9U/finDmkV0dUoY0nHjzVtSW4jmmikOIj8ESih3SUZcOn2h04QlQJ9uVi9UP5fDv1mDVqtHr2g3pCAHWGygvTbkUJJ/mg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 36/39] x86/p2m-pt: refuse a request that isn't aligned to its order
Date: Thu, 17 Dec 2026 20:50:58 +0100
Message-ID: <20261217195101.15369-37-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MAD0EPF00000908.ESPP292.PROD.OUTLOOK.COM
 (2603:10b6:140::32f) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV3PR12MB9233:EE_
X-MS-Office365-Filtering-Correlation-Id: e4305278-5ad2-4664-06cd-08df5c77d7ce
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|56012099006|11063799006|18002099003|22082099003|261026140227099003|261028144727099003|261026121527099003|261102123227099003|261021121427099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+pL9PdKd1IC9YoFwXGQUefHKM8dCmc6LDep5BOH7mrsfAfEv3rEgML6PmnWDDwsNzDPrtO0xWMeNavCFgnxCYzhZRABVPpYy01DTdKIinZ/7ToST9x/sQsGLE0A1DjxklqNbKXL5KvlZHAz+icSLAwzM08crUDTx58TkVQzxtfRY3mY1r+eQqgjZ2lytPEKzCyr2F0U+VxS1gKULQjZBSFDNuuFztGeAGHYDiKltlgBHdewIKkBsXy/3xMLX6ISxoxkDPk45M/9qSE3ZXipRFPu7e5yKFwUJm7YL/5ZtCd2hRb2KoMCj3pzkHZvuOOSkYTl5GoeZbrIsYvOCAQ65+s2GLJZEUEOsmYbS1HdAMTh7hDXrlt3uKWPAleFnnzYNnh/6UyzWt7bGJAeoBrv8jSquZl++n+Jmw+RI8KqTLQEsw/lYN2lIEYueR563vhbK7U1GhqCDQf9U2Qx44wQP+5R0vPi0DVpZvAIIZMapeGSZ8cSqgHCjoqR5pUVgXNYNCmsUsPy0ztXLHfBYoBLt76LSFQ7Hq1eq0RnnoYK92vA0o8oo0yYvW6FPBQ2i5AZLvX68Hk+t40VgRufVSZUpL7zA/17VITL3bFEyyztQK2FXM7ZX72q+kbTiLxB1iUvAymbpGWa7FgDzHxTjc/XF5OAepQ0s33ArgTn7hyoFmNU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(56012099006)(11063799006)(18002099003)(22082099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(261021121427099003)(261009223027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?a2g5BomVCKUdLbyqKPTufQ8hk0L6GxOE3pndNmmFjzO4m+AYH2VG2tU72/dq?=
 =?us-ascii?Q?PR+FkKu1A3z6ipO3IXQdZFM8dTk5hfH3MqqpAjKw46yOGJ9EiH7JrEYnbnwJ?=
 =?us-ascii?Q?s0oguS4O6RV7m50UJJSLwMuo5ruMDtM7aYMf89uq+3bwB7e3ppFt83eGhTHK?=
 =?us-ascii?Q?jGTSeThN7TEJqCXen/z+5gtntMXIhAqzdxFR5Hfp5hOlgp+1Mg8KMjMabvPB?=
 =?us-ascii?Q?0iXvEbQAPgXPtI4d45xLDFg2rhjQwjb7p/G4ljmRV7gSQTUs2kfZxUlfG5QS?=
 =?us-ascii?Q?018MaF3cvE3AxZ1Ng7Sj6mYV4bEzfHXsdGqU4sAX93ATiB8B201GyT/hkhY+?=
 =?us-ascii?Q?qIZKv65rZTjPx+Qwbe17v+XsCZCsmHPO3RdEmEHOowjse5fS274eMaZXMud4?=
 =?us-ascii?Q?hgxgKNPERu8v1f146zpB4V+VsCS0ALxDKUvc8p/ChmtPO4Lnr1QzluhF6Ia9?=
 =?us-ascii?Q?zt8Fvw44ANbxos9hZS3om5OKlHC+72m/MoPhknKJhAVibwHYalNiHikFP/xr?=
 =?us-ascii?Q?pj6hA5Qv3QTJWQukbXU2eNrOcD+pj/ao3+9cYeP8TtN7YZq/pA4+J6TLpGJB?=
 =?us-ascii?Q?ngjZTFwzQBPZE99+LYncOjXh18X7oyGstv5QQd8Ej5G8kThsCOsIR/QMASe3?=
 =?us-ascii?Q?OQtHLb3WMonIf8PQnjwHoiGGVBJ3k9Wm+XoVW/2Y57buGhbDIiHtZkH1c38Z?=
 =?us-ascii?Q?EjK3cxnktLJy9PXe7fAEmgJpvnjJ6QVXAUQslweXMaxP/TFAFd+xvr1ftwn+?=
 =?us-ascii?Q?rP+BBKbJdf+nz7L5w+0yIwUBInIEZSHbPCQLTuQIuMptoBQMWNmRHmpctFwO?=
 =?us-ascii?Q?2pZu0uQdIlWdJchVNHAeXka2QHFhwVBGXkbcK9Hh9COKt9/hmzB77dU9iVRI?=
 =?us-ascii?Q?+LV0WWJWk2EA+VlBnpv9LAwPZU5p2HyGQYfeGizg0s6gfVeUXZf28u/OM3Qq?=
 =?us-ascii?Q?r0tUKEbactv1r8uVRyO8L6scF0vZRWOGn2epSTkZHePNss77Bu3xpOKIZ4kN?=
 =?us-ascii?Q?RoBqMSal4znB7v1xclty8f45HKBwSVvcPLuDrRGzUFPNjV5cYcFbPgtzgvmP?=
 =?us-ascii?Q?gHzzmqWo6jspub0OOPpzs3A1vzyoSB6q85YnDQVyYbsexKxP6oFCAd4bpfsz?=
 =?us-ascii?Q?td/m8dVVQ+GxjlcReK8ux9DlBKRS10sRc9aR6LpazAxHiV/VyLbDw6UtH6gi?=
 =?us-ascii?Q?URhCpU6ZCZwlYPX1DLrY9tHOioSCIhArO7IV47WjM0rBk5igNLZkPUbZrlh6?=
 =?us-ascii?Q?J0PLH+Pl6/pmDE/bch7CGwk7oU3ZTMtiCDdz9mMibKHK8VNTlXiT0FHLzP9/?=
 =?us-ascii?Q?TdDUVx9IpDJPk6t2cAtRD4oMS3yKpjEOOA6y0zK9vieTgofnf1eCrsrfqxeF?=
 =?us-ascii?Q?10Yq6SDNCnGxmgEGOa18eDpOqHBhI9MUR2Pci2EO04W3ZloMgQcErAQvd7HT?=
 =?us-ascii?Q?Tm/lDkinwqTeXDvyhMdvbSu8rFKGYeCE2NsDXDlgYa3IAUfPQ60McuPqKwkf?=
 =?us-ascii?Q?U0Ftj3cw9/ffP88oC/S3kSD2INtmLXNFkOFUSH8E/aviugO7qOT2kXGTz8B3?=
 =?us-ascii?Q?qDkoR5n/AICVO+mAA+MthuxTtsUtggNr29UUgQ9c3Vx1wsWP5SuvlsND0ef0?=
 =?us-ascii?Q?pQGxOn5BK6IAgljQUz+QMoGrkjOv3twetT8ZQwneK/Gcbsa2OSJiRDTR5TEa?=
 =?us-ascii?Q?xx8rT/XEKScVUVVTcAVHKdcNzkCuq+6APhTjp+YMcMBo4oHq?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e4305278-5ad2-4664-06cd-08df5c77d7ce
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:56:30.2321
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4/OIllZ/T8fZSEJTDUofRrXn6p0zjAArantXfO529mYLiVXvmhRrd2PSB6NZWgRrOgHKHfoxA9cN1I+8D8DIsQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9233
X-purgate-ID: tlsNG-c1860d/1797537401-D614687B-3F759A3C/0/0
X-purgate-type: clean
X-purgate-size: 1285
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ept_set_entry() refuses with -EINVAL a request whose gfn, or whose mfn
if it isn't INVALID_MFN, isn't aligned to the order of the request.
p2m_pt_set_entry() doesn't check.  For a superpage it writes the entry
of the gfn rounded down to the order, which also maps the gfns below the
requested one.  The low bits of the mfn, but for the lowest, end up in
bits of the entry that must be zero.

No caller makes such a request.  Refuse it with -EINVAL anyway, as EPT
does, so that both formats behave alike before they share the code.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/mm/p2m-pt.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/xen/arch/x86/mm/p2m-pt.c b/xen/arch/x86/mm/p2m-pt.c
index 9b902c147b0d..f14c04a17f17 100644
--- a/xen/arch/x86/mm/p2m-pt.c
+++ b/xen/arch/x86/mm/p2m-pt.c
@@ -413,6 +413,11 @@ p2m_pt_set_entry(struct p2m_domain *p2m, gfn_t gfn_, mfn_t mfn,
     if ( gfn >> (L4_PAGETABLE_SHIFT + PAGETABLE_ORDER - PAGE_SHIFT) )
         return -EINVAL;
 
+    /* The request must be aligned to its order. */
+    if ( (mfn_eq(mfn, INVALID_MFN) ? gfn : gfn | mfn_x(mfn)) &
+         ((1UL << page_order) - 1) )
+        return -EINVAL;
+
     if ( tb_init_done )
     {
         struct {
-- 
2.56.1


