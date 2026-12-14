Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D28606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 12:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tBWs1QFS
Received: from list by lists.xenproject.org with outflank-mailman.1529948.1712722 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd4uL-0008Tt-BR; Mon, 14 Dec 2026 12:11:57 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529948.1712722; Mon, 14 Dec 2026 12:11:57 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd4uL-0008Tm-8V; Mon, 14 Dec 2026 12:11:57 +0000
Received: by outflank-mailman (input) for mailman id 1529948;
 Mon, 14 Dec 2026 12:11:55 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Michal.Orzel@amd.com>) id 1xd4uJ-0008Tg-2W
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 12:11:55 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd4uI-006mSs-F8
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 13:11:54 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b1fdcf6-e002-0a2a0a5209dd-0a2a4501ae1e-36
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 13:11:54 +0100
Received: from [52.101.85.13]
 (helo=BYAPR05CU005.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b1fdd08-5bcc-0a2a45010019-3465550d98d9-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 13:11:53 +0100
Received: from PH8PR07CA0021.namprd07.prod.outlook.com (2603:10b6:510:2cd::10)
 by SN7PR12MB7811.namprd12.prod.outlook.com (2603:10b6:806:34f::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Mon, 14 Dec
 2026 12:11:47 +0000
Received: from PH3PEPF0005961C.namprd05.prod.outlook.com
 (2603:10b6:510:2cd:cafe::3) by PH8PR07CA0021.outlook.office365.com
 (2603:10b6:510:2cd::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 12:11:47 +0000
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH3PEPF0005961C.mail.protection.outlook.com (10.167.243.26) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 12:11:47 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 06:11:46 -0600
Received: from [192.168.31.141] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 06:11:45 -0600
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
 b=GQD/CWUflzgcyjJXnWl9y8LrINSVLbmy5MXNoJvHa3a7Nf7wf/mVrM6m6vQ6fUzqtSa8d95hfFi1nvZ1KMqDd54tDhl7m9O3LLRCfCVmpAdN/AwDYatPB0KHy2sUiq+WbejvlsrV31OwqrVAxsgfbVU7IARoEQNytGMkmt0LWHmUpDHmlHquFikpjUX8+ZG/6yODqAyqJJLlix81qMjpkgiW+DV8vl/2TGLaVYZVU1B+yiAy04/t0/Ep1khWjc3Sep+KJaq/+jblX0QZ7xp769T3jecwYO9N3qY3thJyY8XguavWpm2Y2oLVFAgFKtHD6LGG4VGhQ3yyM9AswKdQ6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nOgMOaRSbs+FUm+hszZzRel/LXkZmSUwEaKkKGfgCQY=;
 b=Z+yYdNPGWJfEWjbi2znUXpYydc8ZV5D5OXgRUFLuNF6CTqNYCHW5c2pSijQUnYyQ/I6vh8OQZODPDU0xjN+0r1Egyija/cxsqDfoFtG3je+ajdT0K78Xm0GdnXInBVNRVh37ZfhURc0TQDq7elrxBuLEr35Ww2860qbW5vT40J/g4+opRcgm7Khcc9cKS2YzsF2sTh8kdE8egisVrGVYW9PG9lo/IXQL4mIwi+jV71RwWcvmWBAUbG2q1MpIcpjUHmbzxwyxl//NQ8WClmpz98MB5lxj2PzMk99vryPxc2nVAE4rkAUmpvFffvGtZYOBD89hGIBFzQEqUGFCZLlE2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=epam.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nOgMOaRSbs+FUm+hszZzRel/LXkZmSUwEaKkKGfgCQY=;
 b=tBWs1QFS5Hcoq1KBLCOnSNr0ToVvisY3hO6Q9nh07XDX8IiakBQIK8gXR8JBr1T+XaF06ZMWr/LmTQWnX+8uTiuO76I/WEsS+w0VF5p6g6V5iP5I4YW8ojXR/pR8Aq6rKW4E1zwYgc9Xu3xkFeEcdTEoZsxWOSfr4JhaLY8YDm4=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Message-ID: <ba0048c1-432e-4a35-9969-c3a606773c61@amd.com>
Date: Mon, 14 Dec 2026 13:11:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] arm/pci-designware: Return negative errno on ioremap
 failure
To: Oleksandr Tyshchenko <Oleksandr_Tyshchenko@epam.com>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, Volodymyr
 Babchuk <Volodymyr_Babchuk@epam.com>
References: <20261214091715.2026622-1-oleksandr_tyshchenko@epam.com>
 <20261214091715.2026622-2-oleksandr_tyshchenko@epam.com>
From: "Orzel, Michal" <michal.orzel@amd.com>
Content-Language: en-US
In-Reply-To: <20261214091715.2026622-2-oleksandr_tyshchenko@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH3PEPF0005961C:EE_|SN7PR12MB7811:EE_
X-MS-Office365-Filtering-Correlation-Id: e2ad9e48-4a85-422d-07ad-08df59db6d1d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|36860700016|376014|82310400026|22082099003|18002099003|10067099003|56012099006|261028144727099003|261022105027099003|261026140227099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	96b5q2CzryKVdCHvFbemRvq5losxtUHXBE2DhhQqhMfI/PsbWfr1tTJ63NdoQEIL1oN4gOyfH4a1eYDfzMCXd/K1/uaDS6CMYRpAR6RfOdDIwTYe6TwmM/PJFjG0JyBqQutCE6B2Xsnio72Est/Lv58231Q9sqovd3xwfiKYkZXyX/l9QQrUHVHU48Mer347Vot6bLD8a0HAdnayAUQpLc21UVhguwegk2+Yj7mTJqchV6ahmQdKQa4MjRgbyNpvEImrdCQN6DM5eP52Iqr/f9ZKGEXyC26sQ+vHsDPLKWsqKRoORAB21rZzmnIxCzePY3rjGf/EPegBLzSHtfuzQ3gkP5W3APjmfq+dJR4fDHJjWnD4GBjpGMeip3epeTmXcCA10sdqGSFoJvAPmSbdXEABrjSioW0/OAeBT1MOm+jsrZ6YntZRYPea9HM8KNoLKL3aoNo6hNoj2A5iEGHUQadgj546QAeIC4IpkeDEET0bF3rHNmguH74/wVRltvqFxf3g4Qrme8Y0jBNFODDcHqV32iIxrHXChzG6313hMAugcIu/WHEVecq/PjpnUufJ8xuYTJBMlPneGCjqCMdNb/nP3oc/pFEJvcq1+BAnCLF9lykzmXp6VAklipj1AGU4r464RvxvQLyLUBVCqz/Uq/drrPOBjdBzS/gGKvTJ/69pvaYIcEu8sjoecAbmQq25QuRuU5Y+vDFgXqfob38L3g==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(36860700016)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261026140227099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	SWRqBXEqhvx/f+idhOENA9Dj4o/KyOgmYWkxABUVX2GpI9h6r1Mubu9CujstzrKFwKJZV6K6QA40EMuvKHWcA3pY2cQR2w/nUErSH9Pc7x7LRMUzCx49t6P3HkYmY3OTtAYXIqA6b/xNcNBEm4QZuTWgYuwsttR9P7EAe7p87ChToivRltA7I+Dmx3eQsiBAPBgdpp86DlsFX8Rr9S9Lw3xroTv4Gp0L02rBCxecA8xFoDd+ZfZUpINNod9fNfCwbNikNErw9HIDzvucoSOE+n0fC402yNYd28bwtxXInn0rFd8TyDyQzbA26Hq0bB6xIXlQdKg09VIIaUWRf1ZVpFwPzeQ1JWMZ7Z78TieHkiXr4swfJQQAOKeNb+3LmZ2c6BGIvvpwSlUOLqcoBaZ7ecdVvcrT4K9KMYLlUj39j2CQpPvUP+PHD6m6Csd5Nyi/
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:11:47.2116
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e2ad9e48-4a85-422d-07ad-08df59db6d1d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH3PEPF0005961C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7811
X-purgate-ID: tlsNG-d62444/1797250314-4D95F5FD-E3FE5089/0/0
X-purgate-type: clean
X-purgate-size: 414
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 14-Dec-26 10:17, Oleksandr Tyshchenko wrote:
> ERR_PTR(ENXIO) is not recognised by IS_ERR(), so callers treat the
> failure as a valid bridge pointer. Return ERR_PTR(-ENXIO) instead.
> 
> Fixes: d3d36bb494a6 ("xen/arm: add support for R-Car Gen4 PCI host controller")
> Signed-off-by: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>
Reviewed-by: Michal Orzel <michal.orzel@amd.com>

~Michal


