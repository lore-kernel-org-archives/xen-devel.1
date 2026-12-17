Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43835606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cChA/nRz
Received: from list by lists.xenproject.org with outflank-mailman.1538221.1717520 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHaR-0006rN-Ee; Thu, 17 Dec 2026 19:56:23 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538221.1717520; Thu, 17 Dec 2026 19:56:23 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHaR-0006ql-8P; Thu, 17 Dec 2026 19:56:23 +0000
Received: by outflank-mailman (input) for mailman id 1538221;
 Thu, 17 Dec 2026 19:56:21 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHaP-0006PI-28
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:56:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHaO-001wrA-Ea
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:56:20 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e3c-8faa-0a2a0a5109dd-0a2a4506e8de-30
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:20 +0100
Received: from [52.101.61.22]
 (helo=DM1PR04CU001.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e61-195a-0a2a45060019-34653d165d73-4
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:20 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV1PR12MB049288.namprd12.prod.outlook.com
 (2603:10b6:408:511::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 19:56:18 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:56:18 +0000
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
 b=ED58OekakkLlJtrqmqx7XTDTyNK/42juYSzhmtSago7Zm7Kb22+JKMmU7FWpNYTQXMeQbiRVxAdhEsSLYhkY+I/axY9+dqxlz9aU1HtUtv3ShAGQWtksvwO/20XtYPZTkRODBLaSUv8aSc2NP3hkwh5RCtYTJjLj8W+KXCRKdyael5Js02LobB8EhB7i79sTARTvMKNgznXZNm9YIJ3jzkouB9/A8VIRW3PlUbxS2VYcSmH+IX7ZBKUmukWLvql0aDbo9wyGdWC+jhnjxJv0WTtPAsMBVozOD3hg23ZU1Ss6IJQ3axotCVwPwQitfl2bGxeX73VRhc2HBN2Q6nStPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CsyNKDo6qYGxrcD58hzamAiirPNRP1gWyzik0tNOo9Q=;
 b=VmxCjljtQ52cDtaqTUyW1c6pi9MfA5QbSlmXfMZf4zdf+i4vSf4ncOowC50p0XTvdG4tJlILCbAme/PzzCKIjUA5MWrswNeOQdvp/s0Lw68pbrb9vFJ9qT0zMYlKm39f25zfM7+E9O9/jq1KvpPCsD7TkzAVWCyGNQo8TU4Yl2Fdj1WAqxoxxyUQ/MdJSPo3+BPQWWDAXhD3IYZ2BOjzjMUrE76o/JLM0OIQp2guOpwKaqmu3Lx1yoBFH98S9XLgld1LWfE2uIQE/fwYxfIFk/NpfL1tHuivaMS4jxJM1NBbTgDg3bEI0NnbykZaXbAL/D4Xugnw7WnbKXQTAlW2+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CsyNKDo6qYGxrcD58hzamAiirPNRP1gWyzik0tNOo9Q=;
 b=cChA/nRzwKIjK5wyaXS+od7liCsdUB4zq7EAko4mruY6+FZ7V2hXca9AK0/sPFTN6Bn07N8wHJYOrpEGvNIwUZXBMGTOjEKxMcV90kMHw/ugENcWzS0GIqevng+czI7Xep0PcS4HL9tnMTDViN6hZ8NSb5cdJip63CAZNm9Oj80=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 31/39] x86/p2m: don't expect -ENOENT from a re-calculation
Date: Thu, 17 Dec 2026 20:50:53 +0100
Message-ID: <20261217195101.15369-32-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MA3P292CA0016.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:47::10) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV1PR12MB049288:EE_
X-MS-Office365-Filtering-Correlation-Id: 80ab7184-049e-4998-3f7b-08df5c77d0c3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|18002099003|22082099003|261028144727099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	tXKNbkuxHsymJFI9aqQrEdtBXyJWmVsLK1D3U53oSVC9Cb/2thIRKrSOTuNwfIvM5HzBQzQ4cN4tPhubXiw5sG3ap10XCe42ITqvh3Vw71Oz9fGt0xgGbzXZPg1x22Ntlxt1JjGWoG+eiZJTvjhJa8Nde0HYsahu/B8tyv+5OtyXvBafsywpZENRr/7sXiPJfQWP7a9Gju5hrA1yVwk6SIqLRkIijSlimh0KHv2ioTmXbdHrCywKGx1DjpaK6ofWiPgk4gSH3edVsVPV+iuLGh7WJGeuqx6A0Xdw9YwlfKaylEj2DS+WtNe6J8q0mPC+LLn6IcZdo5dumIR8mL7iKnnGcB3BgZ9h4VBoaYImR9JQVFCy0y8n7dW+q6kPlUJppR004szl7AZFIiP3D3dvkVLJIuxzHMDIoa3PxZ2riSU4Dddd3a+mgT40hLfkhERG/G+tImoIqnYxfcWkyAMA4RDmxXcUVzsQbnJScYed3KT/L8huR81+VZGh9AL8JgAvvng6x7xTvlY7yFZNVWy6lWWZZeockA3MuUaqcc6vPnMCdiE5a0QgIX43nSytTLYRqENzO30ZD/+49rHIVi8AYtAa6eYCFn4NteVlzjVL2GG/Nn5ViqSURR2fADRTp0IPujEZC917Lw+cMLfwabtlw8fIkKjPEiyZ4rvaP58l9OU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HmZnZbiX6AhaIQj4Mc6ijo0QZp/EmqV9sp2moeTub5UKW+FOFSeIlaLFz8nj?=
 =?us-ascii?Q?F33RJD+YZde7AY9DttuLRSh3+8Fp5WgmYpzlSk0B4WXDhlHyEm3dW3/MntH/?=
 =?us-ascii?Q?q6VLdvBrpJnVoF8xsjYO1u6kGk6h5JhgC8hdKpr2AcmmC8sbM4Coee/PLl4q?=
 =?us-ascii?Q?kUrKP/eunSq+EjtSdwrjwQifrnZJyAXMYvXRMBRmW/9tCid4R1orfutLQu4q?=
 =?us-ascii?Q?GIFv38WM1YG1iYGex9VTk+oNaYv+ul3vJVY7HannbncWE68+SoL0CRzd2FZk?=
 =?us-ascii?Q?SeBkXcTlvzOgJMyn1b+7Y3WpLJiw2e9tigbSASki4c5oySdsc3RK1Cttw+iy?=
 =?us-ascii?Q?XnmhAU596gLwY2GPow0p6fppD1+9Ovl5lv1ffS107cOAWtCWFaaJFKkrp+zu?=
 =?us-ascii?Q?faPEc/vxL781IXmh42ES2/1QZTEp7tVue4Gm0lbHurZ6lPz+7ovN6kRiAyWL?=
 =?us-ascii?Q?nz+15XPpFEK6zPTBkgxaxO/DGDkU2dBWYzq3GL/WCfycLfOYxM5PVtEdsp1K?=
 =?us-ascii?Q?KStN2ZdWkyCZYWvOUnkKC9ksBV/JXfNudnfEVTEoC5LqzFVi05I02v5NghxF?=
 =?us-ascii?Q?x1DRd242s+gVevDMbT+Qx2raLIxrcNecAPmta+Ti2+S/7fVlDxLoMRVNL5tw?=
 =?us-ascii?Q?KAugoeoK96uJq2ncmpuVjjRPukqJSCiOgB2vYkxNxZO5riTWl2DAYxi6G/DG?=
 =?us-ascii?Q?w24pBXLNPWI+fmT2HdzDAPa6QGWaKQGNI3ESMmA+LCsTk7orPBGhN2zzoTOe?=
 =?us-ascii?Q?mqimkPCG+/flhE08wduGeTdC0U0x+vlCCSudzVWJeqAJ9vAvqAIKYx/ffOHJ?=
 =?us-ascii?Q?0lzdkXLhTVMaW50n22UL6av+7Mm9nmFE/fS6PhCAEXcgLD/rUQ8B1LCph+Qk?=
 =?us-ascii?Q?FAuvqsjesXdwQOdBvuUff9Dk3qQIJ4UW88Zl8tVlf+1QUpfeAWKHynHb0F6R?=
 =?us-ascii?Q?wsX6A/iyHkiuQYuknpY6GQEzfJnT9PDyKFqH0Lc40Yq2HojWzn55b9m8yY2S?=
 =?us-ascii?Q?JddN1gfGTQllKxB/wgcTr/fkE5SEXfjM6rxggxVMkuspwrDHhyoGtssS39tQ?=
 =?us-ascii?Q?eatG/80lluydA8wWxrwGlzVXxSXXWBNqck+jRkEpoglcd4Ho9aUJXuazUxXZ?=
 =?us-ascii?Q?iGaBbeorHx9pPfDOcmdg+ZLYN8rsiUjbqdU5/U++oKA1+KT9Znfckt+bXPJC?=
 =?us-ascii?Q?T6ds7Aj4LjR8RN52DF8cElWSfMB3jowqbbq0A1abFJZk7bNVNCPgIUR76h0H?=
 =?us-ascii?Q?6evrDOZ0/cxBVbJIap3/51lGgpn8ih+/UDU6RWq1X2J7QA2djR+Fu8NPQWiG?=
 =?us-ascii?Q?LN84/s9x2d8fZG4213bimUgE1uV1O0Hk6vNep9p1dnUrpcPjcPp1ynlzmbf6?=
 =?us-ascii?Q?CSRbU1CwQes35jmw5dU3/JgHAKsQIww2puUng1hoI5/n9/vF82L6+k5H0lgP?=
 =?us-ascii?Q?l87LjmTbA9nm5PDvFG97ul0RGgrNBBo73a9qUv6ZUwOsbNxqUXqVwncbYQyP?=
 =?us-ascii?Q?4+0qqX/9pr9jK6MVCf6LhHieqOf+tegDvr3jkBzouQZq2oRCpaMzETDNXDbl?=
 =?us-ascii?Q?7f0Ut7gOuyNYUD3K97VUBp/+qyZzUeRXtMCF6VuzRRfG9A2Br/IAv9tqVcW/?=
 =?us-ascii?Q?iZcAn3OomdIlLthLio6BB043f1rgrKKTfXWOg3SsfDXgt9XnCSvDSRk3+xMg?=
 =?us-ascii?Q?Guhoplxd6jqQJibodBYdrgVnmsyshmUid2pd1ihDihOzuZxz?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 80ab7184-049e-4998-3f7b-08df5c77d0c3
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:56:18.3900
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Y6a0GXold1/rySRV/KLrSiUX/dx47G+yejr1K5EmPHUqkwl7eSl8asRzzKwRtYfg6js95z4F1Qc8epAbLEaNaw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB049288
X-purgate-ID: tlsNG-16d1c6/1797537380-F6A7477B-012DB0A8/0/0
X-purgate-type: clean
X-purgate-size: 1243
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

finish_type_change() takes -ENOENT from the recalc hook for success.
Neither implementation returns it.  resolve_misconfig() has no such
return.  p2m_next_level() only fails with -ENOENT for an index that
p2m_find_entry() rejects, and do_recalc() checks the index first.

Drop the case.

No functional change intended.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/mm/p2m.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/xen/arch/x86/mm/p2m.c b/xen/arch/x86/mm/p2m.c
index 568376089d06..4bedc855b1ca 100644
--- a/xen/arch/x86/mm/p2m.c
+++ b/xen/arch/x86/mm/p2m.c
@@ -1001,12 +1001,8 @@ static int finish_type_change(struct p2m_domain *p2m,
     while ( gfn <= last_gfn )
     {
         rc = p2m->recalc(p2m, gfn);
-        /*
-         * ept->recalc could return 0/1/-ENOMEM. pt->recalc could return
-         * 0/1/-ENOMEM/-ENOENT, -ENOENT isn't an error as we are looping
-         * gfn here. If rc is 1 we need to have it 0 for success.
-         */
-        if ( rc == -ENOENT || rc > 0 )
+        /* A positive value means entries changed: success. */
+        if ( rc > 0 )
             rc = 0;
         else if ( rc < 0 )
         {
-- 
2.56.1


