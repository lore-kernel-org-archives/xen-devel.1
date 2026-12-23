Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D66B4606A6A2
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 17:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=j4DCSHPv
Received: from list by lists.xenproject.org with outflank-mailman.1546856.1721940 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgPub-0007NZ-8v; Wed, 23 Dec 2026 17:14:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546856.1721940; Wed, 23 Dec 2026 17:14:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgPub-0007NS-6L; Wed, 23 Dec 2026 17:14:01 +0000
Received: by outflank-mailman (input) for mailman id 1546856;
 Wed, 23 Dec 2026 17:13:59 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xgPuZ-0007NM-Hy
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 17:13:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgPuY-007lfa-7d
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 18:13:58 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b2c0126-8faa-0a2a0a5109dd-0a2a4507c92e-44
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 18:13:58 +0100
Received: from [52.101.57.0]
 (helo=BN8PR05CU002.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b2c0154-b4ea-0a2a45070019-346539005339-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 18:13:57 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by SN4PR03MB998617.namprd03.prod.outlook.com (2603:10b6:806:218::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 17:13:55 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Wed, 23 Dec 2026
 17:13:55 +0000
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
 b=IlAk7p9wCeqwnoTlyi6fbYUj2eJhahO47dfNgddY5rsaIp4d77L2Rb4xHeIq1S4vphbL6ZtlX5RTb06X7XfAAPNdCLEBD5yh9MAi4eA5bPJDGiJyfDNrnYx+e40ZPyFeVdBBfBYDM6t5YPeYNvscp+quzhYmLRn31/MpzXAU9ngCTAZ0uRj4xaa8bazNYTrhPCa2jYroLHNg1mIcfTdPnCpXRzwexHkQdZqOGUPQsztSO5CPBzzB2DX0xBZdyxC3CosdxqoWs7n08D6Nu7MCsFPu1vUqJF9goLNNGbBAvT/FcgCsuRyxyL67n2YsvwF3cDMe31E04Lpn80B0z7hqMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8DrC8v47OyUjC4HJUGSBgEimr3WTsbTc92B7NhzsbuY=;
 b=V46YJosLYb/TF+2rVvc2JrnhDt2Nr9OfFFRFtdv7pClISStPZrpIEW60Z8PQ1p2os4U2Kb3YLUDIFKT3QiVWdOJsZhxbvyzXOWsmImB/VqEZPORZiCoPMjdxufH+CXVydAD7+JT0iVgWPfeKzvVeR9xd5qS4VdwdOXxI77YVdqk7JqM1Kwppi57c54LVPUKm+JI0dUlz6oFOGsD96xQY7rjiHGWl/kd5j+iGK5aUDyXpEa+ovteXsesWLSpUGTNgn06yMLXBapFta8Yiz1CLV0W2Cdtmrzp19aOtyxYbW3mb9ycMWAPp21N6Rlh1msT+ze6FjYfIucuZwM6cnrM1QQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8DrC8v47OyUjC4HJUGSBgEimr3WTsbTc92B7NhzsbuY=;
 b=j4DCSHPv3mn4hESOQS6nlDZ1DrvZpHB8FAk01rujPholt9KJ6cboNO943w9m++bt4SSL3h94CM8UOxRo2PHJW6owQnP4ySfAZj0ByU3KvbeBxdnsd2Nwv6R6+BrydoxM91W1Iacr382EAL14bRkPYgjWUyBvSnkkWiZLVnuyhUI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <52944fdf-11bb-4782-8fd8-55091d8ded4b@citrix.com>
Date: Wed, 23 Dec 2026 17:13:51 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>,
 Xen-devel <xen-devel@lists.xenproject.org>
Subject: Re: [PATCH 1/2] x86/IO-APIC: Remove unsafe irqflags pattern in
 timer_irq_works()
To: Jan Beulich <jbeulich@aol.com>
References: <20261223151840.155226-1-andrew.cooper3@citrix.com>
 <20261223151840.155226-2-andrew.cooper3@citrix.com>
 <155815b8-eb85-4f36-b990-69ccce3981f0@aol.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <155815b8-eb85-4f36-b990-69ccce3981f0@aol.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P302CA0005.GBRP302.PROD.OUTLOOK.COM
 (2603:10a6:600:2c2::13) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|SN4PR03MB998617:EE_
X-MS-Office365-Filtering-Correlation-Id: d55879a3-8c6e-49b7-5d32-08df61181ff3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|10067099003|261021121427099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003|6133799003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	sMN6yuSp8QuSxBkWuGt3zkn3Asj4yaHbeJa7XDRsGi+ZabHH4f1pwAwN+5nB58iT0xkWGCIjefLB6ToepABcBYIK9hVbVV8D0+Vpof2MN3yEzwaixyBw7zvKkhGC78g5p8vVIdu5oeGKAhM8Ons9O1cWV6BJKzB8u1bS7xfETQcdiDJjPH0gHDuFFVsdymEngZ0qV83JM4/2J14ZnJBk6/n/ilWECRO4XJVUMHHmyWHjS2pW3a6yVlQf0A7uwJvXNUJ67XseXhQ5/vCdk0dsaEMxgg41dutdJgrAAaNeUEF9NqlxexKpkLTblU5jPu5c0hcVTg0ipi3Ofo3728/RNXxE5i5GsN0/7JrkIoedbuwNnJOdaOepvcTVgQYprUqrphvN7dpctHyw2CNQwlZTx98zhILV2yIxzKCXsyfQsVQmLxJpB4qaMOSsaQCxHGbU3R06f1dd1FRV/Aub1lbOvVxHZLxOrDZPIB9KgoWzLQoLydUWeJT2So7xttRnscugALcEuLsVmv6Pap4BNxHs8XzxaXQZrPyBXxQ3r0oaQCw1J/AYSwjz9OmDFQvH7ivInPkpduyg/us3V87bBREPUmL6IAI6O8WdvOfLJx6/hTtNarbNt1Vh0AjOR9F1g1ZoMpB9CYz0LV3bAGS1v5T1qJBZ1hcSOKB4/j5E81XoQI4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(6133799003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NmlTajk1eHQwZ3N4YjkvaXllbHZNSUtjVEc3Z3pmMXpCZ0xXL3F1dmcvcUhn?=
 =?utf-8?B?Um1xRDRpM3JjSzZzeitUN3FFNDVBTWRqT3M3OWlBMXE2a1h2NXBYVmNjYmNh?=
 =?utf-8?B?WDNPejg3V2JmOWRZK1M2SDZ5dUlLZXBncUhsWXNEVXozUHBJMlQ0V3RsYW5H?=
 =?utf-8?B?blMxaE9UZkxNTWFlKzNWenpSTUZvQVYyUkxqR2ZUWVQ0SEFvaEFSeCt3QjY2?=
 =?utf-8?B?bVJ1OThRSzQ5Q215U3dDcyt4anFuU3BFN3hjWnhzV0ZEQ3ZmZmhzUlRJbGgy?=
 =?utf-8?B?aFhMd002ZmFVaXFROHpldTVGYUlWaGdkOXU4cG4xMUVUK1FESE1Kb0NIRkZa?=
 =?utf-8?B?MnNBUjJXQTVpS3NXKzljcFZHNjN0bmptdk1FR29uUnlLVnNMRWtnWWFLc0sv?=
 =?utf-8?B?TXEyRFZaRVBaT0pHVEcyeHVDUlMxYVRDcUwxamkyUFVWTHRJU2ZDRkhXSGdC?=
 =?utf-8?B?Skg2N0I4YVJqVXlHTVVBcEtCT01peUQ3Y3VGWmJaY1hIbWgvTFpKQ2NiTHNY?=
 =?utf-8?B?Q01ncEdReGlENnRhU00ydlJaa0thaXlrZTBHZmI5RTdNdFhmZ3ZKbzd6a1Mw?=
 =?utf-8?B?ZkUrUEFnZUVSVGlBMkRqWEYydmFJMlBMZWFjWXZJSnNjR0dWc3FZZ3UzaU16?=
 =?utf-8?B?TGlzVDhXMzBJbm1DVWVLUDh5Tk1QbnJGQVY0bnVxYTROcWRMcjlsalhFZkw1?=
 =?utf-8?B?cDBOL2pxaklhdmJJbDZZRElFQmhNRS8yNlVNb0RwWEExaTZVRXZlZmpTL1c1?=
 =?utf-8?B?ZlJTL1R4K2FJdHdETTZFY1VXUzAyZzQ2RDdOOXdBVUVYTnF2UWlhbjM0cktM?=
 =?utf-8?B?ZUJXaERSbDlUNVdMMHNvcnNLUG9RUDU5RWpZcUdsdGdueW8yUFNjWHdzUHF2?=
 =?utf-8?B?VHRhbjZZcXNMakNyemRWUEk2aXU5RGNvcEZCbHg5TmQwRGZsOHZuT1N5bTRy?=
 =?utf-8?B?OGJKR1ZwdCtDQ3Z6YkRCRWI5a04rRzBsMmF5OWtGYlVMNkJ5dWlIZzNFVFZa?=
 =?utf-8?B?eGduUzhNWWhIdEJZUnB3ajFsZTcwdHd3UXRyT0U1SldjTVhjeEdpbUFQVnNN?=
 =?utf-8?B?cm1iSTVycGkxNVhPMDV2RkZtNTZ2dWZGQThaWFdJSS9pZFMyVmpBOXJrTXpv?=
 =?utf-8?B?SlV1a1RqLy8rdjJ3RXlENXNlSWhaSWE5bzA5MDFNV25oNXA4dDlRT2NNMS9R?=
 =?utf-8?B?L01OeTJHNW1uN3dSK0J1cjEyY0t2MFdDTkt1dDcvVkYxTkZpdzlMczlkamRi?=
 =?utf-8?B?aS95cnMzV1FJZFBMclVQajBHVHpxR1I4QW9Ramx4UVpyWHBmRi92VlJxZmlw?=
 =?utf-8?B?VFJYK2dnYlkvUm1YczZjUUdETGNFbDNSbUtNWXU3NnZjbWYxRTRSS3FVT2FL?=
 =?utf-8?B?NmhCc2tLTE9HTVI5U1ZFOVpaYlJzT0xqL0hyM01WbExZdWdnT2FGd0hzZmJh?=
 =?utf-8?B?S0RjcjhvcTdkNTl6bGw3b2RRRGxvSVhhbDJxRlFXK1cySFdWQWNXeFN1UndY?=
 =?utf-8?B?NzUrRGt0Tm90MnZzaGFtUDMybU1mNnlnUEhBN1BvdC9kTFlkYmFqNE1Dd09H?=
 =?utf-8?B?NFZOeWk3cnZSTVBYZm0wTkNOTmthb0pZVWpSVUFzWldnZUQ5RmNObTdTZG95?=
 =?utf-8?B?NHpCK3JNaGprN3NFY291YU1SUmJob0ZTNXJteENWZ1BFd1hGUmlOTUdZVlNS?=
 =?utf-8?B?aGVYVFBCamN0K3VKck5OUkNsWTRaeit3NGdEUUZBWi8vQVJzSFppSXZiR0pK?=
 =?utf-8?B?cG1jMkxPRFRPYk02ckpRTE5qRGpPV3lhejZmWkYxRDNVRHIzam1pTEJZSk55?=
 =?utf-8?B?RmUwbGtzbDV2RXFNNi9Ud2UrT2Z6MitHaEtzM1JHaXdia1hhWTkrVzd0UHZt?=
 =?utf-8?B?ZU1RbjJ4SS90VVFnbGlTMEtHVDRmbW0zcjdnZjFzcTcxb3NnajZNVUxpbkVE?=
 =?utf-8?B?elRRL0VEVXAyV0ptZlQxeHdUV0hiRDN0NllVVHZFMk41eUlKSnNzQmU1b3RT?=
 =?utf-8?B?TzVNSHRmbFBCOGVOTm5idTVRK2hYUzJ4VXhwQ3d0bGt0ODhldWhPZEVvZU1h?=
 =?utf-8?B?aDNNUDZWbFR6K1ZsVCtPTXBKT3ZreVdHZXFnQS9RSmJ0NW4zMER5NjFPUmNh?=
 =?utf-8?B?Q1Q2alRVRzY1Sk82cy93T1BkSlVWdHFNeG52WmhCMExTbnhJdTBXNEd3a0hn?=
 =?utf-8?B?aEx0UHZFV1ZsYXI4U1ZrNHlHNmpmdjhDUHB4Mkl2UUtXRVZQVG1CckRVTjRB?=
 =?utf-8?B?N3piZGw0U1RpRHpiMWlWZ2NvYjViWUVPcE0xZ3JxdHRHTDBKQmg5TEF0M3hE?=
 =?utf-8?B?c2JLVFo3TlFvZzhXZVVwZzFUZzFnMHJZU2EzM0JieDh4bzJFRzJqcklNdFVa?=
 =?utf-8?Q?0qn6CCn4etb5RAC4=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d55879a3-8c6e-49b7-5d32-08df61181ff3
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 17:13:55.3822
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H8N4VrZEgdS8TlGMpCryW8RVo8QPwQV9D1iyvX04H/aX8Z/YarkILvdDIgWsou5aNBISiZzX7XmrVHM2T2fgxyHsLDl24dDqbKz0EBy4bBY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN4PR03MB998617
X-purgate-ID: tlsNG-ef75cf/1798046038-A52CCAE4-45EFB5B2/0/0
X-purgate-type: clean
X-purgate-size: 1808
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 23/12/2026 4:24 pm, Jan Beulich wrote:
> On 23.12.2026 16:18, Andrew Cooper wrote:
>> timer_irq_works() uses the pattern:
>>
>>     local_irq_save(flags);
>>     local_irq_enable();
>>     local_irq_restore(flags);
>>
>> where generally local_irq_restore() re-disables interrupts.
> As you say "generally", I conclude you don't mean the special case here. Yet
> then why "re-disables", which is the special case?

That is referring to the special case.

Most callers have this restore disabling interrupts.  The special case
is (or was) a no-op where interrupts remain enabled throughout.

>
>> It is explicitly unsafe to enable interrupts behind the back of the caller
>> like this.  It is only safe to enable interrupts when you know for certain
>> that all outer contexts are not in a critical region.
>>
>> This code functions because timer_irq_works()'s single caller check_timer() is
>> called with interrupts enabled, and only has them disabled in order to
>> configure interrupt routing.
>>
>> Drop all saving/restoring, and switch to local_irq_{enable,disable}().
>> check_timer() asserts that it enters with interrupts enabled, and
>> timer_irq_works() asserts that it enters with interrupts disabled.  The one
>> case where this wasn't true was the final call to timer_irq_works() after
>> falling back to ExtINT.  Rearrange the caller so the interrupt state is
>> consistent.
>>
>> This mirrors the Linux commit 058df195c234 ("x86/ioapic: Cleanup the
>> timer_works() irqflags mess") with which this code shares its history, but we
>> have diverged substantially in the intervening time.
>>
>> No practical change.
>>
>> Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
> Reviewed-by: Jan Beulich <jan@xenproject.org>
>

Thanks.

~Andrew

