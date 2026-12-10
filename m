Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE9D606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 22:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=GnMyKELe
Received: from list by lists.xenproject.org with outflank-mailman.1522924.1709899 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbma6-0007DJ-68; Thu, 10 Dec 2026 22:25:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522924.1709899; Thu, 10 Dec 2026 22:25:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbma6-0007DC-3U; Thu, 10 Dec 2026 22:25:42 +0000
Received: by outflank-mailman (input) for mailman id 1522924;
 Thu, 10 Dec 2026 22:25:40 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xbma4-0007D6-Lu
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 22:25:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbma3-00EMH2-QR
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 23:25:39 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1b2692-e002-0a2a0a5209dd-0a2a450ca926-30
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 23:25:39 +0100
Received: from [40.93.195.26]
 (helo=SN4PR2101CU001.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1b26e2-f479-0a2a450c0019-285dc31a7fc7-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 23:25:39 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by SJ0PR03MB6239.namprd03.prod.outlook.com (2603:10b6:a03:3ad::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 22:25:36 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 22:25:36 +0000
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
 b=pYOV8gP/rwTHpN1gAV8eISEZ/JkmBGgHsPzCeh5GcoyJJqXIqOJcM2yav06IIZ1xyqBFcBQWeYqJukjZn+tE6QF2haqRItKzpJ9TjMC+u64LctLIX2wwVvTOzjrToWnCvHWr6GNuqiNbJx9NgJqKX3XYSqkcxk4xKsQkwfb6bLMBPQfRKK73ft50VwufYQyPHE5gYDkRibSI4d3JJ1SkwnqP/+AqtBahnBV1JHFfNomMqHHnclrAkP9Hnto/AvQDG2aFhsHw6Al/bkUHuoTU1qlFaGZsNv62t9SbaBU+9wA57Qlr7L8upgb/8b56+RK5r4cmtnSMfZV1pFl2jlYItQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=baVj+lt6FSOLzPscz8+791YpGCA9gT1dfb15cGfMGQ8=;
 b=HmkhScE9W1TwJEozRlPpzWCRZUIKXDYge0/ReVatXtXdLA81E6YULBrGCRx2LAAlFmb7W/qESqN0w8BrBcqEUUtulU04EXVM7Yt0W6ChHASX/KWp/op2z9u2YN+W80y6mazKPsM5JZDk6m9RJ6Ou7HoRNb1jUv9eWbQ6hRc+ysm6kwKzPWUA02ov40+8VRCjngTJhMiOb0jTMNa48FjPslN9dKprfOUxVpTACV7/6zyscwHjikCKYlfM1lW8T3gEx888FLBOMIRfOSANZyHT+NoCqspDOOxDaEGmxDvE970vs2SW2MEPdtzYij/xMII5c9d6T8sgn+x1qx82XFOxSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=baVj+lt6FSOLzPscz8+791YpGCA9gT1dfb15cGfMGQ8=;
 b=GnMyKELe0i8J/fAnIPDNa5A/eCHVEBlhhszYDn8vQI3uBMvCIBR5qtlMcxBPB/MEVfrCAUHaAwNrlaq86NtPPuO+l7IIz8G70g1Z56U8zjilsUleZZ9QjkE1LWOlORue1fKBjkgTMSbHpyWaGyHWBzXJaqnARtu+Zw1PuDQacy0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <fddd1439-3642-4351-a1df-da25792f646a@citrix.com>
Date: Thu, 10 Dec 2026 22:25:33 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>, xen-devel@lists.xenproject.org
Subject: Re: [PATCH v2 1/6] x86/vlapic: Assert the vLAPIC always exists
To: Jan Beulich <jbeulich@suse.com>,
 Ross Lagerwall <ross.lagerwall@citrix.com>
References: <20261210091428.1754368-1-ross.lagerwall@citrix.com>
 <20261210091428.1754368-2-ross.lagerwall@citrix.com>
 <daded814-c11b-4faa-acfc-4209c499c02b@citrix.com>
 <cdcabcab-1a39-4dfa-bf85-563895742f6e@suse.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <cdcabcab-1a39-4dfa-bf85-563895742f6e@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P123CA0386.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:18f::13) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|SJ0PR03MB6239:EE_
X-MS-Office365-Filtering-Correlation-Id: b55a3ec6-f680-44d5-4fd5-08df570c8343
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|22082099003|18002099003|10067099003|261102123227099003|261022075727099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261021135927099003|261028144727099003|261026121527099003|261026140227099003|56012099006|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	ZQ2E7zpPe+QyB8Na48kY6GCZDARkYXrFLX6azNruCOxiQjeE6K03NZjRIgAIn7tPVKcDQE4hW/cWff3k47+N3pELzrrLR6+Lo/8JgPgF6flGlKpfl/RXF8ilSpc+v6xHgZwuigNAdCss3OU/pspkMO8DY+L9J45A6dViSxtNpQK/pM1iDc6K+ZR1vlaxGm3awC6aRUVEsURlr2/iI7EnkSBM2BmSG3FV+ITDOt31R5L9407zTy7UYEoJmMQRdqJG60mbF41DKTCGbvrjKQoHfibpO+xCoL6VUdsXDbswvgc67x+rvMfUx7WGbJX8H5h+M94hs2o5Bjzp+Ev7LdnwuUeYC+nY7e6K8seoVjdfz7oss1/+vwfaD6Vp+WrbinbNuuj4iAXt4XyzfUU1vnrG/hDffUIXAr3xaqvRkEDj4XnwHZBTqcc6ZL11KkjP880POE0wPWqWTzp+JazsdCsa0xHCt+LsJNgvfQf0XdWfA9wrzna8WCMlpSqvY0GM+FPqFhSEPjMIecbsqxoas0TfOCwPs12taIRU8E5eBpPiGBZxFKmK8EE1PPN2tZL4N9MaVvKzSNU3gAL26S6pqhwn7aHHNzmkG5Kxy03K+hUPUmXjljbpHKnsJ7LRqOMgOoKUwOho1XJzvtIdq1NkBpYCcAsWzHo2xApIQz7cpkUCTX4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(22082099003)(18002099003)(10067099003)(261102123227099003)(261022075727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261021135927099003)(261028144727099003)(261026121527099003)(261026140227099003)(56012099006)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RW5aZ3JHZGRieTM3ZFhOOVpvVmh3UHpSYWRwOXMrVEZOdXRXV294VWNCS2Uy?=
 =?utf-8?B?a3ZldUdwbXd5VjhwU1R4bGpYak1VelhtM3JxTlhWSFdBVjVObmFZNW92YkdO?=
 =?utf-8?B?NmJPbFNUQmdvQ3cyVnBvVjZmbEozQ2UrNi9YcWxLeVVqUGFRNnN2ZWNyeWpP?=
 =?utf-8?B?ejNYMXNQa2dyMzZhcERxOGM1OENWN2RTbWhlTHduMUErbk5LMDJaNFE0Q0Fm?=
 =?utf-8?B?ZHdpa3VEQ1pmVjI3OVJCQXlvNEhaMnl1WHp1eG9GUzEvdE5wbVNtUjdJOXZr?=
 =?utf-8?B?S3VVQzFaMmhESFlXdDRhZWJHMm1nQ2hyLzdRWHFsYUtCK2tHNmhvcU8zaVFS?=
 =?utf-8?B?RjBVMXhCb2Fma3Q4VFNBQWoySUZWODZiYjNsd0ZHRTZsZzFoWVU4ZjREeFpv?=
 =?utf-8?B?WVF1Q091UytxL1RlNC9wR3pJa0dTeHBZM0FUOFhVRDBUcUtHNGtQQ0dHQmVI?=
 =?utf-8?B?ZHB6eDM2Uk1LWkVZMVJwV1Q1Y2pKakdLcVNhSDRnNHNBVk81dmhBRk5FUEF0?=
 =?utf-8?B?TnBQRzBRSWhhVkQ4UU9mbGRNUU82TmVoQVJuMnFZby9xMDNoM05pMFcxR3NL?=
 =?utf-8?B?YnZzTlM0S3F6dXMvVUNwSVF0c1EvRVdDVzZxc1ZyTjNrRlFuRzI0THpkRWdB?=
 =?utf-8?B?THpRSHBMNWdFeC82cTRrTnZ6MU0zNzkxdHN1Y2IzVndIVzFVcGxyTC9HMjhR?=
 =?utf-8?B?aktrdXNnQjEySE5nMWZwQWt6c1RTM1k3d2p6MWxDV1NxM09TR0lLeDV3N0t4?=
 =?utf-8?B?RWtaRU8xRC9pSTFFWi9HZ3QvWld4ZDVSanFxeDk4WStLRlMzaXZ4QjRHTFBh?=
 =?utf-8?B?b0N0eVZSWUhWTWR4bEZ1bCt0T2hUZjRwYUhjWnBNSytqRE50cWE0b2NLR21n?=
 =?utf-8?B?Y04yZjQrenZkdUV4VTd2UmhZblhCUW4rR2ptVG9ObE1xa1NpbzBMR0dIY0t2?=
 =?utf-8?B?dko1ZW1leDB3UU5rZWMzQUgvQVVnbFFYUFFGL2o3Qi9TN0ZTc1BqNHMvNEt3?=
 =?utf-8?B?Q3VHUlpPaXNVbzd0QmtkamQyMDlDRHNEZDAzUll4aHBpeGp5aHZMZGlycDZr?=
 =?utf-8?B?SU9EZWs3dzNHdnpwazFxRVpZeUdIa1JtcUFsZkdBY2VkbWkrazdFem10a1hT?=
 =?utf-8?B?aEV4S0xkYU5YVjVBbThyYkh6WFkrR1RmTGVZT0p4L2FWMVd5NHB4cnF2dHFF?=
 =?utf-8?B?SlZGOTlGNmcvVzI2LytSYzlFSUZjSFZnbG12TU5RRG9FcWJSRktYWklrQjhv?=
 =?utf-8?B?S0k5U1RUaVNQRmdGOVBxWTE0WVR4bGc0V0lTYXZrK0ZKdW5jWkxZNDJWZ2w0?=
 =?utf-8?B?VW1SNXoyZXUydS81NTlCNFgxYkY3TjRvbTVRdVN5cUl5dElUNHdKTlF6OEVD?=
 =?utf-8?B?M1NDNW1NOVZQYU9iRzFyVXY4ei9RQjJqdXJuWnU0bTZIaElzeGl1N2QwWThr?=
 =?utf-8?B?U1VJVy81UWJ3VldpWkZPVjRGQkZ1ZzQ3czVHRHV0MnlpbWs0OVdmVmUydWxL?=
 =?utf-8?B?eWNZWG5rdTdNYU5GSEg2czJGOU9Hb01pU3FEemRYcHY0eGpTODg3QzJCNkpj?=
 =?utf-8?B?Tk9qelc4MGZ4UlVxS1JIMlFQdU1FWncrL1BYbC9OZ2FVZ01kRGdJdXA5TFBy?=
 =?utf-8?B?QTdIOGRTRlJ2L2ViWFFONkxETnBObnZFRDNCMVFGc0RET3M2MmUvamJRV211?=
 =?utf-8?B?eGd4SDM3WThEaFlwNTRIejAzNFFyMTVxTitHVVRLaVhjelZyRFNJT1J1aVNC?=
 =?utf-8?B?S0NMMVNBRzc0cG1zRS8yTEdxUjRpYURzdkxEQmF6QmhiRmc1WkpUWHVBbXFC?=
 =?utf-8?B?S3NQTjY0UFNVZ09XZ2pPaTQwV0o4aUVmRFlwNE9yM0FmeWlaUG9PQ2NnTTdQ?=
 =?utf-8?B?UEJIS0hqdDdUcElaY3Q4ejh4L3kxOG5UOGk0eTZyZUVISnlTNy83RHVwMmJE?=
 =?utf-8?B?Y0ZIWUZhandaQ0t0Nk53QTRINFE2SzE1Wld1LzJtTjBSSmtrdUJUYk8vKzZw?=
 =?utf-8?B?ZmJhS1VVVzF1ZmE5bnlrbVdYbG9FdVVoYWFWcmZscGZHSVNQYjRxNHNRTkw1?=
 =?utf-8?B?SmhOaXc1R20vWEVoZzZIR1I2elFnTHR1U0dNTUVXM3ltRTBjQ2VadjFkMmNZ?=
 =?utf-8?B?cEpyaGE4ZXA1QW8rZVlYMWUyamFrSXVRQmR3cmJrd2ZORWpJMURxTW94am0x?=
 =?utf-8?B?TzJhMjZGTWJKOUY0SDhDTGpmekZYSE5ROWFOaU5nZTBsb3Z5dkkxalNmVXA5?=
 =?utf-8?B?SkRRcE5LZmJpZXRqUGFrRVdtdWxqblAxOGFXR3MyNFpiMkdFMkEzWTEzUHVK?=
 =?utf-8?B?cWU4YkJLYXZqeHp4eHl4T0NoUUk5dDIwY3kwR2dMZktTL1FRNW1UVm45czRF?=
 =?utf-8?Q?lZEJLsb1BheGSzIE=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b55a3ec6-f680-44d5-4fd5-08df570c8343
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 22:25:36.4397
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DbF8isbBMIXgD0NB+qftlI1jnGJ7SV1yGAOpmpJSVl+ZF4gxLcWTB91WNb7iV6ods+pGTiQRGGJ+5uH8yb/dRzxS4aZAH4l8/oCUBVn6kMI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB6239
X-purgate-ID: tlsNG-d25034/1796941539-5113AA5B-8B271FBB/0/0
X-purgate-type: clean
X-purgate-size: 2791
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 10:56 am, Jan Beulich wrote:
> On 10.12.2026 11:17, Andrew Cooper wrote:
>> On 10/12/2026 9:14 am, Ross Lagerwall wrote:
>>> HVM domains always have an APIC so the register page is always
>>> allocated. Remove the misleading code indicating that the APIC may not
>>> be enabled and replace it with an assert.
>>>
>>> Signed-off-by: Ross Lagerwall <ross.lagerwall@citrix.com>
>> There is more history here than perhaps you realise.
>>
>> The original PVH lumped vLAPIC together with all other emulation as "not
>> wanted".  This is why there's a control for it in the emulation flags.
>>
>> Then XSA-256 happened.  This was a CR8 bug, whereby skipping the vLAPIC
>> setup causes us to not intercept CR8 at all, and guests wrote the real
>> CR8 register.  The fix was to disallow creating PVH VMs without vLAPIC
>> emulation enabled.
>>
>> To do nested virt correctly, we will have to fix all of these bugs,
>> after which it would in principle be safe to permit this configuration
>> once again.
>>
>> As I argued at the time, the LAPIC is different to all other "devices"
>> because it's an integrated part of the core.  CR8 really is a forcing of
>> the architecture to have an interrupt controller, even if it is
>> expressed in abstract terms, and there is only one; the LAPIC.  Since
>> that time, even more hardware acceleration has appeared which depends on
>> having the vLAPIC configured properly.
>>
>> Up until now, the only thing blocking the vulnerable configuration is
>> emulation_flags_ok() in arch_domain_create().  If we're going to
>> formally kill this configuration, then I think we want an explicit check
>> in arch_sanitise_domain_config(), and probably drop has_vlapic() entirely.
>>
>> Personally, I think running an HVM/PVH domain without a vLAPIC was a
>> fundamental mistake and should never have been allowed in the first
>> place in the PVH design (I use the term extremely loosely).  I'll be
>> very glad to see yet another early PVH mistake be purged from the codebase.
> I largely agree, if only there wasn't the "hardware-disabled" state,
> behaving as if no LAPIC was there at all. One might argue that it shall
> be possible to run a system in (just) that mode. However, this not being
> very useful, simplifying by dropping the (internal) control bit will
> likely be the best course of action.

Even "hw disabled" is only backwards compatibility.  You have to go back
to the 486 to find a CPU where you can't re-enable the APIC by writing
to MSR_APIC_BASE (for, amongst other reasons, not having MSRs...)

APIC_IDs are pervasive in CPUID.

I don't think uni-vCPU VMs of the 486 era are worth the complexity (and
indeed the security bugs) from keeping this mode around.

~Andrew

