Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62793606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 07:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pjK4t1FZ
Received: from list by lists.xenproject.org with outflank-mailman.1509403.1702019 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYebp-0002WU-Px; Wed, 02 Dec 2026 07:18:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509403.1702019; Wed, 02 Dec 2026 07:18:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYebp-0002WM-Kr; Wed, 02 Dec 2026 07:18:33 +0000
Received: by outflank-mailman (input) for mailman id 1509403;
 Wed, 02 Dec 2026 07:18:32 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Michal.Orzel@amd.com>) id 1xYebn-0002W0-ON
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 07:18:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYebn-00Go5r-4Y
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 08:18:31 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b0fc644-8faa-0a2a0a5109dd-0a2a4508b3e8-20
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 08:18:30 +0100
Received: from [40.107.201.22]
 (helo=CH4PR04CU002.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b0fc645-f659-0a2a45080019-286bc9161e92-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 08:18:30 +0100
Received: from SJ0PR13CA0011.namprd13.prod.outlook.com (2603:10b6:a03:2c0::16)
 by DM4PR12MB6567.namprd12.prod.outlook.com (2603:10b6:8:8e::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 07:18:23 +0000
Received: from PH5PEPF0000002B.namprd04.prod.outlook.com
 (2603:10b6:a03:2c0:cafe::42) by SJ0PR13CA0011.outlook.office365.com
 (2603:10b6:a03:2c0::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.4 via Frontend Transport; Wed, 2
 Dec 2026 07:18:22 +0000
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH5PEPF0000002B.mail.protection.outlook.com (10.167.243.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 07:18:22 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 01:18:20 -0600
Received: from [192.168.31.141] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 01:18:19 -0600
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
 b=PtUYRrLW0UsBcawrX4C8RCv27DBunyoRHnDaLczcyyCQJXzW8DH50yZomNoqv/Jv4Wf9CBHmcLXi4pee2sHoNwosVYNuwzYNyv34XbxCjtIMl78qd+itMPCR5fRZN80A73QtwQwk/rm2VCW5qfy79Ds3aMYXBPeqIqMwFfiVYd4diBvB/w0KXBJIHYizxqdVKhDs1EQgGd90EBasMf097Fj3iH+xnjr17VRps44B5cWJY1+OTkV2TYuVWn0Lt2vSpRzqJX0ugtPEHHWeb8anedbSwoqS0KsYTIKVfICJJZ4iSUyyVk1VcGPz83XLt+wqKoNhx/VO4cDo7FCqOuu3rQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AtOcFizAAIAx2CQNN1felez+EmNdo12KipHZ+Z+U53c=;
 b=Bf+2ZVyh4oNzrn1VUpJIZ4I6M0pl8AVvhVXMk70uIY8ddVSvqDwFFlGgkwrDGQTsrmLsmnguwAMVrtX9cNUt/5x8Afwo/7Xq+gbIt6SucNINmAFIpxZMqT9+ijDJX6uDewkibRlyzIMaajZBLxoWAP6AyawJk0TKROYToIUzzuQYaVdxqx/IlXP4zZ31lmS7mGAqVVb/Eb3yBhntfC9EscM7xLkI2yyXRtJaXG5xHyVAvSN42+MuyJL28GP93Qnw5J53yufw2ptd/y2G7EIlmEJBbaGs/3BnBvhjBP9JtTDl19BaEULIQHHo7bPT0xXE9+gwXgSsigdL6weah+ZLLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AtOcFizAAIAx2CQNN1felez+EmNdo12KipHZ+Z+U53c=;
 b=pjK4t1FZHacuEaA4oVoOZlsvnpDBpED/z97vYDJWS43zBUE/JL0bgYtsGCeIN8lRDQMstlWhCBNOgnxyOmXUFwPKgPqnN81xaTbaWPDoevY9oUpmGmrjLnX27DmbAuS2KQO68QC7pn7hglqyCcW2iAC6t96k6tAxy0ZyUHGzsKk=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Message-ID: <32610359-fd46-4aab-ae48-69297ada5b05@amd.com>
Date: Wed, 2 Dec 2026 08:18:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: xen/arm: picking up the new vGIC GICv3 series
To: =?UTF-8?Q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>,
	<mykyta_poturai@epam.com>, <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, Volodymyr
 Babchuk <Volodymyr_Babchuk@epam.com>
References: <CAJ9nuZQAohsJ==XNHQFMFUOHxg7Hv-m35M2e-idEiU0asvcMtQ@mail.gmail.com>
From: "Orzel, Michal" <michal.orzel@amd.com>
Content-Language: en-US
In-Reply-To: <CAJ9nuZQAohsJ==XNHQFMFUOHxg7Hv-m35M2e-idEiU0asvcMtQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF0000002B:EE_|DM4PR12MB6567:EE_
X-MS-Office365-Filtering-Correlation-Id: a6c0c96a-58a1-48de-db61-08df50447314
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|36860700016|23010399003|82310400026|22082099003|10067099003|56012099006|261028144727099003|261026121527099003|261022105027099003|261026140227099003|261009223027099003|11063799006|18002099003|13003099007;
X-Microsoft-Antispam-Message-Info:
	hEqK52RwBHjBJ0AKZQJmpcq2C977s3O2KbKGMphRhDOLVdl4b/BA0KXwc8cfDyvZ5FoaYfD0YrAXCGvDB+gWx87aSTMe/R4jrF+2xTdkModleJHKa16Ks5jKUQ4jJnP0okiNRuE0oyzVBuxKS3KL0M4sFgTB+yorQzZNHTKhf6+Y92K3F8SK7KdSLyakLCjReY4kE91VWX1l4+mUJWh3ka0R+PyskyBPDgjXnK8uPTKtZz0S0o1QNrPZbUxBQwbxzh1Og4fEQiFBdgSSsvYRixSokZ9+F7KDhZXw0llX17kQ9n+c71UGEzi9mmr+GTVQyqEMqSJdr7UpoJhI/GSmkhd0U3vuJpqeQXNtP4y7GkCqKaUSHSxfcmY8ApCJuOyvI+j8DXd6782XI5dSSXEIbdCSHcdxfzYq4PJEuiVCISR/CktvkfOSDlEwfsx2rPlG+8f1cAwb3nfTirN2dKR6fJiPDpukcyU73f8qEeanAWAb2PZ+fGhBGVsWEeVM0Cb0IyqQA/H3IM2ek5lnP94vxj7L/uFRysxBHrN+k0X4ViwpTG+G+4bJZYCnadw8zPEHA/NzdSpE6iOA2r4vhaVCbVhwqUcMOjuFp2YOFOUuAjt7jbP87xDdbcF6AcQKzBNvhl3f6gzz5agc8pQeMtR77QVL5IbQHOnLSuyC7DtMMT4=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(376014)(36860700016)(23010399003)(82310400026)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261009223027099003)(11063799006)(18002099003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	xxT5uWl2Wqj13HYCldX4sShn/oLmKohjW4bLFB+OgDA/Q00adjSzQosIKzFCe23X+fe73uQ2C3JZ2ZX0O+BL6PqiyDTQhXhFW/GlLfXKd4uAgDi2lL8g5+5epxm0Ra62s0QD9xEaPeQo8guX0UW500PwQ6oQ5OwuD0lpR+nlrM3WD9JDagQA11rSFLnxam2l41vYcNYIxPNZWqKpdMt+tDOewtDjRy1yEpEL5hx8qOIwZNoAa7L/Sz84K0Cl21ompGhijSZmG5LN0lmLAP8bcWaly4k/2pMmEzb77ww5nFXFtISmvJ6ZjvMV1HJhURilcxj3+9sREGJZtaHk1I3jZJLMtS60T8BBk4tBpTz6kNB+R3itfa5ftIbD1zBp9AzpVQAm/j9Yf6As1ZvxvBaqC+HNfbpq+vr4jAa/8I5u4bILb1xxovl4d7MkwlycRNmD
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 07:18:22.7928
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a6c0c96a-58a1-48de-db61-08df50447314
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH5PEPF0000002B.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6567
X-purgate-ID: tlsNG-c1860d/1796195910-CF35D87B-4C02FFA6/0/0
X-purgate-type: clean
X-purgate-size: 1090
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 02-Dec-26 00:52, Gabriel Quintáns Souto wrote:
> Hi all,
> 
> The new vGIC only supports GICv2 for now. Mykyta sent a series in 2023
> adding GICv3 support to it [1]. I rebased it on the current staging,
> and with NEW_VGIC and GICv3 it builds and boots dom0 on QEMU.
> 
> Mykyta, are you still working on it? If not, would you mind if I pick
> it up?
> 
> If it makes sense to continue it now, I'd split it into smaller series
> and address the v1 comments. Longer term, I'd like to keep working on
> the new vGIC until it can replace the current one.
It's great that you want to help. One thing to pay attention to was that if I
remember correctly we were concerned about the performance of the new vs old
vGIC. Unfortunately I lost the maintainers conversation (Julien, Stefano,
Bertrand?) but I remember doing the IRQ latency measurements on old vs new vGIC
(both v2 and v3) and the latency was much higher in the latter case.

~Michal

> 
> [1] https://lists.xenproject.org/archives/html/xen-devel/2023-11/msg00670.html
> 
> Best Regards,
> Gabriel


