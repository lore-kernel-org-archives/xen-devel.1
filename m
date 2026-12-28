Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A614606A686
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 12:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=RBSrT9Bv
Received: from list by lists.xenproject.org with outflank-mailman.1551729.1723510 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiAJ7-0006Bk-Cm; Mon, 28 Dec 2026 12:58:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551729.1723510; Mon, 28 Dec 2026 12:58:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiAJ7-0006Bc-9C; Mon, 28 Dec 2026 12:58:33 +0000
Received: by outflank-mailman (input) for mailman id 1551729;
 Mon, 28 Dec 2026 12:58:31 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xiAJ5-0006BD-DL
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 12:58:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiAJ4-0068Hc-94
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 13:58:30 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b325ce2-e002-0a2a0a5209dd-0a2a4506e25a-30
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 13:58:30 +0100
Received: from [40.107.200.31]
 (helo=CH5PR02CU005.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b325cf4-3eaf-0a2a45060019-286bc81fa6eb-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 13:58:29 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by PH0PR03MB989448.namprd03.prod.outlook.com (2603:10b6:510:119::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Mon, 28 Dec
 2026 12:58:23 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%3]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 12:58:23 +0000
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
 b=IpDGqYeYKhV/JK45rE1yY0t1a0K+iYRBwgDWtdhpyHPiaiZA6qLAie7ByjNT+4cW8h0TnTtvrYG2m7WOLfIiohgDCTufZ0NX8oS4idSTjmP32SrepCrgzME5al4rRkMyGpg/50r8wedZtf80BwAfALtjRtThJO9BB0rt7Y8PitfcV5uUnygyYuQQeFvIg+IKCj/0Utsi6Kv3PtrYaqtHEVkyE2Tt801Qb42B0ZrmlDPa0F/OuMfok/siIjdbO0PE0fosTPTvl5Hu9w7DTk92M73BkkDaiUzrLi/hTWVMOMupxSWNpoRBQNi5zTXV619iNY74BcLBp50AobPrMN5pcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N5IcVg0nz8E//y96uw5l7MH6JUINwBFkMtio09U0MLg=;
 b=ekDMuH1/sDNEUSD6etWIjlpuJlVQwFj7WocFrOeMzdV4WraTY6H1HUji6aOLNPQp7dVhZh7YEgn/k21O1JW7w3LHG4JOeWvFZoaJ6ToGhs3sFYn1OCMwo+MP9xJoiwzyqsppYfPv2Yy+wDjSk94hreUV61YSfws7xrmXSxonye+Zi8Tz6fOdg3vkfUxcn/f/XQA2O69ZwuWmUkiiHl0yPXvx6yXnrXeZns4UYsTmFCAm6+dfCL3W/xgZfd8N6Z8d3gVG3t8iCTxvfSp6xQYfHT5egrfZ3K8ocCl/htINSPou9X1WqQaUohbNzXZwmcR+QMnWJVJ+Jeng5CHL6rvMpQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N5IcVg0nz8E//y96uw5l7MH6JUINwBFkMtio09U0MLg=;
 b=RBSrT9BvuA7wG94KZlVWc04nzyAKp36+FLbIoWSDjK9DPOf67Ha0HPCxz0MT4699Bcu1vmJjyz3GNP9pLAcpO2m/mk8NCHGD7EKkkoPIdpJxFQHTLID21tkpPrgXnkgIcLWAeyltNwcniG1Q1waApF9kFuva1CZUdbuW+/NRuRU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <4250f210-0554-4e93-855f-b135795397a7@citrix.com>
Date: Mon, 28 Dec 2026 12:58:20 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, roger.pau@amd.com,
 roger@xenproject.org, teddy.astie@vates.tech,
 xen-devel@lists.xenproject.org, chunjie.zhu@citrix.com
Subject: Re: [PATCH] x86/cpuid: Fix XSAVES to depend on XSAVEC
To: Jan Beulich <jbeulich@aol.com>
References: <20261226163709.304285-1-andrew.cooper3@citrix.com>
 <20261228041659.11027-1-chunjie.zhu@citrix.com>
 <ca29d551-3a39-46db-9fc7-a07174e343ed@citrix.com>
 <fedb36ec-c584-4474-bb97-6f987eae0080@aol.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <fedb36ec-c584-4474-bb97-6f987eae0080@aol.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LN2PEPF000202B9.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::5b3) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|PH0PR03MB989448:EE_
