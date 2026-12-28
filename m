Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43EC606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 11:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=sJuhLMJT
Received: from list by lists.xenproject.org with outflank-mailman.1551693.1723449 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi8hN-0008A1-IP; Mon, 28 Dec 2026 11:15:29 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551693.1723449; Mon, 28 Dec 2026 11:15:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi8hN-00089u-FE; Mon, 28 Dec 2026 11:15:29 +0000
Received: by outflank-mailman (input) for mailman id 1551693;
 Mon, 28 Dec 2026 11:15:29 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xi8hM-00089o-Si
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 11:15:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xi8hM-005v9D-54
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 12:15:28 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b3244c6-8faa-0a2a0a5109dd-0a2a4501ea4a-30
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 12:15:28 +0100
Received: from [52.101.48.66]
 (helo=MW6PR02CU001.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b3244ce-5bcc-0a2a45010019-346530429639-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 12:15:27 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by DSWPR03MB989166.namprd03.prod.outlook.com (2603:10b6:8:361::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Mon, 28 Dec
 2026 11:15:24 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%3]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 11:15:24 +0000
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
 b=S62SoiL0q5uLQ0gGlG7s5czdlNNvjTyMSlm+und4iAV17b4RSOVdHR/hkDhYWyF9Dm4y/EGp1wO9PhC0HsscACZ/yy4/9c88yobPQ7AkjyNlPD40QnGcN/gCFBycKRQZuIUQsiXlRaBKYu6RNMX409y1jyt/ZFbRXiR8Od0ClMETuP17pjsESM5GPwdm+VJqXFjKa6bdsR4ekc9Jb2Nj50NiaHBMnNEBkPQUw67zhuB6AqKqmeGWY8HDbBljAzp203gvPbsqT/1U51Qzq12b2m3Igh9O+LWAApA7FlS6qfjc05F86NwkNIbI21YJ4TDGO+HSz+1LqYYFDrOPdpIoTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Trh5/i1wMi63zX5oTEsbtf51D6veFh7nyG+LfNelwMY=;
 b=zSglt5zb0SRggXex/PceDS3nxu2IhOe4r4BL8h4JZhbYGr50GRatOJ5hYVdiZ3jm/KRmwljWqLVf9bQA6TBY3NFWbER9px4jyhNH9f6zRojnisKnc2CCRzTvVOuVduQa0QnjM/V3JHcUVP37DcD9JNp5Hpr75F9j9k8xdIQLVgLMy2w/0QLWynr9pQxOMZU7tvntELryEivhdIPm6CptpJDeUCFk0WqdHDv50eHT9AMnt4qwAwS7lzA7KX4Iu0EdcJdWi4wJK0PgweXql3KhGJouFpQj4Ac1EgO0AVLkPBhYvkxoCLVk0H0ijRQDKFCKsZTCaa2Z8/2bVo1mj1IwOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Trh5/i1wMi63zX5oTEsbtf51D6veFh7nyG+LfNelwMY=;
 b=sJuhLMJTvWZNo2SJS7zXORsjqrLIZ5H+1SPfBupXv0IFdYB5nLRz+MlZG9DItKKV1Kz7Iyk/Buz77OOKDyuI4Twk3fub9q9CgFRAH21P6vNN3gkuXVsbPxDxz0KIdtBrfzuuC5qM5u0oeCX/xy3+W/gGiou4qCyzgA1yEmt/khY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <aa9b3b9a-4297-49aa-acea-97d4dd5573b7@citrix.com>
Date: Mon, 28 Dec 2026 11:15:20 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Marek_Marczykowski-G=C3=B3recki?=
 <marmarek@invisiblethingslab.com>,
 Daniel Smith <dpsmith@apertussolutions.com>
Subject: Re: [PATCH] efi: Ignore authenticated-write attributes of the
 SecureBoot variable
To: Corentin Oparowski <corentin.oparowski@vates.tech>,
 xen-devel@lists.xenproject.org
References: <1798451227.8631fc262581453bbf619ec5b2062170.1a2bc0becce0005ffa@vates.tech>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <1798451227.8631fc262581453bbf619ec5b2062170.1a2bc0becce0005ffa@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P123CA0021.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:151::8) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|DSWPR03MB989166:EE_
X-MS-Office365-Filtering-Correlation-Id: b45df8c2-8c51-418d-fb8a-08df64d3de70
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|261223233116899003|18002099003|22082099003|10067099003|261026140227099003|261022105027099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|5023799004|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	PM8WHl69gpEGD/ep6VShX02coPHEXoq2PwWJKlvHHhIuCzCUp3rWyIAlApGJbGTPTL8LzG3KE1267XpyWsn81YaxS1uypBSG5Wa7PR25bu72pvmFglH63K9h/IvNdidPyuOP0wawbrn/AGmxucEKtGSnRdnXrnXK4WHDhothMoheZvMd32h9O+gzncFr/00HTGIXxrc141xX8Ogrm6aeuesgwEr01ort6Cx1M0saVJZ16maq7TtnLlrXqMlOZRkNaQeafqatBA4OxiAT3NW//dRdiR6FqEgMLdGzwQ5i6YySD9ZZuvyM0hs5BnDVMRbJArUCmK0TD+aSZbzb1xBS3nWirviJXMQvhFCPwzJH6IFRnIv5Vo0M/y0XXhB6tney2c8Ci0B3/8jRJ8M9IPq+LuFhslwXidw4z884Yehghj4P7m0mo01TxSwQosQLxmy8CoX4y9e5MtpHWNo8qBvbPSXJvai2rE6i5lOIp86Sm0MRJuGr+QOqNzleVsB9+w4CI2BoLedIjSLIkPIwapek9DUV4UjUHFNmoFHRN3HvdV2Sl2hidkrcZjiLNoh47rpYSSxKxcpRL1nSx63OEP3XtJXHjP3530SQBoLhyPdm3+H0sN0dlr27bXM9dk0FsNOBLHrub6slIqyU7NDomPOGwTuEFkm9GCfd3Wmo7DU0mFE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(5023799004)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UVBqNW9ZVFRoaTk4Szd4OXYwOTlkcnhWTFJhWnAvUWU5dXpDMW1YanI0ZnpX?=
 =?utf-8?B?STFBdkRrTlFwc2pnb1B4UWQ3R1JRRVZDTG1hR1p1WkFhbytZc0liZ09QODUx?=
 =?utf-8?B?U0xSVVJrcFdNVzJ3OEg2ak9xU0NjeU5NS0x1K3BCL1RlYlZ3TUh2YXZFOWVN?=
 =?utf-8?B?dkc4SkdYNnhrSWwrRmZ2czhpWjRYc01KTUdaT01qYU9pTVIwTFp3QUxIYTFW?=
 =?utf-8?B?Vk9PQk1sN1FjMWNpWlppMmZVYXdkdmRONHVJUnRPWG5zd1BBWkg0eGhLcWtG?=
 =?utf-8?B?NUJGTldJbG02RUZ1a0JOUU4rOWQwRllBWUJvUFdNcjBneTlBZWRxS0JYelRW?=
 =?utf-8?B?TzlrazA2Rld1N0VsTUxhTWVYUFYzaEp0bTNvQ2V1U3NYVEQwU1FPU3ZlbnYx?=
 =?utf-8?B?ZEo3c2o5aUpOZEtrQ2UyK05HQ2pWcWZTYWhlcy9mR1E5S3Byek5CZmc3dXNk?=
 =?utf-8?B?NWlkNVdZdjFZT0RheE9pL0VRaFFUTE1ZM29BNDlYcjQvcEQ5QVZKRnhaQ3F2?=
 =?utf-8?B?QlkweFFaV2VXQTUvVGVzWnRzZjJlQkhpOEdMUW9jRFBNMnVDbGJzMmN6UllO?=
 =?utf-8?B?SmRZMEFxREZpZENKQkNmdWVCd3l6NEdoN2FlZnZsY2xsRWg2UUsxM1JNWnVj?=
 =?utf-8?B?QlZaSlRFMUExd2w3bjJ2VXBYazlxZFVtY2ZWaHhTQVRlYlF0M2ZMcTB2NGRL?=
 =?utf-8?B?ek13dWdZSmJDL0Q0WTdzR0xlSkd4UmF6bjdvVlRBenFiRXdydFlFQzI1aThy?=
 =?utf-8?B?ZFl6ckFqa092UERMLzlEMUtaRlhHd0J1aDY2U3RZb0VWRHJuNmVGOGpkL1ll?=
 =?utf-8?B?MzlMeEhNNm5aNHR2UEQxRWpLZzFQMlpTWDBkMlU3SklVenFNSXpzbXBjK1FJ?=
 =?utf-8?B?TldERzJUYktmK3RxQTNQTnFKVDZUZTF4eWtFRmhONndqR1dsMjlqSVRUM211?=
 =?utf-8?B?TG9OUVhjVmZSclEyb0hYNEhFNUxBWHZObytvbWlvaVNVY3pSMG5nZ0lKcUU3?=
 =?utf-8?B?U0xKTXFOY0xpaTFkSWlTdUFJZGw1ZUsxdVhHcEpEWk1mSVFBZjMybU5VK2ZD?=
 =?utf-8?B?TU5lUDRNbnMyb1RrUVZDb2ttQWs0UzM1elVpUkJycHViVlpyWkUyUTVQUTNq?=
 =?utf-8?B?Nnh2M3dWMEQ1K1lzY1BBaVAxL3hEUCtlcEs3MUw2VFVGSkd4WDZtQkpGSVFx?=
 =?utf-8?B?WFN5by9TVzBPbUF4dnBoT0NlcmVYYy9IeEsvTVVTZHArc00wMDZ2SHF6bCt0?=
 =?utf-8?B?NFcwMmFIL0RWTkJXQUtrQ2hDNE5aSjlTeDN6SlMvWk1MSDhoSWNzNjBzYzI1?=
 =?utf-8?B?SGl1aTBsM0ZCRGV2a0JiOGNCbTVNcXF6QWFUOVYwZFJzdStmc2ZIK3lhcFJK?=
 =?utf-8?B?RzNmZEc2c0xnR1hlUFF5M1NaZFMwM3cwcHBGRkh0NVVTWUxBRTBDdmVsVmVs?=
 =?utf-8?B?aE1VY3hqTFdXZmFUVERHSWtuQW5zenZWMDZvQkVlVzBHZlBpeXNvM1ExSVBy?=
 =?utf-8?B?WXY1c0VsdHJEL1JGN2RuUkRQbCtabUJqcHNwR1E4TnZKNGVwc1pScVRsT2NB?=
 =?utf-8?B?R1JKZXowMGtqY0trcWNSNXZTL1NLanlMYXJteUkvNmltem1pRFdCdnhCa3Vp?=
 =?utf-8?B?MXlua1hvR21nSzlFT2RIdlFJdmkxemRDMGw1WmIreFlzbFpjc2M0eVFaeVVl?=
 =?utf-8?B?T2VrTVlOdEdLSUtmTUI3YW1nSy82N0NaVVlnYkF4MnA1cjYybDM2SFhUY1Ju?=
 =?utf-8?B?end5Vk4yRHJaQzlFNlUxVTNmWHNrNWhudXRRay8xalpCZU40TmtWUmRtSklh?=
 =?utf-8?B?cHZjVGVjaWMrSzRIOEw3UXRsaWhjYjRFWEtqaUtWeWVEVlh3QTJld3ovd3NZ?=
 =?utf-8?B?eHh6Z2xKeGxOVnROcnRvck52cUxBOEpBSDM4WTNrZCt3Nnl4WVk5U1dqcTVs?=
 =?utf-8?B?M2NGVHFEVG5laVlDK2FWczhHTm5iaHZSZC9BbUl5dGlCRVdDZ0tFbitEODNT?=
 =?utf-8?B?WWVZZllzdnduYWNNUitIdy8xT2NuNUVidzViL0FQRlNsd3FCblpBdFJzY3FV?=
 =?utf-8?B?K09Tdmw0Zk9hZHVSTmpZNjhYbGlmc3oyODVlV01IVU9icjAyczFQbldKaU1q?=
 =?utf-8?B?MG54NWVMMUNHVzBPK1BOVU42ckordUxPS1Zza05OUE15Znh1SXUwcW9ETjJ0?=
 =?utf-8?B?N281RWc2ZnlxRmllRythemxRS1M1b1RHQVRMNUhkdEVDM2w0Y040RzV0eTZq?=
 =?utf-8?B?KzhHUk9ldWFoYm1qemV4UDNOUEsybzhWTSs2VEZVbEU1anBMSmdObnJjdS9l?=
 =?utf-8?B?bm9tK1NNMEhMNGVDUFZhUUNtNitCb1dhRHdQSnZFaDJHZXEyTTNPZz09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b45df8c2-8c51-418d-fb8a-08df64d3de70
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 11:15:24.3563
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jlFdO75Qh1zhM54GZe6OjmR9etyO6gh9aStFSieag8G+wXCwsprMvenVVgdGxHx8265TpakbACtsIW4Z9+JxV2M5y9oqMeWBj3oh1Gfr+g8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSWPR03MB989166
X-purgate-ID: tlsNG-d62444/1798456528-BE0D55FD-A2B5D89A/0/0
X-purgate-type: clean
X-purgate-size: 3265
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 28/12/2026 9:46 am, Corentin Oparowski wrote:
> The Secure Boot state is given by the value of the SecureBoot variable, but
> init_secure_boot_mode() only trusts a value of 0 (disabled) if the
> attributes are exactly BOOTSERVICE_ACCESS | RUNTIME_ACCESS, as listed in
> the UEFI specification.  Otherwise it assumes Secure Boot is enabled.
>
> Some old firmware additionally sets EFI_VARIABLE_AUTHENTICATED_WRITE_ACCESS
> on SecureBoot, so Xen wrongly assumes that Secure Boot is enabled.  Tested
> on a Dell Latitude E6430 (attributes 0x16, size 1, value 0 with Secure Boot
> disabled in the firmware setup); other old firmware may be affected too.
>
> The authenticated-write attributes only control who can write a variable:
> they make it harder to forge, not easier, and say nothing about the Secure
> Boot state.  Mask them before the check.  This covers both the
> counter-based attribute seen here, which UEFI 2.7 (section 8.2) deprecates,
> and its time-based replacement, which has not been seen on SecureBoot but
> is equally harmless.
>
> Any other unexpected attribute still results in Secure Boot being assumed
> enabled.  This includes NON_VOLATILE, as the firmware recreates SecureBoot
> on each boot and a persistent variable could have been planted.  A value of
> 1 is still always treated as enabled.
>
> Fixes: cb41b4ce14a9 ("efi: Add a function to check if Secure Boot mode is enabled")
> Signed-off-by: Corentin Oparowski <corentin.oparowski@vates.tech>
> ---
>  xen/common/efi/boot.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
>
> diff --git a/xen/common/efi/boot.c b/xen/common/efi/boot.c
> index 345dcc0bd4..13e985e3d5 100644
> --- a/xen/common/efi/boot.c
> +++ b/xen/common/efi/boot.c
> @@ -976,6 +976,15 @@ static void __init init_secure_boot_mode(void)
>  
>      status = efi_rs->GetVariable(str_SecureBoot, &gv_uuid, &attr, &size, &data);
>  
> +    /*
> +     * Some old firmware (e.g. Dell Latitude E6430, 2012) also set the
> +     * AUTHENTICATED_WRITE_ACCESS attribute on SecureBoot (deprecated,
> +     * see UEFI 2.7 section 8.2): it only restricts writes, so ignore
> +     * authenticated-write bits.
> +     */
> +    attr &= ~(EFI_VARIABLE_AUTHENTICATED_WRITE_ACCESS |
> +              EFI_VARIABLE_TIME_BASED_AUTHENTICATED_WRITE_ACCESS);
> +
>      if ( status == EFI_NOT_FOUND ||
>           (status == EFI_SUCCESS &&
>            attr == (EFI_VARIABLE_BOOTSERVICE_ACCESS |

You must CC the relevant maintainers.  See the MAINTAINERS file.

Linux doesn't do any attribute checks, and I can't find anything in the
spec which makes such a requirement.  Indeed, the spec states that
APPEND_WRITE is the only attribute which will never be returned in
GetVariables()'s Attributes bitmap, meaning that all 3 of the
AUTHENTICATED_* states might be.

EFI_VARIABLE_AUTHENTICATED_WRITE_ACCESS needs a /* Depreciated, removed
in v2.8 */ comment adding to it's definition.

Linux does check the SetupMode variable (which, confusingly, covers both
Setup Mode and Audit Mode).  In this mode, variables can be written
without authentication.  SecureBoot mode should be considered off, and
must not be suggested otherwise to the rest of the system.

~Andrew

