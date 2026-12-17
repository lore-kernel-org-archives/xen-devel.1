Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A2A4606A329
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=loBt4y5d
Received: from list by lists.xenproject.org with outflank-mailman.1538136.1717378 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZh-0008Pa-Vr; Thu, 17 Dec 2026 19:55:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538136.1717378; Thu, 17 Dec 2026 19:55:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZh-0008PG-PG; Thu, 17 Dec 2026 19:55:37 +0000
Received: by outflank-mailman (input) for mailman id 1538136;
 Thu, 17 Dec 2026 19:55:36 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHZg-0008L5-Fw
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:55:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHZf-00A4iD-T0
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:55:35 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e11-2eae-0a2a0a5409dd-0a2a4501cbe0-40
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:35 +0100
Received: from [40.93.196.28]
 (helo=SA9PR02CU001.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e36-5bcc-0a2a45010019-285dc41c4699-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:35 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV0PR12MB307006.namprd12.prod.outlook.com
 (2603:10b6:408:3b8::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 19:55:32 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:55:32 +0000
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
 b=BheM47oM56nmvGg/lYkCpPEF/9r98xd+RUSFLyLHTTvZlWIrV8EQLhUT2F64U9VPg6XaOSTdeaRIvnaBteWTbnbU+rkO+ULqMWHMn/aevJqYIBp5z76SkV8cL0UL6/Dyymoovoky3ZXJEtxiKvPdPPpIyrJC38Y5Ye6ufCx1o9aWuDyp7lLdDkn8Y3kf5L0ZbKUdlSQhlc33K4JdpoXOUdk+uBvuYDgWCfKLts/6nHFWFCuvF7fv35gFzUEF70I9edBEJke474Cet3ctD2iR59/dtW+5OCY0mwfctg/1zHf+HOrtPilMGk+gU+bhlGcojbq0QXV1maNb9ua8cPCd+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4DdweQtmBjzxuq8USfd7Ep1vNncO7H13CB1c1z4w2RI=;
 b=o6nv8SWTgPZxHw2jrKkiFVCdq1GuCIg3wm3sLa+qK2nqojBD/LHm763V31bHgpYCJpf8dbm1Q/VlDnaaDzyUHt5A0pGQR5TeLotd64BsjKKjoCQRyaB+A49xuJnPAaTncsFr1g9HaBE3yrnS78frTO+gYLKNE7oz6PRpcl7VTHdlwDKGzHarKvDifaQv8G7a0ESgIa6Ovjfgg1dLl1mGxRRm3lOB6RdBltVbIK5lLsaCz5vJt/eywegdqJfPXZ+1ihfDHQ9NX6fJRVfg282Gy4VWyWgYboUBOK0pX6P6Pp4tsjvqhcwGMOtJ7ogVYHi7KxESvt/kHsJONe/hXdQyyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4DdweQtmBjzxuq8USfd7Ep1vNncO7H13CB1c1z4w2RI=;
 b=loBt4y5dN2/RiDSGE0wMmsNAgnSVRIKUN0Vaxy4Q3pGbjDMt80HnTgqL3e0GG+LMqHAvulRx7WNlYL5bxmgHcRCssMmldBslJMWWEM4Xe5JrtASg2bft6KDmihplb2OXJrtg/021FJ1nqEDKJQSX0vtx5MLX1Lh0OLoskRq5MYg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 15/39] x86/p2m-pt: flush the nested p2ms whatever the paging mode
Date: Thu, 17 Dec 2026 20:50:37 +0100
Message-ID: <20261217195101.15369-16-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MR1P264CA0022.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:2f::9) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV0PR12MB307006:EE_
X-MS-Office365-Filtering-Correlation-Id: 30f45920-efff-4c1a-1003-08df5c77b504
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|261021121427099003|5023799004|11063799006|261026140227099003|261021123027099003|261026121527099003|261009223027099003|261022105027099003|22082099003|18002099003|56012099006|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	p1VkaJn18cP7rjoJOrbfCSOopQfqsQ8Th0k5OGPLsMJDQtv1yl77O3MpApLfnjR7IpIOqtY1VE5c8UHvjcSaKTh25u0jE8n//vs8t3EHzswhkbaso7DXQe5M5pUe3RrlEPpAIVrjtcUMOoWXvAWK0QWW4s5IEJqbmVdsQMWhRgS8kQyVQDKW7ckMDlOFjLy5z5x+WSGa5g6S79Gdqa+BvHaA1N+mFkat2/kiaSL87DtFOxQEC/SCuUxHIHBhdbulzB592oL8x19N89Z5tEyGihBTKcBrZ5onnuSXPvBlyqjdojL8ttogZ2Y1IaCcevBJSKajpIga558yAnjXRXqGX+FpYEWr3t021XEoI4tlb7dEIw5Walp/LtdHbj/FgxJxOVDlGOZ/sK83eFIiv+t+nkY8bp1m6RwoXhFdcAJWfCfp5cWu93ySI9T28GgaNdzrxS0PvgWklsatsEljH6uhj2hn0HCWOaw+fpeLaDc7IBWNdRORVxrfWWG+NbYXKA9kHIUCnjG0dKCyal/ck6HpZbZJ8+d5QdV5QC9yATeR6eIMnmZU8aR3cjX8fX3Ts01BwD5sQIiYBDdwkHPBbz1ka3e8ufs9HdO8Glg3Xv7Bbd0KE3Fld7RQrBUdMU4sqN2pbeG8jIvWehpf42rNyvn3qoxf/VOyzcI5hXZSvpK5FAw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(261021121427099003)(5023799004)(11063799006)(261026140227099003)(261021123027099003)(261026121527099003)(261009223027099003)(261022105027099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fYi5dhhQiqUXtMjQXG53pheyIzDaRtj8x2qHHn3WHwqr3qsRqO0AvwjBARDc?=
 =?us-ascii?Q?TPENN56XL8ARSiQsnOcCDbv4ScpeoP9AyQVJeHWfymdVvmCQEAM0J/XYbUEN?=
 =?us-ascii?Q?/yJIEBkIuKuxsicR6CIiDgHqEYEFxhy2NTgYm+h9Z+49NkxW//B5ZRRWMnnW?=
 =?us-ascii?Q?M9G6qECQNalkijVBY6gD7/2qh57We7X1k5iJbYZRwC4suRf8uqxqX0o7uygV?=
 =?us-ascii?Q?jKBRACwHbjbvLDcMSZ8b2SxcPciwlsGdGXSSyaWqb2JPd6CkmPjF9oeH+3n1?=
 =?us-ascii?Q?GQyR5eqp/mRFV9Pi/UxrQGva5om3BnPohHgDGcHey/Azbi3SfFJ0R5RTZtTz?=
 =?us-ascii?Q?pSANlJ9T/pSuRXgqTTw4mKdKautQ6fjRZriejKKP21+DM5PcCR2q521VZ5Vc?=
 =?us-ascii?Q?SoOtF+MvrMpQZbJwuBs/l3zyAnhq2C+Xv2MEWxtLzhLOGxhIpDRtb9N+RZiZ?=
 =?us-ascii?Q?n9oNGpOiOQJbu85vA5knoxVL14en/VSNOoPS14G7/5/TtDTEBO/1Y6UvIWXT?=
 =?us-ascii?Q?deJpGJjX2b8LOfG9JzpBHXa2Js1uLL89OegG273lf2PR1+VkimXN0RzGLs7S?=
 =?us-ascii?Q?89SSjGf8Iq/r0nWsu/yWKX5jtAwUk/EcYiIhOJKOUczFXbecSIRCCn9k/HsD?=
 =?us-ascii?Q?KqiBdlC51kU+INSAuRhZNPAPAsrGW6CXg3udYdM4yhMSEeHVIBAGugVbhPQ2?=
 =?us-ascii?Q?rDrxHcvJc2ok+/xOSvejXO4NL1ptueg0YyjYDgolplf7JPejKAYRWtSz5kUy?=
 =?us-ascii?Q?aLPAoRId7jJfYefxs8RS0MU4NmYAmaUqWyjXTZOSIthoRykbjuAnlaIbHm3X?=
 =?us-ascii?Q?0VCiJix1Jtk++kLwBK3dFhNoXhqMuc/oi/aGkLrIvpvebOeTGvxcjCJmw5E9?=
 =?us-ascii?Q?W0XV1pxUeiNnhKKn1/tNquDaZuvFtPbJLmjeAFHoktn+sLj27VjGwZO33lvr?=
 =?us-ascii?Q?klSS05VBjHdBAMog9i0cSefaIF2HTntAu3Dn8OKlNGWf0i0lJZGL9dvsheFV?=
 =?us-ascii?Q?p4CKMQwetprzTI0OdpWY8A7M02sOHWpjzCEtN/8NeVWFJynw+5Szeod5oHPT?=
 =?us-ascii?Q?j639ZPMaqbjmnD8z4hAtE5zLSZAlcpBJbVlr0FQBA2Ia0OzxD/r/+A8/aAGa?=
 =?us-ascii?Q?h239gXrAzjs3ovJRzspLliA9C8PwtbCyJjoM3xmuYFM22qPsB0/JSRAXYV3O?=
 =?us-ascii?Q?ONvEvEiUixPL/NfEudFVoDjMzPBhsMI+YwyuuhFbGF9An8LO11PGLnoC0SkG?=
 =?us-ascii?Q?7XXjbPV7ZPElL1gvsuxj9EjUPKY9aBzyy+0AAMBt86x5nyrncbrf9iuP/fPu?=
 =?us-ascii?Q?Fm8sIPS9RWx+dllNLJOfnx+9HdDyBi6l6rrfq7SOI9naagowwvkY8O5/GOTx?=
 =?us-ascii?Q?eBd54xVY0/ZvFY0lkPq7u86rOHBWO2m36ntIm0F7jTgPtdVBnLTzj6YwOkEZ?=
 =?us-ascii?Q?zBlHf3LawddXo6/HHTFDj/n0Z/M4USowkmj3PZLD4hfjPZeMkm2w1uxhuLox?=
 =?us-ascii?Q?k9LuV8j1Vj9nVMyLQvVFcBEM0v6RnCslDfBl7kwIHdRANtd87VTmSBlHepW8?=
 =?us-ascii?Q?gP43ZC/hlc/HlwMZ2hnhnrZZCsGvq1qf+unQuXVg4RHo4BHwyW/4od5mqELz?=
 =?us-ascii?Q?EhBqSUiC/yGHk+L+Mq0jWkSbJMCASYIPsJ3Fs2ZFP3fIVzjWvDm6H0gXbh/F?=
 =?us-ascii?Q?Wt6xLgyE1qKO9mieit8BneTqjtifUQzZJNl0KGD8gIz+2+8a?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 30f45920-efff-4c1a-1003-08df5c77b504
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:55:31.9410
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4RGuxpaTJ/VHMOQgyxxfk84R6Zba6nt2wYzLHQYVEPsF3ISYthJeICctQ+9MQWEFluf5YGVCrbgHVhbpgMaZ3A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB307006
X-purgate-ID: tlsNG-d62444/1797537335-4CB565FD-C8920619/0/0
X-purgate-type: clean
X-purgate-size: 2002
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

