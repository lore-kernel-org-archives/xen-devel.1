Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C60606A697
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 18:08:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=kKb1PWgI
Received: from list by lists.xenproject.org with outflank-mailman.1510895.1703443 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYoki-0006dy-FM; Wed, 02 Dec 2026 18:08:24 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510895.1703443; Wed, 02 Dec 2026 18:08:24 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYoki-0006dr-Bz; Wed, 02 Dec 2026 18:08:24 +0000
Received: by outflank-mailman (input) for mailman id 1510895;
 Wed, 02 Dec 2026 18:08:23 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dmytro_prokopchuk1@epam.com>) id 1xYokh-0006dl-EH
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 18:08:23 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYokg-009YBy-Mu
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 19:08:22 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b105e76-e002-0a2a0a5209dd-0a2a45048048-38
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 19:08:22 +0100
Received: from [40.107.130.94]
 (helo=MRWPR03CU001.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b105e96-b57f-0a2a45040019-286b825ed938-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 19:08:22 +0100
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com (2603:10a6:20b:3de::17)
 by GV2PR03MB11523.eurprd03.prod.outlook.com (2603:10a6:150:320::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 18:08:19 +0000
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba]) by AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 18:08:19 +0000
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
 b=uApA9/LuT2rPOYhcoHeTKFjCJjIRMGcJqNYlbmltHN8i9mVJNPXyWZPApmnSA+R2WHJQB06iO/nesI7ldOLtctK2eo49rdBuHVUzJoo8gBHUFhKEbwFX3oL5X0zRKCRqelWusaesm9ykCub9kjGfBcpTJbE8f0au5/jM+dxQ3nUZMs2MCGJuA7d/99JHoPxNCTIBvj+cCd00db7OtX7mWmTvV22EaDHF9f6L3DaK+T4Zhirqh0ykt5MpOUF3pCyJalgik3NbyEhwvoTdNxKgLrRS/eNHcF0ygDDEJQH7/6rtJlg0PqNI6TbjrL+jk55tg5ftXNvJzMFJ7iHVXrHOfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r5pV/v84crhmAFBCCGrbH003KcCv3o+K3nhpNEOlc+k=;
 b=kJQy1zH0Q8Sh0UtwVmBV1yXZo31lBxdcMcA8CbouP8OpV836jnOYP7liDCh9BSD4XDH83vfhPZK9vrptz8nDXH8Df9lbupl1quTuwKCM+eiPDQiUsq297AwRKrYJ2JW1UQSjHMSbTOus3MU5soD7An/chHlM8kmQ78CgpW9HaEVea4RR5vPgQKp5rMr/M/GJho8KjmPCBvmFUOx9HL6gcBqhFm0q0IyEZrLtZkV8KSGoc3wKfTWrtLWz41DPvKhSmO9Qu0+0Hh63FqIUIdTESDO/37KggdsKTPGgVwD5vfUHB6GKWWGDODqgEsSjG3kS+e/Im73Jk5kHAePgCnGI9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r5pV/v84crhmAFBCCGrbH003KcCv3o+K3nhpNEOlc+k=;
 b=kKb1PWgIlgRpM5KGXmLivZX4KaLbi0ku83tuygBBrjbN5zJsjix0Y67UBxyuYO4bMFy5MnN8i+E1C30J0boR5Jm612ZUrM3Amy8odpd5YFs/Z+4fHUPbcDhjT65Z+/T3O3luTmxK1aY77AP1KycvDjiIJOTXW8eipLlQLfm3wZWga6JVI/8pJEgMzjjYMzRdrg/C4+XJ0hCHnYU1kB1V3UksNqhUJavNBwFJRIrMYst7tI7PFLvgSd7sKwwW90/9N1iI+tTcOCg+YzEo9N6skb6DsjpTZhX+FF6V0xu52ielOVYDqrzag3uHki7HU8+V+GblquYtf/OrXjx/7ZmGrg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
