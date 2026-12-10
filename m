Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B08A606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=rCn1l80T
Received: from list by lists.xenproject.org with outflank-mailman.1520968.1708499 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbZxY-0003an-Bd; Thu, 10 Dec 2026 08:57:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1520968.1708499; Thu, 10 Dec 2026 08:57:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbZxY-0003ag-8v; Thu, 10 Dec 2026 08:57:04 +0000
Received: by outflank-mailman (input) for mailman id 1520968;
 Thu, 10 Dec 2026 08:57:02 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <chunjie.zhu@citrix.com>) id 1xbZxW-0003aa-4m
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 08:57:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbZxV-000W1v-AB
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 09:57:01 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b1a6954-2eae-0a2a0a5409dd-0a2a450486f0-30
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 09:57:01 +0100
Received: from [52.101.53.13]
 (helo=BL0PR03CU003.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b1a695b-b57f-0a2a45040019-3465350d786b-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 09:57:00 +0100
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6) by PH9PR03MB150476.namprd03.prod.outlook.com
 (2603:10b6:510:419::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 08:56:57 +0000
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902]) by LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902%6]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 08:56:57 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=citrix.com header.i="@citrix.com" header.h="From:Date:Subject:Message-Id:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fpqrGvbspH0w5xYbATL+/FUxGP6GHVlcXzmyX2h3WMaVjAfEJMT2ZE0qvfxPgyq7usmBhYpFSGKE0w95jQ6vMkfJh4ucRUSUY/almVBzuTNHu40wznpXXzeTZFVV37nnCkJrA3erRyDXunKplICx96U5pN0Kx/puWj+sWqBuL2NKjdW5PAWWqASX1azn5aHPPHbYWPCfQ8vFkYHLcLCfs+OZBrxr6aCKHutgjU1kp/JS1dwlrU1zbMVqgCd+ou4bcLPoTlj6sVEnZ8fd4zLMmyZZp/bSwFAl04rfsXKzvwvdKwbh5EK8Ig8I1AyNUE9HeTr9uxvMGi66Z1bkqNWFNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xQKDu6U34hbYH/Z7yf2IZFUXgtWkHrmYXBWj+obKYrA=;
 b=J+eUcM5oDnDXvKLxlR2h1m/D0/gTKdtClHHsvV8rvnWQaQiUBBWeCSqqWPYd5movSRl7XH5h3ha2PzRAkue+z1p22pvNTFpAMPvPb6mSsnSx9RfRQoE03daMWmkGHLYqcHgs2DTbdavXMdQJVNzjwbwZtRwHXBJ+z5uLtu4V98Qp2VBjQ/Xk0C5xLnc3kkgugVgxV5BHPamQ77HbYyPAhDSePRAnGbfKxgMMP4E+lyoEMHqrhm6bVDvSMKrfdiL4TMRR88DoMC0kvgl9Arv0ttFXmjdv9VCmc/X/kPFX+pm0xQVpyy3tDMNcOP/inO7969ZnzrPcHvYt9HEKlkKXhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xQKDu6U34hbYH/Z7yf2IZFUXgtWkHrmYXBWj+obKYrA=;
 b=rCn1l80TEZhn5AKYsY7+hUPQ/nDehtiBw4ONVvFv8bkH7MhDMptyo04cN/wxxIKBUfWFk+Q/P21nBa90R4zHWWZ23qp5jR5zhiz6hL6MuvL5lIFoHaS/jrryFQ74fwBcOwG5kvoc4Yn0qoErZf7tdXBtnx1Xp/MF4GWaQOqty7o=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: chunjie.zhu@citrix.com
To: jbeulich@suse.com
Cc: Stephen.Cheng@citrix.com,
	andrew.cooper3@citrix.com,
	anthony.perard@vates.tech,
	chunjie.zhu@citrix.com,
	dpsmith@apertussolutions.com,
	julien@xen.org,
	michal.orzel@amd.com,
	roger@xenproject.org,
	sstabellini@kernel.org,
	xen-devel@lists.xenproject.org
Subject: [PATCH v3 5/7] x86/p2m: invalidate EPT caches after flushing a nested p2m
Date: Thu, 10 Dec 2026 16:56:47 +0800
Message-Id: <20261210085647.482362-1-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <77540709-25b6-476f-ae7d-6aea50edbc61@suse.com>
References: <77540709-25b6-476f-ae7d-6aea50edbc61@suse.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SIAPR04CA0030.apcprd04.prod.outlook.com
 (2603:1096:4:28a::39) To LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LVXPR03MB989161:EE_|PH9PR03MB150476:EE_
