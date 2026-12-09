Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6282606A31D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 06:32:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Qh8UnLX6
Received: from list by lists.xenproject.org with outflank-mailman.1518954.1707488 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbBE3-0005xs-TE; Wed, 09 Dec 2026 06:32:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518954.1707488; Wed, 09 Dec 2026 06:32:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbBE3-0005xl-Qe; Wed, 09 Dec 2026 06:32:27 +0000
Received: by outflank-mailman (input) for mailman id 1518954;
 Wed, 09 Dec 2026 06:32:26 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Michal.Orzel@amd.com>) id 1xbBE1-0005xP-QZ
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 06:32:26 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbBE0-00DJbz-Oz
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 07:32:24 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b18f5f4-bab6-0a2a0a5309dd-0a2a450c9ec2-8
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 07:32:24 +0100
Received: from [52.101.61.36]
 (helo=DM1PR04CU001.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b18f5f7-f479-0a2a450c0019-34653d2457b9-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 07:32:24 +0100
Received: from DS7P220CA0093.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:25a::17) by
 CH3PR12MB9078.namprd12.prod.outlook.com (2603:10b6:610:196::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 9 Dec
 2026 06:32:19 +0000
Received: from DM3PEPF000265AE.namprd02.prod.outlook.com
 (2603:10b6:8:25a:cafe::8e) by DS7P220CA0093.outlook.office365.com
 (2603:10b6:8:25a::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 06:32:19 +0000
Received: from satlexmb08.amd.com (165.204.84.17) by
 DM3PEPF000265AE.mail.protection.outlook.com (10.167.23.37) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 06:32:19 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 00:32:19 -0600
Received: from [192.168.31.141] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 00:32:17 -0600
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
 b=Lehf1bdI2cVw9PSyZY204T7dTdWl66GPIslN6DEfLRCzOJQZsx53bwprEnlx1Tv2Szuz+jT5KCPnGYF68b8trCMzyt+dO6qQMKFDD4DxXFL9oWmsjSM7dAdgKCxkbyE+pfgp16VWalyXNOGmj9dS0KnK3x1rV54qtEsJxsxvF2PGKs+FutmN6C+Z4w/n+JAt8DSOxdVJZgIuWkBnU4LmBVvd7mgzyTseT0+JT9X52jzWSZFu2PxZUkOsgftigkSjlK9TV3wJb3E/eQsi1d2QaCYHU9BXQrEox9E6BTIlBpPD8smRZSQzyT/Ozx7KhqeLguGhasSZZYVmaV4q4kuOPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iKnqPmJC6NW9egTTy49x82E88kvFgX0U0nbmWPKIFAQ=;
 b=ALugvgfGVUiKKuChkgZwsW26QYPuIal+1x+EUm6bpMpkDFDJDfGbSSDwSbUGeNoJBzhZayQzkCcPUkVacq0+fzbAWoT34J403oqQ4tb6ejk5HgKZKD/VU3hxDBi7PLg1gqC6OqqQV4AL8AuH1sIwxedF5VMDlK/4b5OL+nQSxgO4Lxe1keD/jdS2AzmrW+3HK6Ead90XXsbt3lDsoz1iH3Grxif85sgRN9RrxTC/NvaahA4hPReHjVuTsK1qAgZ129gzI9JlfRaF4HeZjGHjFWzvLHtqLkGTDQXW3/G4HJeDoKUeKLgk/g0DKYWI9eQOawNJ/kPQTnr3v5ISKpfBcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=oss.nxp.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iKnqPmJC6NW9egTTy49x82E88kvFgX0U0nbmWPKIFAQ=;
 b=Qh8UnLX6JYdOtz6+dWBuOcLOGe8d6fX+N18FbJbsZA0t1AxrW7ACx9UmKULZAzCXyl7ZU3oNa6C+OC4srPcCd8fkkZ9NYvT2VkrkUnTAbuhfBOrsIRHvIgZ4yeCoJoyAKH9Vyh1GddAyQLWG+WhtSOqKKn3JD7DFJcG55FYgZ20=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Message-ID: <e71d505d-61d6-4d78-8389-a4ced0b47a7f@amd.com>
Date: Wed, 9 Dec 2026 07:32:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] xen/arm: fix spurious SMT warning on CPUs with MT=1
 encoding convention
To: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>, <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, Volodymyr
 Babchuk <Volodymyr_Babchuk@epam.com>, Peng Fan <peng.fan@nxp.com>
References: <20261209-a55-mt-v2-1-8f120111e81e@nxp.com>
From: "Orzel, Michal" <michal.orzel@amd.com>
Content-Language: en-US
In-Reply-To: <20261209-a55-mt-v2-1-8f120111e81e@nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265AE:EE_|CH3PR12MB9078:EE_
X-MS-Office365-Filtering-Correlation-Id: 9000662c-8b7b-49c0-47d3-08df55be2ce5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|1800799024|36860700016|23010399003|11063799006|6133799003|18002099003|22082099003|10067099003|261102123227099003|261021123027099003|261021121427099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	/CkxH1remnGBBO8O4+QQjqeVk5gn+WO2nH1aMnDbR+sFRoHFvlSdQihVzp5ldVAJLIZWaEoT2jvPhH56fZKS7aNZ/mwnWRj5MIpqmZyb7oGvfyvXIGcGZjO5tdMKV2gIwYW3YNFkkrIRXbK8mes/0iRypa6OarHyzxcBDR34Xixd8FgXw86C7TCQuQCEIjYYi9VYIrbUi2GWd95JyMPTi3f0CBaFsWXRTyl2VeaXwzyi963QIe4dcOlbCy/D5+PvFwjvvx1yKKF5EUlUUK4Xk8SqnHZhftOEd+YJWX5RT4ZR9SVP6cSjYuD+XO5LLFNcElUx8Mj/aITxutcEQyt7VxsAU3Fu5FZMttbTSqHIYcTE9nmW5phavYelUNepGor80ZvpU39pY8K1KxUw6MyplqwC/jtnG/0IlNUAlsFGqJ4EY9Ucs4Sd2lY68Z37kDjQh+9s1F3j+Gz/icSU/w6YSDGXOXKljnfoo2xm2XOVXeJGLzY1Yho3iq+PR6FUQBhakUpfQAtilRNlQa43RnLVuiaRepZ3M1tHGo3uhGy+GLEd4zqobqbOxqcdR0EqEudK2F3S+vwIFT7xj6+/LMUTDvB3CfvEhGf9ja4WnWI5e2Qi2hsjU7SqwzW7pwD9WpQYhtjiPOON/EhcwJIbdaJlRmxfRCO3PhuSAhJuNnShFURwrqOZPvdAMkbxh76V3icXnZm7srrAkcoKw9wAv+xJYA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(1800799024)(36860700016)(23010399003)(11063799006)(6133799003)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021123027099003)(261021121427099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	imcE5XJyvGjHdHjY4vFK5kN978eMtmGbbJw+Ca68d9zLGz8Fgs2u+K0wIl0P1QihUXur23uyiYLQBz6GJEfoWep9bxjkQGBpqQp9bQrdZJxOxWeduhHO6D/Jn94BZ2ujO3IsClFpSkTe4D6AaGzD1OrBQ97EKrcjH815u6YANP5cCqmCBbU+WjNpGK4BmaTmmFO4KYlWpnX/0YZW0NLRzj26ly0g9fYRjpDOHP24UVXicPJtutLS+MstQqzIV1vWIBgFJSr8gGcGfa+QVvbflEMaGSh2X2ThQk7PA80ctMUKAcdW4YyJSYtyeMxOeex1CnCIGzKY1UUxEK2gT5Bw2Pj9NYMrafb0ltrK38KE6U/j1QnIvu+Dga5EkQC0jmlOgNHWqjgD/ChOwmu/+Ky5M/ifsdQzyLRez6hzLHaTg1fDO23UOQ8vpMhG4IJ8BoOv
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 06:32:19.4865
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9000662c-8b7b-49c0-47d3-08df55be2ce5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265AE.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9078
X-purgate-ID: tlsNG-d25034/1796797944-02EDAA5B-17A01DC5/0/0
X-purgate-type: clean
X-purgate-size: 949
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 09-Dec-26 03:53, Peng Fan (OSS) wrote:
> From: Peng Fan <peng.fan@nxp.com>
> 
> Some ARM processors, such as Cortex-A55, set MPIDR.MT=1 as a topology
> encoding convention to indicate that Aff0 represents thread IDs, without
> actually implementing multithreading (SMT). This caused Xen to
> unconditionally emit a security warning and incur a 3-second boot delay
> via warning_print() on all such platforms.
> 
> Fix the detection by also verifying that at least one CPU has a non-zero
> Aff0 affinity level in its cpu_logical_map entry. A non-zero Aff0 is the
> only reliable indication that multiple threads share a physical core.
> Platforms like Cortex-A55 where all CPUs have Aff0=0 will no longer
> trigger the warning.
> 
> Reviewed-by: Michal Orzel <michal.orzel@amd.com>
NIT: Tags should be placed in a chronological order.
I'll commit the patch shortly.

~Michal

> Signed-off-by: Peng Fan <peng.fan@nxp.com>