write_p2m_entry() only flushes the nested p2ms under the condition
guarding the paging hooks: the domain has a vcpu with a paging mode, or
the p2m is a nested one.  A write to a nested p2m doesn't flush, and
without such a vcpu no nested p2m is in use: flushing an empty nested
p2m does nothing.

Flush outside of the condition, as EPT does.

No functional change intended.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/mm/p2m-pt.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/xen/arch/x86/mm/p2m-pt.c b/xen/arch/x86/mm/p2m-pt.c
index ca5e9e714b65..095da09bbade 100644
--- a/xen/arch/x86/mm/p2m-pt.c
+++ b/xen/arch/x86/mm/p2m-pt.c
@@ -136,21 +136,21 @@ static int write_p2m_entry(struct p2m_domain *p2m, unsigned long gfn,
             p2m->write_p2m_entry_post(p2m, oflags);
 
         paging_unlock(d);
-
-        if ( nestedhvm_enabled(d) && !p2m_is_nestedp2m(p2m) &&
-             (oflags & _PAGE_PRESENT) &&
-             !p2m_get_hostp2m(d)->defer_nested_flush &&
-             /*
-              * We are replacing a valid entry so we need to flush nested p2ms,
-              * unless the only change is an increase in access rights.
-              */
-             (!mfn_eq(omfn, l1e_get_mfn(new)) ||
-              !perms_strictly_increased(oflags, l1e_get_flags(new))) )
-            p2m_flush_nestedp2m(d);
     }
     else
         safe_write_pte(p, new);
 
+    if ( nestedhvm_enabled(d) && !p2m_is_nestedp2m(p2m) &&
+         (oflags & _PAGE_PRESENT) &&
+         !p2m_get_hostp2m(d)->defer_nested_flush &&
+         /*
+          * We are replacing a valid entry so we need to flush nested p2ms,
+          * unless the only change is an increase in access rights.
+          */
+         (!mfn_eq(omfn, l1e_get_mfn(new)) ||
+          !perms_strictly_increased(oflags, l1e_get_flags(new))) )
+        p2m_flush_nestedp2m(d);
+
     return 0;
 }
 
-- 
2.56.1


