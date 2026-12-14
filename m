Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C835F606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 12:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4aEfNG8J
Received: from list by lists.xenproject.org with outflank-mailman.1529949.1712732 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd4uV-0000Iv-Kv; Mon, 14 Dec 2026 12:12:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529949.1712732; Mon, 14 Dec 2026 12:12:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd4uV-0000Io-Hu; Mon, 14 Dec 2026 12:12:07 +0000
Received: by outflank-mailman (input) for mailman id 1529949;
 Mon, 14 Dec 2026 12:12:06 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Michal.Orzel@amd.com>) id 1xd4uU-0000Hm-Bv
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 12:12:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd4uT-006mWZ-Ov
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 13:12:05 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b1fdd09-e002-0a2a0a5209dd-0a2a450bb80a-34
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 13:12:05 +0100
Received: from [40.93.194.42]
 (helo=SN4PR0501CU005.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b1fdd13-b7e8-0a2a450b0019-285dc22ada58-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 13:12:05 +0100
Received: from PH7P220CA0140.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:327::17)
 by IA1PR12MB8335.namprd12.prod.outlook.com (2603:10b6:208:3fa::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Mon, 14 Dec
 2026 12:12:01 +0000
Received: from PH3PEPF00059617.namprd05.prod.outlook.com
 (2603:10b6:510:327:cafe::a5) by PH7P220CA0140.outlook.office365.com
 (2603:10b6:510:327::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 12:12:00 +0000
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH3PEPF00059617.mail.protection.outlook.com (10.167.243.21) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 12:12:00 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 06:11:59 -0600
Received: from [192.168.31.141] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 06:11:58 -0600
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
 b=EdksuCElpDbZctVIA1UahbRXFArDk8O4/6Ml0HQPBggKZbuH6L+dy6z0aiDbrpryof8rKywXxMZ0LovZFNhaD83s9Q/yReMnGowcqjZ54Q7BioqSaYnDzGhPhDEvmw4Brc1ryjug1Hl6aWIgduNeWg6ZzrGPEHoC4DTjug0KK9rQWAYhwq+uJo8J7Q66eqE7Rk/xTJcnIP+CnKc8VrxCfdZ+MUbu8kHhrw9yccBdwmOLa+HDu7QvM932VN7JqV+XDPeZYpEoXiY38ehpmqRjy0zAK2r7vAZQ757H8INYyY2u7KL9gRirPDI6fxLDg3geHouZC+rfjMB3Qvs6M107ZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iubfEzcXR+J1rR69PBqmnt1CRbZ/1Irw9qrtA9QZLDc=;
 b=GS3TMxsBKpRplWYnCsdRNwFH64pifOpCyxBHMB4Oyi02QJc6/chytkuu0qOnefUlJgobkljeTuMMr98nhJWg7rDoOlzhzE0vbHTeti+D/mxdGrXr0lS2HCP7c9ySPBYC+fTEStDt+UgmPv1zX0Mg7yGdaBeCCKeWz7WJHDOlkQjd2jwWrr4UrMg5J76RzFJ2q51O8UfOnjsJemoD+Hhk9/rGl1bLH52LcpPIq//sVCz5FOt9EahFn+XLZX3CE3LM0SFqtUOVQ0i5F5zakTLCKfBHfRuweIYKs+7Q8mOgCh4JS8RyATr5WpsqZbDdTCC53AqbPDy336bAHA/+JSvJ5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=epam.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iubfEzcXR+J1rR69PBqmnt1CRbZ/1Irw9qrtA9QZLDc=;
 b=4aEfNG8JESjpLKxad6z+nJZT9pweW5RUeE5TvqDNtM8Ue6YngUexeKzhvblHrkCkmYLA12RY9hOK7nhwsPEJwjNdtD80ujATYCC3wvs2e0T+ovdDwSPmihGFjv5fADyS3PCvr9N/+SBML4Ugz8XyaRqsVmKCgPHjn6k/a6Mdbgs=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Message-ID: <533311a1-61cb-49de-a54d-3546e6af2068@amd.com>
Date: Mon, 14 Dec 2026 13:11:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] arm/pci: Return -ENODEV instead of NULL from
 pci_host_common_probe()
To: Oleksandr Tyshchenko <Oleksandr_Tyshchenko@epam.com>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, Volodymyr
 Babchuk <Volodymyr_Babchuk@epam.com>
References: <20261214091715.2026622-1-oleksandr_tyshchenko@epam.com>
 <20261214091715.2026622-3-oleksandr_tyshchenko@epam.com>
From: "Orzel, Michal" <michal.orzel@amd.com>
Content-Language: en-US
In-Reply-To: <20261214091715.2026622-3-oleksandr_tyshchenko@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH3PEPF00059617:EE_|IA1PR12MB8335:EE_
X-MS-Office365-Filtering-Correlation-Id: 342d3f63-21e1-4676-b041-08df59db7514
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|36860700016|376014|82310400026|22082099003|18002099003|10067099003|56012099006|261028144727099003|261022105027099003|261026140227099003|261026121527099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	UzLpMwazDgHWlhMbVAoo67ryf8hV31lwPaMIvO3jjGYJOEgY+u7UsFNwy5EpZPmUgZOp6yNzSzc+wi7AqwsYKx7qPjISRLdPmctBHdEEOyN5ePzGoKr4bDE2R9ovkwyN7ZUDEeFz8hPrjpbTUNelY+sl3OfMr5nnToDmc4BxQdLQjrNmZFl8Hs7QiXybZTOoJNAhPYzr5LUrTAKLxRt7OpgGvM2TwnghK2aVRcoC6F6BvUGknz5hEzm0vT9l1Ptt02RmMBg3ZNAh9pp4xehvm6KofYSvSPlqSTZ7cmBPn60m6BF2g+8+E2ueTic4UfNA3BRH7h8RXUwvYmjSN3AYkcQ0RglfM3uBP05Khrru3cTXsYjtp9bkqvKo1DeJtdYGOdOk7vzkWYeSAZ5KoPFNR+XmpybLM8WZ2WYfP1GvpvQmQVEwkTKagqTVN1lS+sHb2GXm1R5u62EIm0i8hbVVFJsNpz5WPcFkcOmG1ETYphmesPbRRzsvtJi30ioErqkHHN/cbpwSgM8mINPsisR1R8AmTt3Eh1i+42inXLPeuMk9Epgdp+8Z1sCDf+zz0Uw+jCNRbDXo/337eHAs7kpYwLL7bvdSvbZgvLJnwtWOeCm63h1vNLqZ3upN2Zv7phAonK7PTgs+eyxM3MjU3paXAwSF35BUHQPGSPmk5yuYsT3wn/VcHIPMLKiIwzVmak2CHiLZrjNQtReJc535O5xYGg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(36860700016)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	pN06/9VU2dAu3Y9UW68MPlF9GCpfVb/WnZHDrMiKGKxFD/Jeq0KYgl/ya5GCUlASkQPQ+xoo4aMafQ1iSJojS+UKJeqTAucKEXJvi9T5+wOtUxBGB8O249uS+F+H05pcft43tRdKkANy5Qs2Z2h6zC1Hg8HCblYzvxmfg9CGrDd9TsaOhbpUMoPfi+nl/g0bg/EKPMi+8FF1P/3hRVcoppUra1EqZv5sEJQhPOxFYpPG7jtvgo6/Hu3A0i0OpvFicnR6x6TLph+szGtgzFLleB+IgnLe1b3jN2hujj5Q+k5Y4CEY1jkK3yqYZfPBeYRgnz7LVataby+3a+mKNNP/6kErKTm8Y4ZSvUbtn4T0DiB1hlAtfyhnBF83uJg7xxzryEwTwWGbDxYC5sGP38aZykacwdEmGZYsM1fpPvEHcj/fRhWIcA1LSZIh+LpGYQ/L
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:12:00.5773
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 342d3f63-21e1-4676-b041-08df59db7514
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH3PEPF00059617.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8335
X-purgate-ID: tlsNG-42698a/1797250325-18ECE9EA-818691CC/0/0
X-purgate-type: clean
X-purgate-size: 696
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 14-Dec-26 10:17, Oleksandr Tyshchenko wrote:
> pci_host_common_probe() returns NULL for a node assigned to passthrough,
> while every other failure is an ERR_PTR(). Callers that check only
> IS_ERR(), such as dw_pcie_host_probe(), would dereference NULL. This is
> not reachable today, as device_init() filters such nodes out first.
> 
> Return ERR_PTR(-ENODEV), as device_init() does for passthrough nodes.
> This also makes pci_host_generic_probe() and the ZynqMP probe return
> -ENODEV, not 0, for such a node; dt_pci_init() ignores both.
> 
> Signed-off-by: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>
Reviewed-by: Michal Orzel <michal.orzel@amd.com>

~Michal


