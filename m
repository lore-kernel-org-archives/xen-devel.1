Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40246606A327
	for <xen-devel@archiver.kernel.org>; Sun, 13 Dec 2026 13:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SsYfBfzd
Received: from list by lists.xenproject.org with outflank-mailman.1528377.1712043 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcjLq-0002Dy-RV; Sun, 13 Dec 2026 13:10:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1528377.1712043; Sun, 13 Dec 2026 13:10:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcjLq-0002Dr-OA; Sun, 13 Dec 2026 13:10:54 +0000
Received: by outflank-mailman (input) for mailman id 1528377;
 Sun, 13 Dec 2026 13:10:53 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <stefano.stabellini@amd.com>) id 1xcjLp-0002Dl-CM
 for xen-devel@lists.xenproject.org; Sun, 13 Dec 2026 13:10:53 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcjLo-00AAlM-PX
 for xen-devel@lists.xenproject.org; Sun, 13 Dec 2026 14:10:52 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <stefano.stabellini@amd.com>)
 id 6b1e993f-8faa-0a2a0a5109dd-0a2a45088586-22
 for <xen-devel@lists.xenproject.org>; Sun, 13 Dec 2026 14:10:52 +0100
Received: from [52.101.48.63]
 (helo=MW6PR02CU001.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <stefano.stabellini@amd.com>)
 id 6b1e995a-f659-0a2a45080019-3465303f4afb-3
 for <xen-devel@lists.xenproject.org>; Sun, 13 Dec 2026 14:10:52 +0100
