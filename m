Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 088ED606A699
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 21:49:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1tH0AlW9
Received: from list by lists.xenproject.org with outflank-mailman.1533287.1715211 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdaOh-0001Us-MO; Tue, 15 Dec 2026 21:49:23 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533287.1715211; Tue, 15 Dec 2026 21:49:23 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdaOh-0001Ul-JL; Tue, 15 Dec 2026 21:49:23 +0000
Received: by outflank-mailman (input) for mailman id 1533287;
 Tue, 15 Dec 2026 21:49:21 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <stefano.stabellini@amd.com>) id 1xdaOf-0001UX-9x
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 21:49:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdaOe-00GZ05-N1
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 22:49:20 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <stefano.stabellini@amd.com>)
 id 6b21b5c9-2eae-0a2a0a5409dd-0a2a4506a102-22
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 22:49:20 +0100
Received: from [52.101.61.37]
 (helo=DM1PR04CU001.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <stefano.stabellini@amd.com>)
 id 6b21b5de-195a-0a2a45060019-34653d25a859-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 22:49:19 +0100
Received: from PH1PEPF0001330F.namprd07.prod.outlook.com (2603:10b6:518:1::a)
 by PH7PR12MB6465.namprd12.prod.outlook.com (2603:10b6:510:1f7::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 21:49:14 +0000
Received: from PH1PEPF00062F2A.namprd02.prod.outlook.com
 (2a01:111:f403:c95d::7) by PH1PEPF0001330F.outlook.office365.com
 (2603:1036:903:47::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 21:49:14 +0000
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH1PEPF00062F2A.mail.protection.outlook.com (10.167.243.59) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:49:14 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:49:13 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Tue, 15 Dec
 2026 13:49:13 -0800
Received: from amd.com (10.180.168.240) by Satlexmb09.amd.com (10.181.42.218)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport;
 Tue, 15 Dec 2026 15:49:12 -0600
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
 b=IKS6claPZHvXGRE1igOqMMI5dQF2zBUPCsI0AAZElsa5dQub4Asqm0BX2TUphxupav2lz27JGuTuE7gZWH1z59nWsP7U2VxE1gwyMqJCJwm8HGcI1M29LxpW9wirLrF3vp6Sj0zCVVcanikjohLAY+JMn8J9UH3hrxOe0Lc9f1w4tlts0JYIAxwj0EZgr32NXxhzGSf2tOCg9RbloW6i1Lvrrd/e89zPPLJiEVtGCkuuVo1wc9OJdENCsllehTgpotKV+8NnP8rII8hXGXMzJpBQqI7Eds5hUHiB9tSaSezFbmlA9FWwN/0mbvQZt1/HuropXjnfUEUCeORNhX4UCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ksjGQJ5WmraD/gaZFD1ig+flG/KHKtk+eCrn0P9L/Jk=;
 b=aAnOJkQWpblEo0yg56TaXe2N/wQemKloH5smjlRNnqKuOIxR8XU91DqfOraVWkRbkPzRagaXmMgsP7Ql48maetLIp+oBbOx7bI/pPG2GTaL3542Yg//OqzcsknBKEZ4PwBIZT48Fv+jfyc3Bt6T4yOJ+aNfsRt0k5HqpeGcUy9ho7T5E3ZrYBSZOTYG7EhBuTgL1ULESvmfKppD2JdbUA90qsTUqRwYdgQfs8kVtBmihl5hWeAhkf5tv2oBswCJBWUsQKtMFQfHhOAmUeW/EuPfdyVako3ffo6LDiKn7g/X1wyitXSI6FGt7L5t5CKRph5XH0Ka3lJFBbAnmMn/1Vg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.xenproject.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ksjGQJ5WmraD/gaZFD1ig+flG/KHKtk+eCrn0P9L/Jk=;
 b=1tH0AlW9jJh/LsgjT1lqP1/LTyezgBO3MySpYjga5f+9gk9g5LNTOj7Upl0WGtDc0zO7CxfoaPjOUK/V1nv+Ynk6c70vhmByIWNTukPlO+mEm9+5orS3BhJhH5Nzv90yzZhXXVnScqMDcY0j5vh6fO/sBz4y+9dAP5P8AvQ1/X8=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
From: Stefano Stabellini <stefano.stabellini@amd.com>
To: <xen-devel@lists.xenproject.org>
CC: <stefano.stabellini@amd.com>, <andrew.cooper3@citrix.com>, Jan Beulich
	<jan@xenproject.org>, Jason Andryuk <jason.andryuk@amd.com>, Teddy Astie
	<teddy.astie@vates.tech>, =?UTF-8?q?Roger=20Pau=20Monn=C3=A9?=
	<roger.pau@amd.com>, Ayan Kumar Halder <ayan.kumar.halder@amd.com>
Subject: [PATCH] AMD/IOMMU: allocate MSI IRTEs from the requestor ID's table
Date: Tue, 15 Dec 2026 13:49:03 -0800
Message-ID: <20261215214903.2388944-1-stefano.stabellini@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F2A:EE_|PH7PR12MB6465:EE_
X-MS-Office365-Filtering-Correlation-Id: 10154b9c-aa86-470f-93a2-08df5af542d1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|36860700016|82310400026|376014|18002099003|261102123227099003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261026121527099003|261009223027099003|11063799006|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	s9nEnHotCtk0JqaX5QunpPL+vA1USV60mzm5vplywraYifV/tgkDmBFBEuMk6xYBd1fSqFz9Z/2Ddo89p3JaR15vFjbcL6k6Z47x2A8H8D5+vroDufmXZCJwbckmydzKSZy926suS8fWxGtjLXxqhEl8Lkic04dBKh5kwzXyN9udI/JqVCO49k3alzHfgj1FUk25duf97jPKS9us7NsEptkk+94qEVj9H/CX3bgC7JvaQq4jCjvd19enQGEBAECG19JEvASJpUfkQhg5RItjoXkrZZkAX1RRVgcZ3gLZl/meG78PMZBWiJHlWEgKJrbF+lioMB3fAzou5j2aeGMl4Cn4IJndzSc4FTVN6D306a8eek2l8Iv7VrSXZNgnohYqGEoIMQps2vOIth0TdP9NSHWUtRGqBGxXDt5mXiUTVIFM44/XebbYw6klqXOctUi6hQNjuxjsT9KAfNNFyMPthsw7vz6qs+iKXWwKOsU+TZGxq+58s872FCW5M9YnkThA41qTL0Nohc3/tVvym4dgLLA9ElA1ikOwLBg2BVkkGHWTYXakMUZAmx/Eb2SxqBVG2wp74hlb6vaFfGbwRY3WOaF4FhHxFlCZ6vU4tIRh1JyMqky8zldgDZECi4I0YOVPVfnwOt18wrted18G5WnvymCRgbcSzCbNCq8sDthD59lYTurXBNIigSvY9LldVHxmK0wS52/TZB/ctHuTe1oJGA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(36860700016)(82310400026)(376014)(18002099003)(261102123227099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261026121527099003)(261009223027099003)(11063799006)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	BkQoXQ/GaAkdHfBRueUwFzD7eXgfuiejznHKW6h+JLeVte4NN60aEtRlJv+TEdGQFVl8TBCUQHSE8HfQnYxetX+hSRifGEj/+OAivuu22mW3cfwFBVdIDbsHhSLbu8S2kIczowsxow9fZH4VlpYzInnfHY/HYV+A1z/JBOHIi2ISrOpokZc+PyaPWgEcVk0+5dD08PgVGXCTB1qfabM7N/0BXxneoQmJOpulmtKF8TAbe1cTUzyHQLD1pnd5yk5aQmWr51xJlQFiDVXL5gkcierIjo1NYXNOtM4EtSugKA7W93oIoyCaUprUzGDRmBtJEUQ5/0Fi8ero0mc4GAuxOJEMCCLNqIWD0OoLm2bEdKnmgGAJxZLYsFsNAHWu3DnaEPd+o5L+/m9WhmsKAO/lfVOAqgHkJPGAH6cuCdusO8vSKIzGSithn3QCrus/AVBI
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:49:14.3350
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 10154b9c-aa86-470f-93a2-08df5af542d1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH1PEPF00062F2A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6465
X-purgate-ID: tlsNG-16d1c6/1797371360-F627077B-542A3E20/0/0
X-purgate-type: clean
X-purgate-size: 1538
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

update_intremap_entry_from_msi_msg() locks, writes and frees IRTEs in
the interrupt remapping table of the device's requestor ID, but
allocates them from the in-use bitmap of the device's own ID.

The two IDs differ when the IVRS table puts the device under an alias
and no entry makes the device's own ID valid.  The table then belongs
to the alias and the device's own ID has none, so alloc_intremap_entry()
works on a NULL table and bitmap: enabling MSI or MSI-X on such a device
crashes Xen.

Allocate from the requestor ID's table, as the free path and the IO-APIC
path already do.

Fixes: 2ca9fbd739b8 ("AMD IOMMU: allocate IRTE entries instead of using a static mapping")
Reported-by: Ayan Kumar Halder <ayan.kumar.halder@amd.com>
Signed-off-by: Stefano Stabellini <stefano.stabellini@amd.com>
---
 xen/drivers/passthrough/amd/iommu_intr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/xen/drivers/passthrough/amd/iommu_intr.c b/xen/drivers/passthrough/amd/iommu_intr.c
index 2e22ee1ffe..cb0d0ff701 100644
--- a/xen/drivers/passthrough/amd/iommu_intr.c
+++ b/xen/drivers/passthrough/amd/iommu_intr.c
@@ -454,7 +454,7 @@ static int update_intremap_entry_from_msi_msg(
     if ( offset >= INTREMAP_MAX_ENTRIES )
     {
         ASSERT(nr);
-        offset = alloc_intremap_entry(iommu, bdf, nr);
+        offset = alloc_intremap_entry(iommu, req_id, nr);
         if ( offset >= INTREMAP_MAX_ENTRIES )
         {
             spin_unlock_irqrestore(lock, flags);
-- 
2.47.3


