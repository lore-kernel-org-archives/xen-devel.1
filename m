Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB90F606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 01:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=jMnbHR7m
Received: from list by lists.xenproject.org with outflank-mailman.1531131.1713690 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdH7Y-0004Zw-8t; Tue, 15 Dec 2026 01:14:24 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531131.1713690; Tue, 15 Dec 2026 01:14:24 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdH7Y-0004Zp-5T; Tue, 15 Dec 2026 01:14:24 +0000
Received: by outflank-mailman (input) for mailman id 1531131;
 Tue, 15 Dec 2026 01:14:23 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <milan_djokic@epam.com>) id 1xdH7X-0004Zj-5w
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 01:14:23 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdH7W-00GG69-BR
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 02:14:22 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <milan_djokic@epam.com>)
 id 6b20945c-e002-0a2a0a5209dd-0a2a4505d8ea-10
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:14:22 +0100
Received: from [52.101.66.133]
 (helo=DUZPR83CU001.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <milan_djokic@epam.com>)
 id 6b20946d-4cb1-0a2a45050019-34654285ec93-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:14:22 +0100
Received: from AS2PR03MB9587.eurprd03.prod.outlook.com (2603:10a6:20b:595::7)
 by BESPR03MB470739.eurprd03.prod.outlook.com with HTTP via P2P;
 Tue, 15 Dec 2026 01:14:20 +0000
