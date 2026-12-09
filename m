Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FCB4606A330
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 23:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=xSMsCjVS
Received: from list by lists.xenproject.org with outflank-mailman.1520528.1708245 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbRP9-0006AZ-LR; Wed, 09 Dec 2026 23:48:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1520528.1708245; Wed, 09 Dec 2026 23:48:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbRP9-0006AS-HK; Wed, 09 Dec 2026 23:48:59 +0000
Received: by outflank-mailman (input) for mailman id 1520528;
 Wed, 09 Dec 2026 23:48:58 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xbRP8-0006AM-AZ
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 23:48:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbRP7-00G0JH-GL
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 00:48:57 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b19e8c2-8faa-0a2a0a5109dd-0a2a45039330-32
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 00:48:57 +0100
Received: from [52.101.56.37]
 (helo=BN1PR04CU002.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b19e8e8-fae8-0a2a45030019-346538258239-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 00:48:57 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by MN7PR03MB269692.namprd03.prod.outlook.com (2603:10b6:208:631::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 23:48:54 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 23:48:54 +0000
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
 b=KE4kmhKq3phTRqlm2L54nNzg/4rMysjmmyQAsXBsBUd6Bl47M5qBM293xBp5oT68rpCpl/O1AEAXEiBj7VMlH4+QFLzZT5fB4P98FoIoA1LNpBGcjNXTD03tg215TgXfAIJ8OJXTezInvoUJhGjZenvxgThtaEUzmbsLPdtqlAP4mEM0XMIXROF65pxOQxYRi0sQ4/bGK70/xW0WsHMJJQIcAMdLS8iFMXZ1OmPrKC7cYiaPZa1XYjwUNBo17SNXwlEIJfhkxZPN9rfwgkPCMrqoo7JBBRMOLV0KMZUKJkCljiZKUL18CF/x2q0uQIwJvnbNTAes0PS7XHdaJ66tnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1Ye40r9JjSIxP/YSnGpyqBLKAej0gFLhEr4Nelf3EhM=;
 b=TX9Wd8UWXLNz7OFTM9el92y2ZLJDCKZkEWNMQ886J9x9IR4HKKM25swJngUa4l3eMqvYYrL7IguKVBHCLyjrdaBHS80lvQqcRjut4eCAxaaiwnvBZQtbTloFtCDbQZZKV6S7Jz+sU+hJMlN2461imRQq6g5HbuBWUIFPcfOEek7zWBy6EDKHnvL1WsTipvR4idVfJwTvjsmHFrOEFfiqOv/IujdMQ5Kyfii/YruUhlViDJId4Jg+eNttTk1E+OQ57JwY4wBuiD3mfRrlA+a4NHRhVg5KNszMJGi7/4DUuhbkv+yyVY3a5BB71kDeaY/GQCoPmjf/zTDkpSmY3nP3Ag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1Ye40r9JjSIxP/YSnGpyqBLKAej0gFLhEr4Nelf3EhM=;
 b=xSMsCjVSFfRPTgjUbhh39WhyyAToKA/di2aWvjYgF9aQBwjIxm8/M+SIsRQ6ha0v1t/g+iY3XITk/LkppWk9C4UEAPj/YCoEMdHkKBEXTU0DGMsSdRnm7hzrI1zXSHgFGFv+a4pdqvCWlOoCJBeYEdGMOR3H6gAB6a4iStol0Bg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <d495d41c-df77-4664-95e2-c88433a03691@citrix.com>
Date: Wed, 9 Dec 2026 23:48:50 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, anthony.perard@vates.tech,
 michal.orzel@amd.com, jbeulich@suse.com, julien@xen.org, roger.pau@citrix.com
Subject: Re: [PATCH] docs: drop the Assisted-by: tag
To: Stefano Stabellini <stefano.stabellini@amd.com>,
 xen-devel@lists.xenproject.org
References: <20261209234525.1518081-1-stefano.stabellini@amd.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <20261209234525.1518081-1-stefano.stabellini@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0016.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:2df::11) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|MN7PR03MB269692:EE_
X-MS-Office365-Filtering-Correlation-Id: 21134d22-fb8a-4460-bb63-08df564efbb7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	A7Wm/upLdjpW/IRh5sPXpg3oyAE4uotjfUaTchQOfBtSCrB1F7U/8195EBjEIoORuvhrSk4u2D9xaNwgruquhDhJ7cX1xeH2iSkfbo68sNto5x8+kjw/BMTzwUGyGqXfpVwe6MqCKH7xF3TzISrAWZjOm2lkk/OLZckwD9EUZP0jVo+1qHrng6Q7LxyxsuSEy2CxzHS2N/b/s/uKaimj0czgYQMUqsDIPJ0g7nohDJIWgVte9KdZBIw7uWW3oi99uCcmA/HNyAJhkWL8yx/HDmFbPr2O7yi3xkPCfC8F7YcDFcFa7HS0Aprev+8hNgdLsu7OA0H6JcJeiP4hOgZJCPtNIPDvG5AQupYlIo0dmJKl+YBoxxsX0U0HYsTTTDgtdLtWGPq5p4X7YpZFn6zyWXToF2YDNy5NUlqK2+bagS6+MV6BzYLcD+0SsaywhMR2LQQ88oAUdMRVsH++R1OP9TmQZWY2cgbFjAxnRFR16vK13Mjh95R2ptI6BSMo/mJm4paVB7OCwjSmNZv/1gyZmxvVoo8HEcH+HTuALISyT8+RpetEoQSD8EZ8ifxxOK2rLP/cE04910/3FZEyFpHAKosQm9lZb6pBQli63PKYp3XpSBQbnq3xloO46JtRgqkRpt9855Vx96f2/4fXfkTVfu/rzRs2cm42KtRSbvdHxi0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?elRDSFFZZ2EzK25pWHNrc3RnL3FMSFA1M0JlODlSZllNOTVJWGNxcGdWZm04?=
 =?utf-8?B?T1YxMWJDZFV1bVJmK3VucEJWZTljdzBLQ1EwS05Ja2ZtclhWVS9wMWNYTWdn?=
 =?utf-8?B?M1oyaGl3d3RHRFd1QlFPcGNkSW5UL2d6dXRCT0FidlJhNnVPZU5YVEtMMkRw?=
 =?utf-8?B?bjV2cE5KSFAyQ0p1QUlRc08xWGtzTU5YYXlOZk1Dd3pmSFVua0ZaK09ZN2tW?=
 =?utf-8?B?RHpKSmorb1FBUndxc3o1azFmRlc2d2owUVJ5NGhYQkdsRlNUd2o2MzNIM2NC?=
 =?utf-8?B?SnEyRm1ITjBtdm9PWEo5TXpTaUlUM2pOSm5wK1REVGpGQm9RcHdEWnlmMnc5?=
 =?utf-8?B?bE1BcXRjdlNTd2hXQ0NBYnlSN09ad0FsOXVKRTJlKzZYRmxDb1hrRzlLWjVB?=
 =?utf-8?B?UEJkOFNWeEdBV3cydkVaTFFmR09iZGhsU0tLQnRnTEVHMjVRa1BRSElQWSs3?=
 =?utf-8?B?TjJvSWt3Z2FyaE9mR2FmSHNMb3FTS2krcXJtMjhuUlRTVkpnYks5TGRYQnB2?=
 =?utf-8?B?NXlBVWhUZ0Y0VHRvWndpN3l0NmYwcDJTK3IrVU1zMTRpRHN2bjdKUE9HS042?=
 =?utf-8?B?MlMyNjdPTktwMVQwM3B6aXZtVWlzYXg5dGsvcllOM0w2VDVzVFZUdjNsdTB6?=
 =?utf-8?B?ZVowamxXdXhrdUg1WEpzUmw1UFZWUmlBZXB0TElFR0FmZXg4czlpT0hQVEI3?=
 =?utf-8?B?b0YvcDZsOHZhY012cWExQjR1T2JQVnNRWXdDZmRXTi8rQkZhQThEZFZFOC9j?=
 =?utf-8?B?RFIxMmFxaDl1endLcEVjMWNBcysyKzNnSHRxamdWM2FlM1FCRUZTNWFCdW9U?=
 =?utf-8?B?eFE5S2NvZy9WMFAvYVdZTDhzSDVaSjJPZjQyZzdwMkwyUnQzeXNoV0d5Q1Iw?=
 =?utf-8?B?b25NYytpNnNwaSs1NVZVZnEyNUkrWjZrZTZSMVFHVmtSbzdZQ1dLZGl5dTJP?=
 =?utf-8?B?cjZGVTEwZzQ1dkNaRU9IM0RqMmdZeE01ZUlYOW9TNkJUM1VGN21VOTFLRHll?=
 =?utf-8?B?ZCtZRXNGcDRCVjVHb1VTVmE0NFUwQ2Y4cUU1VjFUQ2E3UWFDTHc0NFc0aXU5?=
 =?utf-8?B?clVVdVJ6N0JlOGU3ZGJBWVRWTGczVWpHQUljMDJKVHZnUFc5YkNVU3FtMEF2?=
 =?utf-8?B?ckI3OXdqNTcvWVpiOTFnVlZmRGFPTkZBZW9Nby9hQ0RYeWFUOHFRV0dWaThO?=
 =?utf-8?B?T1l5UkRyOUQrdXcyN1BkNCtFNithQXFHYnM0QWxRTTVxL09ZRFZZR1o1bk1H?=
 =?utf-8?B?c0dEd2U3dE1JRG1TZ0QwUy9pUU5nSTVOTUd4TFYyazZFYXVUdGNiSXZEVWhV?=
 =?utf-8?B?c2pOSVdnZ2pTRFVyakxXQy8rMFBTRlFZMXAzTndmMjhXSXlIOCtGNzhCUk5s?=
 =?utf-8?B?M0Ewdk5nayt1SEFoUklsUE81Y2wyUVZXaFdLRCtiWDZsVmttOXZkalhIUnll?=
 =?utf-8?B?eGdyMEN0eVBOakVLUFI0c2tMQkZ1VXN1ZzZrWTZPRm82ZTRnL1VxMVphOGNr?=
 =?utf-8?B?NERwOVpLb2kxYytaS3pQNFRXcmI2aElFT0pMZmx2ZkhQeWtRRjdHUTJmL2t6?=
 =?utf-8?B?d0w0RXg3TWhMNkE3MkZLaVBKOWIwYmlSamwvQlVLbnBMVWI4ZmxmeHcwdktB?=
 =?utf-8?B?Y3ozYXlCcEk3RG1NU2ltU0RUNXJLb004U1ZVbm4zaWNjaFBVQzA3TGdJRmlR?=
 =?utf-8?B?eUdVOWJuR1ZhcU5PbUovT1pTSGJ4ZjBHMXUrU01iVDhNdHduaWhlOU5YTFZ4?=
 =?utf-8?B?Q0UwQk0yMkdiSk1ab1ZPK0k4aFVpNWhqMTgwM0ROaU9qZ0t5Q3BDV3Y2L01r?=
 =?utf-8?B?WExYWDNXdFh5RU1laW9qOU1lQlZZSDA1c3N4MnExeVFUYm12dGJ0U21qNnhp?=
 =?utf-8?B?MkN5MDhzRy93dkFCdUZXTWNkd1cvQ0tGQ3ByczA3bnVXcXAxYm42UWJETG50?=
 =?utf-8?B?NEgrb3dOWUlpcWwyeVM2clNDMHRyckh4bzBvRTZBUjdLSStlVm52RmVtZmVv?=
 =?utf-8?B?cEVBNWc4eUg0ek82S0RaUjBHUnBPK0NZOUtqQ2ovOUFwcE15SG9ENGJSSVZz?=
 =?utf-8?B?cmUwQUJFSlV1aGNtb0ZyZ3NKWGc3SmxlNVNpN0l2d3VPSitOdlAweENtR0tL?=
 =?utf-8?B?MFFrK3RqVXBmVTBaSXYrNUhMUG54M2ViNzRNbkxiMWlWREordHBYTXpkOUE5?=
 =?utf-8?B?R0ZjZHlZamtjUWx3VVVMUUczUHE3TGNwUldzcG5maFBPamI5aExVT0J4Z1pM?=
 =?utf-8?B?dTZqWnRVWGhSZ1N2SWZCV1oydHJaR01ZM0gxRzNGenpSTTh3Y1l0M2N6MFFY?=
 =?utf-8?B?ZVErcTdoWDZjUFpBdGVkazU3d0dnYkdjME12cWF4c3FIWTFmTmhsSEhwMVhJ?=
 =?utf-8?Q?FxDLvwa2AYJO9exA=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 21134d22-fb8a-4460-bb63-08df564efbb7
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 23:48:54.1603
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LEWH96gmHksrO4XMYTvsO4IsH2IZvwquN+j635qNlpP1fnh65Wy5uAS8C4QdkpM84YlpinkKODo6eNRzEe6qgfC5Dtbt21D8zVpT6teZ2+w=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN7PR03MB269692
X-purgate-ID: tlsNG-33051d/1796860137-750864E9-FA7ED118/0/0
X-purgate-type: clean
X-purgate-size: 738
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/12/2026 11:45 pm, Stefano Stabellini wrote:
> The Assisted-by: tag was documented in sending-patches.pandoc following
> the Linux kernel's coding-assistants.rst, and AGENTS.md asks AI agents
> to add it to every patch. Linux has since dropped the requirement for
> the tag, and the Xen committers have decided to do the same.
>
> Remove the Assisted-by: section from sending-patches.pandoc, and remove
> the tag from the commit message template, the tag list, the security
> report contents and the checklist in AGENTS.md. Keep a tag list item
> stating that Signed-off-by: names the human author.
>
> Signed-off-by: Stefano Stabellini <stefano.stabellini@amd.com>

Acked-by: Andrew Cooper <andrew.cooper3@citrix.com>