X-MS-Office365-Filtering-Correlation-Id: 5e7f8bc6-54af-4a4f-cb5b-08df569b8b6c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	Z/XEZGmOKLiFID3DTJz9B6ci0YE0fLezN6F7mZHJxxo2T+a8AaUI2rZuSvDsHwt1d53WFwSGXb1s261waKRjE7p66RrQBZaWoMz81uAOvO5KtILfIQsrDm5odgqHWqJZJ4iNXr8xn4w1ynZ73TlibG4BdAOsv0tIDt3NWJ99+NzaWmf8O91Whl993PljMPGOD7lLj/uj5RgwnzcZtwSib9fvcRUuFW6YKL+ieupw16Xt2ibhNTeLQnnWZuOyq4Jp/pzBxKq4A8GdJauwJkxYamydXWg35vAnMDP1AjTcGT3n7ChNQXmGhB9jvQwHo1tNuLkwEg+gu24S8rqPr5hxXsB1nVwA3sBJbUg2lzdKKLkdPRS31vxVL2rqzkbFY5kHKLu2dBbxWrXm407QTnrvTq2jRo/CVEvcKqHwI93bsRSA5Ogxkj+l7u4PzVMWCNDKTWxX7lSsWl23Wavd1WsBBbcbCOr5E9CBkYBmOQpF77ZtWM91oL/rhsB/ZF816IOlzl/uY8MhXiImIAW4tpv1csIrEQrFuxgFtwuAo9v6ClZjbufIdRj/zQ3vt0u1iOZvS/NMTS2CmPF2bAdMojHvCXYWJ5b5p6lW+b6da375Ud9JffuqPb6Nm8Ykw2mEMIj3JBQpmA8jSBj1Ya1ttGo4w5ANplLyD1iX+ldRgQeBC9g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVXPR03MB989161.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?BouuWwyXSdGk/CF+cAqnnZfa4pYTBt+0V5ApXcq015PVOukLQgigxHjZQhJ+?=
 =?us-ascii?Q?BTUANBf0Q/CwWmDX0KLr5Z+R7OfIDYcgpPZlKnx6aKACwgOZRkNTEK7eDdhZ?=
 =?us-ascii?Q?edKgVAQYQvHm8hIF56j/xLojfa4+cYlyE/b/SxHK1FxyA0T8gk2pqWJZDgSj?=
 =?us-ascii?Q?a4pnGmbRhKuY2mpcRAUX34q0i9EF0t7OSIfPeSEUm7jqvuztxC0j94XTFTB2?=
 =?us-ascii?Q?d/BiViBQXxd5gVppe+98ZLWLC/1+dAuPC9Dgb2YM/iLCODG79J9yK3HhjphT?=
 =?us-ascii?Q?x5+GnNPodSNnldO14dxfmWrDVsJENB1PD4X+9A6wrUHGZ9CmLiAz0Do2ojNC?=
 =?us-ascii?Q?iXMWwvzz33WWigsrey8I0DqUypluzXQe4aKwQEJjSlPO7MjjRrMxaQ7UPyq0?=
 =?us-ascii?Q?oUpsN2lSZFcGc5SZmDbth1Nozh2s0odG+71dc0guxwC28Dg2AA8ELAsfm8QB?=
 =?us-ascii?Q?p5TTKn9+qUfIbYMuWYOyOkT7TfBUn/A4pAKZBo+VgewNZvROkuEEZ6g4wgGr?=
 =?us-ascii?Q?eu/cYzSxu6zcALn/cb3lmpDIZ7WA86U+Grpi6wJAe7vgFApMcRywOchtJukq?=
 =?us-ascii?Q?zBP+OyWv4AuWeVGFptk3sjade1o21DnuLK8yjPxBsDyEaAW8a4k6i5qvoziS?=
 =?us-ascii?Q?VKno0rgPH3PejO0c5L1D4koe9leu2yOM2DErPUbnWxaUE/vxRA5jmvpIrWsq?=
 =?us-ascii?Q?nkFm+27bwUHcl1nVx4F9dmjNTFnuDUSw1ro74LdRC0B3OwFxTapB5sph3KKH?=
 =?us-ascii?Q?/yeEn6GUW4vbbf0scLMLbYMMGcjDibFzntrU1hchQkDhcx4StI0tzj68gxDE?=
 =?us-ascii?Q?viJI06NNFMbUDHNZmTZmP2IuVy3IcWfFx3xxR77CXrw4AXlySMGuizomBJUX?=
 =?us-ascii?Q?j5AhUuFngpsNbFr7DK3GeoEMEIPLPB0RVUrc9FG19T5QrpEFZ3H2FRmQhtcs?=
 =?us-ascii?Q?JA6wVxEaeUosAI1MdMbwZjuOOOL/K7u2/zC7awTOQsMiTKcTiotrWaHWK17+?=
 =?us-ascii?Q?qqzoIWV9Z/GWibFGEFgwhUjnzuAfKMBiaea0ylWn5UaKQwHzEZMCloUpXFMN?=
 =?us-ascii?Q?MW4yqGNul58fvEr8zhd/HaW/UhBJivtQn92x8ZWCYdZRG85avm1LwhJWFqFq?=
 =?us-ascii?Q?S/E8yu6jhOlG9oQc7qfPTOB3rQZ6Y2CuCcTJkRF1OkFQyreQ+l2aeyQ0L3PC?=
 =?us-ascii?Q?MP9HHUe96Zndejw/K591SJtsEHPKgsbmJCX77mpTuHPkWnZWoBc6p/V7bOgA?=
 =?us-ascii?Q?VHyHHQsp1Uv7IIAT5vPW1+pKiCOCvhhI9L1n5f99kr0c0hPGzfLUIt2kkqFZ?=
 =?us-ascii?Q?dTk8EhRHro4GwN8n0nf+5C1RddLaSzvQZ6Ri42t3qMc7DHfRz6kFFBdBtuQu?=
 =?us-ascii?Q?8R+KdO2KulY9xeAt5vnREcVdf2I/nBXzJUkyuSVOid6WAVNTo+ra13uCyG5m?=
 =?us-ascii?Q?AXMDavhs82Nbs48VlC4bDCJOhO27TPttxqpfNEabyDlgw/EnDK1F7wnVnFtJ?=
 =?us-ascii?Q?Fq44LiqexWiaz57qynC46TakBU98uSPIej0E13vjfWecwOxbF2tl80NELOIb?=
 =?us-ascii?Q?rGw/oOORX/+syN/o4iMIJLSdRVilU8skTpIOibwnuvr86/16oB4Iq2JxpU2o?=
 =?us-ascii?Q?Zkxv2D4pHmYhaqM1nwnLVw0Q79Hf2j1yOY/qhu71yO0HwEtsPbscmIWI+i2O?=
 =?us-ascii?Q?22/0XsiudZ1qm5LNtIlPJ3g1NehQUGVqFw/+HpPXWuDAWGv5I4worLDV2WhZ?=
 =?us-ascii?Q?jW+JAfhhRw=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e7f8bc6-54af-4a4f-cb5b-08df569b8b6c
