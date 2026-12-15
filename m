Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 894AC606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=A/+GTLQj
Received: from list by lists.xenproject.org with outflank-mailman.1531551.1714021 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdOMa-0005rE-0Q; Tue, 15 Dec 2026 08:58:24 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531551.1714021; Tue, 15 Dec 2026 08:58:23 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdOMZ-0005r5-T1; Tue, 15 Dec 2026 08:58:23 +0000
Received: by outflank-mailman (input) for mailman id 1531551;
 Tue, 15 Dec 2026 08:58:22 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Michal.Orzel@amd.com>) id 1xdOMY-0005oT-3A
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 08:58:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdOMX-00GKOL-Fg
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 09:58:21 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b21012b-bab6-0a2a0a5309dd-0a2a4501953a-6
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 09:58:20 +0100
Received: from [52.101.201.35]
 (helo=PH7PR06CU001.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b21012b-5bcc-0a2a45010019-3465c923c0a8-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 09:58:20 +0100
Received: from BYAPR06CA0011.namprd06.prod.outlook.com (2603:10b6:a03:14b::46)
 by SA1PR12MB9515.namprd12.prod.outlook.com (2603:10b6:806:45a::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 08:58:13 +0000
Received: from MW1PEPF00018892.namprd03.prod.outlook.com
 (2603:10b6:a03:14b:cafe::82) by BYAPR06CA0011.outlook.office365.com
 (2603:10b6:a03:14b::46) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 08:58:06 +0000
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW1PEPF00018892.mail.protection.outlook.com (10.167.249.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 08:58:05 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 02:58:05 -0600
Received: from [192.168.31.141] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 15 Dec 2026 02:58:03 -0600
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
 b=VeIqtClhogFdiB7xforYhZjy/AeIB4IXVgeQ1MihwNYOWhnzqTGmMWtL3htPnizCuHQNH4Yw3W16FIrtWFzjPgEU1M6ch4t/68jLSvX08yPAyVnKkaFsoxRTrFpmxAo00ieIMELVSI8Yyz3TtD4nu7ihb5LxuRSuaIMh88retVARfIviPTxBN73etBxsfXMeziLIzwRdJWrh/+IC/2OYMZ22iFEobtNV335pcrVXOdUtFoQTg/LWqDPf/72GRrkFsEvKcAwS3DK+KEhx0s5TWWaPfLdsCp+EGLOU3b16Y9Q5DCoc3oH0zweaLrqSaa5io3QTB2dzgrwbfmCYf9/OZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tRPBG8UseGpSHaVkspG1umuYwflhumyBm6L7R1I1laQ=;
 b=xl9WyIJPIReBi0Zj/0eZxm94dHI9OtUFj0BZ10fMMounAaKe/jLo+2gF0Dq8Lrr5CyNkpCQcCaAzFgZiKU5YP2aDOopH1RvMPpqdpNeAdPh3rTdWdngA+ktZWgi8bitCk6gxyHuWbdhPViosT1pBntVNt7HGmxM4/RQ35ggOjojbz942TYLW6cj750KVYtL3AmC82xVwHhKjzAGSPnx1Xz2jzwaBsUeTDAZAiftE02uhBqjstT2yT9aBb/qdxM1n+cMaQUfbMh38JjFJbDLlZXhdIBohe73X3LC5l2HPOTfHGExypsD5BmPr7LM1GMgXU65rZZTkXIsPgndwmyjyWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=electrifex.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tRPBG8UseGpSHaVkspG1umuYwflhumyBm6L7R1I1laQ=;
 b=A/+GTLQji2Fx9tBKB6QaI9tuFl5LY96Oq5TLDJ6bG3VJQxlmiAqpNMOQYEO0KzTS6ZjH9xbXs9o6s/FtWJXPzAP+qpgYHaamB4gfNazAJLa8O/gQUa62JKZ8PFqj3aWYb6MgezBXvIzW9zfj8FLqbbyt0bczaPGuACQPQdRgbfQ=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Message-ID: <93ca2c37-0e6e-4170-8d53-f734948ec138@amd.com>
Date: Tue, 15 Dec 2026 09:57:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: drivers/char: imx-lpuart: add i.MX95 compatible
To: Edwin Thankachan <Edwin.Thankachan@electrifex.com>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, Volodymyr
 Babchuk <volodymyr_babchuk@epam.com>, John Ernberg <john.ernberg@actia.se>,
	Peng Fan <peng.fan@nxp.com>
References: <PN7PR01MB79105120034FE2DBFC070BC3F8EC5F2@PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM>
From: "Orzel, Michal" <michal.orzel@amd.com>
Content-Language: en-US
In-Reply-To: <PN7PR01MB79105120034FE2DBFC070BC3F8EC5F2@PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW1PEPF00018892:EE_|SA1PR12MB9515:EE_
X-MS-Office365-Filtering-Correlation-Id: fc67b649-06f0-479e-ad64-08df5a8988af
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|36860700016|376014|22082099003|18002099003|261102123227099003|10067099003|56012099006|261026121527099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	NMdONjoQW5JQdxjmGbt5lgquOBADwU/AgJ8xy1AXeZasgXb3fzcgDnBdMO48Izi3E+U4d8AsPl/SmnT7cMSLI2y+QMxYjtLp3LRPjJ4ILxoX0pPfH8GWedyozvavOaiYnnqlzkEYHulyvK7SFZImtj8yyFCprF4Bl2Re3gQW0y5DDOtU95zAs+XYgufYl2xaNnb9M1+gTL9UoYCThuP++2YN1FkGmHfPceeM9QrhxS+jhEEIkHdetjPcyg4K+dXwB4Yy77tRGPKc+H0h1OI7W9re7j8ecn9LEzYmLABJ/w/JLppc7FDTVnKzZtULh/5R2wLvL5yxEdTWV+s6lK48xKJdmuJwIoJkeeTtgofmvBsHPfXmc3QvbU2MJB0GDn/ofR0drg/IowfRyG1pSMexyvna40IRX7Ge9coKbrdNbwUYZxFosMMbI2q9G2tD5OkJlZvBiFCd/B0CooRqON+8iWI588jlKIUbDvWrqtuvno9TDXu4cdgJ/HSskzReY2u/bCjj1e2vsokYiOqj1V4xNguB/5jbN46FYMjhZc1rWXQyoFfUTSeNG5w705fxToBLlqwF/rHwuF/Ivu2xPv3rY5tTrXzEuPa/PgIEb78PTFlivTW+9nW3jq2M+gahjdzAw9ZTOcCxlMEgNQJVqmcQhaIyFomlzZ0DkRLWZ6qICra6mQUrE+4CZrRXsExUPEYaVSXkLew6RGuKrdd54PQ5Kw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(36860700016)(376014)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	6s5GYCKyjAIJicAahZGhiihfn41AgM+v+gw8nEOlpmX8NkWzT/MOHvmfNVb77342mfFtmWNzCM2xTuL82rFSsw0RMTgTqs/RJm1GCSY/hUA3GzBumHF9wTdDr/JXaP4J5oRmk4kqZZJdF4rvaX+5bD+ktLgzN/PGVFM4H2zqbqbiHMhIo0Rf/Fx+caT9yw7VFSvYgf/SUci9DZ3d/+swzfS9XO8mtd1r+zi+jvu6D8G6LAVz9yNxVGEu/UV7RJQt2ICkM0AZAdDJ+2Uef89Lmxw6r8ynDj1j1fsPFupu7atU/powwgC16rqKH0Sdlr+bJ3idLLry1eP4Lr1CKkSFf/zCCEBHRv7+k6Db3+EfeWoMfe+0z7HsVCloJBHE/to4furlROvTCs6VuRXPGozknYV7ln8/qaX1EPaWFX7JA8jHoPQUXcaLSCN9TZOn4CK6
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:58:05.9233
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fc67b649-06f0-479e-ad64-08df5a8988af
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW1PEPF00018892.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB9515
X-purgate-ID: tlsNG-d62444/1797325100-CBF485FD-BCF437D3/0/0
X-purgate-type: clean
X-purgate-size: 1632
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 15-Dec-26 09:50, Edwin Thankachan wrote:
> The LPUART on i.MX95 uses the same registers as the one on i.MX8QXP
> for everything this driver does. Add the compatible used in the Linux
> device tree, "fsl,imx95-lpuart", so that the driver can be used on
> i.MX95.
> 
> Signed-off-by: Edwin Thankachan <edwin.thankachan@electrifex.com>
> ---
> Tested on an i.MX95 board with a Xen 4.21-based tree that carries the
> same line (as does NXP's tree): Xen, dom0 and the guests boot with the
> console on the LPUART. Build-tested on staging for arm64.
> 
> Linux binds these nodes through "fsl,imx8ulp-lpuart". I added the
> i.MX95 compatible because i.MX95 is the only SoC I could test. If
> preferred, I can match "fsl,imx8ulp-lpuart" instead, which would also
> cover i.MX8ULP, i.MX93 and i.MX94.
Reading the DT binding, `fsl,imx95-lpuart` always comes with
`fsl,imx8ulp-lpuart`, so I'd prefer to match Linux and bind through the latter
instead. With that:
Reviewed-by: Michal Orzel <michal.orzel@amd.com>

~Michal

> 
>  xen/drivers/char/imx-lpuart.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/xen/drivers/char/imx-lpuart.c b/xen/drivers/char/imx-lpuart.c
> index 469d791894bd..3a141fa27e4d 100644
> --- a/xen/drivers/char/imx-lpuart.c
> +++ b/xen/drivers/char/imx-lpuart.c
> @@ -239,6 +239,7 @@
>  static const struct dt_device_match imx_lpuart_dt_compat[] __initconst =
>  {
>      DT_MATCH_COMPATIBLE("fsl,imx8qxp-lpuart"),
> +    DT_MATCH_COMPATIBLE("fsl,imx95-lpuart"),
>      { /* sentinel */ },
>  };
>  
> 
> base-commit: e1b61f9f54f747f54d9e22de7eb3b0dad59ed1c0


