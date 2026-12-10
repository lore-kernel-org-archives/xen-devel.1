Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3196606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 21:20:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=xy6LpgtO
Received: from list by lists.xenproject.org with outflank-mailman.1522851.1709846 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xblZ7-0004Cl-Ho; Thu, 10 Dec 2026 21:20:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522851.1709846; Thu, 10 Dec 2026 21:20:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xblZ7-0004Ce-E5; Thu, 10 Dec 2026 21:20:37 +0000
Received: by outflank-mailman (input) for mailman id 1522851;
 Thu, 10 Dec 2026 21:20:36 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xblZ5-0004CR-Vs
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 21:20:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xblZ5-004oRl-Co
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 22:20:35 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1b1790-2eae-0a2a0a5409dd-0a2a450b8424-14
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 22:20:35 +0100
Received: from [52.101.85.59]
 (helo=BYAPR05CU005.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1b17a1-b7e8-0a2a450b0019-3465553b65fa-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 22:20:35 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by BY1PR03MB7875.namprd03.prod.outlook.com (2603:10b6:a03:5b1::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 21:20:31 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 21:20:30 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=citrix.com header.i="@citrix.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=juCA123T+VUtsO6D8HukAEQlM9CkEkIp5CgUUtHpboXponTuAo6bj7JPSuL4q7ai44Ia3Xsm0GVtgFA1TyZV9yNwq6BELZ8gk/C17oLd5/20ZpH0ggQxASPsWtf4HUdtpYh76bea+WtgBwHQwi9mleJ9PLQoiAoLWsJqFNwyNTwNwud87y5bukiFjs/m/qgiVcLQRa18m6CyZPjvoTwSklC/njLaXv6LehBoWuxyskQM98st0IdRTNJoAYhadPWMfy6NZmc9ECFyaAcAe5tdera7BSxT2cXHXB8pubCjW0verQymmSGaOqPm01ZzZnl9wX8Q7DZKvoomH5WjvayOQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xuq6+Go26aDYYR/dL8rivoiVaiEaSd/M1PSC4j/u1GM=;
 b=s0R/NmtGFNKXd64gIZrHIJeTNNKPqhwQBVucqNKoTgU8lOLwK44T5XRi0zS6zOLhwyo7Uqs3dm4Qmw+Ei4emDA20ooPJ1N2C//ufD79kJtxULvHQSW6tA4LgSOhm1KSXa5TyQr3AVPldQPGbGvvZAasCQ38EPuY+kYtC2g/hAgR8zTTffFPGrL6NohsVKtnOwl5u3fOfdDHI8JlgBkA+Y+pFALTtdH/1YxwUetSvww0SU5bwZTbmQDc7296Y3c5h9+I8LR/bzsDW5nISzAKepsWpH4OWv1qW/Dzm/SUJ0iyxHEwnTLV0WiaqsXWvae/BmaU7PurhpA3Iwa+F+Iix8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xuq6+Go26aDYYR/dL8rivoiVaiEaSd/M1PSC4j/u1GM=;
 b=xy6LpgtO5+rS2IYB0fyRAhYxNQSVwmNQLrDcRRGt4u3LMFwg950sloTRpchO+U9zRKj6lta6PjFdvRPfmRnwf3chi6023Ta3yRIc02q6d4y8aWDrHU3ZO0LQqu9r6ngu1tInyVrUUmFUska9PxOfOM9PkKLuYdE2PWmxgIzXQn8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <e90c25a9-1f24-487c-93fd-6ea80b1d67d0@citrix.com>
Date: Thu, 10 Dec 2026 21:20:26 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 "michal.orzel | Guest" <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH] xen/arm: its: avoid truncating BASER table sizes
To: Mykola Kvach <Mykola_Kvach@epam.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <20261210193613.410986-1-mykola_kvach@epam.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <20261210193613.410986-1-mykola_kvach@epam.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P123CA0391.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:18f::18) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|BY1PR03MB7875:EE_
X-MS-Office365-Filtering-Correlation-Id: 369375a9-9ce3-424d-2176-08df57036b2c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|56012099006|11063799006|6133799003|18002099003|22082099003|261021121427099003|261026121527099003|261022075727099003|261009223027099003|10067099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	k3+28/ck0hlD9cr8nbFkXJA68fMUlTgDUhim2Y8aGDgD1Z9AVjm5xqd64jxESmoLS8ZZldTbTadnocS7iHCqjkVEmtGzOPy7uQXpSU1QrioXTLmzxypchRR72091QemITJk0z8+cWP4p/mzTvhlVwyvAOXFfVm0K3P1XFB8sOy+I5O9fzyPJUUQ4sefmNKbrsC9JpRohv8hiDPaBu1AtbDfxViY3nIWvzIYXMc0mAzIQOTCxTwPvL6HTXVXHmm4wMF9plNakE1sHyoK/b74YoV+e/LCQN1rRWdMGPXlUVkR4lzOqpDdnCFdm+qPVg0joJW/AYNVhG5Cwg8MQHIrVgomRfk2eDZjFrNnwHxkOBCOW3LJ0jOJRI84GNNvm7ZEOUtw/TEKk4oC8NHm8dEzFGitvi6yM08GKGaEJDma58e9bTqfu8MrkFxNn95ve9cEA4IAjW+YJAK9zZSAn5i6jQKQCdpqt7HSB7sAA1TWA4bZ9ruZeBIVZK3CFvMQ7D58feprKBQq6/XGhvpqhwEhU2k9y8BQe+qYt7J3O/C2JuCYmy6xlK5gbxuonYpR3zHMV31KGvvu91LrGYcYm54SHA6Wxeyh79hhBjC00iOb8FGA9ul10N8Xra136hb5ORF56NgsZT0aTdOwbzWZD3Q1gp7Q9Wh1cLLDNL3Aqz5huAlA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(261021121427099003)(261026121527099003)(261022075727099003)(261009223027099003)(10067099003)(261021123027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RlVzU2dzSXNPa2l3U3Y4UnR3dXduU21tWUVmbUhQVk1adWE3V3h6ZldxM1Jq?=
 =?utf-8?B?M3NLSGdpWEh1WmRpajlPaWtTL1VwRVZEeXpiRWJ1RGV6MGZ3RHNYOS90cnhD?=
 =?utf-8?B?bUZ4OUVZVXVVMXdJaFR0NTdZbjFzVkdUZ0MxUnA5M3cyeGNnSGRCTHQ4TjVF?=
 =?utf-8?B?WDBVQkVCSjhiK3BrZitvOEV4RjdMaDE3MDF5cTlnT25QeGFNNG45bjJJdlMx?=
 =?utf-8?B?VjBtRFRLdzRPMnhqWTZEZm84SmY2MzhSaEhrSk5lSllUa0I3dEV5Mm13ZVBq?=
 =?utf-8?B?MmdBbmFCU3lIa2NFd2tRQzNOOTFPbERFQVpsL3lxTnVpTHM2QW0yWm9ycTBu?=
 =?utf-8?B?bkpwLy9DY21Yb1RXQmZ6d0dTRXpMQXdpRlM3NncxNHZiM20rQ2VpSVhoQ2F1?=
 =?utf-8?B?bWFzTTB2ZnFrUTUwMzVzMTBzS0lsTTloWjd6ZEs3YWFjZ2tBd3hHRGtDbU05?=
 =?utf-8?B?STVycTRnMEkweDRmYzJ1S2UwQkxyWkw2Q2k0bytNMU5RUGgxbkhlSDRCTkN3?=
 =?utf-8?B?TEtPOHhJa1ZJWlZHcEhOaGtDdDRyQTlROFR0Rk0rVTVFWW5LSG9vWnc3RUMx?=
 =?utf-8?B?NldaUEh2Y0o4QXhpeGNGUTA2YXVnVS9UM2tGQ0d4K0h1UFR6VVZlcFQrS2tG?=
 =?utf-8?B?ZWhwMGxZS2U4OUYyOWVaTkl1eEpHQ3pjMFNrd3JZWitUTTNQUVBaM0JGTEgz?=
 =?utf-8?B?MlpIbEM0UEZBaUtLUUViUFBvZFRueFlVbUNmMFAvdjNSSkIyeStyaWIvQTRr?=
 =?utf-8?B?SVdyVDJaNnNnT09rQy9SRlpRekt4WlhkSkRoRXViUjdxODlxeDBHeFVsMStH?=
 =?utf-8?B?d2RuOVpvVHIrQmhNZUhnUUNrcU5oNzQxaWRPaVppeTJlMXZrOTZBRTFPVjA0?=
 =?utf-8?B?aHVJQTQ0OTdhQ2U5bTYxYUpreVJxZE1Od3FXbTh2Mzl3MVFwL1VNRHdOR0Jp?=
 =?utf-8?B?WE13QjQwUGhkNGk3NkthaXZjR0pHMlROMERydk5JcnA1WkJRSFZDTzJDTDdy?=
 =?utf-8?B?WksycVBqTGVUckxvcGNVVHdpRkdUSHNhMS9vZlBLblFMMFhqOGhVR1RtNU1o?=
 =?utf-8?B?UDNwOENWSnpIV3c0QkEycy81YTNxcFlIMkZadzFGSDBoeHIyK3k1YzJnaTFD?=
 =?utf-8?B?TzZkYVE5U1hWTUNFQURXNzdaSFhNejVkbGhaQ1dyaldobkNYVkhYY1dxQmR2?=
 =?utf-8?B?YWIyY1l5VEFIUHRIN1dEQ3YyMmhRS0lxdGl1amVyUmNJaVg1T1FSbGlBejhj?=
 =?utf-8?B?ekpOQnpjSnVLeWttbFhUdTliYmZNblUrMElKYVBSZTZ3eHNjVU5peHRmN09q?=
 =?utf-8?B?cFFtdFI0TkhyT205cmUyTTdtNVpBY0hDVUorZzBoTi9zTVRoMVdzVlU4TEQy?=
 =?utf-8?B?cm5kc3hlemFaM1R3elVSV2tXN2NxM2lGK0F3WDNmUE1JcUM1WUY1VjlFSVhK?=
 =?utf-8?B?ck5nRDJqQTlST2hYR1VqTmMxODI1RE5Ud2ZKU3NZZUlZa1Y5L2dkUUhKQjFv?=
 =?utf-8?B?ZjIzYmNtWXBrN1Jsb0F2QmU4L2dWMExjL25ONXBGeGZYcCs5VFMxZ04xY0My?=
 =?utf-8?B?dENxWjhDNCtEVkU0Q0xBVkZsUG5STmZrcVVIQ0hTeGhBWXJJWWRjZmVqVFox?=
 =?utf-8?B?TCt4Ly9SYlV4RVJiWkV6M1MrN2pCTTNnL1VHNUdQSHVTY2dONzhaS25nNDdN?=
 =?utf-8?B?VUxQSzdpZ1hldFpMSkxIZVVXWFJkYUZwVFFndmUrMzJFdDV3dlFFcTBJSlQy?=
 =?utf-8?B?SDdUUXNmWDNsMk1qUkM5M1RBWjlPaFdUK0szUXVvUkg1eEpmVDVUcmt5dXd1?=
 =?utf-8?B?Z244N1BadnFXcVhEeDludGdZWGkzL3ZMZjZHaXZzejd3dDRpNVRPYmkyYlVk?=
 =?utf-8?B?YUhuWlFsTmVnZEFRWWhHNU5lUDVWTWYyVVIxTzluUXZKK2FtSFBWTjhNeWQ2?=
 =?utf-8?B?eHNNQjVidy9DRFlXVituVnZQN2phdm1tS1pWclNmTlBkN1B2VE4zL3U3T2xC?=
 =?utf-8?B?QVRCVy9kY3k1cThYRTVDSmc4Wm9TUnNxTE1HWFI4WTAvazlpUTVPRE1IVllC?=
 =?utf-8?B?VlJ1YVBZeGMxOG1kQWt4SXYzS29VcWhhSmkrY1hnT3JRWk5wUUIxMnk5eTg1?=
 =?utf-8?B?VWlVY1dKZ2x5eXl1VU5tcjZuZWZSQURDTkF0SXl3dG1OZG5TYVV0U1JwZ2pC?=
 =?utf-8?B?K09tbjlRb2NjZWxNV2hndnFjM1BkTmt0MXEzTGlhNU93dWlhKzNrdWo1QTht?=
 =?utf-8?B?Mk9FSStkbkJrcHFoaFZBS01oSnM3Y1FZUGpEOW5BdU94TE01UC8xa0JjZFNK?=
 =?utf-8?B?TTRvNlV3cEZRN2t2Mi9ETlorMi8vN2srUTh4SDU2UzQ2Ym9rK1BFREdDT0FW?=
 =?utf-8?Q?s0s3rAbb1bcyeg00=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 369375a9-9ce3-424d-2176-08df57036b2c
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 21:20:30.5466
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: d/0n58BKxCW+51klYiPOYw/NDmk2PHsGh6Acuz8eX95Nc1eLEhQfq8bBtjifCrcR5WeJxy7OyoFKUP7YI/J4HYdbmRHzgwPHKYnfuWLdzZk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY1PR03MB7875
X-purgate-ID: tlsNG-42698a/1796937635-AAAD89EA-09A42223/0/0
X-purgate-type: clean
X-purgate-size: 2821
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 7:36 pm, Mykola Kvach wrote:
> An ITS can advertise up to 32 DeviceID bits and entry sizes up to 32
> bytes. Storing the entry count and byte size in unsigned int can
> overflow before the 256-page GITS_BASER<n> cap is applied.
>
> When the truncated table_size wraps to 0, only one page is allocated,
> but (table_size >> BASER_PAGE_BITS(pagesz)) - 1 evaluates to 0xffffffffU
> and sets bits [31:0] of GITS_BASER<n>, corrupting Size, Page_Size,
> Shareability, and Physical_Address[31:12].
>
> Use unsigned long for nr_items and table_size (and matching UL constants
> in min/max). The Arm64-only ITS driver can then represent up to 2^32
> entries of 32 bytes and round the size up to an ITS page before capping
> it at 256 pages.
>
> Fixes: 05238012b86d ("ARM: GICv3 ITS: allocate device and collection table")
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> ---
>  xen/arch/arm/gic-v3-its.c | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
>
> diff --git a/xen/arch/arm/gic-v3-its.c b/xen/arch/arm/gic-v3-its.c
> index 963647509e..6f1ba2eb74 100644
> --- a/xen/arch/arm/gic-v3-its.c
> +++ b/xen/arch/arm/gic-v3-its.c
> @@ -494,8 +494,8 @@ static int its_map_baser(const struct host_its *its, void __iomem *basereg,
>      uint64_t attr, reg;
>      unsigned int entry_size = GITS_BASER_ENTRY_SIZE(regc);
>      unsigned int pagesz = 2;    /* try 64K pages first, then go down. */
> -    unsigned int nr_items;
> -    unsigned int table_size;
> +    unsigned long nr_items;
> +    unsigned long table_size;
>      unsigned int order;
>      void *buffer;
>      uint64_t cacheability = gicv3_mem_get_cacheability(its->quirk_flags);
> @@ -533,9 +533,10 @@ retry:
>      table_size = ROUNDUP(nr_items * entry_size,
>                           BIT(BASER_PAGE_BITS(pagesz), UL));
>      /* The BASE registers support at most 256 pages. */
> -    table_size = min(table_size, 256U << BASER_PAGE_BITS(pagesz));
> +    table_size = min(table_size, 256UL << BASER_PAGE_BITS(pagesz));
>  
> -    order = get_order_from_bytes(max(table_size, BIT(BASER_PAGE_BITS(pagesz), U)));
> +    order = get_order_from_bytes(max(table_size,
> +                                     BIT(BASER_PAGE_BITS(pagesz), UL)));

Not strictly related to your overflow case, but this logic looks wonky.

The min() in the middle is capping table_size at 256 pages, but what is
the max() doing?  table_size was already rounded up to
BIT(BASER_PAGE_BITS(pagesz), UL) in the first place.

So shouldn't this just be

    order = get_order_from_bytes(table_size);

with the max() dropped?


I recently rewrote the get_order_*() functions to be more efficient
(commit 9d7c9d171bc8), and there are a number of dubious expressions
being passed in.

~Andrew

