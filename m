Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B86606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 11:10:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=wRD3XHu4
Received: from list by lists.xenproject.org with outflank-mailman.1508475.1701380 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYLjr-0001ap-U6; Tue, 01 Dec 2026 11:09:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508475.1701380; Tue, 01 Dec 2026 11:09:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYLjr-0001ai-RE; Tue, 01 Dec 2026 11:09:35 +0000
Received: by outflank-mailman (input) for mailman id 1508475;
 Tue, 01 Dec 2026 11:09:35 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xYLjr-0001ac-0b
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 11:09:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYLjp-004RzI-Ec
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 12:09:33 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b0eaae8-e002-0a2a0a5209dd-0a2a4501e07a-28
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 12:09:33 +0100
Received: from [40.107.209.14]
 (helo=PH8PR06CU001.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b0eaaeb-5bcc-0a2a45010019-286bd10e1eda-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 12:09:32 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by DS3PR03MB547853.namprd03.prod.outlook.com (2603:10b6:8:43e::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 11:09:30 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 11:09:30 +0000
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
 b=wTTWYdTVfIcWOXgRQXkJJV1DZXXwCFRqh6AxhFc506wVG7/PHqPKPzWbIF5OBJX7VnvoyGvEcnpMRCqykv0wsz2Trxf+5Gn9QSoiu9QfnUDwg3FBQnDC3cDLF8uDMWqAc1TxNedQLOuvRDgHbOMXooTrWn7VUc0uA2CDU/RooPxwdAYpHQoSi7ZlKRF1F3gpb1lRBc5Nhajb4qKerYCxn/bCdG8p5BKWyvTn8CXd6PlwEP/9KHAIlJf8U/qcWKEYgW8yKMCY/xwaATWpkW6TKS/Fq322wUvkuLtSYwN8VRigWpTTrv5AglRR8NlQrgfnJ6bN4h7NlwNwnyaMy/OOzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1J/U0bxRY6hZrVX3TGPKYghS5kVs450mSaDbblfycuw=;
 b=kp06HUYK2mr1zgw1YAGk7C+d6yGx07PrNoyFo8nk5NSBOgZiKQ7VzkGMMqq10Y7Yirsmz/SGXj+O1mOqxv66CC1Wd/YHRA+0yeJ7ARXCDv+zb1VkDkSXqJCicJwtLN4txsWoHSznpbsbQIiSrBKFNq6qdbIE7LPi7ksjLUtpSmdsKjP26mIHwyko8jprWqrvIyzjSWDDrTqzXShky4scnin3UeOvO+pCTaaHxc88dH5I4e6KxmOxsvBI0KRWUELVa5pmsXMcuvWl1W475xEmv4v9ahRaTLZz2h2TMqIfDZyGFnET8ma1oolZ2xYxYhNPXyzRC7IFpP2Uypj1ygyvVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1J/U0bxRY6hZrVX3TGPKYghS5kVs450mSaDbblfycuw=;
 b=wRD3XHu4pp6GqCs7V9/elfhih6o9GT1w1gl0t0aepCjrPycJ/lEdtoPjenWfPZWTiaB5gq8NNR7xmQXeCA/9XQCgYjj3v0IfgZjo1q/YaNqwTD5oftxfgx0diCdu5n0tFeqRIrDGYwzsAlcAbPyle/zQZY7Ulmc28e0anHsDFfI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <ab2cefa7-3a6d-4b69-bf7c-e38ef4c15693@citrix.com>
Date: Tue, 1 Dec 2026 11:09:27 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, jbeulich@suse.com,
 roger@xenproject.org, teddy.astie@vates.tech
Subject: Re: [PATCH v1 0/2] x86/cpuid: Hide XSAVES/RDRAND/RDSEED from nested
 VMX guests
To: chunjie.zhu@citrix.com, xen-devel@lists.xenproject.org
References: <20261130073850.22478-1-chunjie.zhu@citrix.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <20261130073850.22478-1-chunjie.zhu@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P265CA0088.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2bc::7) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|DS3PR03MB547853:EE_
X-MS-Office365-Filtering-Correlation-Id: 8a55a782-6d41-401e-929a-08df4f9b9243
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|5023799004|6133799003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026121527099003|261022105027099003|261026140227099003|261102123227099003|261022075727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	EeEiBPeAeydhiPqLZpF7JzDNa96f6i2mLyFMmPpqLD0vnJJmf8D4ChXd3gYOOpA5iB38L/c9WgcAAeTE950nJEE8iRd8urrCBzrvhNgBt0MaG1jEwaQUxVz4f5kTHrfkjmGO7sJEPqEGjt42WqveNbmDD28p1gFqlEBkus+s/gh0Yskz6Tjgnb7z20JJzaFs8E5YVKar1r05BjKKw6pwrS/4Z9dZ+7y3wUcZtWgZ3EH5hhvYo09xpL4zXALqDhqihMNCtM5PpWuj7wolQN6iX2RNpmQzcoUV/saEz3KpGo2WB2vLcMU/Wlj2ISdiTXLZjQcsKFfGyU40R6qsQ2wR3Pe8FBpNotT4HQYPGnajs3y7+fWpAAGdeWWUbIexWtEKWRPGzrdARO2FSnrleX1UtmA3OFWEc+QLkIGRrN41y2Hy4fpYHYdapSbMdz8FwKSSsXWVjjsm6gBITpWec8H/qT51NVeC7UaL2JF1vH6963JqBhjxL+UOsZS06EVoYYwOTXcQKvjINXV8OjjUDwap/8RfxZOJ6mIlva24ii/QG+ejcxqCTV34/KurvYcaTZqwdKruS6prjB9nNp+8XIFowwTl9e41GndAcmqzHUTph89DE+e3UQMKfTvHmBL9yIWrnVV2P9g0MaVRk4dYHr+AxIgqNxWJMcVXmPSFVEhR7TI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(5023799004)(6133799003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261102123227099003)(261022075727099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aUpmbXpGbFFiYnFkSVZCb2tJeHErMGZPbW5NOUdpZDhRZXVmOE5hSUdRN0hX?=
 =?utf-8?B?SDhXTlp0RG5NQ0ZuT3FtSjNjUEkyMWtNeStLSTRIMzlZN2FvZm5Db0ZxWTRo?=
 =?utf-8?B?SUM0U1VYVW8rY0Fab3Y3bG1OWDhnQzVrSkRlYW5yc2s3aVpnYUZFLzZFRURw?=
 =?utf-8?B?dVRRQTJ1ejZUbXY3YVZoOTEzblZCSzJ1TTJkUGppUFN3VWVQYVp0cXFnbkZI?=
 =?utf-8?B?Y25oc1lVc2lwck9kVU1QdzVrenBnbHF2d214bURjU1pLbmlLWmdUSzZQZEli?=
 =?utf-8?B?MVVhNkJGQlpVdnlySzY5U3B0NFIxVytVZUg0NXdvdHVoZ05IQSsxZVR1NStH?=
 =?utf-8?B?Yy9EdmRhNmdFbVJRdHVRZ1FBcVUvV3R5K0FrMThjcmxFRUVOYTM4OTBzM2pj?=
 =?utf-8?B?d2lpMWpYeUM0UjdPT204UHlhNllveUx3YXUzYytTOUQrRVlKU25RV1kxcFB2?=
 =?utf-8?B?S0dBMVVpY3dVTnRYbndZYTl0UkZkWTM5TC8ydjZ1Q1N2Z3UyVVpVVUgrTmhS?=
 =?utf-8?B?UTQ1UzNIeXc5UE4rT1N1Q1FreE9rQnNCSU8wQlRFTUZzQUU5WmE4WjZLZ2Vm?=
 =?utf-8?B?NWU5bEI0N3dhZitrWjNTNk1IbktuOFBORnR1QzdzSTJFdFlwaW44cFNhK0gz?=
 =?utf-8?B?cGZ6TUJjc2lCZjlPVDExbkxQR0dsSDVudDg5K0hCN0gwU1BQc2x4WkM5ZE9N?=
 =?utf-8?B?SUZhVmt2MWloQlJtUk5LdEZqQ295LzIwdW9XVC9GdEViY1Bzb1QzakZCYjJj?=
 =?utf-8?B?QXNoMHJ4RWFvK0tkZnAxWEVLSUVNUzZxMnl4ZmhzQWNnUTk0c0JZSXVwcFBa?=
 =?utf-8?B?aFlHMUhZc1NYN0wzM092U1lxM2JvMmJrVFlRbjJKdVV1ZFR5ZitzL0tEa29q?=
 =?utf-8?B?YlpjSXFNR0lzcnRaK1dRRDB4MGwzYnNZRTdjUkE3ZFhueTBWekxSU0Q1ZUpT?=
 =?utf-8?B?UEp5cnRjQlFDbml2L2tkeTZWOEJKejd3cU5wWXQ0c3BUdUU4NkY0bEFUMXQ0?=
 =?utf-8?B?MUkrZlJSSGZwTk90WXZqcklNZWRwWWs2R05XZ1g5cHpBaEtrQVg2eXFxbWVB?=
 =?utf-8?B?ZjdqNGVEUFNFMHNtWnhoM2J3cHpkYjlEc1NSNEZPd3M0eXpZcm9iditUZVgy?=
 =?utf-8?B?T0dhVjFpYU94SjlJa1p3WGZsb01RVk9CajFwSEcyNzRXV2hFVjBndmV0bzhh?=
 =?utf-8?B?cWtJdU9veklMUXBsc1V1R3QyaWc1M3lhYk5lVzRYbmJ3NUhOYVo5VUdFOEl0?=
 =?utf-8?B?UzVab1NSbWdXallScmR6eXZYbnl6dmNYc2U0Z3p2bFZUdnVsYUlldjU1eHA3?=
 =?utf-8?B?TzV4RmpTKzJwbnVBYlNFMFNUVy94M3IzeU1US2hrSEF1eFdWRUlFVGZoYTZm?=
 =?utf-8?B?STZud1l6am14cyttSWRCTVpIVENYeFp5cTVkMjU4UXptZFpleThhNUNwM0xT?=
 =?utf-8?B?UjlvTWI5b2xldnMxdG5TZkhjb1lmQzZYQ1lSUFpzRUx4c0R1bHd6QXh3QXp6?=
 =?utf-8?B?T0NvV3p2VU51RGJLazZoT3lpNkNRWWlvOVRqVmNFWmtTNzcwK2Rycml6VEsv?=
 =?utf-8?B?T3JQK3dzY09kb1ZDMEU5aW56UktCVVY0TGpoWlBmb0N5V05xZzQ4akN2cWVs?=
 =?utf-8?B?RnBBWGJEWjBvTXBvbGZKMm14NjRmc0FWSzB6YTByOThrN0lMSnV2UDJEdVAx?=
 =?utf-8?B?S2JzTnRqaExTM1BoSGJvVmRMVER4NWVpS0JCNFZlajFsS2lyaW92RkJCWUEz?=
 =?utf-8?B?TlNVaklFRVlvNmlJTmt4VjhpSlBlVmJ4eUFRTU0yNnozUnhFZFhFZnlGYTFU?=
 =?utf-8?B?ZENHU3JTSzNIdFdsMk9HUU9UbkxQQzBZU095dFJSS1RNbHpuQ2xFZ1ZMSEZq?=
 =?utf-8?B?VExERE5Jb0R4UWVQN0JZa1FmbUhLcXk1VkwrODJ2ekxjQzQwQ0p5VFJ2Nmlm?=
 =?utf-8?B?bVFjajVMQUlDeStEcEZaNkxTOXBRU1JUVzdPRlVhUGR1ZU1ZdUxjclIrS0Yx?=
 =?utf-8?B?U2Rka2dERlRKdlpOWHJJenUwOTZFNlp3aWV5WlZ0S1BzOElCcXVscldmbk41?=
 =?utf-8?B?clk3dlhNYXJhYWIrV3hUcktTbitHZUZDMjFOMGo1MlBselJJU1hpY1lqNUY1?=
 =?utf-8?B?MVJvZGZqeFlTRFZDZDZOQ3ZLazFpc1ZXTURUVHZ0YXViVllsN1l5d09odDQ0?=
 =?utf-8?B?czcycDN1TjBoN3NMOEFLNE5YNVZEZkdEenBwMGtKZXNvSm9reWtwYk5NMGEx?=
 =?utf-8?B?R2t2YUxYRmZqY0tTcUpnYlF0ODYzZ2tXVjFSUXQrWVFPYjBUK0o1Ty9YWGlV?=
 =?utf-8?B?dVQ2T0ZmVURsOUo2SnltckxyMzJQOURkOWsrQm93U0FmK1JyeXFLaTBaVlhq?=
 =?utf-8?Q?lG71t9LLa9wAPMW4=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a55a782-6d41-401e-929a-08df4f9b9243
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 11:09:30.3132
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hCNHH3ilHdM8Z1JFODjyq3YpFrKhdJ140uzK0BYt0WVYc70LXfby5VxhmjN8Vs4o+Lcs8Mt6Yw7stJ/zHd82oZg90TKoguiitM7Guxpaiyg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR03MB547853
X-purgate-ID: tlsNG-d62444/1796123373-4D3525FD-7FEB56AD/0/0
X-purgate-type: clean
X-purgate-size: 1693
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30/11/2026 7:38 am, chunjie.zhu@citrix.com wrote:
> From: Chunjie Zhu <chunjie.zhu@citrix.com>
>
> Hyper-V (hvix64) as an L1 guest on Xen checks that every feature CPUID
> reports has the matching secondary VM-execution control available in
> IA32_VMX_PROCBASED_CTLS2, and fails early during boot otherwise.  Xen's
> nested VMX does not offer the XSAVES, RDRAND-exiting or RDSEED-exiting
> controls, so hide the features from L1 instead.
>
> This is a pragmatic workaround rather than a complete answer.  Ideally the
> CPUID policy would be derived from what nested VMX can actually offer, at
> the toolstack level, and I'd welcome guidance on whether that is the
> preferred direction before this goes any further.
>
> Tested with a Hyper-V L1 guest, which gets past the VMX capability checks
> with these applied.  Applies on top of current master.

It is HyperV's choice to demand those features.  It is arguably a bug
that Xen doesn't expose the exiting controls, but nested virt had been
abandoned for so long that it's not surprising that these weren't
implemented.

However, you can't simply hide the features like this.  If nothing else,
it's playing behind the back of a toolstack which thinks the VM can see
the features.


For RDRAND and RDSEED, it's probably easier to add support for exiting
than to play with CPUID.  It's just two extra intercept checks.

XSAVES is harder.  We probably should hide XSAVES generally; we do not
support any supervisor states, and there's a long list of things needing
doing before we can expose any.  Only then will we be able to reason
about what's required to make it work under nested virt.

~Andrew