Received: from AS2PR03MB9587.eurprd03.prod.outlook.com
 ([fe80::daa7:3b97:acb3:67d5]) by AS2PR03MB9587.eurprd03.prod.outlook.com
 ([fe80::daa7:3b97:acb3:67d5%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 01:14:20 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=epam.com header.i="@epam.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vv8kpSiSuZrGgq+rVzaXcaCzjieMwUSTuFvFIlqL6f4eMpUFA4O2s50dfP3b4PR4/ms5uk4+XcNirr2fb7yeeel0p8NJYUmZMFZH+PkRLvM4AW0duRx8T5OLFkGtj9SSc0ARs4qSBBHUAjZkjXJj7PqvvWM0eEgkNEt4WMi/7ZZ8FZNQDFnHdBd9I6iCkQ34XnaV1obwcewFE6q5kq0KkpRM/onyV6I6vG+s7DhQ+CtzgPAL2x/rHQep26Bksme69tz8mMvBn0ejlw34QsMC/35PhekxD1xe/F9MsGsjHiBlIAo9rKlOMMHaBMkT3PDoLD0l+Paaxi8Ttm1gR+FmcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IIz2QlJBsTFmS+HVh6RxfeTKPrbevGPBAL0V5pD3VgU=;
 b=lPYgei/wSCLqZdq3xpM2KjmPmUz6Jku/MtXkAGkXPY517Ytctx2ZBFJVJGQjOKprfgGXMOkqo3b5caYaw+WnYEaSE7kaMSriXWKEUe2r0safPhMwh4onzAiQii5vBbZhjZrqVLXcvYSSCrzYpJcWonQWtdkECIx7WviSK5GXfgm5BfY0+pAIZki0O9vElWBOXGUj6F9SV4gQLV8Z02uSjGdt8nQ+tEOBgL38hFj3B/xoJZSvWLMiFVB0w+OpYoHgjA2e1MTbczKjDagoVKAGNDR1kFTAt/af1/DkUYq+lRF47ST0f3hLL+Ppv7FeqO5LGRHusu9Tr9tangleTb8NaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IIz2QlJBsTFmS+HVh6RxfeTKPrbevGPBAL0V5pD3VgU=;
 b=jMnbHR7mBkzuCLR+ew2U9KY0MvP0eLHgtIKu0gpu/Sib6mV9kd2RZGZ0VfAlze4428EILek1AQjbKPkQPfYhXoOwuRzYgjP9HKQxSKybvQA3LTZNrlOdG72BtKtJdLJxW7HyFriZ3aKxCSi0RdwJXdl+0P/m1nRoZUHiqLYymfV+aHM3AQ2XEmZDj11z2Sf6mjDN8/MfB4st7JEgRGr9I82Dxl1Wt8VVbXROoiW0QL1vUxW4+rqlyZklOoXFHCAYHJwxgU5Td0wSFdkWy6wtUpAiou3kmI2eK88AUehzBISUErIRNCJEV/L+wkHAcxks6Apl6a75oo3nR0SQ2jNCHA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
Message-ID: <562097bb-8e03-48fc-ad72-705c7add100a@epam.com>
Date: Tue, 15 Dec 2026 02:14:19 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 06/22] tools: Add XEN_DOMCTL_CONFIG_VIOMMU_* and viommu
 config param
To: Anthony PERARD <anthony.perard@vates.tech>
Cc: xen-devel@lists.xenproject.org, Rahul Singh <rahul.singh@arm.com>,
 Nick Rosbrook <enr0n@ubuntu.com>, George Dunlap <gwd@xenproject.org>,
 Juergen Gross <jgross@suse.com>
References: <cover.1793726692.git.milan_djokic@epam.com>
 <d4f53b05a484bbb0d95cd539af889b21f3748bcd.1793726692.git.milan_djokic@epam.com>
 <1796206982.8631fc262581453bbf619ec5b2062170.1a23647740a000637a@vates.tech>
Content-Language: en-US
From: Milan Djokic <milan_djokic@epam.com>
In-Reply-To: <1796206982.8631fc262581453bbf619ec5b2062170.1a23647740a000637a@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AS4P251CA0020.EURP251.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d3::9) To AS2PR03MB9587.eurprd03.prod.outlook.com
 (2603:10a6:20b:595::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS2PR03MB9587:EE_|BESPR03MB470739:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7fe2e084-5dec-4762-bf89-5ba359b5be1b
request-id: 2eaaa389-808d-45e5-2082-08df5a48bf2d
X-MS-Office365-Filtering-Correlation-Id: 2eaaa389-808d-45e5-2082-08df5a48bf2d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|10067099003|261026140227099003|261021121427099003|261028144727099003|261102123227099003|261022105027099003|261009223027099003|6133799003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	iZGtmc7CyjvxFjR+Xpr89Q6rMbQQbA7LnCJmWH3PNMHK8RJkRA4ls9NiZlQZcdwxpk/zczox/kNXIuHf8q6M0x2shK80hqLBZdBavwDa12Y69w1G/oGKYunsz6qGbimCdzT+t3BH+sq/jpEIeBvXT/8StSZXtk50UdnvUeegzT9OrNjdW/ZOeqgWaeyySTuNTdlD7lkOGw7n4qNRYDiSLpzaKb1sA7gmgm4CKGYnsLw5SjKq1Ia1f2jIPE0jsEprJzeSEK0XLFxMzN1AbWBRwdhGcHxlxVHfwlPIT6NSahLts0RFMKCVJQGxO+ZKFfTWM6aJchv1ShUVgFS7KeTv5TRCuLxFgbeLVTvR3wUc9DBNUFTbsifwbYdb4k2f7fA/UFSiHnu6DpeK4mgjrVFPc5KRldFP1yMjVXXVkIgOGt4P8t6lf63omvgDqaKtM6lw2rcLIhAEC56Y2F+UlllfbSIFaRtb5EOpS9M9T7jmfzfqLbsBAwpsMtbt6JRAo+QrnzfK14qy5CSuJBmSY21SqsGC3eMnlvrez1XaIXRsg7AA1k+jldDtC8rjVEIzFi8u3R7nUcOz6nXwzKGR6ByIg7q7/yhiMBKj8Dw3EDmZk9z164u97zWr0/PUS4sJd0xtkMndyp8rc6p19ERZ0JTkroZ+5UsQUFqUmNB9hUThX44=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(261026140227099003)(261021121427099003)(261028144727099003)(261102123227099003)(261022105027099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QSt2V3V4UDdOK0g0SzVPL2dSVFN3TGxxa2tMWE9pSjllMHJrUlpIbGhBaFB1?=
 =?utf-8?B?dGtVTmF5bGk1VW9XR05oays1TldvaEVXUTJOeVpqc25JM3RnWmo0dVRHTnc2?=
 =?utf-8?B?cWNlanBvSEh3MUhOaXlSNElJYlY0aFVCZGVwdU9DUkZkVW52VlJMbmkwaEo5?=
 =?utf-8?B?RTQwNDZXcklaVEgwNVdaeVBUYllSNFduNVQ3b0tpUmZuZ2ZRQUlrTVc5UCtY?=
 =?utf-8?B?T3RPRlZjS01rRlE1NU9DcWFFckQwak5pcm9nZU50RWdFakMxblVHREdzY0N4?=
 =?utf-8?B?WkFDMUpSRzFaQWR2b1Q0Z1lxNnY4VURLTXduU3NRUWhuT3pxWkhJQ2RUU2la?=
 =?utf-8?B?aFZNOXlaeDRTRGRyNFhEbHFjNGgxTGUvZklPK2RrNVp5bmtWUURZZVloT2x6?=
 =?utf-8?B?WnZwQlZlN0xhRmRzUzNHZFFMSnZhRVNSdUdSZTc1QllDcDE2YmVwalFydHVl?=
 =?utf-8?B?ZFV6bDFuTlJJMTJiWFNPdkJQK1ZpVXRzenZ6QzJPTDZhWmIvbE9lR0U4NVFW?=
 =?utf-8?B?WkkzemNDRE96bmxJc0xObVhHUFFQc1hyS1VRa25hclhyL3lselgxTXk1WWlJ?=
 =?utf-8?B?WERUN3NXcjZIM3FDYzZYYnpzUDdqUUllSnVERkV4dks3KzlyTjdrUUhia2Jm?=
 =?utf-8?B?UEZCQTVTdnRoL0ZPUUpacnNTM1p0dHYxVXdReWtoSDllSldoU3E0UHU0WkJU?=
 =?utf-8?B?NjN6STJzb3hPcnNYMlJ3Mm1qOGprMm9wYUFKOU82VVR0VEZqKy9tN2hMV2FB?=
 =?utf-8?B?OTlPM0xnQ25NRjRWd2JXUHlLNlQ1c2I5L2hqSUJuSlppM2lwcE1HbFNxbVlk?=
 =?utf-8?B?SytjVzVFOTQzMTYrQ3ZRQjFGbjY4MXBlUjA2cVhoZk5yV0V1d056aXZ5bUp1?=
 =?utf-8?B?MStacE8rU1Nwa0JlZUg5alFHZXFhSlVrdThURzExZmYwVUNVWHF6NUZhdUcr?=
 =?utf-8?B?SERyeTNKVlU3cGdIVEp5OUYrRXVBUkltT3dSV2R6WC9uYmRHUm9HdVhmNWww?=
 =?utf-8?B?a2xZMys0TS9xaVF6TEdHN0czUWJWcGFUNm44ay80enc3QUZmUTgzNWFZc0VZ?=
 =?utf-8?B?bEdRcDREcHB1R0xPZHdaY1dZUGxHeXJyN3ZJV1JiY1puMVZBRzBncUtUWVZx?=
 =?utf-8?B?RTBYYlRKMkY2TzZ4OVc3UjVZUXNGL2h1blRDK0pBL0xOaHdodCtoWGZlQnUr?=
 =?utf-8?B?ZlRmUzFpeE9ZdzhJMktEcUtwcjhlNjhHbmlidHN1MnZXN29wK3B2NnczYTVE?=
 =?utf-8?B?cTdjUFZzWHdMK3lKblV0cGRUMWJxeUdzVm9jNCthZUpManM0aDRKNkhrNkpi?=
 =?utf-8?B?b2JiVmF4UktVcnVrVVVONk1TL0VRbFRJS2tORUgvekhmR3NmZ09qZHRTN1RK?=
 =?utf-8?B?NHpqYjFaQ3NaSS9KUHBOZXdjUXRhNlp4VVJYQlZhVEVESUhseC9reFRTSktD?=
 =?utf-8?B?TkZDRmZncGhIYUo1b3lZTnF2aXZRRGUyR0FuR3BzYjFrMDlpd3k5MVk1UjB2?=
 =?utf-8?B?RmFLZW5oQXdndjVUUWdjRithMit3VEpBS0Z6SjRhSlZaQVVpUFhCWUF5WTdY?=
 =?utf-8?B?M0pVdGFLL3dDU0Qwcno2a3RpOGhBVXVWZzUvNHY5QWgwWEE5cTlOeTZiVW5u?=
 =?utf-8?B?d3gzb2VlYUwySmJXTlFXQVlDaTRuTkRLQmdObmt2akVlcXhlakNSMjViT1k0?=
 =?utf-8?B?ZmVIa1ZremRPV1ZsK3BPODNKRmJPWTh0a0FFWllPVkxmM3A1M2NGU0hnaHY5?=
 =?utf-8?B?OHBycSsrdm5kSzNxQ2cxN3hRZ0kvaFpJK0JSZmQ1SktLd010K0Q2SXRtMyth?=
 =?utf-8?B?ZTltWThXT000Z05iZXZCblh5cUJ3Vm5xd3psbVNEZUFzUXV4dWJXalpGS01y?=
 =?utf-8?B?RVYzYnBZRGQ4V1lmbVB1VHNKbUxXZ2F0V05WaENLM3hOcm9rdlhaTkdVK3cw?=
 =?utf-8?B?TG9PU0JvdTNibVhSeTdlemtVZUJML2IzWFhTTXU4MGFXY0xZNGRDdlBTUjE3?=
 =?utf-8?B?OWluSGNXMVUrNDlZYUJzTmVIUlpGL0l5eHBSL0FDRDlBM1RNcExyOGgzS1h6?=
 =?utf-8?B?TE9ZRVc2a2o2OVVUT0FGanluN2wyeHJiakpBNjFDbFhlb1ZneHFXREpkZkpi?=
 =?utf-8?B?V0x0dUp6bDJTNDZPU2RNQ1hMbEtGTVAvakh3Vk9hc2hLb2YvYTAwcElzN2Iz?=
 =?utf-8?B?QnZxUWZ1V1NLUjBLNHBub2lCRGJUVGtKSlBWOHpReENhV1BsRUR4NHAzL0dk?=
 =?utf-8?B?RXNMV0FvbjUvbEpmTUJKYXd2NHZZQXRSZURKejlaRW1kS0NZZUFGUlZaK0Zk?=
 =?utf-8?B?bjlKQzg0TjcrSCtkZHRyWnoxSHZWQkszYzBxYjlUdzZwYXpMMFRtdz09?=
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2eaaa389-808d-45e5-2082-08df5a48bf2d
X-MS-Exchange-CrossTenant-AuthSource: AS2PR03MB9587.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 01:14:20.2151
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fjDnPPmSaR/qo7PhtBkB9f6zwsWI9MzsoQFNPY0dnXsoTgWC68IaMBS20N9VyedcjbMy+6TNSPSf1qoNAG40IQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR03MB470739
X-purgate-ID: tlsNG-c201ff/1797297262-718AE2A1-FBCFE45D/0/0
X-purgate-type: clean
X-purgate-size: 944
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Antony,

On 12/2/26 11:22, Anthony PERARD wrote:
> Hi Milan,
> 
>> diff --git a/tools/xl/xl_parse.c b/tools/xl/xl_parse.c
>> index 0ccece3e8a18..4e5bc84ca3b5 100644
>> --- a/tools/xl/xl_parse.c
>> +++ b/tools/xl/xl_parse.c
>> @@ -3080,6 +3080,15 @@ void parse_config_data(const char *config_source,
>>           }
>>       }
>>   
>> +    if (!xlu_cfg_get_string (config, "viommu", &buf, 1)) {
>> +        e = libxl_viommu_type_from_string(buf, &b_info->arch_arm.viommu_type);
>> +        if (e) {
>> +            fprintf(stderr,
>> +                    "Unknown vIOMMU type \"%s\" specified\n", buf);
>> +            exit(-ERROR_FAIL);
> 
> Please use `exit(EXIT_FAILURE)` instead. ERROR_FAIL is a libxl error
> code, not really usable as an program exit value.
> 

I will update this, thank you.

> With that:
> 
> Reviewed-by: Anthony PERARD <anthony.perard@vates.tech>
> 
> Thanks,
> 
> 

BR,
Milan


