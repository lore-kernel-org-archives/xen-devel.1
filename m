Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD84606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:02:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=j+MQUYwO
Received: from list by lists.xenproject.org with outflank-mailman.1523344.1710148 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbue0-0004Hb-3q; Fri, 11 Dec 2026 07:02:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523344.1710148; Fri, 11 Dec 2026 07:02:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbudz-0004HQ-U3; Fri, 11 Dec 2026 07:02:15 +0000
Received: by outflank-mailman (input) for mailman id 1523344;
 Fri, 11 Dec 2026 07:02:15 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Michal.Orzel@amd.com>) id 1xbudz-0004HK-3P
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 07:02:15 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbudy-00816X-5F
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 08:02:14 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b1b9ff2-8faa-0a2a0a5109dd-0a2a450997d6-10
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 08:02:13 +0100
Received: from [40.107.201.7]
 (helo=CH4PR04CU002.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b1b9ff4-be1a-0a2a45090019-286bc9079d1b-4
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 08:02:13 +0100
Received: from PH7P223CA0003.NAMP223.PROD.OUTLOOK.COM (2603:10b6:510:338::34)
 by DS0PR12MB9345.namprd12.prod.outlook.com (2603:10b6:8:1a9::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 07:02:07 +0000
Received: from PH1PEPF00062F23.namprd02.prod.outlook.com
 (2603:10b6:510:338:cafe::41) by PH7P223CA0003.outlook.office365.com
 (2603:10b6:510:338::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 07:02:06 +0000
Received: from satlexmb08.amd.com (165.204.84.17) by
 PH1PEPF00062F23.mail.protection.outlook.com (10.167.243.52) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 07:02:06 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 01:01:59 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 01:01:22 -0600
Received: from [192.168.31.141] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 11 Dec 2026 01:01:18 -0600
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
 b=g7Sjyai199KHNCETpbf9rEaanm8QxqFYYOcur6ogNwak1DOqBFzQDcJgEO9CIh5JBk3x2vOYgEYsB20SFHjw9P+4+qsd1YrE/6K+lBZZ2gaEUjxk4iYRjaZ592vihTidjwcl//cygGGfMOKnPQX+b9c9RwycQ2kmHZiux5C5dMW7GKlqnePoSwAyLOyFR1pm7S1DboENCpHMo2iTDlw33jYlQG0sqOuvfFJMCsmy8lBWOgd4tMLtrayoSqaVj+bVfSH5ObTXEBUpt07DvZoV3MxoHEm464WJncgg1FSETWjzKFBZMpiBm20eQh9T3wiXW1M/pb6pd+2n8xzjGrl7ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IErOv+/Cv2JTfs/AuuZKSHo9rASYkBqud8cdWfvKSeg=;
 b=MDnxaSBEVDWsJhHyJlo3M0qvjCSENuJ6DVjqTCwV7/u4vnDuLLyJPV17zrTfu7aLCesBrMBtyPjim0BpUjdr+wZggYA37Uc/1PG8066TYO+e+CWP2H4p/I4HXhtzzs7Q7WJ5XhQyaH3m7Kr59BZS17JfVoP/ZYIIHy/IRPiw4C9eZ8eOZYQFwb21Y+Mt1myxLSAn+79s6nCI8UZj0zh51n1eSPDjDxPOrXDIepXbQBs8fSvtFFOWvm1et8wPzuEA0I2qpjNlQqga3+AZAYVi+h6sF3+LUzHrYGtaZc9zDt+klr8T+NxwzpcOhehKfVxcTn95U0uDR0C5pgsH+wkN2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=epam.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IErOv+/Cv2JTfs/AuuZKSHo9rASYkBqud8cdWfvKSeg=;
 b=j+MQUYwOAPrFith59ZHAckQyP7nJR2j0N2z9sZVXLVXAD8jPeJtDh6s/KTcJbtWXIcvNd9ZamTOCqhCZFhlTavc6TJ+aCpMSwX3z3E4Cp0JubRL2B9k0suXxgV0q5u0VSUnKOLkneMSdTcZPSK+VHX14Cp7xuXuzom/3BDxmQ9o=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Message-ID: <cf6c8c83-51ae-4cf4-8790-a9f77a2b0a6b@amd.com>
Date: Fri, 11 Dec 2026 08:01:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/arm: gic-v3: use the LPI index for the allocation
 hint
To: Mykola Kvach <Mykola_Kvach@epam.com>, "xen-devel@lists.xenproject.org"
	<xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "Volodymyr
 Babchuk" <Volodymyr_Babchuk@epam.com>
References: <20261210172019.221332-1-mykola_kvach@epam.com>
From: "Orzel, Michal" <michal.orzel@amd.com>
Content-Language: en-US
In-Reply-To: <20261210172019.221332-1-mykola_kvach@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F23:EE_|DS0PR12MB9345:EE_
X-MS-Office365-Filtering-Correlation-Id: 1bc4bf2e-ff70-48db-659f-08df5754ab00
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|36860700016|23010399003|376014|11063799006|22082099003|18002099003|261102123227099003|56012099006|261022075727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	yKIYYeiQtwB2n97b806+G/eQOKqBeBl9pXaoY1Xw0WD2rnMxUvUHMz4fd7dS6QZpG6OKzn3wvC0fWa8bQPOvPuhadJ4HjSA8gFxogbZthO7B/TRSU2HCaabGU9RWlIB4ovF9F/bnhb8KxPiP+5IKX3e4GE1ITKiYKe3zo6ghjltM+YnNMJOSIlnbT12j6llAnE/0sUL+AxjMFS1rg4TsFyEyuhvfwC9D3PXp+7AlO1TQ23zSTzQRd1Q3gERgfGNiaAz0Ap4sWz9qm2IM/cLZJ3ZnenG6W163QL5PpICFxM+XBeWp4CE1JP1p8nMCTdBbbSRBIFs5WzKdDfRtGd/zArPlfCWdkrO7dK32NkrEglq2WmIYxaET1wbwsEQkSFP3vG/HV2hqJWicX3auOsR9OatqHGinO7SV509hpc+M7yXgr4rluJvsQLzOO3omBHzVHWhlDz5XrXh9tBbhSdZVUkVNJyfZwFl17kw7lbTI233UG9UzSEnDNN+/6rpVuCtrsRJoQGCUf5I8PnnWgYmtEunBhr8kBqeawRrrIQ6K2qkplc+u/f4f2aG6q3Taupbov3JKcZQuUAXcIuNb3t7MyNMOoXGyijubCTuFQ44bw32QzFM9w4Yv0hyokISo67KenXotqh+W5HTRtKvR+H5vcVNordl0kxfLZb8qlUpLSa5BhidiNZvR0mWSZVepwiKOOoFYC9rFbaQwE/TCHeRHXA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(36860700016)(23010399003)(376014)(11063799006)(22082099003)(18002099003)(261102123227099003)(56012099006)(261022075727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ktieaqpNC9h1L+6bxHRRT2VEmybJh5Nd2EZiJzsiIo9nRqKQf226NbajJwuQ+5Dk/w/Dfki8aVRm9r6ot5hj490EHKGq2V+piMgO3EUu0hxlaK/MjB7sZZlCTVH6D4S1fqHJ2vwc0q98KHji64ZrbUBx+scmN0cDAC8X7PoPz9AwZN+rJ3jxhAbXMiShhdUZdZD4VZMszH2O5jvjgL9aBgxf84lUxN9eJcqLumAU2BOkfe4QPjI4LnQD6slnvwx9vWU16Y1yQnSi8x3jyc5N/ihJgob7ebDBgMpOJQoWOekR+JkgeuqDmJ3RVAIIMKF4R2zZqW/Yzgg+yiHKAPaPIaDKZgzZFj5DrdCnzWMjctlIQH1sBcfKxLq9SmWH6OrqXrbxM1VLHm7D+DyvC9Dko558Hygxe9dLY2u9WWvuRE7Uqor2m2tKuWKe0zbF4kWQ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 07:02:06.6601
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1bc4bf2e-ff70-48db-659f-08df5754ab00
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH1PEPF00062F23.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB9345
X-purgate-ID: tlsNG-bad1c0/1796972533-FD06B034-6EDC4A6A/0/0
X-purgate-type: clean
X-purgate-size: 538
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 10-Dec-26 18:20, Mykola Kvach wrote:
> The host allocator searches a table indexed from zero. The free path
> compares its hint with an architectural INTID, which includes LPI_OFFSET.
> This can skip the freed block until the allocator scans from the start.
> 
> Convert the first INTID back into a table index when updating the hint.
> 
> Fixes: dcb6cb263689 ("ARM: GICv3 ITS: introduce host LPI array")
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
Reviewed-by: Michal Orzel <michal.orzel@amd.com>

~Michal