X-MS-Exchange-CrossTenant-AuthSource: LVXPR03MB989161.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 08:56:57.1016
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OTTxN4yEJmoNP3iJhNwBmyLce6XDCfoEvOwwR3M3kqE71GZYZihMCNXVvhZ53zt0XYwrgcjJDUtWiO/1gTE74g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH9PR03MB150476
X-purgate-ID: tlsNG-ebf023/1796893021-C08D9B50-37112F5D/0/0
X-purgate-type: clean
X-purgate-size: 2443
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chunjie Zhu <chunjie.zhu@citrix.com>

p2m_flush_table_locked() keeps the np2m root page, so the EP4TA is
unchanged, clears it, and returns the remaining page-table pages to the
paging pool. The only invalidation it triggers is
nestedhvm_vmcx_flushtlb(), whose IPI handler does hvm_asid_flush_core()
and drops the cached nv_p2m.

That only flushes VPID/ASID-tagged translations. EPT paging-structure
caches and guest-physical mappings are tagged by EP4TA and survive.
After the flush they can still point at the freed np2m pages.

vmx_vmenter_helper() issues INVEPT only if the CPU is set in
hostp2m->ept.invalidate. ept_sync_domain_prepare() sets that mask only
when an already-present host p2m entry changes. Nested flushes (L1
INVEPT, np2m LRU recycle, p2m_flush()) never set it. Filling non-present
np2m entries afterwards doesn't set it either.

Once those freed pages are reused, or scrubbed (0xc2 pattern on debug
builds), L2 walks through stale cached pointers and can fetch or read
garbage. In practice this showed up as L2 guests executing 0xc2c2c2c2.

Mark every CPU in the host p2m's ept.invalidate mask at the end of
p2m_flush_table_locked(), so each CPU does an INVEPT on its next VM
entry. The cost is paid only when a flush actually happens.

Signed-off-by: Chunjie Zhu <chunjie.zhu@citrix.com>
---
v3: Use using_vmx() instead of cpu_has_vmx (Jan).

 xen/arch/x86/mm/p2m.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/xen/arch/x86/mm/p2m.c b/xen/arch/x86/mm/p2m.c
index 7660ea48fc64..3ed2cc4fd675 100644
--- a/xen/arch/x86/mm/p2m.c
+++ b/xen/arch/x86/mm/p2m.c
@@ -1425,6 +1425,17 @@ p2m_flush_table_locked(struct p2m_domain *p2m)
             d->arch.paging.free_page(d, pg);
     }
     page_list_add(top, &p2m->pages);
+
+    /*
+     * The root page is kept (so the EP4TA is unchanged) and the other tables
+     * are freed for reuse, but INVVPID/ASID flushes don't cover the EPT
+     * paging-structure caches or guest-physical mappings, which are tagged by
+     * EP4TA.  Without an INVEPT, a walk can follow a cached pointer into a
+     * freed (possibly reused or scrubbed) table.  vmx_vmenter_helper() does
+     * the INVEPT on every pCPU's next VM entry.
+     */
+    if ( using_vmx() && nestedhvm_enabled(d) )
+        cpumask_setall(p2m_get_hostp2m(d)->ept.invalidate);
 }
 
 /* Reset this p2m table to be empty */
-- 
2.34.1