X-MS-Office365-Filtering-Correlation-Id: 1c6cd43b-254c-41c8-af7a-08df64e2419a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|261223233116899003|18002099003|22082099003|10067099003|261026121527099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	RR6sqJlwIHJrOviQUasgyxmsGdi45lMdM7T2ruCpIGthjuf35itdwRetwwwp3yj26en8h6u/nHN8kLb7mMGqpHkyi9g3y6+2Iza52mRdOcpZ2s8XzQggwBcPX8I/wZ9P6KenTdhkLKSDBBUA5KcmktBY1WaPBI6B6Axv5N23oHQElkh8Xcvz4vVJNvX4dSi8Eba6bzJUQaUkntrlfpFJzav3nuQ4qj+HT2AZKtSP29I9adFSWcz6LSKCj1w40J52QGH1RFwgPWYQ+fk9TCrIk1VwJdCHyC1AMa+KhgKlS40TdFD1mAfmT3pFNdwNeEpmw/o+s5luvtP8GlgO8LOd4DPwK/pwFsOMG5WdmVODX8nAOOTRxz8tT5l+qPgAEpUfyJPRjQsldt0l4lW0gpnnBRHPAO9BRrAEqQ2CKjF0Wfuz0dE8rM51IJu7z6mIj4xgHlzcs8fIeSHDBO7e4MAvhn793MJAgcMOQU2P4SGtuu7idrJmMC6v1YtblMW9lZpIjNJEQ9gOn2FxEsRbyhveycdcqA6qOG7GFe72IrCU4Fd0A4fp3PiPgPOLHUzBuiWscZU5o/Wee8nNOn+xuw4dLMMhTVwtCvNQdXmSFdTOZoUZ0m6J68tvCUD7vbLUOKgzfUr5ErFYi2ZjkgHzP2fw5OoI0A2BMD18I+ptvDd6q6E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261026121527099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bXdVZmFYWkI4V0pPWVoyR0RPSGgvTjE2cnk5QVZsWWRDUmYwb3F5RmdoeDAz?=
 =?utf-8?B?ZittTlZYbTVySjB5OTY0Z3NYN0NFQnhUN3NHWnZMd0hhZDNuL3NnOGR4bUtR?=
 =?utf-8?B?MSt6VlFNQ0M3VEpXZlZQSlgzTXpESkRiQjZ6cURYam8rcE1jZXdZNmQxcEJT?=
 =?utf-8?B?aFZZdjdZWS82VU1WSVh0M1QxQzFpdktUTWhhTSt3TFpzTHU1WHoxQlR1akZN?=
 =?utf-8?B?YUV5RWFrRmhMMUJEQlovSnQ2Mm4zSnlvcHc4UXdWeWxsZzU3T3l5Z0ZNTTZ2?=
 =?utf-8?B?b1FkcEFlQm9pV2ZRYVVncnBtYnVOU1h5b0RjNEZpSXdkMysyblk0MVd2blFt?=
 =?utf-8?B?TFFuNlN6ZE4yWUFPb0dVbDVXM3ZPblJvMlhNc1Y2WTVJcjNiSzZzc0FERHJs?=
 =?utf-8?B?SFdOdVV4L1UyOUhRK0x0NjBrVEVVdFYrbkFiZXpHbVBYT1R6STFTbHltVVhj?=
 =?utf-8?B?eU9aQ09UWk8vc1lucXVZY3l6dHN1aDEwL29GT1d3RWtIS2cySE9lL3FYc2VU?=
 =?utf-8?B?bGM0aVlkbUJhRDVFMUFxWTVFMFVpY1VkaDZDREg2RlFKQU44eEZNUVR3TkQ5?=
 =?utf-8?B?bE42TlpSNGFWYUx6UGI2VW5VZmhkOFlQWWJGdEdIcHpGaktxUnJtZlRjeFE1?=
 =?utf-8?B?TjdjYTRQd0tVWXFSeGdZbHFrS3hCMC9WaGtCQ1JmSi85S3E4WiszcW5YMXlC?=
 =?utf-8?B?L1dWK1V2amFPL2Y5SGRMMmNySHQ2cTNUUTVlZEMyK3BzTyszNkpJZS9kSVZm?=
 =?utf-8?B?bUs5MW5TNlhTb2ZKOW45ZWp3dWlXK0FkV0FDNllxd0VMa3owdWV6dDJvRVEv?=
 =?utf-8?B?U1hxQ1l1UVZ3QTBaSzYzQWI1SGxGVndRUmE4SjFrR0p3QklzbmMrcG5WbTZR?=
 =?utf-8?B?MjR4c0crUmVtVnByWmhmY1VLSWlQaFJMcGpXbmlqS2VDS1dCRnlIb3d4Nm1a?=
 =?utf-8?B?ZE9zOWpUTitNNTI0SWtia1ExR2FzRHJOT0huZ251dWJVZWFqOGJ4U0k4NUNy?=
 =?utf-8?B?bjZiY2FGd1NqRVpjTi91OExTcU5QcU5yTTF1WXVxTWd6SklRQkdIdkdtRlhy?=
 =?utf-8?B?Ymw2RWlVcEtKaGdPNG5GdzJOWkRyOU5EOXliRkxlRE1COW0yRFBFMkxvc1pV?=
 =?utf-8?B?VkRZRGo5dVdpOFltdW9iSi9Za2xiM0ZHbUs3WXNSSEtCMkt4eDkvT3NoakNo?=
 =?utf-8?B?QkhNYnpWYVpRZjg1WkhPaU5wR2w4ajMrUFFqTElpdXhjblExQm9HaU5tbDh2?=
 =?utf-8?B?RkZXRkljcHI1VGtaNThPcWo4S2VTb0FHbHpjS0VOeURYWEZGd0cxalQ1eDd5?=
 =?utf-8?B?SHYyemVqS1d0blRnR0tUTCs3eldZd3laTFFZcng1S2doUlQ4OTdXYW1XWEhh?=
 =?utf-8?B?QnUvS0dDQkJ1OGEyR2plNmV2WXltd1NHclQvTGN6NHEvVFJCSlFpTjJGdExn?=
 =?utf-8?B?Wm9sVk0yTVBibC91ZFp0NCtnbjc2MnVIVzM5b1NUcVRtWEEwN0dnQUY4L0dj?=
 =?utf-8?B?L0FCWXpaeTBnbG1TOTRBQlpmZ1dNcGRRV0Y2SnRHcStSWE81M1p3blZtc2x0?=
 =?utf-8?B?V0tlQXdaN2N0Tktlb0MzaFM0NmZTR2xISUdLZ1o1Yk1xaGYwQkc1Zi82SUsr?=
 =?utf-8?B?WW91alNjczJZZEl4c3ExREMyeUZLSStvWGkwT1I5REtiRHUxTXRITzhJM2FZ?=
 =?utf-8?B?aUI5WStqSFFBcVZKcDNNb0p2VTN0d2drcE9mMXVDbnFFejVqa0NoZHFTZllj?=
 =?utf-8?B?WVZoR1ZDaDkyYmd6eGdCOGVUNkM3SmxzTjAyWGZNTE5aWWdiK2s4T3dMVkpZ?=
 =?utf-8?B?Yk5PWlg5cWNDdGc0czFqVlR2RU5TTXNkVFl4aVloSHdVM1hIZmdaN0dPRElN?=
 =?utf-8?B?QkxxeGVKRkVKQnVOTUx5SExuczViMUtnTmhEUm5mRWx5MzhlY1Q1SzRKYnhq?=
 =?utf-8?B?KzFHMXNXVDdxblVHY045WEIzdGEzY3YyenJBZnhXVk40RHdIK0M4eUwzb3hk?=
 =?utf-8?B?VzJjWmxDdUtwcFVmZHNRYVBMMEpIMzZ0Wm9mR254YUlKM0N1d0ZGU29PZDBn?=
 =?utf-8?B?WlJ1b3FYVnJPbWxhamE3UnFnVGp0R3lzOVk0Nlg1Wlp1M1lBL3NaMHFBUENw?=
 =?utf-8?B?VTdMQjBES25UN21ySSs3ekkyRXlaMkFKMW0xZkZaUkJFeGw1UUpwL2I4enRG?=
 =?utf-8?B?eHRreU5hd3QzV1BzVXpHTDNNOHJ4VlNTaGUxL2REQ3FSSk95STVrU3lNbUNp?=
 =?utf-8?B?Z1N6eXhQOEtHenpoTTVudU5yREhmTEFLeVZHTFY5Zk1rN0szSVRhaFU2cVpv?=
 =?utf-8?B?RTljcEx4eGtRYnBZNWI3UEI3NFJEMkZ1YXhPcmJhakhTcmFHRTVLL1dQNlFJ?=
 =?utf-8?Q?PV/dAFDu0JSaKeio=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c6cd43b-254c-41c8-af7a-08df64e2419a
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 12:58:23.7044
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9fCRILI8q1MO44yzxpONkaGld54dv9J+RgvDTdlJsLnOgWPdelJJlLMQIDhca8Nc80yURMV0eOSSda5t/i71byikxMhCIVOLAv6f/FtvNyI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB989448
X-purgate-ID: tlsNG-16d1c6/1798462710-87F5E099-6BF8F80B/0/0
X-purgate-type: clean
X-purgate-size: 1038
X-Spam-Status: No, score=-8.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 28/12/2026 12:43 pm, Jan Beulich wrote:
> On 28.12.2026 13:29, Andrew Cooper wrote:
>> On 28/12/2026 4:16 am, chunjie.zhu@citrix.com wrote:
>>> On 26.12.2026 16:37, Andrew Cooper wrote:
>>>> XSAVEC indicates support for the compressed xsave format, and supervisor
>>>> states do not exist in the uncompressed format.
>>> Is there an architectural requirement that XSAVES implies XSAVEC?
>>> I couldn't find an explicit statement to that effect in the SDM.
>> See the top comment of this dictionary in gen-cpuid.py.  Most of what is
>> expressed here comes from unwritten rules.
> Which suggests that ...
>
>> These dependencies are present to give guests a coherent view, and to
>> simplify Xen's logic.  e.g. in this case it means we can check
>> cp->xstate.xsavec instead of "|| xsaves" in some places.
> ... this reasoning may want be at least in the commit message?

No - it's simply restating the reason why we have gen-cpuid in the first
place, and restating the big comment which already exists.

~Andrew

