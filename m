Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F66B606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 13:08:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=GA7bmxtT
Received: from list by lists.xenproject.org with outflank-mailman.1518388.1707160 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xauvu-0004LR-Ha; Tue, 08 Dec 2026 13:08:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518388.1707160; Tue, 08 Dec 2026 13:08:38 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xauvu-0004LH-Dm; Tue, 08 Dec 2026 13:08:38 +0000
Received: by outflank-mailman (input) for mailman id 1518388;
 Tue, 08 Dec 2026 13:08:37 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xauvt-0004L5-B8
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 13:08:37 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xauvs-00BKds-Nw
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 14:08:36 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b180146-2eae-0a2a0a5409dd-0a2a450a8a72-44
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 14:08:36 +0100
Received: from [52.101.193.64]
 (helo=CH1PR05CU001.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b180152-f2d2-0a2a450a0019-3465c140e377-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 14:08:36 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by SAAPR03MB401022.namprd03.prod.outlook.com (2603:10b6:802:303::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:08:30 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 13:08:30 +0000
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
 b=Kn1tzG5qdGgwfdHj+WNFmVOKaQ9juswT2flu8Zi3ab6rxIXXcaJXzfOWpKccVVL9TRQqnkl+Nl2PstXTd9/ANB4mF3VwgCj8Xj49TxvNbVQ0+xLuQZBAaUrbXQJsLNCIlG8XEAP1RZdYHZkzi0KAUjA7Em1THgTNu+/uH81JOw7s3B60W5F67h0C9RMeECDmlGYBGCng3QCjU8fOzXGtZxhFEUI9ZvaJ9YBIvUjcm4H0ZlA1jMa4zIT849HaXNwRoo9ucnSBwS5Nv+Lz3XDtkpFicwg25vlHMMbNVZu9xgeo+FP5+K9SQCm7X53MQ3UpkD5Z6OhFYaFVBKLlT3doKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7RIOki2HK1V3ga+nHqrWP+dZSZmlj0PvwubOUVImqeo=;
 b=yZRJmbwwMsgWvCwi8oywmTIPzX8qGCtQfsGR8Xc0ZjIaCDQCE+wH2CeKFZSd1ggJ8lcPorw2dWupBFjyCN80o2DJrxysLRrUZB6HDKU4CjFdmGArdcr0tVPNnAE/aDphc6bPfK+cLcmOL6HNMnYlw4LPzwBSnJ73bpAUzNHaKR5H/UD3Gqo+ztiHJ8uIbHuNEWGrSqkTNpVEvfUo9+LyWyyc91D3tC7mjPaIuHD0nUnWWKl+alxKwrkvugIuMVhuNU3yPFd+3lN35xaFWZX5qNa1HCcZbb5zat2FAXjxYJ3duDo+Pu+rczQVviA9by1sOvcDpGjenqaMzDLKYp0h2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7RIOki2HK1V3ga+nHqrWP+dZSZmlj0PvwubOUVImqeo=;
 b=GA7bmxtTQvRdnFu+MWMUkUTT3AzGqHShOsES9/hYPcLymQoON0uaLtqrkx7l1JybgBfJW1Sks5Ll0rQbgMDpBKSMxqVUdHnnv7IZlXyTDdvBw6ZQSPWgUHnasYiCCfm7Vudc8ZdwwiFJM1ej1p46oKpdd9BN5+4hiN4APU+ih2Q=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <3a1e8e2b-6eb0-4229-ae5d-9ef64c47f1c8@citrix.com>
Date: Tue, 8 Dec 2026 13:08:27 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
Subject: Re: [PATCH v2] VMX: don't have TS set in HOST_CR0
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <c503b329-78a7-4d3d-b7cb-c1ecdd6f4b63@suse.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <c503b329-78a7-4d3d-b7cb-c1ecdd6f4b63@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P123CA0599.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:295::11) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|SAAPR03MB401022:EE_
X-MS-Office365-Filtering-Correlation-Id: dfa068a5-1c6d-44e9-f1d4-08df552c5b21
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|22082099003|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261009223027099003|261009221227099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	bqJjodb8JETIhF2x8ytrfaa9mssCQ2WGxJGhI4qy1WQ3le/EL7y+J1gK8L9geyn9gqckeWitbSRxjGigBpWEAZUUVChGGA6WFpZX6AY94fkXQj0GhCESdSUQU/b08VKU4dzvfod7Wj93Go9BMsJ8c8pb76mDklyW3gwB9NbdsO+qzfR9b9wYSMEErVE6u5R+1HiGuSEIOfJ2TdFyqik4ReG7H4BfeA2mk/RQtZfzFWUTyXOkPFPju+z9TLuRQ7luqEpWe9ptZ/owKyUTu6ahrcDvMtF+FoyYYlqArgJLCEjrEKy76phtQCUK5iPPJT2+qg15iYMRIGkM/QLenwHF9ovPUa9oQLdZhpslFp+PoDYHO1uKFNR/r/453bdX5NCAtK1zy0A6nP5EBHyFGdR3jen3rP9VpkZ7JWbIZDItW9kPmlBF5Sx65rfU7Fqzi1R7/NHuRZoIjV4zB9M7W6i1o4XW9K1yvCrf8QKMitRBXoQeuLwp9nJ+WzJjMLv9YRls6cx6x0f1ARs1s13xg7BLOrPNJKv9YdrJcWSP7wGV7ByZW4E6Xs9nqRVqji5qBdhuSoV9DzPc6iiVXVGKWvCnRj906aleVuK3rD45vlyS7EUmhexCAxSZAZP7yrtl2ATx1ksQ4pI3KBlm47LVu85vEHseWvObFoR4Xq1TbET5PPg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261009223027099003)(261009221227099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ekdqY1NhVlhJQks4NkdpcWZrcTVNb3dvQ0d0cGNGYXZGUTN3Rm9ETS9DbDV3?=
 =?utf-8?B?TnhXRjRqL3VuUytHSVZsZjRvSzZHSEVmaXhWc1FyV2VTcGtkMGlUdkxRZEZQ?=
 =?utf-8?B?ZFAxWHFGQ2Q5dHRCQWIxYmdTM2hIenBqcGhoQThNNUJHZkNsTUpzRXhJU3Yz?=
 =?utf-8?B?MzlCbzBzeEd0NDNiazUzL1FTOC9obE9UZkVpL2o4OXcwYUFaODZhcFNDOVgr?=
 =?utf-8?B?Z3NwTnJ0eENVdUZaNDRaZUVEeVpYdm81TnZOUEVwR2VkeTVHdjBKTExuZkVU?=
 =?utf-8?B?dnUzL3lLankyQ3I1OGVwUTNWaWlrVE1YbU5CcjdYUTFRK3RwazArZGxFeC9O?=
 =?utf-8?B?b2ZSY2ZDeVd0SGdzY2RHYWQ1QXVwNDRHaFFvcEpxemw5R1dYSzQrWnphR0FK?=
 =?utf-8?B?cjkxSng2empEd0tWMFVRSjMrSi9IdWtxQmpyTGhRbzJPV3NqQmE3eEhoeG45?=
 =?utf-8?B?a2VOUEFXNk9lek1zcVpTSUFXL1pTVnVMSDZkV1R2N0pzWmtNRXFBcmx1YTAy?=
 =?utf-8?B?aDM0QkpPSjdsaERaa0N3cjB2aTdiV0R2a0tHWmFHSThTNkV6cHdzNTFYUTlu?=
 =?utf-8?B?cXJzcXd2MTI0NHdnMVNsc1FDM1lST3I4ZVJyYUoyWm00MnVyYW1Md0JIUU9K?=
 =?utf-8?B?ZUlkajhyb3JXbitFTnVibmFaRHBsMzVMK1llVnpPcG9XVUpzdDJoaFFEckJy?=
 =?utf-8?B?cHJEM0IzK283ZFRUTEFHSG9IblFSR3ozZk9kL2ZVS21sckZueXF3Z1p0OS8x?=
 =?utf-8?B?bGkzMCtqUVQxRXdiQ3I5cm1FQ0F4ODJUY1pFaldOYTBSQ2NZQ0ovU0NVSUJq?=
 =?utf-8?B?U25NUEIrb0gvOGxtWTVwUndyZ0xLeERrT3ZvZ3NXKzFCZFB4MTQ1VG1HaWha?=
 =?utf-8?B?NWR3bTZWaklVSWV3WVpBcFZCT2lyT2cxUFdYd3VSYjlVYS90U2F5M29FOFFJ?=
 =?utf-8?B?TmxvazZHQkVxV2dvL2RJTndhQ3pVZHA5Vm1Qa0s5YU1wTDZxcFQ4Rit2V1Ft?=
 =?utf-8?B?Um1IVEV2RHk4Z3NWRlFQSW9VZStGK04zZE1vMnJDYzBXdm9tMzd1ZVRvU1VP?=
 =?utf-8?B?blNwZEhaQXRBTFNFQ2Y4cCtYNmtyaElFZDcrd0xtMndnREUrVDFFVW83RnJG?=
 =?utf-8?B?WW9OSHp4SHZybUtqMzlrYTB5NGZkU1VSblhBSlhMRTVQekJGbStrQ29ndUh3?=
 =?utf-8?B?WjdhbGo0cXB1K3NwTm9XVWpjbzN6TFp4bjlvNWV4VTZKVzJUeWxTcVdEUDJD?=
 =?utf-8?B?d3FnYUhMR3ltOVNnNzRHYmJDeWFybFRCVDd5NGREdVBnTEI1UTFsMno1NTk4?=
 =?utf-8?B?eDBBdlR3cmkzYnBwcFZXbWFNNi9sM21UTS9ORURzK2paWDlkMDJ0TWpIVzhh?=
 =?utf-8?B?b0NJdll2TlNYQVhzeUhLT21NNjExMDJHck1yUmZBb2JKYlVyeVA2TTNqSjJR?=
 =?utf-8?B?d2tHQ3pQSXlKMTlwR0l1TzZtRVZvMHlNZ3BwQUJWNDRPT3gvU0l0ekF3VjZT?=
 =?utf-8?B?WDl1c2g2K1B1T3BHckxWNm1TOVUvckkxQ3NrWWhNNVd1WnIxWXdiMmY0cDBG?=
 =?utf-8?B?cEJEYzl0dHZ5djdhTlhhZXN2NG1sR2lBeGlzZEZQRldaOTJldk9ia1lQaWhN?=
 =?utf-8?B?WWZiZDFGU3U1NG00RFN1VHQxQ1A0SUdPUElpSStUeHFjL2puUm80SUVHNlJ6?=
 =?utf-8?B?TzRKUHkrUWRvaEpTczBRSmFSc0NMd3BHSjFYa1lKckJ5ZGg0Y09nVlA3RHR5?=
 =?utf-8?B?VnlycFlvdXZvWThibHVqaDYrVHlocUdSQUdjZy9OMXcxMkd1MGlZVVgvTy9v?=
 =?utf-8?B?MEhQUFdnWmp5WTEzdGlNdnhPUXp4TVpZeGdzY2xrdk1BS0lUUzhJM2dtek5F?=
 =?utf-8?B?RlRsY1J1TDF5TkV2V3EvQktRUGJaZyt6VDJaR1h3dFROb3ZsUlhLbDMrYTN6?=
 =?utf-8?B?b3haTjc3dU1SdmllbDh4RjBmaU43LzJpS29kNm5EV3lXZkVlNVErSXY0WlRJ?=
 =?utf-8?B?eTM0N0xIbm1GeHhMRzkrK2xTaElYa3JpNEg1WnBHajVWZUJmYmFhbWUxdlcv?=
 =?utf-8?B?U1JiWWYrcDRGLzc5NWJZbWRmaXd1SExuRWx0UE5abzZvZUJXU0NGWldBekZT?=
 =?utf-8?B?S05YdUV1clBwRmFZN0U0NXB3aDJYNGQ1TEdZSEQ2SG50VG9ySEZCL2NHbm5W?=
 =?utf-8?B?WHkxWS91NlUxSklteHhORHljRE9TUm5LVXIyQkg5dHlvZEtpSlpBajFPeFJx?=
 =?utf-8?B?Z3U2VGpsZ3dBMEFXWUxzYmtEZEVyMVo5SXU2YWIwWklYSmxvS0RYQk14VFVH?=
 =?utf-8?B?ZkNYZlBYai9WcG9TT1ovN25WaUxZR2xQK0NKOXRwZUsxNmFlSTJvM0lQVTl6?=
 =?utf-8?Q?Qiar8NZyCKjgxH6M=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dfa068a5-1c6d-44e9-f1d4-08df552c5b21
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:08:30.7862
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ls9V0TEXaK99c0S3ytihPs18OoTyLhxWik+QtzX6ChPnj9v06CJcXYK/cX3j/FpLBvE4B9vhZKFOgQeEATUIb54AkbxYBRPMcWyMr6jG5hU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAAPR03MB401022
X-purgate-ID: tlsNG-4011c0/1796735316-4BAD4CFC-35FF324C/0/0
X-purgate-type: clean
X-purgate-size: 805
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08/12/2026 1:05 pm, Jan Beulich wrote:
> Latching the current CR0 to set HOST_CR0 in a VMCS is not only wasteful,
> but problematic: The vCPU we're running on may, when it belongs to a PV
> domain, have CR0.TS set. Code elsewhere in Xen, in particular in the insn
> emulator, however expects to have CR0.TS clear except when running in the
> context of a (PV) vCPU where the guest wants the bit set. Use the value
> that trampoline_protmode_entry() and efi_arch_post_exit_boot() also use.
> In fact, introduce XEN_CR0 to centralize which value we want uniformly
> set.
>
> Fixes: 511ab162efe4 ("x86/vmx: Remove lazy FPU support")
> Reported-by: Roger Pau Monné <roger.pau@amd.com>
> Signed-off-by: Jan Beulich <jbeulich@suse.com>

Reviewed-by: Andrew Cooper <andrew.cooper3@citrix.com>

