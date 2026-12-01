Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5171D606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:57:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=0pYQshEn
Received: from list by lists.xenproject.org with outflank-mailman.1508554.1701465 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYNPh-0000n3-Fk; Tue, 01 Dec 2026 12:56:53 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508554.1701465; Tue, 01 Dec 2026 12:56:53 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYNPh-0000mw-D3; Tue, 01 Dec 2026 12:56:53 +0000
Received: by outflank-mailman (input) for mailman id 1508554;
 Tue, 01 Dec 2026 12:56:52 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xYNPf-0000mo-Q8
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 12:56:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYNPe-007mWt-VE
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 13:56:50 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b0ec3f5-2eae-0a2a0a5409dd-0a2a45068420-46
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 13:56:50 +0100
Received: from [52.101.43.11]
 (helo=SJ2PR03CU001.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b0ec410-195a-0a2a45060019-34652b0b4ec4-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 13:56:50 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by SA3PR03MB7417.namprd03.prod.outlook.com (2603:10b6:806:39e::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 12:56:45 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 12:56:45 +0000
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
 b=exHGqoM5KJBA6rZ/fnG2yzzI+0xNflFkPMT0N1uHH/q+BARNHa77PF373DhHO99dOfSCVQuxqX6KwJGbSGonmggwHbnc4h9aqHMS/r1HLZ9/EBv0kaYDGsmxSlx4t0nBkZZL+1k3sM4EtAmE++Z/KLrAkVUGJ9e/GcljcY3mb/46XNz/cdrN6AfA/uXqqMiCzS+jQGa1yqfMgzgTIaWWZHSiTQUwT0i7K6/Qkyo3PPxlVhA1mOQVi9RAeW83a1/tASUgx53SobDHxpn5wLqq5/dHsajknpagnrwb/m5dK8uglcS0nipqPl7Imtu2HCRLtpX8Kb827ZdfAUM3sGW2Zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7FAmvZYC7GjiXFP8NVKBWgezs7LuWKQkO7oDIKsnubo=;
 b=wurqfTI+nLSv0ep9vIlVAx/ftdy35XHyXp3KBg58T6IjUZsZdPmBqXp4ovymr+xOFWaYH/KB5sJlrpK7tTRr/X0RUNKpf/B3oYvCaUTnj4f4r9nwV+5mrrz8yu6K9U/UIQxBXb2S+cSQthZCpF5k8pS6tBtoxB7c4SKU1+BFvxJdYNlTLqrhUwIaoilexa0ytZKjKwRCvXwMRjAuOCLi1zpOk8V548iSboP2RRPUH/F8JG0Z4I9hnadcERMZLC5izvSxTA5lQu6h6xbAKMGzNHsCapGzqs8LAyaH8QJH7VsDOzf9Vb0EgQ0Zr5rhSO9S4+j4TsdZIY2R2VwcGGqFWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7FAmvZYC7GjiXFP8NVKBWgezs7LuWKQkO7oDIKsnubo=;
 b=0pYQshEnlx0QZvkXdI4wAGxuxsMsfVXGfuNRq6ULjJ6tenrlzSryfVu4XmlVDK2PT9+USr45+xwar9mu6b25SsExxlF9c6MsIUndokENBbZq5h6ss/IhfbrbOiwoX+4SvEZHTo0mZQs8xOAwXjrtVk8Fva+St4rHi6EoB6k4uRU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <a7790622-5daf-483e-8f04-ea2bbc27dff8@citrix.com>
Date: Tue, 1 Dec 2026 12:56:41 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Daniel Smith <dpsmith@apertussolutions.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>
Subject: Re: [PATCH v2 08/14] XSM: pass just SBDF to xsm_{,un}map_domain_irq()
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <ef09b072-c935-459e-bf8b-81c96ff9cc46@suse.com>
 <f72a1f61-b258-4f7d-b61a-6ba04cb11207@suse.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <f72a1f61-b258-4f7d-b61a-6ba04cb11207@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P123CA0345.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:18d::8) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|SA3PR03MB7417:EE_
X-MS-Office365-Filtering-Correlation-Id: 6f4aedb7-653f-49aa-4981-08df4faa8de0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	pIexB40AxzF5VUihpKaQRYXx4aruqDfgasHu4ovQhlJjTmOgKquz7WfmJnJCrq/EMqVZ62dZ4aiMhicZ6yo8EjtR+QRB5zdEznS8i0jVfXwqcTYShLliJY3BVtvYHahgXkU2kUmH+0jNmySk1AIFYvdjjdnRSRbJcDgmvjtIKtmxuAnXOEJrNNz86u6zrMsmOX0flKK82Bm9ubfGtwVWx8riROmteIOYvbLtEhnMOJOKSsNRsAZxyoE4uFNBAxOjAVfA0ciRqZvaFl+gUz3CcM6HS1pBfzGLGzTHpYW86z71cZiyCs/1nIXIw5vGRbSlnadwSZ8CIfnLvWu3n9R1G2MYKBL6hqvDyl7kqLC9d0rd6c1kNQUO2ENAXdDpRIJFvSzidlOO8DEw02eXJsf4q+H3HuaanmFd/TZzd/hD2icC/7FxMsa8DNbexIQH5VuG6wPKdY9dlweUOu08ZSPLDFicIJykw3+MPI54tdQgTGDMg45G+vy9HSNNxxIuVhpj0Ov0ydQbczj3uRW6nPa8a01qSXnhOuDx0LGHusE9ETH5u8Mm0/rWH2lFd15J5srSL8mAPXiYldra4gTY8e9f5Iezi4g46ZJps/0/NUWdwmsMIIH8ftkosvvGHq4GLhqBtFsj992ckKi2KPftK2UT9szV+rWs54jYtr0T1+0Go1g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Mnk3RDVkKzlWVnp1Q0YvclI5RlNDeGRkUVdqdFppZjUvRHdnVHpVZUlYSmlo?=
 =?utf-8?B?TUhQbmlSVGtTVS93OU9mMWQvTGFPVE94bWg2cisyZjhFQ2VKd0lMYjdEa1d6?=
 =?utf-8?B?Q3lTNy8weXZHbXZiQzRRY3ErT29pRjJVZGEraTRzcHUrT2U2ZzFaa3B6ajFX?=
 =?utf-8?B?ZWtrd0xtVUFxSzNQeUlpMmpqSXUxdVJBMmFjUzJtdWFud3pwVlFXTUplY2Jm?=
 =?utf-8?B?TEJ5UEd3MmVja1p5a0hRSDZXMmJYenhmTTBuaVdVZTFQWis5QU1LblpwbC8y?=
 =?utf-8?B?bHZNRlVNaDh1TGU1NnNSbjkvSk11eWRHQi9YTmFPYUJycWNCaUJJVHdvclJx?=
 =?utf-8?B?WjhGR1ZHaUExb3JsNTVaYzdwUnVsL2Ird1dlZUMzOTJ3UWp2a3pGdkFoKzVr?=
 =?utf-8?B?Si9WKysvMGljS1IwdHRtQXk0VVhPVDd5YUNsUTR6QXNRWXU3Yi9kdmp2ajRD?=
 =?utf-8?B?aHBtbndKaWxHalNTNEdFNDJPTHlmNDVaVEcraFhidEVRdThNZnFNbDdiY21D?=
 =?utf-8?B?VXlRS2lFZDhYMFR3ZDdEUFAwR1RkbGxJQkt5YzR1dUVJazFhQjFwMWdtVWNX?=
 =?utf-8?B?YWk4ekQ5d09wSHJMOU80RStWRmpyL1hQbTFvSWlKVE9PRlNIdlpkdS92TXps?=
 =?utf-8?B?SWRIV1FUV1I2K0pXeUhKOVk3ekl3cTFSd3hra1kzSHA5eEc4d0E3dkswcTNv?=
 =?utf-8?B?QlIyMjlhT0pLVEtIUVpiWm8wbXEwUjdIUy9BUG15WVl3KzdBUDNmUmwvSi9D?=
 =?utf-8?B?UWN6Rko4U09yZHFkbldSM211TytUZWVzZXBkVXUrblpkY0lualhuSXc2T2Rn?=
 =?utf-8?B?VUpFTmJYc25PbTRsWldXR0I4c3FMWGtVVDhEcGUyWlkxVVFOUmgrd25hV3V4?=
 =?utf-8?B?WlFzYW92Y2ovT0YrOWp0WGFXaEpSditycFFkWkxZMTM1RE53V1VKMGZiZXZr?=
 =?utf-8?B?VG5CczRlNzlXaXVVbE9KVXhTQnhRUkorNUpnYksvTlJ3UzExTkpBdCtyd3pt?=
 =?utf-8?B?R1VHeS9VbGRMOVJiVXdwa21LdlhEdzZVaVRoRkkybllLRmZ2L3NpQ0N3TjZP?=
 =?utf-8?B?QXNvM0UyMitUSEtzRUR4VTUxUnd5TGIzVUppc1dUS1FEdWc3ZlhlZExubCty?=
 =?utf-8?B?eXBzWlNNLzRzNm9kdXBURmtJaGRTTjlxTW5pYVkvMWxGbFlKWThZL2kxS0RV?=
 =?utf-8?B?RE8wQVZCNWxVUzdSV0VkS1pmWkZyY1lLbEhsbmREaUpBOEY0TWYwYVlEVWlz?=
 =?utf-8?B?TUhCWFI4TU42Z0Q1azF6cXlrbUZPUCtjazlseDJuSU55aC9WQzIvSGR3S29l?=
 =?utf-8?B?MDdyS1dQODJ3S3BjSndGMFUvS1NCamhxbXFzeE9SV0FaTFQwN09XUmxlS0xC?=
 =?utf-8?B?WmxkbnFSUlVPM0plNFA4M2hKUUZGb0ZXaVpHaHdLMHU2S01pcERWcmpqaVJ6?=
 =?utf-8?B?bXJZVzFhY29xb0sxK0RRMzl5S3V2QnIycElJcjZKMlVNeGFyVkZmSFUrT0Zp?=
 =?utf-8?B?c1VrRmFRcUVsc1I5Q0ZFdE5oN2xSdGkrcEhPT2hZb09pNGlwZkN0L20vbzhE?=
 =?utf-8?B?T1JaaW4rdnBKQTZ4YWV3THFQYlB2TzRQWXg4ZlBFcEI0WTZHYkEwUHJYRVA3?=
 =?utf-8?B?bjBOeXg0aDZxSldxWm40eFhlMGlIRHJoNHRMa0QxZ3d1QzA2KzBnb3B5VE0w?=
 =?utf-8?B?dTlHS1NBT0hPcnNSK2RNZTJJN05zdUk2eXE4TWY5UDFHQW9GS3F1c3BXdTN5?=
 =?utf-8?B?d1pXR2lpdEkvbUJPV3VuMkFQYitPbW9hZHVwZk41aTk5NitXcStKYW9kQ3JJ?=
 =?utf-8?B?QTJkdXY5M1BCdDFSTWh4UWZ2NDhGbWZtb2ZEd2JCVEszdFJiaU9TK3E3K2Ew?=
 =?utf-8?B?QkRCOTg3eVA2S3NOVlFxYVZzWWxjMXZDWmNUTnJ4VU5LR01WRUNvMS9Hc1pw?=
 =?utf-8?B?RmxQblZ0RWpQbnM2djFWYTdkQ0tyckh6WHJaVUdESERSVWtXdmlsdDZUOFpP?=
 =?utf-8?B?VksxZ3Qrai81Q0NwbElwbXY4UEZnNEFSbEJMOS9JQ3RyM1BiWHViQWg1V2Nj?=
 =?utf-8?B?Y1oyTTkvVXY4S21aUml1b0xLdURFSWsreUpaUlkyTENuT1Bvam9FQ2Nod1o1?=
 =?utf-8?B?ckMvUVd3eDl1MjB2N1ppbEFCQkQzWEtXTFdUdjdGN2R0UTJXeEFzd1EwaG8w?=
 =?utf-8?B?U1RQQ2hiQ1JBNG9kVlpLZzRGUlp5NVpaRTBiT0FhK3RiR0FmUDNPQXljd1dZ?=
 =?utf-8?B?Y1pqYWhjaGZVWEJrc3JvMENackVObS9yYXNhQWducVdGMkF1VGpjbnJTMURh?=
 =?utf-8?B?aTdDK1ZxWlFEUmUyd3dwcGVibUhWOHlockZMZTkwS2VZNFRtUnNGcjkwZUNK?=
 =?utf-8?Q?OeVHiB++YRSt5aX8=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f4aedb7-653f-49aa-4981-08df4faa8de0
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 12:56:45.3973
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: soRhFvd0K9PUtwnhRJgCkYwrv4+QbYLiBmuQjYNEljPWOGJbpmiq/ZUb4e+6L6j/96Ps1o//7xVGCPZ0r8C+iP6f/jTdAKJis7qk8h6D5bo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR03MB7417
X-purgate-ID: tlsNG-16d1c6/1796129810-1F4C977B-0B2B1112/0/0
X-purgate-type: clean
X-purgate-size: 5703
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,UNWANTED_LANGUAGE_BODY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17/08/2026 9:54 am, Jan Beulich wrote:
> That's what Flask needs, and by unifying the hooks flask_map_domain_msi()
> can then also serve both flask_{,un}map_domain_irq().
>
> Signed-off-by: Jan Beulich <jbeulich@suse.com>
> Acked-by: Daniel P. Smith <dpsmith@apertussolutions.com>
> ---
> How come Arm doesn't use xsm_unmap_domain_irq()?
>
> --- a/xen/arch/x86/irq.c
> +++ b/xen/arch/x86/irq.c
> @@ -2214,7 +2214,7 @@ int map_domain_pirq(
>          return 0;
>      }
>  
> -    ret = xsm_map_domain_irq(XSM_HOOK, d, irq, msi);
> +    ret = xsm_map_domain_irq(XSM_HOOK, d, irq, msi ? &msi->sbdf : NULL);
>      if ( ret )
>      {
>          dprintk(XENLOG_G_ERR, "dom%d: could not permit access to irq %d mapping to pirq %d\n",
> @@ -2442,7 +2442,7 @@ int unmap_domain_pirq(struct domain *d,
>       */
>      if ( !d->is_dying )
>          ret = xsm_unmap_domain_irq(XSM_HOOK, d, irq,
> -                                   msi_desc ? msi_desc->dev : NULL);
> +                                   msi_desc ? &msi_desc->dev->sbdf : NULL);
>  
>      if ( ret )
>          goto done;
> --- a/xen/include/xsm/dummy.h
> +++ b/xen/include/xsm/dummy.h
> @@ -470,7 +470,7 @@ static XSM_INLINE int xsm_pirq_mapping(
>  #endif /* CONFIG_HAS_PIRQ */
>  
>  static XSM_INLINE int xsm_map_domain_irq(
> -    XSM_DEFAULT_ARG struct domain *d, int irq, const void *data)
> +    XSM_DEFAULT_ARG struct domain *d, int irq, const pci_sbdf_t *sbdf)
>  {
>      XSM_ASSERT_ACTION(XSM_HOOK);
>      return xsm_default_action(action, current->domain, d);
> @@ -491,7 +491,7 @@ static XSM_INLINE int xsm_unbind_pt_irq(
>  }
>  
>  static XSM_INLINE int xsm_unmap_domain_irq(
> -    XSM_DEFAULT_ARG struct domain *d, int irq, const void *data)
> +    XSM_DEFAULT_ARG struct domain *d, int irq, const pci_sbdf_t *sbdf)
>  {
>      XSM_ASSERT_ACTION(XSM_HOOK);
>      return xsm_default_action(action, current->domain, d);
> --- a/xen/include/xsm/hooks.h
> +++ b/xen/include/xsm/hooks.h
> @@ -71,8 +71,8 @@ XSM_HOOK(int, schedop_shutdown, struct d
>  XSM_HOOK(int, pirq_mapping, struct domain *, bool)
>  #endif
>  
> -XSM_HOOK(int, map_domain_irq, struct domain *, int, const void *)
> -XSM_HOOK(int, unmap_domain_irq, struct domain *, int, const void *)
> +XSM_HOOK(int, map_domain_irq, struct domain *, int, const pci_sbdf_t *)
> +XSM_HOOK(int, unmap_domain_irq, struct domain *, int, const pci_sbdf_t *)
>  XSM_HOOK(int, bind_pt_irq, struct domain *, struct xen_domctl_bind_pt_irq *)
>  XSM_HOOK(int, unbind_pt_irq, struct domain *, struct xen_domctl_bind_pt_irq *)
>  
> --- a/xen/xsm/flask/hooks.c
> +++ b/xen/xsm/flask/hooks.c
> @@ -1030,17 +1030,14 @@ static int cf_check flask_pirq_mapping(s
>  #endif /* CONFIG_HAS_PIRQ */
>  
>  static int flask_map_domain_msi (
> -    struct domain *d, int irq, const void *data, uint32_t *sid,
> +    struct domain *d, int irq, pci_sbdf_t sbdf, uint32_t *sid,
>      struct avc_audit_data *ad)
>  {
>  #ifdef CONFIG_HAS_PCI_MSI
> -    const struct msi_info *msi = data;
> -    uint32_t machine_bdf = msi->sbdf.sbdf;
> -
>      AVC_AUDIT_DATA_INIT(ad, DEV);
> -    ad->device = machine_bdf;
> +    ad->device = sbdf.sbdf;
>  
> -    return security_device_sid(machine_bdf, sid);
> +    return security_device_sid(sbdf.sbdf, sid);
>  #else
>      return -EINVAL;
>  #endif
> @@ -1066,15 +1063,15 @@ static uint32_t flask_iommu_resource_use
>  }
>  
>  static int cf_check flask_map_domain_irq(
> -    struct domain *d, int irq, const void *data)
> +    struct domain *d, int irq, const pci_sbdf_t *sbdf)
>  {
>      uint32_t sid, dsid;
>      int rc = -EPERM;
>      struct avc_audit_data ad;
>      uint32_t dperm = flask_iommu_resource_use_perm(d);
>  
> -    if ( irq >= nr_static_irqs && data )
> -        rc = flask_map_domain_msi(d, irq, data, &sid, &ad);
> +    if ( irq >= nr_static_irqs && sbdf )
> +        rc = flask_map_domain_msi(d, irq, *sbdf, &sid, &ad);
>      else
>          rc = get_irq_sid(irq, &sid, &ad);
>  
> @@ -1091,32 +1088,15 @@ static int cf_check flask_map_domain_irq
>      return rc;
>  }
>  
> -static int flask_unmap_domain_msi (
> -    struct domain *d, int irq, const void *data, uint32_t *sid,
> -    struct avc_audit_data *ad)
> -{
> -#ifdef CONFIG_HAS_PCI_MSI
> -    const struct pci_dev *pdev = data;
> -    uint32_t machine_bdf = (pdev->seg << 16) | (pdev->bus << 8) | pdev->devfn;
> -
> -    AVC_AUDIT_DATA_INIT(ad, DEV);
> -    ad->device = machine_bdf;
> -
> -    return security_device_sid(machine_bdf, sid);
> -#else
> -    return -EINVAL;
> -#endif
> -}
> -
>  static int cf_check flask_unmap_domain_irq(
> -    struct domain *d, int irq, const void *data)
> +    struct domain *d, int irq, const pci_sbdf_t *sbdf)
>  {
>      uint32_t sid;
>      int rc = -EPERM;
>      struct avc_audit_data ad;
>  
> -    if ( irq >= nr_static_irqs && data )
> -        rc = flask_unmap_domain_msi(d, irq, data, &sid, &ad);
> +    if ( irq >= nr_static_irqs && sbdf )
> +        rc = flask_map_domain_msi(d, irq, *sbdf, &sid, &ad);
>      else
>          rc = get_irq_sid(irq, &sid, &ad);
>  
>

From AI review:

- d068e967e8 (XSM: pass just SBDF), xen/arch/x86/irq.c in
unmap_domain_pirq(): the argument changed from msi_desc ? msi_desc->dev
: NULL to msi_desc ? &msi_desc->dev->sbdf : NULL. If msi_desc is set but
msi_desc->dev is NULL, Flask used to fall back to get_irq_sid(). Now it
gets a bogus non-NULL pointer. HPET and VT-d IOMMU interrupts have no
dev, though it looks unlikely they can reach this path. msi_desc &&
msi_desc->dev ? ... : NULL would keep the old behaviour.

~Andrew