Message-ID: <2fbe975b-9046-465f-a643-7b3511997dd6@epam.com>
Date: Wed, 2 Dec 2026 20:08:18 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] misra: deviate MISRA C Rule 18.3 for linker symbols
To: Jan Beulich <jbeulich@suse.com>
Cc: Nicola Vetrini <nicola.vetrini@bugseng.com>,
 Doug Goldstein <cardoe@cardoe.com>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <828b7d1a3e7f8095a3a9c22687bc430452cbfeb7.1796156489.git.dmytro_prokopchuk1@epam.com>
 <5fb81d1b-6d1d-4825-8b9b-43d2f178f25d@suse.com>
Content-Language: en-US
From: Dmytro Prokopchuk <dmytro_prokopchuk1@epam.com>
In-Reply-To: <5fb81d1b-6d1d-4825-8b9b-43d2f178f25d@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: WA2P291CA0017.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::17) To AM9PR03MB7526.eurprd03.prod.outlook.com
 (2603:10a6:20b:3de::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM9PR03MB7526:EE_|GV2PR03MB11523:EE_
X-MS-Office365-Filtering-Correlation-Id: 98cc65fa-0739-49b5-9678-08df509f3eef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|18002099003|22082099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|10067099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	ajv027R2uSGJDomekazyyJ5LtKzCOVU04dJe6zs77ajWvYDyyYyGRQz8VHNvRWXMFZvla9k5taABdSH1Y5KKILuTdHyREgyTqOw1hTSngTo9SNoFMuQjQHbFI+xifyEH+1brmCGMOlX1mLYT7WwKtmgCpg9lulJz+G1zlQ5x9WOuF7FiSQ6pJIElh9rwwRANUi8tpV8IXf+KtUuoygueXY97ITcl0AXc/nqTBWByoqkA6/+SlQkH0j0umZa7g8XbLfGpeckKJ5zbnMtvz+kwgBVzf19pCScEY2MVeFDmMhQObP01lzxxQ0p7Lx2Uf52B2q8aZW1f8RLmLmHRs+8aCc5ni65mJHPZw/Evtw8l3ycfzNUGPEMPPc+NrkBqLPvJMv83KZhJMsPxmzFZnltgo88Y0eaOHBSOs9L96IGdqxxe66hQetv4zC8xNk7Uz3rBlHLlIHkaymb8LIfnMWhejyKFlPXz9HWX5TmSUfAkEsgn+XjSgTwRbWH9t7/vz5G3jf+fmEc4x5prAQerdUvMZgncD4kh/NXgEBbZDwDm5sF7jEA1OsmOxEC/JLdbKvjpYPumyoX2dcJT22+gc58IplSEQCYWEbTCo2EeperP1uofYaewTJkYxw2B0i1LsWTH+09JiO4/IiM8jksD0BAthgirsNJvNSb6MasywnLHS8g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM9PR03MB7526.eurprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(18002099003)(22082099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(10067099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?KzNMeUNDenQ1QVFCdXhUbFJ0dTB1bDJyMEtQRFBlQWk0U2ZyaEN4USswYTJR?=
 =?utf-8?B?dnVXdGVnQnF4WklzTHZpeTA5RUttcTJxWGVNc3VKU0hvS2I2eGRpQkUrZmpm?=
 =?utf-8?B?OFhuMlI2SzlSRG4vTUVqTnhKSmw1QnlvcXpIU0JiZ0FWWmZ2ZUoxY0dTQ1Bp?=
 =?utf-8?B?TFBnNFNmVUxXUlNZck5wVXpqdXZGbUZrSnFIM0Z3Zk9GTWFtbzRvR0tnM2lh?=
 =?utf-8?B?Y0ducGEzSWxRYkN4U29Tekxod2hZRDl2cG5tbENneTN2anBGdk5tQmVmckls?=
 =?utf-8?B?cU00SWRpMVYzbFhlSjMvQXJpVCtTSnUrODNJbWV1OHAxYlcyQy80SXJhVksx?=
 =?utf-8?B?UUorUE1FR21TMmhBUnNYSUd6Q1pZcG9ROXJLdm1zbHZ6U3p4NjFaUFM5cjBC?=
 =?utf-8?B?N3pCZ2JSc2xndjhxeE1odk1odEJEK2NobWNqcTgzUmQ3ckJUckw3WTl4bjRh?=
 =?utf-8?B?akxzUUNRZW9BdGozS010Q2lyOFhRUk91RjZxT3NYN1RVUEpQWXZCNTM3WEF3?=
 =?utf-8?B?Y2ZCSXYwV2dvbXNodCthcUUydlBkeG04SWJHNHlBVWVYT3NMUTZJQWF4bHpR?=
 =?utf-8?B?K1V1bVRJUURDeTBaVWh5eVVEc3lORzEzeld6a2ZHMTRsZ1RXRHVPYm1WWHN5?=
 =?utf-8?B?UFRVUVpiaG5ZYjY3ZWdzUU9aRldPVWx5VmN3YVBORGw1Sks3UmdTRkdIeWxD?=
 =?utf-8?B?N2dqb2l6VDlZUExLTnY1WkdxbUNYbHZadVZuMlhkZVV4cHBFT0pZRzBsTWh0?=
 =?utf-8?B?TjdPU1VFZUZ0Y3lzVG1Vcm9VK2pHNU9Wa2gvNllXS2VzcWlXMGgxWW85WTk2?=
 =?utf-8?B?UTFUaGlEc3NMcGJYc1lZMnk5TUs0Ny9PRkpLNHdhNCtFTjJPUllWS09TVFVv?=
 =?utf-8?B?TkQzaG9RclJGOTUySGV4LzRsdWRZU3dQQzlIQ0VDWnZBaHNHN2NETm1pcG8z?=
 =?utf-8?B?ekpKT0pCMTZoNEY4RTZ1TThRbGs1bXltZ3hhOCt2NUNpRloyT2pJbWhKZmcy?=
 =?utf-8?B?K05UVE5sWS8rNzRGQjB6QU1xWUhhbldLakdMbDY4NXhPVUhJT2lPeU5UaXA2?=
 =?utf-8?B?WFNOOU5lTXhHb1hMSGxKTFI3VzZKOW1BVE1VK1E4dTh4SGh0c3lVc09qWlJD?=
 =?utf-8?B?aWluYWRITkdGTmo5aHhMZzdzZjRncXF4TWNiejFWK3c2ZEtVZ0Jtb3QrK0Nm?=
 =?utf-8?B?bDFHbzJpVTJRcVlxUDB3OGYrZmZVeGtGVHVEdk5rRkJiakhHYUtxMWJTdnBL?=
 =?utf-8?B?Nk4rbmNBUEZvNjZOZW5DSlZWTkl5S1Z6dFVRcVoxWmtIbjc4UUJqS2hNSTdD?=
 =?utf-8?B?WGJmemxkUnRwT1ZkbHRLK3lLdStlZWFsTU5iVkFseHF3SnM0MHRCM0ZmVHZT?=
 =?utf-8?B?bnFhUkpCN3RDbU9XQ1NTZDRWWXdBY0UwTk9mU0c4SGxmWnFNY1hkTG55dTYz?=
 =?utf-8?B?cElOTHlNNndpODJxdTdMbCtJVzNrZ3ZHUTk5clg5dkVaSnFEWGlkQkdKZm1o?=
 =?utf-8?B?YmQzS201ZWtLazlONkc1THpRTjdLcHBvSXJCa2tBbkFGRmtlZGFjSG05R3JL?=
 =?utf-8?B?dzdHU1RCQ1ZwQklvNXdYelFoR1RDVzc1UUM3SnZPQWx2T0xxYmMvcDBrZ0xk?=
 =?utf-8?B?VGpYYUpGOGlLcDBKbEZxL0JPeFNidEJ1cFAxNjlDQ1EvTThtZnNDQU95SHNT?=
 =?utf-8?B?U0orTzJ1OElrbmkxdFFyN0RxU3JYN1o0R3p4UGdYenYvcjNyM2tGSUxuK1Yy?=
 =?utf-8?B?cHJzUXBvSzM2eTZTMURWdjExcW5aSWJNWnVzVzBrQlJGNWVKeGJVSHVUSUg0?=
 =?utf-8?B?d1Z3TnZBallacjhrV3NGS3Jzckhxd3FpM1Z5RG9pT0plVDFqUGJlc3FsbVRS?=
 =?utf-8?B?SEpjS2RMOUtlRVF4RStpL01pbnVlRm93RHhMRisxaVhuTkQxTks1bkRZZlZH?=
 =?utf-8?B?ZkVBOWRreXBVekxmb0JjUDl1WjEyV01ZRG9FY0hZRWNFVUM4b0k3QWhIOWFq?=
 =?utf-8?B?T1MrN3NxZWhibU9EWmtKUUVCYStqRk95eDIxeHFHZm1qQVRyUEc0OUVEc2dM?=
 =?utf-8?B?VFNnc2VHRGFMQ0Jid09qSkxsRVlGQVZ3RzBBMDRrQlBNWnY1RzJnT08wV3Vy?=
 =?utf-8?B?eC9HUWdYZXBqdGc3ZWdYZTlmMSs5bDlFcXorWU5jMytreUdKaVlWZGw3MHMz?=
 =?utf-8?B?akUyelZTTEVXNWRIQ2lMQlZsTU5yTHhSelNHWE8rQXZwZGtJU3hxcndSb00w?=
 =?utf-8?B?cDQvWHVFckhZQk1YYXI4UHZLVlZLNlowOUhJdFZ1cmxlTUFEUlZmSk02dHcy?=
 =?utf-8?B?dVg4dTNMSTh5WW9vVFhta01lU3o1cGtVQzR3STY1RVdiNVlVS0xmM3dxTTZN?=
 =?utf-8?Q?B4yR5v/h1gEJDR+w=3D?=
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 98cc65fa-0739-49b5-9678-08df509f3eef
X-MS-Exchange-CrossTenant-AuthSource: AM9PR03MB7526.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 18:08:19.7603
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zLHIJoiI8TWUJQFpKYpYX5thYVVAJlafpsv+7ODR+6G0YgrQMveEvSqVxqB+TizeJyrS1tJtGflHKdslToT+tWjy1m36pCTk8HOlFTwm21w=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR03MB11523
X-purgate-ID: tlsNG-ebf023/1796234902-53CC7B50-B1226645/0/0
X-purgate-type: clean
X-purgate-size: 1246
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/2/26 09:46, Jan Beulich wrote:
> On 01.12.2026 21:24, Dmytro Prokopchuk1 wrote:
>> MISRA C Rule 18.3 states: "The relational operators >, >=, < and <= shall
>> not be applied to objects of pointer type except where they point into
>> the same object".
>>
>> Comparisons against symbols defined by the linker (e.g. _stext/_etext
>> in is_kernel_text()) are used to check whether an address lies within
>> a given section. Such comparisons are safe, as section boundaries are
>> laid out by the linker.
>>
>> Deviate the rule for relational operators where at least one operand
>> refers to a linker symbol, in the same way as already done for
>> Rule 18.2.
> 
> Imo covering all linker symbols goes too far. We have a number of cases
> where linker symbols denote array boundaries. I think those would better
> not be deviated.
> 
> Jan

Agreed.

Deviating all linker symbols was too broad. For array boundaries (e.g. 
__setup_start/__setup_end, __initcall_*, etc.) the pointer being 
compared is expected to point into the same array, so Eclair must show 
such violations (if would be).

For v2 I'd like to restrict the deviation to these is_kernel*() macros 
only. Would that be acceptable?

BR, Dmytro

