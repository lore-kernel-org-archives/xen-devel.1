Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70FA5606A31D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 06:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mOtCi+S0
Received: from list by lists.xenproject.org with outflank-mailman.1518974.1707497 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbBOc-0007bz-RK; Wed, 09 Dec 2026 06:43:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518974.1707497; Wed, 09 Dec 2026 06:43:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbBOc-0007bs-OF; Wed, 09 Dec 2026 06:43:22 +0000
Received: by outflank-mailman (input) for mailman id 1518974;
 Wed, 09 Dec 2026 06:43:20 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Michal.Orzel@amd.com>) id 1xbBOa-0007bm-Px
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 06:43:20 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbBOa-00EJqr-6d
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 07:43:20 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b18f883-8faa-0a2a0a5109dd-0a2a4502d31c-12
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 07:43:19 +0100
Received: from [40.93.198.53]
 (helo=CY7PR03CU001.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b18f885-4900-0a2a45020019-285dc6355aab-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 07:43:19 +0100
Received: from SJ0PR13CA0086.namprd13.prod.outlook.com (2603:10b6:a03:2c4::31)
 by CH1PPF931B95D07.namprd12.prod.outlook.com
 (2603:10b6:61f:fc00::619) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Wed, 9 Dec
 2026 06:43:09 +0000
Received: from SJ1PEPF000037A9.namprd03.prod.outlook.com
 (2603:10b6:a03:2c4:cafe::a9) by SJ0PR13CA0086.outlook.office365.com
 (2603:10b6:a03:2c4::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 06:43:08 +0000
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ1PEPF000037A9.mail.protection.outlook.com (10.167.244.182) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 06:43:08 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 00:43:08 -0600
Received: from [192.168.31.141] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 00:43:06 -0600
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
 b=iPzHDNG24Ql1rKTn13vx3bZODUc0HUP0w5snJB0UNl2C4rnHik/7d1uU1fE5q33P+68f2TpBpWEcuAI/gSrB+NSe2as2KAVxsxH8/Em41Rtz4HEL7OWMykvjtowyfTiljNQPq7tVs0kuLNWUMbqCzJQ30W+rehenUpGHDz3yw5oNOPUHfIMzXHUeZNtAWYk5/NQ37iU8uD3jgtnTQFPNL9RPxh+S2+vjl3Sx+aMRFyXqsi0okVBvMNQrQMEKVK7w+HIEihmATv38BFsf2ONGhGcXjrfHX29/Is+MasNJLF1G+mm9DCj9tdo4waLxdbGUNVw3NGP7ALaIg+SapQvJmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T3w974u5z8DTiAp3wZoYsnt2IbCeFriwnwc5I490vg0=;
 b=EKA8s+GzsP5rkve2RnGNDkp6Sqv90frSWEEdLgQdcAKoRI5WJLW5ZgutjEPfGqaDnYSsP8/9OQrCsVj+9TRYpAI8HYBFyTwhnXOXBEtc5ZeWmjw5xgYJdxBuauJAi7PsWDbsHKx13aoAfuxdFql8JMVDSrOxSIWrexij7Xkmmn66IHYGzf6qC0gy3ymfTdQCTnPPIkigEu2oqA5G36HN4T9uaBtZAFxzTIgf1r/CKbq3x/ZWRnq1JscGVOyPTxROygFXmqqWEMPoDUzO3RYtFmiDSDJwO+MxR2YC9rx/Dq48iKQQTzSVgRAWNbPPrrfxw9dtUz3Z2tWmYreE+4VnIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=epam.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T3w974u5z8DTiAp3wZoYsnt2IbCeFriwnwc5I490vg0=;
 b=mOtCi+S0N6ReahRO80JicMGpXewghkVCiYnoPs4N8mmX2Uf2exAhWQu75HX3zFkedcaDJ3+U+WLKQQ+bSSZECUv/mpItbFaZSnten59X+wtQdW65pCFPq7Aq7Uo4NxblDLdworxW/vWnuHwofebsTZxkQlNwk91caU9EAmuHFhQ=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Message-ID: <e38742e7-992d-4feb-a759-f103bcb8126f@amd.com>
Date: Wed, 9 Dec 2026 07:43:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/arm: smmuv3: invalidate TLB when freeing a VMID
To: Leonid Komarianskyi <Leonid_Komarianskyi@epam.com>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Bertrand Marquis <bertrand.marquis@arm.com>, Rahul Singh
	<rahul.singh@arm.com>, Stefano Stabellini <sstabellini@kernel.org>, Julien
 Grall <julien@xen.org>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
References: <c8cd6a9046d553f984bb80c69a35b9bb43a11418.1793002976.git.leonid_komarianskyi@epam.com>
From: "Orzel, Michal" <michal.orzel@amd.com>
Content-Language: en-US
In-Reply-To: <c8cd6a9046d553f984bb80c69a35b9bb43a11418.1793002976.git.leonid_komarianskyi@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037A9:EE_|CH1PPF931B95D07:EE_
X-MS-Office365-Filtering-Correlation-Id: 33346c1e-73a6-41d5-fb6b-08df55bfaff4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|261102123227099003|56012099006|10067099003|261021121427099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261028144727099003|261009223027099003|18002099003|22082099003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	MrzVT54EC/KBjb88dNAg7Pt7B94/LHb9lQYiRKQFBiP5vkOetbT66Ssp3cvds27KC8WbBE/M5i3mogPLldvdE2qxH3dksNTtW2negb+Xe+KVzxIfc5/s0hu2VzqbGHwmHrzHMTn8QOheIEuKPQg4czVp35xu7W1RWRr3/nYiUBo1o7/B4IWfJLWygKVvuJ434Jx1wVPKidrtx9G74HKsvaZ45FuWUUCbxMS8y6PrBECs0sVlDARM0OxyGeaurChkRjfHc+8xs9yxhBYnLS0Kn7pfKwDZOs87woHbUF4thepA5Tpy394TnxTt7TLoRUh9glUj6Pc42GGEEne35fdB9ivjErGMH3KLzS7WnbG4HO1XtdQA4uyCJYQKc8sXxMOtBJADGXlcd6uTbpr+1Xmj94vsM+vFvy8qrKli+8XwSklXmOyXyvqVQ3p4bX41oH/BC6migGjDY1KmfGFeeZdubG85N2GUaQanOU3iEiQTf4sLiM4d+ufDrJbQ35o7LQzvz1QMuabgathgke7ofF8Yr7jCrGAHbfc/1bCkDTHjgdUeXgk04bgsWAORFm3UWaGlgYwPbGufAKjSmLmKphwLKpGgDv/+r1ZXY5kvdI/eEQjzCw5BWc4YihPdYhTtWycdWQr73KG/l0d9p0qVs5GBf9PDHrV6nmoNi5+zswjWidHxgOv1wApCNms+mvfIVfUOguFIXMeMJWpqptWoq7FC/Q==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(261102123227099003)(56012099006)(10067099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261028144727099003)(261009223027099003)(18002099003)(22082099003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Ch/jhnxzHcTAChL5cNFqysTvD1LNeoD6wA4/CBDVeCy21ubmr0IsO+b4lyBOW4iNSfAv16o6BOnlGsiJ59GOsHbMH9U42x5Z+AdccoGAZTe2IpOB1MgGR5QEv0Adfs0+5eRs1UhujmGgVtNY+q/pdmdKeITgW18xwaEjiN1z2ZdWiKfiuTEqk1GKURH0noiIwlyf8I0iqQu/2r5ut/EDp0pgGqox0fnCB/nYyCBEf+6SMpfQiCBpzgY8WC39dRKWuw5gkwlRWeG8haOexsKwwfKbemifPoPfXMORkceMYEtJmC3Dn+0vDzenfU6/VsvjUH3sXoPZI1BqC4mCRWe6t0kWNS5z67fx7Z1dgX9Kn7S0/vGQfEtAemN0RcDAT+rrovoZ7janY4p83kPYzlOv2OhW//FjKgSEvtpH+Pi7op5WISeYI5AjXRFtG8qwZGbF
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 06:43:08.7738
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 33346c1e-73a6-41d5-fb6b-08df55bfaff4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037A9.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPF931B95D07
X-purgate-ID: tlsNG-720697/1796798599-327956C6-4E0645B9/0/0
X-purgate-type: clean
X-purgate-size: 1614
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 26-Oct-26 14:25, Leonid Komarianskyi wrote:
> arm_smmu_domain_free() releases the VMID without invalidating the SMMU
> TLB entries tagged with it. The VMID allocator (arm_smmu_bitmap_alloc)
> always returns the first free VMID, so a new domain usually gets the
> same VMID as the domain that was just destroyed. As a result, DMA from
> a device assigned to the new domain can use stale TLB entries and access
> memory of the old domain, which may already be in use by Xen or by
> another domain.
> 
> In Linux, this invalidation is done by free_io_pgtable_ops(), which
> calls the tlb_flush_all callback (arm_smmu_tlb_inv_context()) before
> the VMID is released. The call was dropped when the io-pgtable code
> was removed during the port to Xen, and nothing replaced it.
> 
> Linux guests that modify their P2M early in boot (e.g. by mapping
> shared_info in the xen_guest_init initcall) hide the problem, because
> the resulting IOTLB flush clears the stale entries. However, guests
> without Xen support (e.g. Linux with CONFIG_XEN disabled) do not modify
> the P2M early in boot, so the device keeps using stale SMMU TLB entries.
> This was observed as GPU rendering corruption after "xl destroy" and "xl
> create" of the same guest with CONFIG_XEN disabled.
> 
> To fix the problem, issue a TLB invalidation for the VMID before
> releasing it.
> 
> Fixes: b3be6ffb009c ("xen/arm: smmuv3: Remove Linux specific code that is not usable in XEN")
> Signed-off-by: Leonid Komarianskyi <leonid_komarianskyi@epam.com>
Reviewed-by: Michal Orzel <michal.orzel@amd.com>

~Michal


