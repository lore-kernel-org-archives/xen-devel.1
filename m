Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1073606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 17:23:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=wSWbD8Q4
Received: from list by lists.xenproject.org with outflank-mailman.1546866.1721958 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgQ3G-0001KR-BP; Wed, 23 Dec 2026 17:22:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546866.1721958; Wed, 23 Dec 2026 17:22:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgQ3G-0001KK-8g; Wed, 23 Dec 2026 17:22:58 +0000
Received: by outflank-mailman (input) for mailman id 1546866;
 Wed, 23 Dec 2026 17:22:56 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xgQ3E-0001Iu-LH
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 17:22:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgQ3E-0071Cs-22
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 18:22:56 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b2c035e-bab6-0a2a0a5309dd-0a2a4509a5e2-18
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 18:22:55 +0100
Received: from [40.107.201.8]
 (helo=CH4PR04CU002.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b2c036e-be1a-0a2a45090019-286bc908f877-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 18:22:55 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by BY5PR03MB5080.namprd03.prod.outlook.com (2603:10b6:a03:1ea::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 17:22:52 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Wed, 23 Dec 2026
 17:22:52 +0000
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
 b=NkISgiMvbgkc6+ZDap2TQwDiLCqfzUiQJAitcMO7DpOIv8WdNHm/+BhrdMAl9xtQkindpcTfmnahKG5InMYSTrmAvpnh3zdn8N1k2SrdabXaiK7DJc8M0P8r4i5m0NVR/1wwzKL8fXWD/EREZM0PZmXz54ER2gxbF9nH3yxp12N4xvcdWU56a5oOo+E/K/wFdSCy5RkTGUaSKzLEoU1XuMeSmPAy1rbzV8qeEbQsu3WeKGBzqdEnRc5bTCwXMLQXHYDXVwIbCdguPN0fmmK3DsuMce08PFhyx0mUO9aGAhJ4aXc49Cts93TtTPgvRwjm5uaIAoiXW0y8wdLMOgUObg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q1SUPszSObgnDEqYo3ecvE3MWVUYlba1Xnf7jdG8DHw=;
 b=ZR06HYvS10XkBin5Bl9M8TsUcuTxm/Z0sc1rie1RFYkDmNHQ8IaUzvnrBSAkgcLjCZwyortWlNsqkCRcgfrKCxOjnLl6oMnlkTnmXZLifOzpD9obLfAFWJD8eJK1LAtL7yy8QHV3/rP1Syfdx3uj8xHZ1dzCTh5RjVc05xEVOa8KgjJ+4H2e4CD+4295OyINligVF0XM+hGMxpnr62MTa24NZztW3pG0v67nW17aQ4OK1NXqIAUK/Te8rVF4DTjsQ3rYk46b2/0aCB+ZOhHY7H+RfZLx5U4F1n6sEH++XVc724NZX49MQXCtX3Oe3cDA+fh4HsARSp5uq/zfr0DJog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q1SUPszSObgnDEqYo3ecvE3MWVUYlba1Xnf7jdG8DHw=;
 b=wSWbD8Q4zPVB+OKoN16Do/PyAG8wGWkXUWCalvrrWgaCVCHpx+ypI4QHBy9uIqJYuwPMIu7fLsjb7uQrE3Z6v0+n7Mt2paqbMjEQVappYPE5MqruKphgTWDcdxBkVISCklOyuRpOGO1JQvMQT+t6ojvzxqbSL5u41WHfU5XyayQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <5a4b78b6-ee63-4c0c-9d25-09b851d44266@citrix.com>
Date: Wed, 23 Dec 2026 17:22:49 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 wangyang <wangyang25@otcaix.iscas.ac.cn>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>,
 Xen-devel <xen-devel@lists.xenproject.org>
Subject: Re: [PATCH 2/2] x86/irq: Improve local_irq_restore() code generation
 and performance
To: Jan Beulich <jbeulich@aol.com>
References: <20261223151840.155226-1-andrew.cooper3@citrix.com>
 <20261223151840.155226-3-andrew.cooper3@citrix.com>
 <721e0d2e-332a-4bb0-b4b5-28a9ed127222@aol.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <721e0d2e-332a-4bb0-b4b5-28a9ed127222@aol.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P123CA0057.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:153::8) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|BY5PR03MB5080:EE_
X-MS-Office365-Filtering-Correlation-Id: 43b69dc9-33e7-4ed4-0db8-08df6119601c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|10067099003|3023799007|261028144727099003|261022075727099003|261026121527099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261102123227099003|4143699003|56012099006|5023799004|11063799006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	xh8+bODw9F4RSM4A599MNX+0O5rGzjw5E5eHOPYFZwU+ZZwezrHs/PmNn9UkOCrSY7aLYEGPgkRRSsc0wCS45D8c8/WWB9avDM1Yu47V2MpgDcUAoMv4EP4M9aOIA6ZRqa3f4eVpKNLnGfkYfquertV9Dto9HfQIOhBzdw5GkumNub/2mlJZPUHiIlR0XCoWZUVLOI8DckACd1ALVbrKGWvBJ8DXePIpk6lJT+dzNLWehS3A0HP94d4SExGOTEe73UltAwUbKANKqFebyyY3HrVVcbwg6WKoj20N+t6AvVC9SJV3HYQwOjuUv9nARKGeyA4Sw9gSDPw74Oqu7bLtep4UFYUE5DNIrZks8fW6y56BtN41Y/s1JaLY7Is0FEdhxFiILdnjY9ISOGNW4bHt5cPHjazoVHAj+3VeboMoW2YM2u++om8/NRNmuFdla/lC4W/DsEpvuUZycaOV1b2jRc0cMc/sKRNvHayeu7O6xNqWkqYfMi4t89LG+BA11WssxTw/8vDxrtsvrmsy7ixvjM216gLwgRw3yZh3+XFqPmwp90eXYGQq4BEs5T40A2KPCC62GORJ4dL5sxQqLbkCpPelfZgdEYIIe2Dbrfh0TzL91rERwtOgUgaPDNZmN4CibRnWNl5Qjehpp4JGigrtXuvOcmYvzPy1/Fst5NLz9xg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(10067099003)(3023799007)(261028144727099003)(261022075727099003)(261026121527099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261102123227099003)(4143699003)(56012099006)(5023799004)(11063799006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Y2hTZ3c4cGg4MHBhUVBCZVRESGVnT2dwQ25IWFdwUjZpZjZCeFBWVEZqOFht?=
 =?utf-8?B?YTRxNjh3TncvVHg3Mit1VENuZ0Vid3lVMjB6bUFWS3R0WHZNUXhxMDJMUTYx?=
 =?utf-8?B?TExaSjF5bW1rTzY3T0ZPTmVtQVdkaExBNnBaQkMzWCtXVytZWGtkM2FxMmts?=
 =?utf-8?B?WW9VemhCMDIwUkJ0R2Y1UFR2SmZIVFphdXJ5aVZ5cUw5cXMwajVqbHh5alJh?=
 =?utf-8?B?bDZvUHdEQjFxZURTdWRaN2VKd2ZWazc1eTZZTy9uWnZtMlJVUTZLOVRYaFg0?=
 =?utf-8?B?N0FRNWxZUjNiaXNOUWZ2SFZwWVBVaTZkbXdoeElaa0NFdkdScGljUzZQWU5u?=
 =?utf-8?B?akNiY3UwYTUxdm5qdzlCWkU4TGJSYzgxVU9oeHNXaXNBVU5xZHhueTU2VjZX?=
 =?utf-8?B?dlFpWVRuaXJxYkd0SUhsdHZIZlo5NHJSb1J3TWtMekQrV3RsZjhCdEkyS0o0?=
 =?utf-8?B?cURsNnE3UmhsUW91MTRhdnFLdXU4K1NzV0lhempESlB1TG5FYWlxTlZHMURH?=
 =?utf-8?B?SHJzOVJLQTVjWkM4UUxSaW5iUFpVNmJFazBCeVNKRVh0NmtPcWlmODJ2SXl1?=
 =?utf-8?B?R0pvOWZyUG1RbjhHTUFSaHNSeHJ3alpodlp4RllaQlJ6TE15Y3JXUEFud2h1?=
 =?utf-8?B?ZHhSSFN5TTQrNXVyNFBuL0hJNjJudStWN0lYZHV2aE1BNzVSUG1qeDVoSzFF?=
 =?utf-8?B?YlhNenFadHRTekhraTN1RVpkbGNZdDBGQU9zNTV6Q2RoaHVkdXlQakk1Y3E2?=
 =?utf-8?B?ejRHN2xQRjZ5NHJFS0FFUVVhQXFWV2JTSURZc0FiMk9IM3FLL3dRWUR1N2ZI?=
 =?utf-8?B?cW9qcndwMEorUUpzNUtZSDkwR3V0QnFWYkZzTjJ6QzVxeWpCRlFGNFpRRGpw?=
 =?utf-8?B?a28xeWhwVlJ0V04rdVpaL1hXcFhRc0QzMDMzZ1dvZ1I1aWE5dHYwZldKNklj?=
 =?utf-8?B?S0RwcEZDZG00VExGTStpRmVtRTlxbVJpZGNCK25DTU9Xa25qelJYV0k1ai9w?=
 =?utf-8?B?bEZOMVg2ekFaVldVUlVwb0Z5Q3k1TXJheFk5bFQ4VHZKOVozUGtobG9wdUxU?=
 =?utf-8?B?M0FveCtqekxCaWozWmxwUWxBQ2NRTnBVV2Q4ZXM4SmhpVnJuZEpGWEdQZ052?=
 =?utf-8?B?QlpxaUVOTlgyYVBwa2FCcVJaV083TnU1NkFuSys0amNLc3FMVVBwelFmODYx?=
 =?utf-8?B?cWllbkhzdWo5WnJ6WXVOZ05iZmQ3d2JsMi9VU1ZjV3VJQkluSTY1VWtMbEcv?=
 =?utf-8?B?VTNEY0J5NndtMno2YWtPd0RycDJSYXVwZ0oxWUIxd21IbU4xTm4vUDJaM2lH?=
 =?utf-8?B?L3pTUWRMTDFWVlNCM2FYSHl0RjRJenhobkZONjFleDVXYTkrVHI2UXlwQWdv?=
 =?utf-8?B?MWkwdVE2dW1wQkdPdGxNSXl1b1lBWWJ6dklrenRncmtuSHduUUNjME1nSjFa?=
 =?utf-8?B?L2llcHRLSmFWSWl1cUoyZmZtU0lUdTlpaHBjTDlweVVhTndtRVhzTFFnV0VL?=
 =?utf-8?B?UVIxRnBwdHRGaHlKTXlEQ1dURjYvTWxlYTRsMFJPcExDSmtnYjVDYkJTaTNh?=
 =?utf-8?B?UXc1OEwzMCsvQTBCUzBmZUxnSGxkaWxrMDlXZ2JhTnVPOG9KbUdJUE1WMFZk?=
 =?utf-8?B?RFpLVjhtRUZqZ2p0MHo1ZEJwMWg3MEQzd1d2MkYzcXdESERlR2UwRm9LRlNz?=
 =?utf-8?B?cStVN211bHRxMWQwY1pJRitwa280MWZ1dCtNUXZVdHhDUkJ1TVZ2S1FjQ0pP?=
 =?utf-8?B?OGxnRkhGNjhWcWVkZ3dEU1lNZUIzR3JqNXF1UTRYRy9BUHk0dTNRRDNyVVhT?=
 =?utf-8?B?YUY4QllMRjZYLzg2NXBha2wzVUMvYVViVnZNM2RxQXZlZzVhVy9XcnR3WURq?=
 =?utf-8?B?bnFpVFBpc3gvQlBwRjU5VXVmY3BlSlFXSVRtM1ZzQUd2a2owMnFyendwVnJo?=
 =?utf-8?B?c1dFYmJvMzZyYWFObzVZRjlNd3RrZEdRZ0t5V3pNREdGLzFIYUJIVCtTd2xO?=
 =?utf-8?B?aXdoM1N1U3ArendGNHcyZU9sbEQ4blZwRWRkbks3UlYzMTh5a1k3RlpkOUNW?=
 =?utf-8?B?bENLNm5VVFBzRVNBcEtueVMwbEdJay9ZVU9jNnZMVmhHeGFWcm9sbjZkUlJq?=
 =?utf-8?B?YUVaN1NocUtrazJTNmZnc2xQa2Mybk9aMlJ6UDRocVNnUmpVeDFCTUdYTzRY?=
 =?utf-8?B?QWN5SStsNytMR1JHOCswNGRSMEhsZVJOMzlRQjdHbTJJM1RXSUt4VGU5N2tI?=
 =?utf-8?B?ZVNxTG1yT1A1QkVKTUFRYmdITEFLV3FKUGwwcDhVcDJ2UldPNlB0dEJkMU9t?=
 =?utf-8?B?SlpSMlZhY3B1bWJoYVdVb3JJUXdQWm1lU1YxQ0xYNWFBcjNEWmwvbm9aaXFw?=
 =?utf-8?Q?ubS2KoKRRIDcrjO0=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 43b69dc9-33e7-4ed4-0db8-08df6119601c
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 17:22:52.5332
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FdbOJ8pc8POlocFCtjUWRGQsE68OSt6ScM+c7H3P9GUfl0MEJgrL/BVp6MXc0cXBPaScg8hs1JLXP76PjDCtoVJPv/pTLnlS01Hc3Ib4qMg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR03MB5080
X-purgate-ID: tlsNG-bad1c0/1798046575-BECDF034-0C633263/0/0
X-purgate-type: clean
X-purgate-size: 1749
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 23/12/2026 4:27 pm, Jan Beulich wrote:
> On 23.12.2026 16:18, Andrew Cooper wrote:
>> POPF is a horribly expensive instruction, while STI is an optimised fastpath.
>>
>> Switching POPF for a conditional branch and STI caused an 8% perf improvement
>> in various linux measurements.  While I don't expect the change to be that
>> dramatic in Xen, there will be an improvement.
>>
>> This also fixes a reported bug that local_irq_restore() had no memory clobber.
>> The memory clobber was lost accidentally in commit e5fc6434d710 ("x86/irq:
>> local_irq_restore() should not blindly popf"), and replacing the asm()
>> statement with local_irq_enable() has the side effect of reintroducing it.
>>
>> This does change the behaviour insofar as local_irq_restore() will now not
>> disable interrupts.  However, doing so was always a bogus and unsafe, which is
>> why it is strictly prohibited in Linux now.
>>
>> Fixes: e5fc6434d710 ("x86/irq: local_irq_restore() should not blindly popf")
>> Reported-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
>> Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
> Reviewed-by: Jan Beulich <jan@xenproject.org>

Thanks.

>
> Will need to remember that patch 1 needs including in the backport, as
> build-wise nothing would break without it.

I'm also seeing whether we can use context analysis to help here (i.e.
spot the unsafe cases) although things are ending up a bit messy.  It
gets modelled as a lock named irqs_off which gets aquired and released.

Linux has a lone CONFIG_DEBUG_* option which does a WARN_ON() in this
path, but again that's only useful when it's in a common place.  I'll
see what things are like after centralising the infrastructure.

~Andrew

