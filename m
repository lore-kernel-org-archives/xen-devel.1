Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA64B606A689
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=uHXqHMbc
Received: from list by lists.xenproject.org with outflank-mailman.1521471.1709003 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbdMA-000625-CX; Thu, 10 Dec 2026 12:34:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521471.1709003; Thu, 10 Dec 2026 12:34:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbdMA-00061y-9v; Thu, 10 Dec 2026 12:34:42 +0000
Received: by outflank-mailman (input) for mailman id 1521471;
 Thu, 10 Dec 2026 12:34:40 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xbdM8-00061s-A8
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 12:34:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbdM7-005dt6-N0
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 13:34:39 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1a9c3e-8faa-0a2a0a5109dd-0a2a450b8356-44
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 13:34:39 +0100
Received: from [40.107.201.28]
 (helo=CH4PR04CU002.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1a9c5e-b7e8-0a2a450b0019-286bc91c1359-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 13:34:39 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by CH0PR03MB6194.namprd03.prod.outlook.com (2603:10b6:610:d1::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 12:34:34 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 12:34:34 +0000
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
 b=noqIQL4N4Tt9nRTF6Qv7jD2gQndwMcETeTwgOM7y12gdkUA0+ZwGAy+Va2PQyN7EmIiGWZawnAZqoyM8xxhNUUM5m21KrIawdfgR5B6NGEA+E1ZM9GqRb2mtTBMaxDfGsM90wcPUsWryinVPVI6KHxGs3Oq1YwG6bdTURLDer12laNSQB6OWJRiUQW1o2URV1iFxp1EyTFFeXWUAI0/AI7sLw1iO2D6uEB67/+qXZ3S7mIkc3cfyfL0BWkVRUHLwtisdYNynKL3j3ZWGwkNDn0ai29hOmeXXgLFERA6mkpcV9pEzxBeiPxUXUAFKiibC1VEVW2rAeZAd+6B5mmN8Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZdAoRH+HHWWPe1SIjvTDNoHay0ZzxEG+YV/1D8VCWrA=;
 b=d/ZQKN/B2nXYZKFoM9B9uatfrYZ1h+HD++jS+a83Xp4q1E2E6NEekt6k4qae/tqqnAlT3OgoHdGcQcq3cW7IPbRbw3//dr/KLhxxqNZu+/bz2elMT4g+1PgYUSSGOgWG6wI2Q6Pq3weB9NsjPpa8xrdJ6qF4D+cIierqexTjyjjbPWK0OlZvDvxKr4X0aLc/Lww93SlVoHioBwnRj3n+xFDlzKvxkwA0DenaRgrSIi8vdLg+ciUJQ6q0RblzSpm5RaGXY1UE8jYm0oPjW+ff+N8FjQus4+z5aVfKbJQDjbDVM8zHJYIF2W9t6lgvvemD2Dfi604QwyZZVoLCUAA1/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZdAoRH+HHWWPe1SIjvTDNoHay0ZzxEG+YV/1D8VCWrA=;
 b=uHXqHMbczR5D2KSzSXi32KZgOFFVUdvBBdNICTaVk/TFfFN2GG1+5PRumxj5LpS4rKTiL6hjS+260q/8VEYo1YyK9KS4e9QIuSD2mtLuNQbsEXiRKDxkJRK4OC/7zBoipDqoFUlbeS3eNDaHemnSFVG7Zug+V7XjIU1Ybo6Ij5k=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <e13029bc-6544-4f03-922d-788fa96c2ace@citrix.com>
Date: Thu, 10 Dec 2026 12:34:29 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH] xen/riscv: don't expose Smaia to guests
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>,
 Carlo Caione <ccaione@baylibre.com>, xen-devel@lists.xenproject.org
References: <20261210-riscv-guest-no-smaia-v1-1-cd53648b12e9@baylibre.com>
 <a9d6523b-1854-45b5-a410-68740dd1b095@gmail.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <a9d6523b-1854-45b5-a410-68740dd1b095@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P265CA0287.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:38f::15) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|CH0PR03MB6194:EE_
