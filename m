Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340B7606A330
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=oqmLaQw/
Received: from list by lists.xenproject.org with outflank-mailman.1511986.1704303 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ3eZ-0005F5-7B; Thu, 03 Dec 2026 10:03:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511986.1704303; Thu, 03 Dec 2026 10:03:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ3eZ-0005Ey-4T; Thu, 03 Dec 2026 10:03:03 +0000
Received: by outflank-mailman (input) for mailman id 1511986;
 Thu, 03 Dec 2026 10:03:01 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Michal.Orzel@amd.com>) id 1xZ3eX-0005Ep-AN
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 10:03:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ3eW-003c6M-MH
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 11:03:00 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b113e4d-8faa-0a2a0a5109dd-0a2a450696e0-48
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 11:03:00 +0100
Received: from [52.101.201.19]
 (helo=PH7PR06CU001.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b113e52-195a-0a2a45060019-3465c9132a5a-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 11:02:59 +0100
Received: from PH7P220CA0124.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:327::27)
 by DS6PR12MB613404.namprd12.prod.outlook.com (2603:10b6:8:4f6::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 10:02:55 +0000
Received: from SJ1PEPF000026C3.namprd04.prod.outlook.com
 (2603:10b6:510:327:cafe::96) by PH7P220CA0124.outlook.office365.com
 (2603:10b6:510:327::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 10:02:55 +0000
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ1PEPF000026C3.mail.protection.outlook.com (10.167.244.100) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 10:02:54 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 04:02:54 -0600
Received: from [192.168.31.141] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 3 Dec 2026 04:02:53 -0600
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
 b=QG1M54jXb+c12kQnoUURXesPS6KCHPgM5+5BzZqdMIx/rsMcGW6lN1uau3mxoRPGJJoaZlndSB30fSPShqs2BdXrOVEYviatj27Kjz5uOPAXp+X0kmJ50T5uChk6DdW3QbRKztxYrhotSMBy0wfFepziw6QiYX3l6O2m9iTm5hVZa6KYnnv8SX4JgH7nqHKZqjTXDmsLRaSFkFwhyoETzmNxNLjjRk+DnVCHJ3stj5Zxc/cpRPi4IPwoNxyU0syfmPznYDA5PXGLtdHbVzyla1ssU0S5N3w13mnP6pNXZdyommdWjL1VFy9tSNLu99vIjMmf3nIJOADmBvOFx3bdsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WXoxXYNX1HxzO63Cwa4+OEhGc61HrdTJqaL61xURchc=;
 b=DNfx9mawvmLqKNBvGl25WehIDX9cntaLWB1Sy5VRJAuP03A4NpZhG9Qq7CRxCb8r+fPCmNDJRW5zKCQoY5v/ONRIv+9ZSAu0Uqmsp23GBaEL3Al73b0f4m33wvcKpP9XEunF2ywy5qfQcpQKf6xG8QIRvGUrftZZWKiCAeML8SIzwU3+V2ImTnNW3BjRuUGy0LBECEnOMYmbvDUTpDSyHtet68aQ86FTL2FXDJDwvkJOXgj5hUpGdSe7wrsBeJQnVwGhi+woXUVJXUkWS9r3M6dTKijxfT2NXAfh+1Q0pC20qzZOOu3NFdSxGcAJYKtqINWJgggmrzApo1R23/PLEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=xenproject.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WXoxXYNX1HxzO63Cwa4+OEhGc61HrdTJqaL61xURchc=;
 b=oqmLaQw/VzmOLlgHhdXHjY8Ehegyo3/OW5NJOMSjAWfmdQt4KUjbChzr9779bTRSPigDsF/RuJk1F7FHw37COxRJvPh1pzHyB/4qEWZjc1QL7obc1Bw+n1JgUbd96xcoy2KvPJy6HltqJGpZjOhPvsbCU4KML3RGSKzhnokhrZA=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Message-ID: <fb277db1-a374-4281-8f2b-c7bbb3c6b58e@amd.com>
Date: Thu, 3 Dec 2026 11:02:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] docs: introduce a top-level reference for AI agents
To: Roger Pau Monne <roger@xenproject.org>, <xen-devel@lists.xenproject.org>
CC: Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, Jan Beulich <jbeulich@suse.com>, Julien Grall
	<julien@xen.org>, Stefano Stabellini <sstabellini@kernel.org>, "Daniel P.
 Smith" <dpsmith@apertussolutions.com>
References: <20261202111959.21639-1-roger@xenproject.org>
From: "Orzel, Michal" <michal.orzel@amd.com>
Content-Language: en-US
In-Reply-To: <20261202111959.21639-1-roger@xenproject.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C3:EE_|DS6PR12MB613404:EE_
X-MS-Office365-Filtering-Correlation-Id: 65da992b-c842-4273-6133-08df512499c3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|11063799006|22082099003|18002099003|10067099003|56012099006|261022075727099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	kJfGvYqCawYgQfzpahHVXS+r//asI6tRSVx7hhYUN+DNBVd6Px9CQuQVZ+yLCtQyqcxSbQLlk3eBCV78zlKaIZkrAVHPvd3w7XEfGRpeje2Iu584/E87eMhUbLsUdRVZ2uI06AqWFwSUMusGXfw4+Tn2fOg1d7mHmOid25vypVLsdza5VTgvH9jvV0qtWgztzWSA8ivlMCVZuVUdMZ6+KKGRMWxhc5iEpi0lZYelNnkuKq3ongVuhqdfRfOfYGE7FEsVdwCCPQfonJewFxPLdY5P/8QJXQSuC2OqXfefj4zqOyVo1x2amZyK5mzNDeeLoy8GsofJl8srYmTG9yBvxzkOlUAZuU3Z9vJDi8jt+Fgke+l9QtBdUS0rr9E/mdU0gMJ7ABV/RilG2vmY3dXl73CzHAJyBPb7DkegdEnbPlwqmarnk0ujh9/O1Ug+3PYNfnJ//u2TSqKDmCj1N7FHYFHiNJhrFoj/AqPCKHhhJsmkur0shZBvaKMSJ+qlruKLhWTnaEiXnirxEf/s8GfzK/tqMqtMsvrctejO2N2L39vMEHSx4pDcAGrMP1ECClttZmIdV/knNjittkBmcUw0iCaFmOiLVuZ5r0xfLBRmE6wLrKzC/v8qr2FvOxsXgYfH4IzgEfeXyCD0/aWIA79gpCdyVrvkhc9qvBBS0Z8J9RHLlIKyPBx93MhMC3BG6nDrVCtIByCjVQEWUBhVXZD2VQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(11063799006)(22082099003)(18002099003)(10067099003)(56012099006)(261022075727099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	cQtITp3J7HFo54946V+/ldvA7oohvdZMSH/4LjBs8tiJm9GRKVlKnlsbLNUXIxYGoGMVj0rDht4QbYpU1o9V1hGrFCJUBQYyO/PE+P8p5MumIM/sztev3ohwxC9l+jxoNT8LurZAezAK8I45ibvEnWXdiqWju0qssgTkygDvP5LHjD6/N8ExOit7LAEzGgSA3jLOicOaMMpVmYwDQQDOUB3QXTFSaN6p+qaK46rLEBh2CVBl2BW6PikO4MgymatCkWdKntlfFrZ0xEtAtqbn74/2rN7hbRQUnYItrDXtRXjwKAuln0aL5mhvwCLLKsOSmjaaC5eVxEeKjErMx8MtX3F2UyelUxFGdAIMr+vwKRDEOYrqDWQrTYgWy2OXXVHDtnjvzogXaF+V9JngE7oHsZ9BgrHrsmoA1W5UQDFqn6N22SYiYFdvi+dcdgNQ4uF0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 10:02:54.8972
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 65da992b-c842-4273-6133-08df512499c3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000026C3.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB613404
X-purgate-ID: tlsNG-16d1c6/1796292179-F74C977B-4A0CF724/0/0
X-purgate-type: clean
X-purgate-size: 544
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 02-Dec-26 12:19, Roger Pau Monne wrote:
> Provide some guidance to AI agents about how to implement changes to Xen.
> I expect to use this as a baseline that will be further adjusted as we gain
> more experience about how AI agents interact with Xen.
> 
> Signed-off-by: Roger Pau Monné <roger@xenproject.org>
I just want to say that I read it and I like it. It seems helpful even for
humans. It does not need to be perfect right away as you mentioned. On that basis:
Acked-by: Michal Orzel <michal.orzel@amd.com>

~Michal


