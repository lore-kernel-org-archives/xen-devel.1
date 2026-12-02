Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A78A6606A322
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ohJhOBOE
Received: from list by lists.xenproject.org with outflank-mailman.1509685.1702289 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYgNT-0002SW-HJ; Wed, 02 Dec 2026 09:11:51 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509685.1702289; Wed, 02 Dec 2026 09:11:51 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYgNT-0002SP-DX; Wed, 02 Dec 2026 09:11:51 +0000
Received: by outflank-mailman (input) for mailman id 1509685;
 Wed, 02 Dec 2026 09:11:50 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Michal.Orzel@amd.com>) id 1xYgNS-0002SI-5h
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 09:11:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYgNR-007w61-Ay
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 10:11:49 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b0fe0cf-e002-0a2a0a5209dd-0a2a450aa5f0-36
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 10:11:48 +0100
Received: from [52.101.193.43]
 (helo=CH1PR05CU001.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b0fe0d3-f2d2-0a2a450a0019-3465c12b4f60-4
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 10:11:48 +0100
Received: from PH8P223CA0025.NAMP223.PROD.OUTLOOK.COM (2603:10b6:510:2db::13)
 by DS0PR12MB7825.namprd12.prod.outlook.com (2603:10b6:8:14d::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:11:42 +0000
Received: from MW3PEPF00001654.namprd21.prod.outlook.com
 (2603:10b6:510:2db:cafe::5f) by PH8P223CA0025.outlook.office365.com
 (2603:10b6:510:2db::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 09:11:42 +0000
Received: from satlexmb07.amd.com (165.204.84.17) by
 MW3PEPF00001654.mail.protection.outlook.com (10.167.249.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.639.0 via Frontend Transport; Wed, 2 Dec 2026 09:11:42 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:11:41 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:11:40 -0600
Received: from [192.168.31.141] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 03:11:39 -0600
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
 b=msyTa1D6LtoYbtV4ZK9yvypfo5NevPA9dJf7zCV5wLXtdvx8HQQwVnz2mXzv6AkQn1rSL6Hr/dkG89E/Xsmw9vI0PWo1q8fBwd0RXRrB5fZ03g7iNl2Ku+SCNtuC5Ay79P7CpSn3mMGr1GmxLFi/UN1mAwPJam2rogmrGp8ylD7tLbjj/9P3taxOTWfCTWJIXtmbrVGpuB1+xpXV3DbI/pst2mAfeEoqtI+9e9NDHdpgbrbAIC3z5JQ8iGZg/Nq9ogPELrwYssvjZuiHii2uOUNcusYzlqapq6U8CHXwdJt4b3jf9PfAsz5PKMx7zK+KfltRT4VMPx4RePAu3Q1dWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fqFE5GO1p78pMGwbA3McA/pVqmLjofJkLKtvAHr1fk8=;
 b=CtWYfxYgmAyY0SkboyHftTh4Ej9BeIQI6y6M1zc4BuPwblRB0eraHNI8vlUp5oRwiQ8Nr56jRGX0/wofLt0CdQGfVh9fDQax7e4WZ0oFWe34vQ2YU74BAo9FpVHFICf4XXyMVXzXHv2n017Nhstek7jYnYHEYuKCprBh9YyL8PP5bRB2qGP5e0QwtfyJC6cOU0lqw4kfmIXxokNqNXi1LleB2oxbZU9N3A82uiY5jp2+kailQKOusfcPIX+8BndeGyP60FIkh/AUQqA6eFPCH0rh+kcPxzxliotpGggssCVSmRnLRyUDwCa/7ycqAdT4gUVdW5sBJWOXw6zl58TzCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=suse.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fqFE5GO1p78pMGwbA3McA/pVqmLjofJkLKtvAHr1fk8=;
 b=ohJhOBOEIrbgQ2DWvdJEUm6hdgkzfYJZ2b3Xftq0OshJiYZkTRkM0oMuqGjFxECuZpFAGsLuXU6zL3ii+cfcjNa/ohqCeKm/mF74xLaUWQ7Ae1QtjdzsE4F6QQyvH9/EBjp+WToIxdsK3FsB2xfMqRU2FDeZkUV9W2hY9dx5PH0=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Message-ID: <350efc82-1c72-48a1-92e8-08395eacd10e@amd.com>
Date: Wed, 2 Dec 2026 10:11:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] gnttab: correct XENMEM_resource_grant_table_id_status
 handling
To: Jan Beulich <jbeulich@suse.com>, "xen-devel@lists.xenproject.org"
	<xen-devel@lists.xenproject.org>
CC: Andrew Cooper <andrew.cooper3@citrix.com>, Julien Grall <julien@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>, Anthony PERARD
	<anthony.perard@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
	<roger@xenproject.org>
References: <8b528f87-3ea4-45a4-9286-2b2fcbc983ab@suse.com>
From: "Orzel, Michal" <michal.orzel@amd.com>
Content-Language: en-US
In-Reply-To: <8b528f87-3ea4-45a4-9286-2b2fcbc983ab@suse.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001654:EE_|DS0PR12MB7825:EE_
X-MS-Office365-Filtering-Correlation-Id: d3c3d757-9666-43a5-dbe9-08df505447fc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|1800799024|23010399003|82310400026|260925022911599003|261102123227099003|260925021911599003|10067099003|56012099006|260925021311599003|261021121427099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	6GS065lujUEFpTQ8sKtWNcHRiQmH8dmRgT3M/HKXyZOTgsGA9UatlfZORPJF20bYkyAkDDbSNxtGY0HyqkdG3wBAALdS/3X5fyT8xUU/6cqHmyxvQOXY4ImfeStWSP0KqAuBOiVr+gH+uasCmsZ5Qyx8EACcxVd6dB7RD3rLTKCyNs3oJ0bKfkNHqhKk7f222TOzmX3pdJBR3eqaMLan005OSyzLXOZgyTh561jMUCHv4qSgIxGLJa9FWmp2o1jM7G1NFW+V6waobg63mz9DxrvfQylS5zhm04Nvwwfw8Kf2+C1MGz92At+kt7CXHHG9eJH/BBTiCRpjF8DnSHMO5cK5TinLdhIVXxYRxF9VuVxcbLdmGQ1xJ9oBD7JWY47MzZ+ja0BxLjayTu+NhzUogrX9LoWLjH6OiBiaX3kRnZxLNwUd3m4xcuBYX/KYXEFkP1sj0djlgwpXeIFguLBnilVFqomUnFm4C9Q0yVPg81OEkRFlRi+r7nzXSeVMikIeyJmhFXXShBGm8qO4M6dVnU0M1mYI/VmDPaiHvyukmVVjZvTzbp9s6ZA7jOSNLCvAVe1w6ijkidENkrY8kHFjArzIvW3dl1ybB+TvUE13kM3wS9VDeYsQSLkqQ2jWIntSMWrvvHb5DJ7SI5M/wC+0s42pw6pZHlLCAbiHBUsIU8s6LrSkzM4dcJoDttuSeEveyD9MYvIbMum8MFsinADzUg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(1800799024)(23010399003)(82310400026)(260925022911599003)(261102123227099003)(260925021911599003)(10067099003)(56012099006)(260925021311599003)(261021121427099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	VtIwBcl9TpIpYZUv0hhUuz+XuriSdIvD01u3z9m90yDep09ziYfnYM4XnuPSSG9tBlL8fEfNHT5In4vzKH9ey7dUuKL38oK7YIIcEZLzPwsiPFrQqHlndtfvch1H45DuCBPzKCydWpxtBjCkIUpFr8Xii3r0g83panvghhtxui/AzrN2BV5RSVSm4IAjPwrS5oy1TFfoX0uRTQf8Z+1EYqDxWzf8B6CBTjHqYSi25EVS3SJJ9hm/Kfe56As2b5zFwVR8CDQ41g8SpVV4xNbca3n5Azz0UJYPXXJejkInAH/ngsAjeaeH7TqqX2mWmXQz8npxRsGPxi827MWK3APoQjIf/3BBQ93jb6Zm7O4gby7wH4IAIgTR59evLPPxcisLQ7Xcq7fdTa07bXaWkBS7EQdWxd52mavhPI/Hm4S8BUOZwpHxWREcBi10lppkpGRM
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:11:42.3782
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d3c3d757-9666-43a5-dbe9-08df505447fc
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW3PEPF00001654.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7825
X-purgate-ID: tlsNG-4011c0/1796202708-587CACFC-A4F626BF/0/0
X-purgate-type: clean
X-purgate-size: 376
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 02-Dec-26 10:10, Jan Beulich wrote:
> GNTTAB_MAX_VERSION is solely the default for the maximum permitted
> version. opt_gnttab_max_version needs using in all runtime checks.
> 
> Fixes: 9244528955de ("xen/memory: Fix acquire_resource size semantics")
> Signed-off-by: Jan Beulich <jbeulich@suse.com>
Reviewed-by: Michal Orzel <michal.orzel@amd.com>

~Michal