X-MS-Office365-Filtering-Correlation-Id: 4c284c5b-8a8a-49da-0670-08df56b9f213
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|1800799024|23010399003|22082099003|261026140227099003|10067099003|261022105027099003|261021123027099003|261022075727099003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|261028144727099003|18002099003|11063799006|56012099006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	d/jYTEdHwnEqS+a1qkKH27Xy/WO1eBnOfP3c7CEzElms82AevlwPBZIUUCVpOWBtNPAmLRZF26By9UYDjOCRkfrnD4jIrsV6/1GmMz0BZz1XFyR5WGSmPCrOWpk4DAs/Om7ZHs7xy1idsDJrvws5wu7lxGCtVNBBdNhj8BFbtsWYrJtjUCBiHVLIG770DyxE0LquaKhSH6USUapW1zOYp1G8EhO53maOECwLN5vYvLW9ceQISgRr1YIgKsSJd8uLi3RvQbOKAAYWHi3RBhq3SSqKFZhdl+3q5qi7y10ISUK8bbYOa/G4Ac3qyfyW3jU6gjHHm0H7Q+Zl+OzfkJEbCPQuAlHkLpVvgdQ+uUg+HjP5i7hQkC1DAgPAtrTbJlUKDg0IAUlR0b3Dm4Pch1ntKqhi6Kfou2fl972IwiaPSe6OV4MNtcAZ9jatwhFNKcklPTTActOFaQ13mrV0EwDF39kflCZ2sNyalW2iQ19nlXdTWSfGt74p393fuWg+gxP59HCSP08QaR0heMiuk+2kjFJr2MqPV6p+Q5p6ITntRn8smpx4QyVVdz7dAJJw1Dsm5/5QmbeWlxZj1aNjkP1oTi6ux5kUSPWRcPUH7FlaIOcsbG66yJKzCbG83+N0aCouVe4vUTDuDEn7lGmGGQvnG16yQDrfZM2Th1SqeJRTO74=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(1800799024)(23010399003)(22082099003)(261026140227099003)(10067099003)(261022105027099003)(261021123027099003)(261022075727099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(261028144727099003)(18002099003)(11063799006)(56012099006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RFRJblhUSlp5cDhqT3l0R1FkRGtHd1BNY2hjSW5DQm13UUhOMVVkT1B4WE95?=
 =?utf-8?B?b1hsRGhZNFMvbndtYkt3SFRKK1FiYWMyM1M4WDNBWGhWdmZHSnFoVEduY1Ux?=
 =?utf-8?B?QllINlIzN2EwQUFwYUNCV1I4UStwWHNnLzk5aXJWZXFUdTRGaGZreVlLSjRs?=
 =?utf-8?B?UHdkVjUvZm9hSWRqNCsxc2xLRVRMd3NibS9KaU9KVFVJRlVmU3Fna2ZRVzI2?=
 =?utf-8?B?dDZIRXUxUEtzRnFvZVBweUkzd2ZvQ1o4OXJ1RGx2a0MveWNCMjIzUi90enFl?=
 =?utf-8?B?SkJNRkUvZkdWaDhsUys4R3BYY3dCVGlpMGtSd0VvNWk2b3FtbitoMU5LdmJh?=
 =?utf-8?B?bGhvcmJqcG1pZ3JrZ05RVU9tcVdER2hPMG5lMkhER1B2U2ltSk1QZ2g4eXp5?=
 =?utf-8?B?SFR0bUU5bTBuYWdJeUl3K1JiMUQyaEVMaVNNeFZRR0xza1d3bWRnNHJldVlr?=
 =?utf-8?B?L2VRQVk5Vjg5NXhnckthRFhZbHhvdmRMeWdMbjRrWnl1TlZ5ZVdSOFRXeTZ4?=
 =?utf-8?B?RDJGMjY1SnNNUFZBQzZtV0dtVmYxbTcvaHVGUE1hVE1XeTVkVVIwNFZGK2hD?=
 =?utf-8?B?OVlNSkc1eWppRkFjWDhpdklnb1ZpNDIzRlU4aHo3aVFYU21JdjJMbjlERUR5?=
 =?utf-8?B?TWdqMlhBZUpSYmZFanAyTW9lS0luZHYxd3NpMHV2TWNOVHRSTzJmRFJMcXV2?=
 =?utf-8?B?K1FwV2dRbkNuaW5wajE2MEdTRFBlYitNQUpOZG91K21BMzBrWnBmUDgzWG5F?=
 =?utf-8?B?d0swZlcwSndnRmpwdUorN2liMk5CaVZIOUxaWGtRQi9icG10K1RDZ2dWaHhS?=
 =?utf-8?B?b0Izb1FCMEtrN0w4bjVoS01kZWhkcTNRQWl3S0hNczI3dUFKZ3VheWNiRlVE?=
 =?utf-8?B?YWFHaXJtRUgzNUFSaXpFd20weTNVcVVDbFVrbVpVcTlxUXJFM3lUSGpEOHNT?=
 =?utf-8?B?Kzcwd3BkTVhzZWRnZERiVDRMam00NEJqMTB6emNQMWJFTUdyazJGQ1lpYllK?=
 =?utf-8?B?K29BNUErYTJabDBvN2NTYkNNRnNyVVlNS3JmQXZoTG5SVFpvRThJTVE0Zk1V?=
 =?utf-8?B?ekl6b0hkMFlRYU1DQXR1OGl0NzkwSm1CK1dQMENudjVrSFQyeitOQXAxSC9M?=
 =?utf-8?B?MXVYSlJPZGJBMU1XaVRLbmdZbXB5Um9CQ2ZWNmdqeWxnaDU3UHFlVllQSGk2?=
 =?utf-8?B?ZVpEa28xeUtOQUx1MEM1RzdpQUt3SmNRaEJ4ZmhPc1JvbFozdHB4YW1hMTNS?=
 =?utf-8?B?UkVZYWxDUC9MMXhWVTFGdVY1KytSdi9PUWFxOXhVejhmRjJNTE9oMWQ4cDJL?=
 =?utf-8?B?Z0dzNWtEODVra0llZ2QxWTVtUEI5V1Y5RFptY2hweE10ZGFiQ2pCVTE0Lysz?=
 =?utf-8?B?cTRZa3N0c2lWQ3hhU2ZSUW1tWm1KaHB4T0dYRTc4RTRrWE5PYXBKZjZqY0J1?=
 =?utf-8?B?b3Bnc3Y3aThWZFh4eThRVHBiazhLM085L0pqNDhnQ0NkWXVJdEpTNXpMSFdB?=
 =?utf-8?B?UUZBV2xoVDZYSm5rNkdsMTdQNTNnaVBMdWlWTGpVNnJVdFo2eENibEZiVTlj?=
 =?utf-8?B?OUEzMGtEaGw1OWx1VHBkcjdPaWJZb2ZFZ2hsajBwMTl5NmRoZmw3VkpUMStL?=
 =?utf-8?B?dXRIeU1oY09nQUNOa1B1Q1VrSXRNZ1lacDVJWXoyUXNCUDRzT3NqKy9GLzhC?=
 =?utf-8?B?NFdxaHFKWXcyMzlRRGJ1NmZYb3hpNGg1UmVUQk0rckNNMUZ1NXJCSlJmZmVk?=
 =?utf-8?B?dlJLZ213Q3YxTS9aQnhmZXBVRjVTQzZJc0FVdlpoenFySXdZbG5DOTBWVTFR?=
 =?utf-8?B?d3NKWlRWZzFtclVjSC8yOWxZWkVZY1p4TGdtL1pEcTR6Nkx6TFpNMlh4ZjFi?=
 =?utf-8?B?NU9BWnp6WDN5MGRjRWZUNVdYOEt4dFo1dDdVbEE5Tkk2N0RRcVRTY2FCY2hO?=
 =?utf-8?B?ajVDdDNSZHdpOWVzMm4yVEs0bW5IOHlPODJ0TlY2Ty9UTVk2eGswUnRKTGQz?=
 =?utf-8?B?cWlPeGdWNTdWbjA2Y2lJT21lY09IeFZVc3pjQnBEazV1M3JhSk10YnBLY0o2?=
 =?utf-8?B?SmdRYnB0SGdBOExkOEJReXQzRVpDbEZwS1V3Y3JYdkJycW1VMFYzaWV0Y0py?=
 =?utf-8?B?SjYwcXNyS2kxNUU4cE9iakhxSUNDbGpXTjV4Rkg5aXB4SFhndm1zc2MxbFRR?=
 =?utf-8?B?R1B3UHBSMWkxL2xRQVRKK3VCVzdjTkpHblA5WmV3NlcvQjJtbVVBNUM1aTdP?=
 =?utf-8?B?ZFRFVlJVWUdVVFcwRWxuNjNBb1d3Y2UrR0NORXZOdmhDKys2RExheXFRSlIw?=
 =?utf-8?B?Y1VvR1drRWE5Qlo5U0ROMTZTckczYmFIYlFGOEJtZEwxY0lZS2JHRWtSOHFO?=
 =?utf-8?Q?Ip4CA0KsOfryb8aM=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c284c5b-8a8a-49da-0670-08df56b9f213
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 12:34:34.1097
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QupAa4s9osrHBhI2eOjpoT68U1TiA5BQK7ezIZR6NxvNbCeXi0I5o5Yt+zTf7u433tLVwSNZZqaomFDKOLnjfDiyx4LbTynmTo84czy+tPE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR03MB6194
X-purgate-ID: tlsNG-42698a/1796906079-1AEDE9EA-ECE98E95/10/73395122804
X-purgate-type: spam
X-purgate-size: 1877
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 12:17 pm, Oleksii Kurochko wrote:
>
>
> On 12/10/26 11:02 AM, Carlo Caione wrote:
>> Smaia is the machine-level part of AIA: all it adds over Ssaia are
>> M-mode CSRs and interrupt files, none of which a guest, running in
>> VS/VU-mode, can access. Yet it is listed in the "riscv,isa" handed to
>> guests whenever the host implements it.
>>
>> Fixes: 282bbc3cabf9 ("xen/riscv: introduce guest riscv,isa string")
>> Signed-off-by: Carlo Caione <ccaione@baylibre.com>
>
>
>> ---
>>   xen/arch/riscv/cpufeature.c | 2 +-
>>   1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/xen/arch/riscv/cpufeature.c b/xen/arch/riscv/cpufeature.c
>> index b1c614867c..7b8d048f62 100644
>> --- a/xen/arch/riscv/cpufeature.c
>> +++ b/xen/arch/riscv/cpufeature.c
>> @@ -196,7 +196,7 @@ static const struct riscv_isa_ext_entry
>> __initconstrel riscv_isa_ext[] = {
>>       RISCV_ISA_EXT_ENTRY(zba,            ANY),
>>       RISCV_ISA_EXT_ENTRY(zbb,            ANY),
>>       RISCV_ISA_EXT_ENTRY(zbs,            ANY),
>> -    RISCV_ISA_EXT_ENTRY(smaia,          ANY),
>> +    RISCV_ISA_EXT_ENTRY(smaia,          NONE),
>>       RISCV_ISA_EXT_ENTRY(smstateen,      ANY),
>>       RISCV_ISA_EXT_ENTRY(ssaia,          ANY),
>>       RISCV_ISA_EXT_ENTRY(sstc,           NONE),
>>
>> ---
>
> Reviewed-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
>
> Doesn't the same apply to Smstateen, though? Its S-level counterpart is
> Ssstateen, and as hstateen0.SE0 isn't set by Xen, a guest acting on
> "smstateen" and touching sstateen0 would take a virtual instruction
> exception. 

That looks to be the "[PATCH 0/2] xen/riscv: fix Smstateen handling for
Xen and guests" series submitted at a similar time.

~Andrew

