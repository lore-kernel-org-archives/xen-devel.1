Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE79606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 19:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=WxugHaHP
Received: from list by lists.xenproject.org with outflank-mailman.1552853.1724337 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiziu-0006oC-7y; Wed, 30 Dec 2026 19:52:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552853.1724337; Wed, 30 Dec 2026 19:52:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiziu-0006o5-5N; Wed, 30 Dec 2026 19:52:36 +0000
Received: by outflank-mailman (input) for mailman id 1552853;
 Wed, 30 Dec 2026 19:52:35 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xizit-0006ny-3o
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 19:52:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xizir-008hc6-Vz
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 20:52:34 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b356100-02d0-0a2a0a5309dd-0a2a450c99d2-2
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 20:52:33 +0100
Received: from [40.107.209.65]
 (helo=PH8PR06CU001.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b356100-f479-0a2a450c0019-286bd1418160-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 20:52:33 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by PH0PR03MB6218.namprd03.prod.outlook.com (2603:10b6:510:d7::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 30 Dec
 2026 19:52:30 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%3]) with mapi id 15.21.0779.008; Wed, 30 Dec 2026
 19:52:30 +0000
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
 b=NBhP22wH1YVdgwUyf9ekvOFCdpdARN5jAQZzkvFejJXeYnh4A8hNDFMxFkGoI8ZMGjZxm9He7Dc3YOtkf08to5pE7fF/hdjcbCdofJqVgIyPInOb09+KaFQ+6ubxHanLEAeW/7akKrCLyxgHdouNIwycRGDQOhAvlHteJqH6nc9MUs2/9j2pOF4aBBPhHQuOK+/uvvI85Dlfz8YegpZ78pchLoHZgtIIDlEdzPNTP9iTWEzYUhRLOZZP4VmJWhEU5mqnuWZmLpIR3hHEwxvedmCqDv4gzT5HDoYZ5P/vL9C5SKZIdQT+X76P3R0m3NgxBcXqEWWhX8d5ng0zhtK7/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nxrB0vTMHi4tzeXFsypmxWFCgbfd6jqxvWadornHaTw=;
 b=w5HCOgGv7Wh/cj9JVerlHLBOGWkl7d1OWs4edBNN0pR7PSnv/Zoc8riALgoRpJ+qPfcPEP+gyLXERYJM+x7a1sWctEtgCLzvwQcrDO9/rEJKDAzhYfDyVJZJ9EBCMgQwovAojaHpQt+BbgaDSI/uD1oNTM/8cDdrAoYQxHDjBOyWjpsgMzXvXbkKogJz8tLr6WiMJaj9SnOKbf7H/1i7sddPauzyQyLsoV99G7i8pGrRrIf92EaChlvU57q8R+dntxgtm7bk+Lt/hXmynXAl0LvCg1/Z63TBFdb5QNWOsglu5Em0hz9pcohYUQ0jTZhY+7txUZ3iSWKIDcEyySJ/nQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nxrB0vTMHi4tzeXFsypmxWFCgbfd6jqxvWadornHaTw=;
 b=WxugHaHPHS/z16LvUTcv/y5i3DDKkXimQCka9fL4Fisk7mgrJnZXYMoNdvG99ySpCwjm0IwW4IMzDuoXYtwd3DwsyQj37c5OVkzBBG5jqQzWoL0m+nNm9gEgf2VlFD22J9/ozl5Xhvxr+uCuh/Ta+xZzKAzbwA4hB1judQ3k+j8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <c15d4444-11e3-4d89-aaad-c18b2db22567@citrix.com>
Date: Wed, 30 Dec 2026 19:52:26 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH] xen/pci: fix undefined shift in PCI_SBDF()
To: Kavitha Daula <kavi@edera.dev>, xen-devel@lists.xenproject.org
References: <20261230193604.41007-1-kavi@edera.dev>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <20261230193604.41007-1-kavi@edera.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P302CA0023.GBRP302.PROD.OUTLOOK.COM
 (2603:10a6:600:2c1::15) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|PH0PR03MB6218:EE_
