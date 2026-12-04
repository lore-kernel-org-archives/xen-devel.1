Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEFE4606A32C
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 07:26:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OGH0EJAF
Received: from list by lists.xenproject.org with outflank-mailman.1513777.1705243 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZNgq-0004Q3-Db; Fri, 04 Dec 2026 07:26:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1513777.1705243; Fri, 04 Dec 2026 07:26:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZNgq-0004Pw-Ac; Fri, 04 Dec 2026 07:26:44 +0000
Received: by outflank-mailman (input) for mailman id 1513777;
 Fri, 04 Dec 2026 07:26:43 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Michal.Orzel@amd.com>) id 1xZNgp-0004Pq-J1
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 07:26:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZNgo-0047mR-Ku
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 08:26:42 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b126b28-2eae-0a2a0a5409dd-0a2a4508cbc0-36
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 08:26:42 +0100
Received: from [52.101.85.41]
 (helo=BYAPR05CU005.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b126b2f-f659-0a2a45080019-3465552992a1-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 08:26:41 +0100
Received: from CH0PR04CA0016.namprd04.prod.outlook.com (2603:10b6:610:76::21)
 by SA0PR12MB4479.namprd12.prod.outlook.com (2603:10b6:806:95::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 07:26:36 +0000
Received: from DM3PEPF000265BC.namprd04.prod.outlook.com
 (2603:10b6:610:76:cafe::a8) by CH0PR04CA0016.outlook.office365.com
 (2603:10b6:610:76::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 07:26:35 +0000
Received: from satlexmb08.amd.com (165.204.84.17) by
 DM3PEPF000265BC.mail.protection.outlook.com (10.167.23.249) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 07:26:35 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 01:26:34 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 01:26:34 -0600
Received: from [192.168.31.141] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 01:26:33 -0600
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
 b=JTfmdbJq1fGPImLcc11cwDJBmU1JWqiftqIJr3ByRGnl7Qi0J4W16vLdfqG0Yu2aaflALFNdBqZQHnW5ezogx0TaWsW7UEzoVqlbhXLMJNFXSLVjV+UOY2z+BO4f3cLIzIMCKJI3lVsduFMMKUg38Skn+Q1QwFLLGW2XBtjIjBpn0X2jolhtoTvslfqLLSjB2E6W9G/MBUtZQ5Pron0Nx6OPoNt8qodZRKpY7gBsIIisNppjZXd5jM3rtp9+DshfFsjwbF265RZ+nGzpECH4XXkbW3lSL9R3DQzbvacLjVdKZjHK8hqsqsbejuqdmvsnvDSmPaVIYyo4TwmSSmlBfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZxYcST1VxoJ+TEyG/1F2iLstOS0wzsFeeOtzy4ryHFc=;
 b=ipculp58WNbcktD6Grr3Y5N7JtmVplmAXCBGGpwgH70L66vuv1yvxJ4k47NdmFl9RIzdOZvSeyKTXniSt9t+6PE41tyTeRIUFSztjapc6sKH8Jh4scBMy4NXczqoOsb2aUidWqdYSn6cfwka3Qo2GzWmMXwAkLcFYmJwEarn5r7+xGMgv3xGc+8J4gYptKZfgqybbTC5ph5D+DH7yPwfd9Hw4cYiWLM65ciILLDMBLq+IV3yaZj5wqYQNYdH/hCly1Tlgt0supboy9JeqmZWu3KidOiHcR94+AaJ4vNAwgLS6S/2DJq99WAIKQT/CAf7/fdSbamYZTgy1qv8xwj3og==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=epam.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZxYcST1VxoJ+TEyG/1F2iLstOS0wzsFeeOtzy4ryHFc=;
 b=OGH0EJAF4uoBb9qzSL7TouaOGzOfRlBbyTNOF9tqT33JTjThyLCQTol9OmUSq9rUUDeU0plC3CPjy0tiCwU06YBbQHxFhPoeqNX1N+B3RTXhn1ylSPYkhWF2AM3ggzYB0SH2w/ox7wM7yfll1gBTrVgWtvo+6mBm4LLNidk8CIY=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Message-ID: <4b4c3ad5-4c22-4323-aaae-c34a8fda0613@amd.com>
Date: Fri, 4 Dec 2026 08:26:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] xen/arm: ignore spurious interrupts from virtual timer
To: Mykola Kvach <Mykola_Kvach@epam.com>, "xen-devel@lists.xenproject.org"
	<xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "Volodymyr
 Babchuk" <Volodymyr_Babchuk@epam.com>
References: <20261203232413.168135-1-mykola_kvach@epam.com>
From: "Orzel, Michal" <michal.orzel@amd.com>
Content-Language: en-US
In-Reply-To: <20261203232413.168135-1-mykola_kvach@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265BC:EE_|SA0PR12MB4479:EE_
X-MS-Office365-Filtering-Correlation-Id: 52ed7cf7-3e5f-4c64-d10d-08df51d7ed73
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|36860700016|82310400026|1800799024|56012099006|10067099003|11063799006|261022075727099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	6ZfrOFIxBqsuegGkAc8fMWx8g6mkddoeuPK8pgbUbXEfW1+q41oD8N8IqpEczknt/Q2ui6H4M2clmqEoZOV8YVLB7GyIo7wGH39s+/eYcmq/nAi9Axmj6ttNMa61m5C+iEO68eVgOeD25TSe23z7f8PWDplluSYCh22fobz8MptNiQsKWqarOybf9CX9vr3/pMZxk+lsABbb20nykSqYy2BKe4u/YA3VyKLbAHyFaWsFRxjsVotiq7G39H7mHa+uC8WghhyesxiaoEJ6nh6EmHpfr616BeHHs7sKu59ECmRcIU0E3gXY/kSxqMLOZl2Xjt/FZasbIU+niFxQ5qfrtdpSv26EPuhBlMCao6gXTwTvrE00am0AgPZWWYnOGLUWJF/nMy/pdmATXuv36190NuYizLkSUxRnXQGR87Km9cxJu6Pp0rbcU6xq5rv8o1mdRS7hbkL6jswkWvrufd3YvHxu+dNtJhMCGB/2A61eZ+gIJKv+0kBNSOiFZ7fJrxJowG7/RFbrxiPW2PvSiQPkvsKgGkJGgJhfyhUZJk1SRHWkfUZ021Z0GhZ91Di0UYQzFHKeBfyJ6kz+c6etyQWV2GCb4TJ75hoCv9meic9qMHWhgo4nrYGpQ5/kvsHmAhh54niKHgVv2CpKTgxYeYsDdTXP8DVDPGZ71LxzQ1604dDqU/pBA1IqJZ0e3jljh1NMfAuAJskFVWLY47loiQinaw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(23010399003)(36860700016)(82310400026)(1800799024)(56012099006)(10067099003)(11063799006)(261022075727099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	TzHMHrsWnhwgcYC74TV0MoUw7iNDYu/048mt9W4BibIwk4tGl/BVDvWbnKkW1peSq1tom0jgV4v4kNpu+EIkRjIfh17u4f2fZC9DNsEb5V8aSFiulsX3wIMpCUdlZXp2jDIb0ez1xLYPHsWvzLCDcWkVKohZMeYOJOr+5inejXyUvATVijls+bgPLDQhX4HX02HMnG0hD7UZukg6xrhbhR6puQEgfshCfoOEY00FCkdcaQDb2z//x/8RpZB/AQMmqDNCgbmwzMNnLipIid1DRw/kCHjUMtwOWetpzK1rY4izSAulXJLp30RzhVF0Cvr+OQ7MBLb/v4JVTJrvaJ5/4CO2IbrdKurIpJ9qq9H6hlw87GL3ZgM3MBPxtI8uDp4Map/8fGlcubPCuIUW1BlenKvdDDzs7KMQj73ffVm7KXvPoPhxHlZqKffNRx/9T/y3
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 07:26:35.2710
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 52ed7cf7-3e5f-4c64-d10d-08df51d7ed73
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265BC.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB4479
X-purgate-ID: tlsNG-c1860d/1796369202-D795A87B-3D28CD33/0/0
X-purgate-type: clean
X-purgate-size: 1010
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 04-Dec-26 00:25, Mykola Kvach wrote:
> If the virtual timer IRQ fires but the timer is not pending (the ISTATUS
> bit in CNTV_CTL_EL0 is clear), Xen masks the timer and injects the IRQ
> into the guest. Linux unmasks the timer when it programs a new CVAL.
> If ISTATUS is clear, its timer IRQ handler skips the clock event handler.
> The timer can stay masked and the guest can miss the next timer IRQ.
> 
> This patch mirrors the Linux arm generic timer handler: if the interrupt
> fires but the pending bit is not set, treat it as spurious and ignore it.
> 
> This issue is reproducible under heavy load on the R-Car X5H board
> (Cortex-A720AE r0p0).
> 
> Add a performance counter for virtual timer IRQs ignored by this check.
> 
> Fixes: b765caf5101a ("xen/arm: support the ARM generic virtual timer")
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> Reviewed-by: Volodymyr Babchuk <volodymyr_babchuk@epam.com>
Reviewed-by: Michal Orzel <michal.orzel@amd.com>

~Michal


