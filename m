Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 708F5606A31C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:07:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=OXI1gX30
Received: from list by lists.xenproject.org with outflank-mailman.1508074.1701094 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY4qU-00051e-0d; Mon, 30 Nov 2026 17:07:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508074.1701094; Mon, 30 Nov 2026 17:07:17 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY4qT-00051T-T8; Mon, 30 Nov 2026 17:07:17 +0000
Received: by outflank-mailman (input) for mailman id 1508074;
 Mon, 30 Nov 2026 17:07:16 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xY4qS-00051F-AN
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 17:07:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xY4qR-006MWZ-Ms
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 18:07:15 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b0dad37-bab6-0a2a0a5309dd-0a2a450190c8-22
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 18:07:15 +0100
Received: from [52.101.61.3]
 (helo=DM1PR04CU001.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b0dad42-5bcc-0a2a45010019-34653d03ea1e-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 18:07:15 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by DM6PR03MB5113.namprd03.prod.outlook.com (2603:10b6:5:1f0::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 17:07:10 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 17:07:10 +0000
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
 b=vr8nY4hMAvakhYlHLsQy1Sd6nt8PAsgr1IqGMiodJrMJBQUXSdh0fNWdB+hzkf8DAuvTS4zkUUL/2kg96rBzvHk1dY05PTIyDX+tPLJ8D+otKR8fS3IlKUJGvWntrtYMaA/Jlm6GihBPmrStet5FJvhDFmZ83Vm4gS6LbSCe5nm5jGQ3deMXivXrBYum6a3sFdVmTu8N4q/8jkthksUdkUsrk4UXOqYu8dStk487j2iN9yBscsiZJusts6kGkw3zYq92wV9c9L++0NegYqaGbSzo7IjqPqcPW9FejAHDTK/uZ8d4sJtwvxY2cd5K3+r77+3+gpmbNKaST2WcTE52ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gRinw6i/12/gUN0QIpanHUdCRghezIGUP698299p8/A=;
 b=a8u4FmeDqMt0jKLHo0OJDQc0NAZGdRgc7sd6aD3yNoUfmX4NQpXswzd9QF8TGBRuyfUEB1ehs+cjKl1fGuEj+TV6D8p7Tmryrs1VRkOMO3Vf4lJewej6VkWWEKPO4uXAIo+aGefIuu3qfOEnjJ8NvaO8l1rfyPR7RJ/9EvOEEVEHzwvc0e2EmQ31QQVJcQqGks4zGghKpnVE0W98rkOWrLf/yeY53UTem0ksVCnM1RpLyZXrW3rSe/rr3TttxNHTIQ7mPb1IXY9Yqm/gLDqYJgcGXVKjQQwpSOGcLeUzKHBofVbcA0JCRWeMp7WI0WoFQwPWketBnx8acRE73ZxS0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gRinw6i/12/gUN0QIpanHUdCRghezIGUP698299p8/A=;
 b=OXI1gX30U32kVLWCEELsaxEwAm3QQFWpQAbAqD1JOU1BeZbikzdrswLQDx9PRNhPYphiPz1KXoaNUQN0o6EJYyxskXLgno92gHDkXkttRSJY2cVdSeq5T7oIkP6a9mhmJ2xA/BLNJhyWx8z5mzZuml75wRCZFIp32bd7Q4tUK+o=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <c9db7e1a-7c24-4717-8668-983f7bb3f340@citrix.com>
Date: Mon, 30 Nov 2026 17:07:06 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Michal Orzel <michal.orzel@amd.com>, Doug Goldstein <cardoe@cardoe.com>,
 =?UTF-8?Q?Marek_Marczykowski-G=C3=B3recki?=
 <marmarek@invisiblethingslab.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Teddy Astie <teddy.astie@vates.tech>,
 "Daniel P . Smith" <dpsmith@apertussolutions.com>,
 Frediano Ziglio <freddy77@gmail.com>,
 Xen-devel <xen-devel@lists.xenproject.org>
Subject: Re: [PATCH 3/4] x86/efi: Split .init section to satisfy Microsoft
 UEFI signing requirements
To: Jan Beulich <jbeulich@suse.com>
References: <20261126210337.746228-1-andrew.cooper3@citrix.com>
 <20261126210337.746228-4-andrew.cooper3@citrix.com>
 <7609ec83-f8d6-46f1-ad96-82a4121c774f@suse.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <7609ec83-f8d6-46f1-ad96-82a4121c774f@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P123CA0173.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:18a::16) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|DM6PR03MB5113:EE_
X-MS-Office365-Filtering-Correlation-Id: b30cad5a-9015-4eac-a4fd-08df4f045f3f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261021135927099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	jmKaKdGqJ2cbvX7mKd46yhnfWunwmF9Jesoz0yxlMiJ6c9YUqtRS/iD/LGfV3hQBPNr8Ua21xTm+edymQnWazcWjBRMsYNf+rnP1AoZMaXe+h+wv+RqCav6C2i34KV9B4B4uG2zZ5JAYgsUmyAUEqEXMQKl5fin/ttdxxYVwrfukKwGbROliIfh9wkc3xSIEOtpbpZBygMUl6eCAcOLZwYatNZOLvfIbFkVTnGeqknHGAVG7tnzw38Oor6pLQ78ttMyabcclmAF21BEHNryc0MZZyuF77JNBVb/GKNIjF0ea1B5ZjLqcEpM4MJI7HXO3YcvedkQa1rDzT3tE6Lt44vamRna+Y8K3o93FqP5mSiQ18dwePOTLKEap+HNiCES5VJstsRdOjsUG7NaTNYv3VYgcuZtL4+4oXGDjmQ5x6Omt6dC/krG0ypk+yBHzl13zSFSgYpYsQjatXMsebKwXcXnGPPJ7TIL0pfeGPvFgmSRCZvAXHoZeVI16jiOU5wMtTTxF4T99HfePHAT/nqAWgAemFAL0O06osz3RaGWHANwPvs6kt8Ungcw9lPSy0Ujoh4kRrI3pJTJBgQ1x2CE18U1cbxZNQYlLR0psorKsfX3X4r+AERcTnNzAYlS9xOsN
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261021135927099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aWlEcWhwUS8wczBubG1yeEp4N3NqZ0lmc1h2NWxUbEpNU2FwUGQrZVl3ZVY4?=
 =?utf-8?B?eUxOVDd1ek1tZEtDWWtIODkzTExCckN1TjhXTmNRODM2c0VHdzFUMmNpUDB3?=
 =?utf-8?B?RC83VUJMRi83bTRxOXNHVDgySHBlR3lLM0ptdUNtQXZWRjhHQXVOOVdZV2xF?=
 =?utf-8?B?WkZOYTFjSnNjb1U2MWNNSzVZbW9WUkNQMGt2ajhnakRoQUc2WHlrSmpuS2Rz?=
 =?utf-8?B?UEJ2UUpZYzZCYS9OY09WaDMwTnVzZUp4WE1FdklwK1llbVQ4UVl6QzF3dmtE?=
 =?utf-8?B?cjQvVkp1K3RZODNIdzFJQlpWVWxoeHRLOGQ3ckVJdWZKaGYrM3JTVXFEb1ZS?=
 =?utf-8?B?Sk9nc204NlZ6Vlh2T0tQaVZTeHAxcS8venV5ek9kN0xBbnFMY0VKT0xqR25P?=
 =?utf-8?B?TXUva1RZS1RsUWlSWnhCTitrcDFqbXEwODc5VlhLZDljQ2d4WTZOdXYwOWMv?=
 =?utf-8?B?UGdMT0JrOU41QlFza1BheTlSSlpMYjVSWGJFRVovQkhUczJDSHU1cE14UXFm?=
 =?utf-8?B?ZlVRSHZMeWN4QXRpQ2pEa0RmS1RkL0JnZ1pEQkdvNC9VWDBnaWRLYUZoNlla?=
 =?utf-8?B?b0RvUTdqbmxubllqTFk3UHpxWlJCTWNMVWQ3Z2dqdUw3YVZJaWFFTU95bFo5?=
 =?utf-8?B?SndseDlxNnFTdVNPdVdtWGRNM09JS0lqb3VnVmtaUlNEcms2TUtucFE5Ukds?=
 =?utf-8?B?N1kzRWtCZ0dMREljc3lkNTVISXNEaWs4ZksrNDBWaVBwbVBRejRtOGJkZlg2?=
 =?utf-8?B?MkdOQzBYOW1pZm53MXRZRkcvL2FFb01SWVZEenhkSWxtdW03dkRHOUxXWm5C?=
 =?utf-8?B?SlBsOEptbFluZWZoT3ZJeWIxamp5aGtUUUw4WmpzSUsvQ2QzNG1XNEVhclRB?=
 =?utf-8?B?dmUyZmM4NU1iZk15WjV6N1V4L3VqdDB5VUZmK3FWcjRGNGI0VUxZOXU0eEZr?=
 =?utf-8?B?bkViaUMrYk5TMHFpMkhQMFV6YnhSTkVkSDkxVkRWa0NmbDg2Wmc4MDJHVFhv?=
 =?utf-8?B?S3F2aGQyTVZCaEd2cVVTZDlWdHNpTzFocVdaUzZJZWwrYnRaQ1RCaDBpRC9R?=
 =?utf-8?B?enFFNVlSOXR3d2lvWVJJRnZVTEhmN1kzVy9FUHJWalF3c251bVlhcXJzTnlQ?=
 =?utf-8?B?ajYxN2s1bGx2WkFqbjVoMG5mQm5uZ1h5NEtjbjBralMvczBISzNKMU1ZRnBi?=
 =?utf-8?B?bmI1MVAwMGFrK0tLbkhHb0F0eGVrWFl3WTFFRTBhaUtiQmZWTUpUV1FnQjQ4?=
 =?utf-8?B?V0tGZ2VhTWNOQkl4MTJyb1M0SHRSZFRZYWxKUVI4RU02UWdaNTF0K2RxM0ov?=
 =?utf-8?B?U3IzTk9jVVpkTjRFYk82TktxdXNKcUEwR1g0dTBENVgvdEtDOE40enNKTWxn?=
 =?utf-8?B?MXRLRitHaUVhMFpqRlIxRU5pRGo0WTNyOU1KUmVrL3BqbnVCSUJERURUazRX?=
 =?utf-8?B?VjE1cTFiSmorNGtOeFFkWjZ0NXZXZVlaVU5pMElrdlUwdnZpOVNxUkFxVWw5?=
 =?utf-8?B?QmRERjVKR3h3VGFpQXYvaWdpUUQ3TEhQVWRmRGI0b3hDQjFWcDkrbVJUN1B5?=
 =?utf-8?B?ZlhyTWlvTndTbG0xQXF5UWFmaTVNSDhxdE5MSzRZVkVQRkNUd05hcFE2a0tJ?=
 =?utf-8?B?WnVKOUZITVNSQUFFTEJ5S091MHAwUVFDb0hCZXprakEvd1djYUZScm9uTTBJ?=
 =?utf-8?B?S05IYmdCZlRSSnc0SzRVcWJCMTFsNFpqUUo3cUZWb0NDQSthbStRWWdta0pz?=
 =?utf-8?B?WG5NMHJkRHhkTlo5aGdIT3E0QW9palhHSy8zODlKU2J3SnA3bDhrbXRVcXkx?=
 =?utf-8?B?OFRTbC9xK0VWZ0hsOHRWay9ZSmdJR3lqK2hiVUcwQkJ1Y2dFTjRhc0xJcHFy?=
 =?utf-8?B?WEd2S24xdEJac0dGRjk3a0ZrOVN5YVBtNDlSK1ViQytPMFdTblV5Sy9DaUdi?=
 =?utf-8?B?Sk5BTXdiVGM4MXpiL0tIU1ZmTzhEbGJGdm4yOWFWN1daWFI2TFAzR25rdktm?=
 =?utf-8?B?NWlEUUcyUFZiSDRmbFNTdGplVlZ4TW93aFFUU1R4UlFqczB2Z2psTjRFYWtw?=
 =?utf-8?B?YkFlTkNTSm83Y3VHczlmL1dWQXdTR20yWWtHTFNYWnFRYnpHcEQ4dHhMeEZS?=
 =?utf-8?B?aS93TURodHRDazBNVEF6VE94dTdLUjlUaFNQVnhTYjlZRDR1UStEck1Yb2Zn?=
 =?utf-8?B?UHFFZ0tWWmxYbklvZ25WejZsQkV1U0NVUklITU5xL25IWVk4MUNTNzIxYkZP?=
 =?utf-8?B?Rm1RTDJodVV6c3d1Q296dnFmaXphU3U3Z0QwM1NGSFFqVTNzNUlZNnVLbUFx?=
 =?utf-8?B?c3BxcFVPODR2Qk1QdHVPWWtWTmQ1dTV4T2hzZ3hrUUpUNkN6anY4Zz09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b30cad5a-9015-4eac-a4fd-08df4f045f3f
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:07:10.7428
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PlUbeEcWyp8PFEqGZnO8PEmwz9CqofK2n2ZybUckCtXe5UQ/tDpiRfTrbodCpwlWllegO80lNwtthykJ/7fjeWmKHR2nAUs8DXdihqOkW6Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR03MB5113
X-purgate-ID: tlsNG-d62444/1796058435-BD4EF5FD-A79F6652/0/0
X-purgate-type: clean
X-purgate-size: 2320
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30/11/2026 9:41 am, Jan Beulich wrote:
> On 26.11.2026 22:03, Andrew Cooper wrote:
>> From: Frediano Ziglio <frediano.ziglio@citrix.com>
>>
>> Since 2022, Microsoft require that sections are not both writable and
>> executable, in order to be able to apply W^X restrictions.
>>
>> Xen specifies SectionAlignment=2M, which technically requires that all
>> sections have such alignment.  For now, only separate code and data sections
>> in this way.  This is good enough to get an OVMF based StrictNX test working
>> in CI.
>>
>> In the longterm Xen needs to be reworked to use SectionAlignment=4k, which
>> will allow us to become fully compliant without more than doubling the size of
>> Xen in memory.
>>
>> Link: https://techcommunity.microsoft.com/blog/hardware-dev-center/updated-microsoft-uefi-signing-requirements/1062916
>> Signed-off-by: Frediano Ziglio <frediano.ziglio@citrix.com>
>> Acked-by: Marek Marczykowski-Górecki <marmarek@invisiblethingslab.com>
>> Acked-by: Jan Beulich <jbeulich@suse.com>
> Doesn't this require your own S-o-b now as well?

Perhaps.

>
>> ---
>> CC: Anthony PERARD <anthony.perard@vates.tech>
>> CC: Stefano Stabellini <sstabellini@kernel.org>
>> CC: Michal Orzel <michal.orzel@amd.com>
>> CC: Doug Goldstein <cardoe@cardoe.com>
>> CC: Marek Marczykowski-Górecki <marmarek@invisiblethingslab.com>
>> CC: Jan Beulich <jbeulich@suse.com>
>> CC: Roger Pau Monné <roger@xenproject.org>
>> CC: Teddy Astie <teddy.astie@vates.tech>
>> CC: Daniel P. Smith <dpsmith@apertussolutions.com>
>> CC: Frediano Ziglio <freddy77@gmail.com>
>>
>> This reverts part of commit 1308f0170c1f ("x86/EFI: warn about r/o sections
>> requiring relocations"), following the work to ensure that Xen does not write
>> into read-only sections.
> Imo this also wants to be part of the description. Talking of r/o sections, you
> may further want to explicitly mention that .init.rodata* (need to) remain part
> of .init.data, for the reason that caused 1308f0170c1f to be put together.

I'll put this adjusted form into the commit message.

This undoes the merging introduced in commit 1308f0170c1f ("x86/EFI:
warn about r/o sections requiring relocations") by fixing the problem a
different way; by having Xen not write into read-only sections.

~Andrew