X-MS-Office365-Filtering-Correlation-Id: 4f5feab9-3b7f-479c-3a9c-08df66ae7026
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|261223233116899003|22082099003|18002099003|10067099003|261022105027099003|261022075727099003|261021121427099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|6133799003|11063799006|56012099006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	HEZsNOYxzaFqbZjqwmKKYSloNx9jnSC6hhKAyNj6pJx3FqTDTjo4dHmqFQeet5txhkVtNDPZPEAJqYOv02L/OQYQbGxNbwSSzZzc3RSDwyvXA++9qtcqJzPI4lod6RW8GfqMXY+AiNg2sbepY5laloeN/kLTVe6dbEzzyzXHZ863ct1GvhfcqZ6R7ZSPWwEqbAaSMPsUyDD07vaeUfPKDxZZYYpdpxQVRizwkbBscIoE3+kn1+NYmnPYLerQ0sKbexd1EWbr7dXUJEumeockPo4b1CNH05Sj3I7sfp19PkkcCWjLkNTV0BC+xPdBE03cFxX2RqnPBmdD8sW1ZekldWJ4AhNh7c2bb9dcyORE2Q3AkIKwXxHye25QBqReIrfptRt9vUdkhwWeu/0zIPWzz7H6LJ7FshLF4XpdHwB5tU1Kq2ZlM8wZ+LTBy7lE9qLbAfPnUlTGK1cKty8qsLKE83RX13VCBgeAx24P9Udj8Ky8gQFiQn7RanKk8L72Q4NksqSvG0NvbmLGCCSyy4d/P1fr8Ak7spw7XDLF5NDcK88/88n5exjFhGLc6H4Z6htbG22t3VoYDWpf3KnI0UJ6/xRpS00lrsYXFMjJbDk+QXmgkDRXOmofH5bCw86uLHhzTGrT89LSkUFjLov/SwEfu/z0AoJXfZIbqv0S7ien3U8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(6133799003)(11063799006)(56012099006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RFkzZmpLbUFNR0tZbWswQWp3dGRObjVRbmsybWF3MDQ3QVpHeUVzNE43NVNS?=
 =?utf-8?B?VS94OW9CNU1rL2xicGhRQ2E4WWlTcFR0WmFWL2dGY3BqZjBBUmFFdXJ3eVNR?=
 =?utf-8?B?MW9oYzZ4bG10NDI0Zy9Xb2xEZVdJdWlsV3JiUnZGZitxWTVoeFMzUElzc256?=
 =?utf-8?B?bGU2R1lMeDBnM2Y3OEVWeHcxTU5YVWd0aVJrRGgvell6YTVRSmEzK0Nkd1Rn?=
 =?utf-8?B?OHVleklZSWc2RjFsMXFvR2FtS2VBUk11N1VmQ0l5ZFBUNGxjRm5NeWt5bTQr?=
 =?utf-8?B?RlpaN2MwbHlPU2F4TUg2QnRYVk85M2VLcEVFWnBTWSsvVk1CdUNyTVFodHg5?=
 =?utf-8?B?d3hRUzFKK2dzN1BlTTJJRjNybHVCYjJBRkxRUzkyZGlDaWJDckZ0SkJnK3Fm?=
 =?utf-8?B?NnppZFBpYk1xZjRlT1YwaXU1dStqTUI2ekFZR3lxU3FmakVzTXN0M0hTbG9P?=
 =?utf-8?B?ZW9jNzg4YUpNYzZ1UXFURjB3R2RPTWJ3UEt3THZGNkZJbDRMR05sS0EyNFVy?=
 =?utf-8?B?NHZKS3NTQUtUSEtybHVSQkdRZ3Aya3oyb1h5VmhCMWgzOFhtK01oZDFGb3ZV?=
 =?utf-8?B?WW5VdWF5S0pOOXE2UGUyUVhKR29Yb2JyZ3REbit6R25rY1JuanVNaXF5dE1q?=
 =?utf-8?B?NWY3cVpzN3cwMEJqT1k0dFdWVEdVaVN3cERLZnEwUUQrbE1xd1Fjd1dHcE9B?=
 =?utf-8?B?K2R0R2NKc0NsQjVnUTRrOGt1b2tEK1E5MHZvNEhQb0xubW9KODgySWhxSHFC?=
 =?utf-8?B?cDBCTktzYWZhVnVKT0Ywbi80OEpGdStqQ0piTThxRFo2M1JCNXlvd0YrdCsx?=
 =?utf-8?B?Ry8zcG1KWVp6N2ovUmpJak9qaW93SzVLeDRoVEl4TnRDU3FvdGZEVnZ3dkZW?=
 =?utf-8?B?L3RlWUczUzN6RkF0cHlXZ21iUldYV1Fxbzg1K3VkT0diRExTTXJ0aXd0MzdO?=
 =?utf-8?B?NkxtbFlZaWViZk5vK042V3o1V0hGTTJGOU16UC9OdFpPbDVvSmZSQy8yaWZ1?=
 =?utf-8?B?dDE5OTZIcG9mNGd2YnYxM0VyTVBwUENWV0NLRUlEcyttV2h0VDhFaVlWdmdi?=
 =?utf-8?B?RmRSMWpUbFhmQUl1RHdNUUM5K25LKzNJRUdrblk1ek5hb0ZMdkh0enRIeURp?=
 =?utf-8?B?eHRNc0RZYzJLbGNWU1JEY29xcXJQRkdpYU0wZFIwaTdvenVXZXRubnMwdnhD?=
 =?utf-8?B?eUhYZ1A3aWFJU3BEelpjVXVXbWtGMER1Y2hlQTlEYzZjb2tGc05IQTJSeEpq?=
 =?utf-8?B?Tjh3blk1NkNHeW1ucXd3WitCWHdiNWtDUXRsSmUvMHA3UU1neC9PRDhiUDNT?=
 =?utf-8?B?N1liSktDQnM4dGtmVUFBZ0N3UnlyZ3g1S0VPQ0pLVGlrSGVJUXFWRGJiRWY0?=
 =?utf-8?B?L3p5VVo1TGRzbzNLenlteW5tb2RjcGFNU2Y5VU9uNENRdFF4ZEJrN09WcDA2?=
 =?utf-8?B?cUVZcUVZVnljRDdJakxIWkw0M2M0VGR0dHpycUc2bzcrdHFpU3g0Um5zQ0hq?=
 =?utf-8?B?ZWRKYlpTazROMU5lWEhVTUZWekpFRE9saTdtcFZzMTJYMTBkZXRIRkFUU3BP?=
 =?utf-8?B?K0JINGZ2Znp5SDl5RFZHcFNtaE0rVmNYNTJpSjM1cW5Cc1MxQlJZTStyblFB?=
 =?utf-8?B?bFZZVHR3WUhXSVc5aVFBMWJTT0pPb1ZrdE5hMU1vR2R4aGhzeHYwRWY1dFRG?=
 =?utf-8?B?dmVpRHZUdGNRT2R4RW9VWkIyeFJjeVpLeEJjMlRjVFc1VkJmNkRFUldjZThL?=
 =?utf-8?B?ZTlSOGlzMzRhMXY3ZWVTb0Y4VDRLc0ZtYUNTbU5ndzROOE1USi94YmxpOEI4?=
 =?utf-8?B?b09sVmlrem9qNkVWRXdTTWwvZGJKQVI2VUR1d3FiSGFHNmI2Y2JGV3hyWm1U?=
 =?utf-8?B?NmsrZFRBMjVUMFpOYnhBY0kzUGJyc2ZadGgvaC93UHRQMXQ3dlR1elpBUkds?=
 =?utf-8?B?a2ZhN3p1TkhKakVkUTNQQjE1VGl1WTZzT2pFTW5ha0lqWTROalkvTWF4cEly?=
 =?utf-8?B?M29RNTk3N29CWmMwcXkwMEZQb01NUWpCY2xjNkJIV0hyQnZsd0VidU1kTEhF?=
 =?utf-8?B?aG84c2lONTZFV2FzdlF3dm9Fa0wxdzdCQTlnZXBCVEp1UlRzU1l3dXJ5akpy?=
 =?utf-8?B?NEdBeUNqT1N0MVVJMzNIN3dlRkZpRUxPeHZySVNiKzNQdUtwVll5UEFjZTJa?=
 =?utf-8?B?T0o0Y3Yxck1Gb3RveWV4TlZhNktZNlNmR3hvS3hRY1JGMXRFMVZNMHNwTDNu?=
 =?utf-8?B?cGR1M2xsUFNha1VVNUU3MlE0Mkt4UkgvdHQ3WXlLcVp5MU5vVFphV0VPMS9v?=
 =?utf-8?B?a2FjVTB3U3c1L2taRmRFSzl1akxYdWlOL25iMzFVRDJpWGJya1MwUEd6MTF1?=
 =?utf-8?Q?BTzgwPlrYAUPPHsU=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f5feab9-3b7f-479c-3a9c-08df66ae7026
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 19:52:30.2624
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: t1xKO7CGp0Y2cZWACn8GHQ+oEJeckZ0fAFcOZl/aghdsMkzJ5AiyE5PirllL/s0sN2qrfIIhIxB9GSokdaGyQgs/NI3Hri2VslBe139ahYs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB6218
X-purgate-ID: tlsNG-d25034/1798660353-5073FA5B-276F4AF6/0/0
X-purgate-type: clean
X-purgate-size: 761
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30/12/2026 7:36 pm, Kavitha Daula wrote:
> PCI_SBDF() masks the segment with 0xffff, which is a signed int, and then
> shifts it left by 16. For segments 0x8000 and above the result doesn't fit
> in an int, so the shift is undefined behavior.
>
> The hardware domain can trigger it by passing such a segment to
> PHYSDEVOP_pci_device_reset. With CONFIG_UBSAN=y, Xen reports:
>
>   UBSAN: Undefined behaviour in drivers/pci/physdev.c:88:16
>   left shift of 32768 by 16 places cannot be represented in type 'int'
>
> Make the mask unsigned so that the shift is too.
>
> Fixes: 956843811327 ("introduce XENMEM_reserved_device_memory_map")
> Signed-off-by: Kavitha Daula <kavi@edera.dev>

Reviewed-by: Andrew Cooper <andrew.cooper3@citrix.com>