Received: from CH2PR17CA0009.namprd17.prod.outlook.com (2603:10b6:610:53::19)
 by IA1PR12MB8360.namprd12.prod.outlook.com (2603:10b6:208:3d8::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 13:10:42 +0000
Received: from CH2PEPF00016D4D.namprd02.prod.outlook.com
 (2603:10b6:610:53:cafe::1f) by CH2PR17CA0009.outlook.office365.com
 (2603:10b6:610:53::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Sun, 13
 Dec 2026 13:10:42 +0000
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH2PEPF00016D4D.mail.protection.outlook.com (10.167.244.122) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 13:10:42 +0000
Received: from xsjstefanos-lx01 (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 18:02:19 -0600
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
 b=ypp4iPa9Qu5ftGQaUK3SjSaZ4iEqFXwwCW+Sd9I/xxwPHKIRJy57H1AxZv0YtOWvHS2MZ9hojgE9H7TSsjiAQEITsS2ThYlt+ViQSkJ+Lds6gBhcZ9stu8SO3Ra1slqxdrGWKO82dc04KkNrZtuQT4ZN4Xh94XNCVKeXbBfWUOexuRokX6kJn0BNBUmaUAcD8GUn7EFSr8tZGLMSjokMaHVqySD4ckNFf0vjalEu9wHnBIZdY4gHqxVjsa4yyS3yQLRS9EbfcvPCeJaFsjcqVcSv93iiozrt4VZbVQkRepVKg3/ZNsjODWJNhupJDiT3/QhEWH++HGzHo3kqWBp1rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/rXwQ8Bk/LLm3gLp5S2FaZDQ1844OqvSMgKdRSXGOnw=;
 b=xOIQmaSPqz4TGLRhX4TdkELSQVkykZtCscfaojXHxYfjD/zKpPXJTUjOumSUm2X3C24yw/nI9P4qvxyJ4yFICWE8sC5WJW05IEbMhJQM8OuSWm+euhuB8qpRT5haFNZTO67PFjCec8Z1BAo45SPlCEO5444fc+LcCSEqy1+WhZgt4sJMu+7fz3Lk4b/WusJtxIIqMLE7mW98/mP+umT8FFuOloeuW7xL8SJsU42IJxXajO5I9OzNYZCuvwDhNyWGMQMFBAeNf9lMFr8tiP/qRskQnCpc0HsYKk5AxxOS142Y7dQiS4e+Dt57rQ/WICy37+fTSDvhZcLSI84BvWZjeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=epam.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/rXwQ8Bk/LLm3gLp5S2FaZDQ1844OqvSMgKdRSXGOnw=;
 b=SsYfBfzd1HWnuF+SYcusAkuiysnJWbFakiCTSJk1ELkgREUqdMBwacboNQs3Z7zBEaKw3J/E/aASEnJ/NwpHYC2eC/KvCR3JN86nsEOOQ37TkqBDzrs7TnobQsOzqC+LnWaftNYh7/trWrZi6GrZ1FMiHPO/rl6yu2uEwOjMKew=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Date: Fri, 11 Dec 2026 16:02:03 -0800
From: Stefano Stabellini <stefano.stabellini@amd.com>
To: Milan Djokic <milan_djokic@epam.com>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, "Rahul
 Singh" <rahul.singh@arm.com>, Bertrand Marquis <bertrand.marquis@arm.com>,
	Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>,
	Michal Orzel <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v5 02/22] xen/arm: smmuv3: Add support for stage-1 and
 nested stage translation
In-Reply-To: <8b40ccc2707fbf02f3d6b1ba48db19c7467af321.1793726692.git.milan_djokic@epam.com>
Message-ID: <84970b1a-a7af-4842-0839-13b310988750@amd.com>
References: <cover.1793726692.git.milan_djokic@epam.com> <8b40ccc2707fbf02f3d6b1ba48db19c7467af321.1793726692.git.milan_djokic@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed;
	boundary="8323329-1900646145-1797033717=:3321280"
Content-ID: <fd0ce6ba-c20d-2547-a530-614cdfa98ee8@amd.com>
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4D:EE_|IA1PR12MB8360:EE_
X-MS-Office365-Filtering-Correlation-Id: 0cc7c864-dd00-4388-10bd-08df591a7dda
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|82310400026|1800799024|376014|11063799006|56012099006|4143699003|261009223027099003|6133799003|13003099007|18002099003|22082099003|260925022911599003|260925021911599003|260925021311599003|261102123227099003|261026140227099003|261022075727099003|261026121527099003|261021123027099003|261022105027099003|261028144727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	fLD47KoS7Es4po0WsoXw/4MiFIdot1f4Pp4Iuw76nya0uENjF/5Yuu8gyKtQHzDuCu4DCFZdeck2JKVJzpwUYL+C6/AXv4mY1zc9R+CSBeEByPp5x7BMTCVOmIqZ1jGcnTT7sTTrycbIWIRD5KWAwn6kABWE+Ap49oUXIhoJmKRT9AEAkUGe26YJ3utum5Pqr+cD1iXzaOYbwCdHLxonWa7CRI0MlT5R1aT4jZabezKBKAd7T3dwlQ60HC11lh5IBRFsckUX3PGRjKumFIj3UzJYOlKJuevBxl8MdVtl+UGNnl1Blv9IRjgeY40mFDtAn97MzQ86pmwBIvxVOR+6aHX2okI6UHtB2YDjnFMvY3wpMTYfD6t6nqtgcABN4Uy+wYhh+mdaFwV1iLMjW3d8+36A8DMq7Yw0UxavbiwX6vftbSRxuXwCFbhWkmQ5YZdfUzFb8z+m396M5XqEXjpxNPur0w78Y9Bae1itIMtYp4qCFBhM0E782DUahmcWn+PfU+Umx2XRruNubb4aKvhrVq01BcsjCjX3qucdN3VQzyXabmoZyWHC2n/QIELawD/R1dVp5iHEUc0i5qwARxT4sDjqqXastQnzhcs1y3z+4Q2Zu3Yt4NdjzjgGfDJ2a4WZ4cM0bC0atuOPKvflASUWSg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(82310400026)(1800799024)(376014)(11063799006)(56012099006)(4143699003)(261009223027099003)(6133799003)(13003099007)(18002099003)(22082099003)(260925022911599003)(260925021911599003)(260925021311599003)(261102123227099003)(261026140227099003)(261022075727099003)(261026121527099003)(261021123027099003)(261022105027099003)(261028144727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ErwR8hUP9JQE6rjqS/rN749bOH+GxEtZPUnrLDbptm+qqzqDM8eFz1wMHF4sWxrUGQ+YXJE5eEP8gXIrRYjohMDlDz7r0EokTmgko15E78F2eQpOdUIUdpz/NR42fSgHsqdsae1wKASUfiuxCbsTugZIKNu2MY6xmSA6h6N3HEJMCdd+Z5939QxAQpH2b5msxACwaljMN0PK0D1xhjYpjLcRy0T2FjFVXG1/OBcxnchQgUYvz6jWFmeUfRl75hl8jtrOJeAO92MdjQKZvFovX4keeghCD7VUnYZhDFiFAj6K0YTgP801ZF8oZQWmj7kf5QWcEB0IF1o54oBRqy5wkdJgd4CBkbUiFmlu2f361Mms0HWEnt0nnbgZ6LmJ/ZBEefN/mWl5UUEa+DntKnjatn5PX7yBRZ0Nq8xqdOYSoeIktUsL2gK3anOtig/VqoTU
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 13:10:42.5053
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0cc7c864-dd00-4388-10bd-08df591a7dda
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D4D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8360
X-purgate-ID: tlsNG-c1860d/1797167452-D6B4187B-C41B74E2/0/0
X-purgate-type: clean
X-purgate-size: 10319
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--8323329-1900646145-1797033717=:3321280
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8BIT
Content-ID: <e2a19bf2-3923-4314-7bf2-15145db9945a@amd.com>

On Tue, 3 Nov 2026, Milan Djokic wrote:
> From: Rahul Singh <rahul.singh@arm.com>
> 
> Xen SMMUv3 driver only supports stage-2 translation. Add support for
> Stage-1 translation that is required to support nested stage
> translation.
> 
> In true nested mode, both s1_cfg and s2_cfg will coexist.
> Let's remove the union. When nested stage translation is setup, both
> s1_cfg and s2_cfg are valid.
> 
> We introduce a new smmu_domain abort field that will be set
> upon guest stage-1 configuration passing. If no guest stage-1
> config has been attached, it is ignored when writing the STE.
> 
> arm_smmu_write_strtab_ent() is modified to write both stage
> fields in the STE and deal with the abort field.
> 
> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
> Signed-off-by: Milan Djokic <milan_djokic@epam.com>


Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

With two changes:

1) arm_smmu_domain_finalise() should set smmu_domain->abort = true as
   well as stage = ARM_SMMU_DOMAIN_ABORT. Without it,
   arm_smmu_write_strtab_ent() writes a BYPASS STE, so any device
   assigned to a domain could DMA anywhere in host memory until its guest
   set up stage 1.
2) arm_smmu_tlb_inv_context() should use CMDQ_OP_TLBI_NSNH_ALL instead
   of CMDQ_OP_TLBI_S12_VMALL. The SMMU rejects S12_VMALL as an illegal
   command when there is no stage 2, so every IOTLB flush, including those
   for guest unmaps, could be silently dropped.

See below.

---
xen/arm: smmuv3: Add support for stage-1 and nested stage translation

From: Rahul Singh <rahul.singh@arm.com>

Xen SMMUv3 driver only supports stage-2 translation. Add support for
Stage-1 translation that is required to support nested stage
translation.

In true nested mode, both s1_cfg and s2_cfg will coexist.
Let's remove the union. When nested stage translation is setup, both
s1_cfg and s2_cfg are valid.

We introduce a new smmu_domain abort field that will be set
upon guest stage-1 configuration passing. If no guest stage-1
config has been attached, it is ignored when writing the STE.

arm_smmu_write_strtab_ent() is modified to write both stage
fields in the STE and deal with the abort field.

Signed-off-by: Rahul Singh <rahul.singh@arm.com>
Signed-off-by: Milan Djokic <milan_djokic@epam.com>
[stefano: set ->abort on S2-less SMMUs so the STE is ABORT, not BYPASS;
 use TLBI_NSNH_ALL instead of the illegal TLBI_S12_VMALL on them]
Signed-off-by: Stefano Stabellini <stefano.stabellini@amd.com>
Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
Link: https://lore.kernel.org/r/8b40ccc2707fbf02f3d6b1ba48db19c7467af321.1793726692.git.milan_djokic@epam.com
---
 xen/drivers/passthrough/arm/smmu-v3.c | 111 ++++++++++++++++++++++----
 xen/drivers/passthrough/arm/smmu-v3.h |  10 +++
 2 files changed, 107 insertions(+), 14 deletions(-)

diff --git a/xen/drivers/passthrough/arm/smmu-v3.c b/xen/drivers/passthrough/arm/smmu-v3.c
index c7f9ed93940e..189abbac248a 100644
--- a/xen/drivers/passthrough/arm/smmu-v3.c
+++ b/xen/drivers/passthrough/arm/smmu-v3.c
@@ -691,8 +691,10 @@ static void arm_smmu_write_strtab_ent(struct arm_smmu_master *master, u32 sid,
 	 * 3. Update Config, sync
 	 */
 	u64 val = le64_to_cpu(dst[0]);
-	bool ste_live = false;
+	bool s1_live = false, s2_live = false, ste_live = false;
+	bool abort, translate = false;
 	struct arm_smmu_device *smmu = NULL;
+	struct arm_smmu_s1_cfg *s1_cfg = NULL;
 	struct arm_smmu_s2_cfg *s2_cfg = NULL;
 	struct arm_smmu_domain *smmu_domain = NULL;
 	struct arm_smmu_cmdq_ent prefetch_cmd = {
@@ -707,30 +709,57 @@ static void arm_smmu_write_strtab_ent(struct arm_smmu_master *master, u32 sid,
 		smmu = master->smmu;
 	}
 
-	if (smmu_domain)
-		s2_cfg = &smmu_domain->s2_cfg;
+	if (smmu_domain) {
+		switch (smmu_domain->stage) {
+		case ARM_SMMU_DOMAIN_S1:
+			s1_cfg = &smmu_domain->s1_cfg;
+			break;
+		case ARM_SMMU_DOMAIN_NESTED:
+			s1_cfg = &smmu_domain->s1_cfg;
+			fallthrough;
+		case ARM_SMMU_DOMAIN_S2:
+			s2_cfg = &smmu_domain->s2_cfg;
+			break;
+		default:
+			break;
+		}
+		translate = s1_cfg || s2_cfg;
+	}
 
 	if (val & STRTAB_STE_0_V) {
 		switch (FIELD_GET(STRTAB_STE_0_CFG, val)) {
 		case STRTAB_STE_0_CFG_BYPASS:
 			break;
+		case STRTAB_STE_0_CFG_S1_TRANS:
+			s1_live = true;
+			break;
 		case STRTAB_STE_0_CFG_S2_TRANS:
-			ste_live = true;
+			s2_live = true;
+			break;
+		case STRTAB_STE_0_CFG_NESTED:
+			s1_live = true;
+			s2_live = true;
 			break;
 		case STRTAB_STE_0_CFG_ABORT:
-			BUG_ON(!disable_bypass);
 			break;
 		default:
 			BUG(); /* STE corruption */
 		}
 	}
 
+	ste_live = s1_live || s2_live;
+
 	/* Nuke the existing STE_0 value, as we're going to rewrite it */
 	val = STRTAB_STE_0_V;
 
 	/* Bypass/fault */
-	if (!smmu_domain || !(s2_cfg)) {
-		if (!smmu_domain && disable_bypass)
+	if (!smmu_domain)
+		abort = disable_bypass;
+	else
+		abort = smmu_domain->abort;
+
+	if (abort || !translate) {
+		if (abort)
 			val |= FIELD_PREP(STRTAB_STE_0_CFG, STRTAB_STE_0_CFG_ABORT);
 		else
 			val |= FIELD_PREP(STRTAB_STE_0_CFG, STRTAB_STE_0_CFG_BYPASS);
@@ -748,7 +777,32 @@ static void arm_smmu_write_strtab_ent(struct arm_smmu_master *master, u32 sid,
 		return;
 	}
 
+	if (ste_live) {
+		/* First invalidate the live STE */
+		dst[0] = cpu_to_le64(STRTAB_STE_0_CFG_ABORT);
+		arm_smmu_sync_ste_for_sid(smmu, sid, true);
+	}
+
+	if (s1_cfg) {
+		dst[1] = cpu_to_le64(
+			 FIELD_PREP(STRTAB_STE_1_S1DSS, STRTAB_STE_1_S1DSS_SSID0) |
+			 FIELD_PREP(STRTAB_STE_1_S1CIR, STRTAB_STE_1_S1C_CACHE_WBRA) |
+			 FIELD_PREP(STRTAB_STE_1_S1COR, STRTAB_STE_1_S1C_CACHE_WBRA) |
+			 FIELD_PREP(STRTAB_STE_1_S1CSH, ARM_SMMU_SH_ISH) |
+			 FIELD_PREP(STRTAB_STE_1_STRW, STRTAB_STE_1_STRW_NSEL1));
+
+		if (smmu->features & ARM_SMMU_FEAT_STALLS &&
+		   !(smmu->features & ARM_SMMU_FEAT_STALL_FORCE))
+			dst[1] |= cpu_to_le64(STRTAB_STE_1_S1STALLD);
+
+		val |= (s1_cfg->s1ctxptr & STRTAB_STE_0_S1CTXPTR_MASK) |
+			FIELD_PREP(STRTAB_STE_0_CFG, STRTAB_STE_0_CFG_S1_TRANS) |
+			FIELD_PREP(STRTAB_STE_0_S1CDMAX, s1_cfg->s1cdmax) |
+			FIELD_PREP(STRTAB_STE_0_S1FMT, s1_cfg->s1fmt);
+	}
+
 	if (s2_cfg) {
+		u64 vttbr = s2_cfg->vttbr & STRTAB_STE_3_S2TTB_MASK;
 		u64 strtab =
 			 FIELD_PREP(STRTAB_STE_2_S2VMID, s2_cfg->vmid) |
 			 FIELD_PREP(STRTAB_STE_2_VTCR, s2_cfg->vtcr) |
@@ -758,12 +812,19 @@ static void arm_smmu_write_strtab_ent(struct arm_smmu_master *master, u32 sid,
 			 STRTAB_STE_2_S2PTW | STRTAB_STE_2_S2AA64 |
 			 STRTAB_STE_2_S2R;
 
-		BUG_ON(ste_live);
+		if (s2_live) {
+			u64 s2ttb = le64_to_cpu(dst[3]) & STRTAB_STE_3_S2TTB_MASK;
+			BUG_ON(s2ttb != vttbr);
+		}
+
 		dst[2] = cpu_to_le64(strtab);
 
-		dst[3] = cpu_to_le64(s2_cfg->vttbr & STRTAB_STE_3_S2TTB_MASK);
+		dst[3] = cpu_to_le64(vttbr);
 
 		val |= FIELD_PREP(STRTAB_STE_0_CFG, STRTAB_STE_0_CFG_S2_TRANS);
+	} else {
+		dst[2] = 0;
+		dst[3] = 0;
 	}
 
 	if (master->ats_enabled)
@@ -1134,8 +1195,16 @@ static void arm_smmu_tlb_inv_context(void *cookie)
 	struct arm_smmu_device *smmu = smmu_domain->smmu;
 	struct arm_smmu_cmdq_ent cmd;
 
-	cmd.opcode	= CMDQ_OP_TLBI_S12_VMALL;
-	cmd.tlbi.vmid	= smmu_domain->s2_cfg.vmid;
+	/*
+	 * TLBI_S12_VMALL is illegal without stage-2 support. Without a VMID
+	 * to tag the entries with, invalidate all non-secure entries.
+	 */
+	if (!(smmu->features & ARM_SMMU_FEAT_TRANS_S2)) {
+		cmd.opcode = CMDQ_OP_TLBI_NSNH_ALL;
+	} else {
+		cmd.opcode	= CMDQ_OP_TLBI_S12_VMALL;
+		cmd.tlbi.vmid	= smmu_domain->s2_cfg.vmid;
+	}
 
 	/*
 	 * NOTE: when io-pgtable is in non-strict mode, we may get here with
@@ -1278,8 +1347,19 @@ static int arm_smmu_domain_finalise(struct iommu_domain *domain,
 {
 	int ret;
 	struct arm_smmu_domain *smmu_domain = to_smmu_domain(domain);
+	struct arm_smmu_device *smmu = smmu_domain->smmu;
+
+	if (!(smmu->features & ARM_SMMU_FEAT_TRANS_S2)) {
+		smmu_domain->stage = ARM_SMMU_DOMAIN_ABORT;
+		smmu_domain->abort = true;
+		return 0;
+	}
 
-	/* Restrict the stage to what we can actually support */
+	/*
+	 * Default to stage-2 support and initialize it. Stage-1 will be
+	 * initialized during guest config attachment, if nested or stage-1
+	 * mode is required
+	 */
 	smmu_domain->stage = ARM_SMMU_DOMAIN_S2;
 
 	ret = arm_smmu_domain_finalise_s2(smmu_domain, master);
@@ -2529,11 +2609,14 @@ static int arm_smmu_device_hw_probe(struct arm_smmu_device *smmu)
 		break;
 	}
 
+	if (reg & IDR0_S1P)
+		smmu->features |= ARM_SMMU_FEAT_TRANS_S1;
+
 	if (reg & IDR0_S2P)
 		smmu->features |= ARM_SMMU_FEAT_TRANS_S2;
 
-	if (!(reg & IDR0_S2P)) {
-		dev_err(smmu->dev, "no stage-2 translation support!\n");
+	if (!(reg & (IDR0_S1P | IDR0_S2P))) {
+		dev_err(smmu->dev, "no translation support!\n");
 		return -ENXIO;
 	}
 
diff --git a/xen/drivers/passthrough/arm/smmu-v3.h b/xen/drivers/passthrough/arm/smmu-v3.h
index 484483322178..7499cf20e6b1 100644
--- a/xen/drivers/passthrough/arm/smmu-v3.h
+++ b/xen/drivers/passthrough/arm/smmu-v3.h
@@ -197,6 +197,7 @@
 #define STRTAB_STE_0_CFG_BYPASS		4
 #define STRTAB_STE_0_CFG_S1_TRANS	5
 #define STRTAB_STE_0_CFG_S2_TRANS	6
+#define STRTAB_STE_0_CFG_NESTED		7
 
 #define STRTAB_STE_0_S1FMT		GENMASK_ULL(5, 4)
 #define STRTAB_STE_0_S1FMT_LINEAR	0
@@ -391,6 +392,7 @@ enum arm_smmu_domain_stage {
 	ARM_SMMU_DOMAIN_S2,
 	ARM_SMMU_DOMAIN_NESTED,
 	ARM_SMMU_DOMAIN_BYPASS,
+	ARM_SMMU_DOMAIN_ABORT,
 };
 
 /* Xen specific code. */
@@ -549,6 +551,12 @@ struct arm_smmu_strtab_l1_desc {
 	dma_addr_t			l2ptr_dma;
 };
 
+struct arm_smmu_s1_cfg {
+	u64				s1ctxptr;
+	u8				s1fmt;
+	u8				s1cdmax;
+};
+
 struct arm_smmu_s2_cfg {
 	u16				vmid;
 	u64				vttbr;
@@ -670,6 +678,8 @@ struct arm_smmu_domain {
 	atomic_t			nr_ats_masters;
 
 	enum arm_smmu_domain_stage	stage;
+	bool			abort;
+	struct arm_smmu_s1_cfg	s1_cfg;
 	struct arm_smmu_s2_cfg	s2_cfg;
 
 	/* Xen domain associated with this SMMU domain */
-- 
2.47.3
--8323329-1900646145-1797033717=:3321280--

