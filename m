Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D684606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 16:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hPInQRgR
Received: from list by lists.xenproject.org with outflank-mailman.1544281.1719541 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfgGP-0006W5-FX; Mon, 21 Dec 2026 16:29:29 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544281.1719541; Mon, 21 Dec 2026 16:29:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfgGP-0006Vw-CV; Mon, 21 Dec 2026 16:29:29 +0000
Received: by outflank-mailman (input) for mailman id 1544281;
 Mon, 21 Dec 2026 16:29:28 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xfgGO-0006Vk-57
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 16:29:28 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfgGN-002NTj-CQ
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 17:29:27 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b2953d4-2eae-0a2a0a5409dd-0a2a45099576-26
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 17:29:26 +0100
Received: from [52.101.53.43]
 (helo=BL0PR03CU003.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b2953e5-be1a-0a2a45090019-3465352baa56-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 17:29:26 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by IA0PR12MB8976.namprd12.prod.outlook.com
 (2603:10b6:208:485::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 16:29:19 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 16:29:18 +0000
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
 b=N4g26ltuMoYFaM6ukvFqE0/kTpFSJAtAbvgea+dr4O6dMGvwI72waLBIGin/K/M8rh6xZy8YUAJ0nwy3Qiq4bjjPOfNTDCM5ZcBDUPFM9c4gIoIKzKQU9Lac0BaZzFH4TKctBAn357Oyuk9jvTUtkFXTr6QyzmBrK0QgVQ3FLtSuSb2A9dPFHtFYPOJF6lDL8sIr3tL4f7XzlC28g8+7Lnpir2kE3pYawLVSp0uYzcUX6a7lSjvVBUs33dea8kTfuzar1ZbYRb2bp7pcRtzsF5ZL7JikZaINh0VOxd0oPeXRS6YtlGvnUxQKqbCeZTIuqOaeIRGsNYRSVeNT10faAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cakX1FvOSPvwqcG+SQAvJAKHiyIfg8gqmfuFMQZuTCQ=;
 b=jkHZUt0N3RKcUY2PH2bpySayrf6ISVqHPJ4GGgcsK64ZYalFMEhtl+5hn6bZa3C/tivlAhi9F5D0XNpsPKSA/GVFr1dXFoyLS5OxpiwWfyXzBmGaBmx9VN3okpqwxSaJwxECjHb9D+77WQQ3lHM5yOgRVB4FkhG63eoSiNiZohyu0F9atrrWH50+6GI9pJUp6Dsj/+xYFyMzFWVnwVz+gaVr+SZu2MfBOUF59TJc8aDy0Wsp/piW1nOA2oZ9DX41zOQQ0oW8u1/c1CA+Lw1jIs5UvImg0ofnRJ/wx9chELeSmdQfplYqbEySfWr3TfFziV265xfTtsryMsUKovXdxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cakX1FvOSPvwqcG+SQAvJAKHiyIfg8gqmfuFMQZuTCQ=;
 b=hPInQRgRKOvMXqANCJboWmWFA4USdN97SsGphj5QybQKWQecZx333N2eTrffeG9StMg7UISmsuSALjlhBDNI02nPGJL53QL9TzkeB/BGkRl4iCYfzRN+PalIdDVH8hyKk6R7aSmPrXyLIkHShhIRhbaNyUpJwBMYkGnXYzZeopY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Weiqi Wang <weiqi.wang-2@postgrad.manchester.ac.uk>
Subject: [PATCH v5 0/4] xen/pdx: reject regions crossing a lookup table index
Date: Mon, 21 Dec 2026 17:26:46 +0100
Message-ID: <cover.1797869501.git.roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CPBP307CA0020.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:2::6)
 To SAWPR12MB999315.namprd12.prod.outlook.com (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|IA0PR12MB8976:EE_
X-MS-Office365-Filtering-Correlation-Id: 72da92b0-0fe6-477b-b9fe-08df5f7f8f22
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|10067099003|261026121527099003|260925022911599003|260925021911599003|260925021311599003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	rgfdIUs/JWvGox3dOr/BBw/yKmXpIVSqxCukn18dBc5kFKhngM0CIzE9OA/yUYrBc3jPHAvNm1XMfH63DqApDsacHtHBCd/TB4T5cVFdWYIAshD/h0do8wLPxntHTdCkgpcXsZBi5QAjaU1+NWwdCIk9kNhCmHNp4cjfLosTE8o6GIijVhRmjgFIr1Up4O0hIpsw2zudh0+GkKnVy0PZosRrJFjqa6nMGQknQ+SdWRzEDRU4eeoZiZYuVhZRSVLA7YiEjHnb/s7TmjMY+Y4zU9IQIMLrTpF/4EC+Mj+lynqINY1gIaXZr178gfIDf5HBXewjXWfHnNGB5cOSa0DWvXIynWgqmnSuTj0LdrSnKUYnIbUs3aqVgLKojcPadJmt3hAHae6MUYlXtfVgBT0h92L3Q8aN65iA324F5WwTZUbZ9KKwJxiel6yy1n4IKC1N1rEiE4UNvgQUmbRWvnTjSQW/61QDenEmCgdG6wAHeFo328odBbjF9YgMftCFLsygEd1w/M639mXxbfiUPJYbiGk1hnhiFy61wNqEFzivBkgaFcdM8tn1wBoFNOfXXCHcYwNHR0KSCiNrlYxiJvIqEwtjqpQuHCVrCFtF2pUfFMY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(10067099003)(261026121527099003)(260925022911599003)(260925021911599003)(260925021311599003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?544KAGk2KK5918SNb5IFrgrLNa3p3uOD8mTbbbX8fk1qcLhDrH4228yhQEBj?=
 =?us-ascii?Q?2/CehWxIIlik/0JyVUV3oWHcf81dyD3yXlyMOlzxOcFvvdxBgrxbG9DvfNTL?=
 =?us-ascii?Q?N2xoB9dQSDGPD7NjULjD0rk1rSDPGsEhWhlbNKvED+u1v59voU+8H710yxgX?=
 =?us-ascii?Q?WedHluqSGsTg/xE8CyfWUtQyF0RSleKFW7DiaQYdrUAZv3yDK7fVCPWzSfK2?=
 =?us-ascii?Q?GQohsxmjZQNcsc1ZZdxCfboYksbLXMAT6mpmlo4r2fWWcm7w6yzDp2wdw43m?=
 =?us-ascii?Q?Nhh8PR0h/Qujy/MfFUHORx5zF2dLI5M9S47xoy7cM6Y6jegTFRHdEpa/4Osd?=
 =?us-ascii?Q?/sbfkXFzUBIdtmvgOZZlsUA6XokoZKRUUZ1dvenDVSILuXGfoFRA4KoFSP7T?=
 =?us-ascii?Q?BX4tRncYr24LuyuNqzln67D/x+rwpoRD3Vp4oO/WSvjtf+C4EYQNLFq9L3Bc?=
 =?us-ascii?Q?jC7NO+CEG7MAzzAoOmyi/WGtGQqLPThz0dzSYbt5ujVLdmrob8bpSJsAXRJW?=
 =?us-ascii?Q?hTu+0+sMe51GvCC43FhfDKbn8cA18XF5RLLJLp2NKSs5uZTmNVlhrfeRCTdi?=
 =?us-ascii?Q?WC1sdGgikYiyrTQWO9VM7fSpcrKCtaAjRR2Q/r3LfxGVk3YR5oxVUd91WapD?=
 =?us-ascii?Q?xOjW0v5MOWKgPYErnHZnogyVe4a54+7kLpsI1grhEBhLKkpwuJKVWZupSjox?=
 =?us-ascii?Q?Nbup5Ee8KYK19yJ3TvItjJIgNKl5ecBS1DYtLU6gYj/pvP4cAZHHllYGvq6k?=
 =?us-ascii?Q?90HpLf2dO2LIBwYVvHFojB1dko9XnX8/UHsi58nod781BEPNCqvFJ5ru5Xpd?=
 =?us-ascii?Q?dviPM9WS6X6o0gIUWpfyDr6YdO5pA8b74/kmUN9Z7dMXpMG6LofAXciAEJpW?=
 =?us-ascii?Q?cBFj6GXWERnRxGZHP0Xj5hJI3GSGhK4A2LNctz3aUodo+2ZSQuSLfPoolfyF?=
 =?us-ascii?Q?/k8BwInfgXaprRMobbvVOxLtXqs8N8y9gmEJeTqxAF/9JQsPgAQ1TU7/KL5P?=
 =?us-ascii?Q?ULmdiCOdG7Sx9RxKtCzgJbWJsL1R/ADro6HQ5NTIr9g4Ii/PgLohniG8crfH?=
 =?us-ascii?Q?+KkpG2UoJnAI/0zOVxY+vT6ufMWHD3z/wnFPBfRJY8CpURAv6eGdUzgowGc2?=
 =?us-ascii?Q?4LdBK5gfKFspzUhg7ZiIEKCALfKzeA5Ei4m27wNiEEcOR6MVTPw+sZknqgEe?=
 =?us-ascii?Q?ispn52sGI4oiYTLsHGpv4jfuT8rM5LCUaWPx8N3I6ILM7CtZIT30dHxBRlTB?=
 =?us-ascii?Q?V0npI5Mbjo0VedMSfQYlpx+t9+Evhsv0iMkrzZlCd6TDoFMRX/sj2VfStLmu?=
 =?us-ascii?Q?tt7n8zofPB+hrEeWTM3yC/xg/hHQ5AmVUnsPj1onozbpV++8uFfGI4gAX1bl?=
 =?us-ascii?Q?TgqIXkfSvUOZx1HhXCYTjj4Ay9h7kOnltACIFlthXhadCv6zDQkXNTdj64uk?=
 =?us-ascii?Q?rO7v0B4CTTojb39Aoe3MATMulpCuUdm3Wr/MBt19WBjlqH3+LIrpK4/d1EVs?=
 =?us-ascii?Q?qxMGcdfjk89q2Jo884kmyTI1nKhb4F6kbsY0CPNz6boYQ0VMib5OIJrkZdmU?=
 =?us-ascii?Q?ZWwb70RV86RCOClMzvLTzRKWPu5tKz8/L/QMsbsVEL5yqPZQFO2JKpHZfgFB?=
 =?us-ascii?Q?WrzaVI/ZJ97OAcs9MzqxmnBvP1riApgHgKhm9jsmDoXSMlUOh8T9vr1z9q4O?=
 =?us-ascii?Q?+rEIX0c+ySBHX0dwuwZJbWD2IpHjcfLHNXDRrNmGtjK3MS8y?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 72da92b0-0fe6-477b-b9fe-08df5f7f8f22
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 16:29:17.9200
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VvbTPkEb5Ah6slngUzIKY3peazu6MkKaE49Bu33FEIJw20nrxmtPVfukGNXsHL3qQb61YlJF6uM8qC5pUM1W3Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8976
X-purgate-ID: tlsNG-bad1c0/1797870566-39EC6034-A4A8478D/0/0
X-purgate-type: clean
X-purgate-size: 1447
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

This is a new version of Weiqi's fix for pdx_is_region_compressible()
accepting a region that reaches into the next lookup table index, with
the comments on v4 addressed.  It has two new patches at the start.  The
first one fixes the mask compression check when unsigned long is 32 bits
wide, which the checks added to the test run into.  The second one is
about empty regions: their handling came up in the review of v4, and the
two compression implementations were not consistent about them.

Check the region in PFN units with mask compression, handle an empty
region as the page at its base, do the test checks also for the examples
that are not compressed, and compare the bases of the table entries of
the first and last page of a region.  The changes since v4 are listed in
each patch.

v4: https://lore.kernel.org/xen-devel/cover.1797604516.git.roger.pau@amd.com/

Thanks, Roger.

Roger Pau Monne (3):
  xen/pdx: check the region in PFN units with mask compression
  xen/pdx: handle an empty region as the page at its base
  tests/pdx: check the ranges of examples that are not compressed

Weiqi Wang (1):
  xen/pdx: reject regions crossing a lookup table index

 tools/tests/pdx/test-pdx.c | 78 ++++++++++++++++++++++++++++++++++++--
 xen/common/pdx.c           | 12 ++++--
 2 files changed, 84 insertions(+), 6 deletions(-)


base-commit: abfac67ceddcd55ea2c6080e40fbdc77941f4fae
-- 
2.47.3


