Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66EC6606A33C
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:15:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=r+fkJOd/
Received: from list by lists.xenproject.org with outflank-mailman.1509562.1702180 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYfUg-000409-Fy; Wed, 02 Dec 2026 08:15:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509562.1702180; Wed, 02 Dec 2026 08:15:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYfUg-000402-DD; Wed, 02 Dec 2026 08:15:14 +0000
Received: by outflank-mailman (input) for mailman id 1509562;
 Wed, 02 Dec 2026 08:15:12 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Michal.Orzel@amd.com>) id 1xYfUe-0003zi-Hy
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 08:15:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYfUd-00BiuC-Tv
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 09:15:11 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b0fd385-8faa-0a2a0a5109dd-0a2a4508e9a0-38
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 09:15:11 +0100
Received: from [40.107.201.1]
 (helo=CH4PR04CU002.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b0fd38e-f659-0a2a45080019-286bc901db99-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 09:15:11 +0100
Received: from CH2PR16CA0019.namprd16.prod.outlook.com (2603:10b6:610:50::29)
 by DS0PR12MB999106.namprd12.prod.outlook.com (2603:10b6:8:301::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 08:15:08 +0000
Received: from DS2PEPF00007109.namprd05.prod.outlook.com
 (2603:10b6:610:50:cafe::1a) by CH2PR16CA0019.outlook.office365.com
 (2603:10b6:610:50::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 08:15:07 +0000
Received: from satlexmb07.amd.com (165.204.84.17) by
 DS2PEPF00007109.mail.protection.outlook.com (10.167.23.72) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 08:15:07 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 02:15:04 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 02:15:04 -0600
Received: from [192.168.31.141] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 02:15:03 -0600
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
 b=qI6pp+8Nprkl9cJxeZrPTETuo1HenYv8GnOt2ZRztr7j5MTZqr6WANRhzMCGVxVu7CuovKSWw9lCfdSMnbsRG8NOs+IAVC9X4h+lw6dx7LVi/XDN1WxW2htewzEAmenHTnMLxe9bhOcRQYrR2LNB9zUNiQ7TNUVRlgU1PjtQJj178weeVk/7aijKgJUOMVz6ekrt/wiKtmK31SudZuVp0GCRl5EmaBI9hJiMXCR+ZWOH8iZRpKQ2GRuZVRttujzEaA9U6zxyHq929xvSWVE+4elPja+kXrYmcFq4ZMvTAvAAW3F/ZmbHW+Cbot1riEzICnA3q/MBBoYIpfTDomK80A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x/8Twl4zzAEvrHSkexyyDXXd8qUJnCkPrLdMhZNkUOs=;
 b=Ot3ITXxNYa5iXr7ggMA8f4y18/49U+fvK9uGgVr4cJSBR9NOShMhdzv3oi2F4li+XlC2wBlI3ucn1DQ0FD6mWu9HcoDQ7caYPoeVvPCSOZpP4WtyIU0kk/jDImRbQj9QI96oo/2gGW6+gj4N+hKHgyNKbWp9OrCKU+3PxJIwcxR+40a1i0qAomCiojLNyNhsBnN1RIfud/m5Ghye10NBHnCoxphA8xaXEVUd5Qno/72IzCUAw0SvsBnm1umun9C/cjQxW7iEyA2q91L9ucBZUs8S3IZz4r4m/CkZlI73DEbWi5hVibSaEyb3Gl5GhclPA8Wl9jEnPf5iNnYn9UkmCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=valinux.co.jp smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x/8Twl4zzAEvrHSkexyyDXXd8qUJnCkPrLdMhZNkUOs=;
 b=r+fkJOd/hxHoMsXr6tnDIk+F6pl+uFLIvhF2t989VORC44pm4wgWAoyPBsrfDiGmERXT+MowoOwvnoK9gmSmQPzEmWCfhvx3H/Ep+WKjn8gczQJKZTsLApJvau2hSm/iRf5NKaOTXOn+5BhlBBqTnVTfw31X8Y2ouOrGGqnL8BQ=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Message-ID: <8510510b-dc73-410d-aa8b-7ba21a29c19b@amd.com>
Date: Wed, 2 Dec 2026 09:14:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/acpi: Do not pass ACPI PPTT to Dom0
To: Hirokazu Takahashi <taka@valinux.co.jp>, <xen-devel@lists.xenproject.org>
CC: <jbeulich@suse.com>, Stefano Stabellini <sstabellini@kernel.org>, "Julien
 Grall" <julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
References: <20261202071334.160204-1-taka@valinux.co.jp>
From: "Orzel, Michal" <michal.orzel@amd.com>
Content-Language: en-US
In-Reply-To: <20261202071334.160204-1-taka@valinux.co.jp>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00007109:EE_|DS0PR12MB999106:EE_
X-MS-Office365-Filtering-Correlation-Id: 65eeb15d-a0b9-417d-47f2-08df504c6075
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261028144727099003|261021121427099003|261102123227099003|11063799006|56012099006|10067099003|261009223027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	8QibvqqbV1MitLBmx3XaCMBLeOzV6dAWCheyZ5DkKsnIu7TH3X4J6VcGGaPClvH466pWB3xmqVrZJxg8lUDF+MEwfvGgOtYSQlCa37PdX4TrsARSjaPNCEE7VIEtn4+g320xHk6T2bgYlmJ7rxWhIghgqbfSZz/2HJpV5r5Y8NfqqaSKdbHt2SOKdltquITXusH4mxjd3dhev5uz9e4QGgCVoLdPzP5ckzv6HzTPtQ6o4hTKEDju7awVrobnCOZGDt7lyQo67UjDSMst2EN7YGjUsvVZfONQRaKJNeCl5rYsHuOWa5VYGaD1CNyIwDbs+a3CFMmUtHZ9zIWIpKlP/JW5GeZ6+dJfZZy93GcdPrgZHGq//ZZkYAsPyKa65bQabPBP+t8E/LwX+GPJ9Zldu1JgjZF8JIAFNyHLWL7Erzf7LuRcylNOiSYzBnphJa78MjfS6+52gw1NVBTxoBtn/k4K+vteN8DVJPYdCWxJWVGK4e7CA7eRfbB6IV6J515kNu2gvC4AVHUVqkT1OfARtJAaTk3dreSzMdD5kBLQfyKffZSyXewbt8ZnyHUFwfCmUjptX1cJIMpASoNWjvAepnIkn9X7NMSgiETlovQudmEtxkkn4JdyKHw1UQn1pKFh0yXi2xHCAKzmoUiyABZX0EYNZt7EbcKPC/RifKKY1hnYCWy5z/JLoLKJI+0v6bz0DiR4Wy1G56/WMMzl/kXZBQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261028144727099003)(261021121427099003)(261102123227099003)(11063799006)(56012099006)(10067099003)(261009223027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	FxtJav/2oTDII8BP4THPCjVr3kKx+nbMqt+3s1+xVY3LzfzEnATH8NrGG7In/uKz2mZt3a/RGax2RgCfDhHUpfLsYXqTncs0abUBB6XTQo8pn+KCiNIM1efrwJYB8cnBXnku5PDZKjfK8PkPSVW1ozWwu9+A9TRu92CKhn1KXQaxqeozm0ESlLZZD+9J/GJQqCdcEDQhUhjeAIrdDZvIKjkuPDqVY2wr4W3Ptm3CwhlIBJyqSSun2YXE0CX492PGn7hiw8j+mnztSvSYi9l/QV9kw7eQbSa8QnGnc7sXmO6HnIAUtx1dnqZfbk13fhPrIDypK9rBUSbDL6E6NuxNFw0TnmtA/QLm1R57PyZJknbovuFq9CF5ySvv5S/ePmcW381TEKdxDkm7/qmBwaavmPCLE9G2X0QFFplI8mSWbBwcV7KfRXKWvQMzKHZeXJV4
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:15:07.5173
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 65eeb15d-a0b9-417d-47f2-08df504c6075
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS2PEPF00007109.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB999106
X-purgate-ID: tlsNG-c1860d/1796199311-CF75B87B-A1A22DDB/0/0
X-purgate-type: clean
X-purgate-size: 902
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 02-Dec-26 08:13, Hirokazu Takahashi wrote:
> The PPTT received by Xen shows the topology of the physical CPUs,
> rather than the vCPUs used by Dom0. Leave topology-aware
> scheduling to Xen.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
> Reviewed-by: Michal Orzel <michal.orzel@amd.com>
> ---
>  xen/arch/arm/acpi/domain_build.c | 31 +++++++++++++++++++++++++++++++
>  1 file changed, 31 insertions(+)
> 
> diff --git a/xen/arch/arm/acpi/domain_build.c b/xen/arch/arm/acpi/domain_build.c
> index db16f7fa94..5aa1733e7f 100644
> --- a/xen/arch/arm/acpi/domain_build.c
> +++ b/xen/arch/arm/acpi/domain_build.c
> @@ -263,6 +263,34 @@ static void __init acpi_xsdt_modify_entry(u64 entry[],
>      }
>  }
>  
> +static bool __init acpi_xsdt_remove_entry(u64 entry[],
New code should avoid u64/u32 and such as per the CODING_STYLE. I'll fix on commit.

~Michal


