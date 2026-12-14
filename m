Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E809606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 12:12:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RqPscdeC
Received: from list by lists.xenproject.org with outflank-mailman.1529957.1712742 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd4up-0000mJ-TY; Mon, 14 Dec 2026 12:12:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529957.1712742; Mon, 14 Dec 2026 12:12:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd4up-0000m9-Pb; Mon, 14 Dec 2026 12:12:27 +0000
Received: by outflank-mailman (input) for mailman id 1529957;
 Mon, 14 Dec 2026 12:12:27 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Michal.Orzel@amd.com>) id 1xd4uo-0000lp-VR
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 12:12:27 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd4uo-00EN08-BC
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 13:12:26 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b1fdd22-8faa-0a2a0a5109dd-0a2a4507eae2-28
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 13:12:25 +0100
Received: from [40.93.201.70]
 (helo=CY3PR05CU001.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b1fdd27-b4ea-0a2a45070019-285dc9469ed1-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 13:12:25 +0100
Received: from CY8PR02CA0023.namprd02.prod.outlook.com (2603:10b6:930:4d::20)
 by CY5PR12MB6623.namprd12.prod.outlook.com (2603:10b6:930:41::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Mon, 14 Dec
 2026 12:12:16 +0000
Received: from PH3PEPF00059619.namprd05.prod.outlook.com
 (2603:10b6:930:4d:cafe::2b) by CY8PR02CA0023.outlook.office365.com
 (2603:10b6:930:4d::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 12:12:16 +0000
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH3PEPF00059619.mail.protection.outlook.com (10.167.243.23) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 12:12:15 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 06:12:15 -0600
Received: from [192.168.31.141] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 06:12:14 -0600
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
 b=eFRjwEI8t1Ti5EaMMIR5QrXK35aCRvIHLqvB3qKpobT+swC42cE3U559H0Njdp16XPVe/3FEzcXBp4gG2jK9FeOogr9v7smS5DS2Y+aOxfzmEmNAxVdUmBwn8lw7f0UyeOz51DCcIwGOY7ePndIt56PvJoSBs3bGgTFfNWM25+tl76bf4/S+K2mzkonEdKdIHOb7zasusKPvBFJcNxYxf6rSLsYGn6HGBKh94WSO0Qn0BhSdyiYJgdWJgueADuust02ZSy1MxlbbE2ShBNwg90cdPolczvAfMWFIEd5dY9/548dXYe9nA9n9LpguIsdzigLJJE8tOAhM1fniWPOi/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=unAaC3r3XvJSUN8t4rc9pgA36rY93vOWHhnIOqq+SeY=;
 b=mKQUrI2LLc+HXvmJfAxVZra3dwRN2h2FxjUP/dMUc8ThjJN20r4K05GHrsVAKsY04tfxv7jNjuckDyfjXcb3wGlqMqhnw6IQ64nt+i1NqgpPCvfMOiHvHOs5/9t0LFadwC7FCucG0p1yx3y4z7gVQ5MsBkLgx7j5Aiil/kXlaORKek1nsf0lB6OSbGNoWfDX7Zvdnew847mZ3hAAfpXciMYfgaaxxpwmlTy4Jf9Pf9cVIR23xeScAg0jbWEpucERQLUafNrgEWaf9Omz6WGsrKNUGPN7LQ3vPhEFJIwcQdGB0EcmOmNKrXJpWw1tDX+lW7vulXCEtgocUXK62pLHyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=epam.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=unAaC3r3XvJSUN8t4rc9pgA36rY93vOWHhnIOqq+SeY=;
 b=RqPscdeCehCALIXJsjLmUxyMAsvzUo4swyAYwQaHRmNL9ZZ6/MmuEdJk6ywlUh94UIa8W6oZ747SpkSWlpaho+eAxxaT6IIMgX+gN2KCp3WyVL6LG5S5VaFjV+62efQmeMg6ZN9b5wqPWi+p51HrN+Rehl91Bal6mQhPbM3fkd8=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Message-ID: <9a85fe07-45d3-4aee-8a81-01f7be7ec9ab@amd.com>
Date: Mon, 14 Dec 2026 13:12:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] arm/pci: Unmap root ECAM window on child init failure
To: Oleksandr Tyshchenko <Oleksandr_Tyshchenko@epam.com>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, Volodymyr
 Babchuk <Volodymyr_Babchuk@epam.com>
References: <20261214091715.2026622-1-oleksandr_tyshchenko@epam.com>
 <20261214091715.2026622-4-oleksandr_tyshchenko@epam.com>
From: "Orzel, Michal" <michal.orzel@amd.com>
Content-Language: en-US
In-Reply-To: <20261214091715.2026622-4-oleksandr_tyshchenko@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH3PEPF00059619:EE_|CY5PR12MB6623:EE_
X-MS-Office365-Filtering-Correlation-Id: 9f8236d4-6fb4-4c08-c5db-08df59db7e2c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|4143699003|18002099003|22082099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	UGZUf+uAThI/R+4tpySn1CkX1XxkZyfC3pTsqdLB7201paMmZhtsdUIDTDrJJFYJ1Vna7t3pjRUmXdjrK8KRlAedk9nj8m+M4/LstlD6M+A7ePSalPrGDLesY4K5F8VVEp25zUA5YGN5+c6aUSEDOG4L++mQ6cHhCY1+z2tO6u7+wOiZi4k+tva5mIzhdPDAsRU5PlIE5nv7mKpi+OMslOgr32VVl1jx1tFydTasMPatE3Lax2MI9rcU3RMkD4k9BkBXXVeU+//Z288twYVP1+7CCyBw0k52Pvpisla0j9+BdFebwPmtPRJCJgw/KqkbS7ee1oQNP7lE86ty9UvUfn5+/YoHUxaeCOoLGuMikNRDCeXDpY3aeWAnW9A3KGBm37b3/jM2AMFh1z7iDBxH35IDe8q/qYy+CDkapwoxTiAhMBpHdm268lMH3707GbQucdqgHlBRAB+vKEmfQyUblOhmhxuajb0p2IJjJwqUreDJB+S637bOqpTaXfoFyA1leDsJYfFm0TDe6+Yi6/DiKPeVghGBDfGIpSmURWuwx74S8zRsLXqHkTyazRwiiL9lpaTb9DjF6t+jG3etqlL85HIap0FMSXr7XVRdQsnOCgdcrvroCufenwXrtefpfn0EqQAheiSLhavO66x7vOfM2MX1C3OPSFK37raOfFOlY+WPYv9MNt0GOBJvBFIFT4Xx
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(4143699003)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	FsK+I/pjXfGiUK6Yn/oIuxQz8aGjDQponxuN9xolH3/feJqPZFsF4Y1hJv/fsEdGFoo3a+c8JKcO0xPb2npt6m6bxAhFem3CsG4BpDqAUcUQZxrYTxKMxwg+Gx3dknFjiWIQ9d4OA+/VsCJAYMWwg8iivj5EvxtGmV4d8LK5yR5CEHye7xewayRVovkd0fZHBliWe5Js8bfOG04yNYGQEoTJ2EGYLL00KCvBxOzIYnS0D8xxK16uvlwVx9Fc0iYpFXln/mYMHoTLoIdyuAc5WUjAMwFQawcCOPuvBzgjsY70YJcFlyTf6NzfnG+2X08rJv3N7DnC1Gqpt8izqX4GmO9vWCg+OAUlpMhMfqOOJBWc/0EYfKaKz3U3daoi2q7HtAN1h/HbxKDsIB7LWfmyCRtj/GWTeXucGcKHlJKbM/xQ0sycgLxLgCm6DlAOFEVG
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:12:15.8362
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f8236d4-6fb4-4c08-c5db-08df59db7e2c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH3PEPF00059619.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6623
X-purgate-ID: tlsNG-ef75cf/1797250345-A50CDAE4-BADDC984/0/0
X-purgate-type: clean
X-purgate-size: 499
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 14-Dec-26 10:17, Oleksandr Tyshchenko wrote:
> If gen_pci_init() fails for the child window, it frees that window
> itself. pci_host_common_probe() then releases the already mapped root
> window with xfree(), which leaks the ioremap.
> 
> Use pci_ecam_free(), which also unmaps it.
> 
> Fixes: fe4ca5630b1f ("xen/arm: add support for PCI child bus")
> Signed-off-by: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>
Reviewed-by: Michal Orzel <michal.orzel@amd.com>

~Michal


