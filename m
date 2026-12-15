Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A12D606A32D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 01:00:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=HY1yeYgn
Received: from list by lists.xenproject.org with outflank-mailman.1531099.1713644 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdGu1-0008Il-1o; Tue, 15 Dec 2026 01:00:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531099.1713644; Tue, 15 Dec 2026 01:00:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdGu0-0008ID-Um; Tue, 15 Dec 2026 01:00:24 +0000
Received: by outflank-mailman (input) for mailman id 1531099;
 Tue, 15 Dec 2026 01:00:22 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <milan_djokic@epam.com>) id 1xdGty-0007Lp-Ik
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 01:00:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdGtx-00H5x4-SE
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 02:00:21 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <milan_djokic@epam.com>)
 id 6b2090e0-bab6-0a2a0a5309dd-0a2a450a998a-48
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:00:21 +0100
Received: from [52.101.70.102]
 (helo=AS8PR04CU009.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <milan_djokic@epam.com>)
 id 6b209125-f2d2-0a2a450a0019-346546668dfc-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:00:21 +0100
Received: from AS2PR03MB9587.eurprd03.prod.outlook.com (2603:10a6:20b:595::7)
 by WA4PR03MB658258.eurprd03.prod.outlook.com with HTTP via P2P;
 Tue, 15 Dec 2026 01:00:19 +0000
Received: from AS2PR03MB9587.eurprd03.prod.outlook.com
 ([fe80::daa7:3b97:acb3:67d5]) by AS2PR03MB9587.eurprd03.prod.outlook.com
 ([fe80::daa7:3b97:acb3:67d5%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 01:00:18 +0000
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
 b=XY2i9X6nG0L3g0bhpRHWzrjmw89v6W6JsxVlqKlu/jPHIX9+3AF5VAICJa1VwlAyMFQ+xp/dtjU6aiw2odXESj4Ca7gkEdArBO9e839iRPNOLTQtjlVgm+TcOvJxcw5LypmyDpHSdOfWeC99uIIJNbK4rFgBfFF5ODfTLWgDIPPRbbdzksZspdK92eL6HyqEldyNqchwJFVDJEuU0S/cfNniiNzUDc44oJwbiPu/MJLwFXu75A5YPFny/Ccc1LAhpyAdGEY1Kr2WabDVFVpJaWMeNQdsKsl5zkBhe3ksQ5jSUioARliMI8bjbMRctpzOFh473CID3uuBYXv3zDeXYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gR2sOTBr6w+C4zEoqHdO2FzaIDMY5qDCZNkSNww8/Ug=;
 b=bSVMAspZJedblnndX2wOKRRt7HZTdeGL87Gt4K1nROV7A2NygvTI5Gqj30t0I7lrSuduK14ltw2Ebp06K/ToN3q3VE4u5BeD9YZZ3gf1xlYC5rsOIbtpOEBUPlNmcOlCipoLxcioUZMa+/b/AkWJMqDoY7WA9MqwswT7YuVYeSZvM2H2ofghaaLVHZbUeKhYUnorr9qrFVE/hjdmnuEEGsJad16zlIfpVF/PmRYkEZe/AFHIGOr7nfZ9tL2CdSRB0ayPe5CEg6Ehu/hY2i+Q1aryjwpDiIndZStU7vgTv5997DxTOW6FMM64JqmMDFqOGqo6iSCWPzku03bL7TAoyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gR2sOTBr6w+C4zEoqHdO2FzaIDMY5qDCZNkSNww8/Ug=;
 b=HY1yeYgnzvCj+H0/NXHqDubn6DYWneefZfq7nwVQp90YXdECJbEE9q5sFOjJ2ntmlMJpgBcbbFGMRj962vLiu3VFQNHgtCeJS2hpgq24bpfIVWB+GLqjtoBXfku7wezIdpX1sgto7B/ajBk0DjLoNvnB+xpWi4BXge6qneqtk5ExgxqX+Na9ZvD4F/YPBDnFTXIXqwGCuIN8/Yjh7tok+RS7ChfsnciGCd7Jg7aZ/IXhfkLuFiJ1M9qfcM8448PoqnAf0paJf2yuvmb45pvTpX1l/mV5Mh1iVz/XTxxDHkvESmDnSUI3gD2r3RG7bscAAGZM4+F7hTEkjz8iJkqyrg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
Message-ID: <6f039ce3-af8c-4f6d-add7-881f0483a8cd@epam.com>
Date: Tue, 15 Dec 2026 02:00:16 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 01/22] xen/arm: smmuv3: Maintain a SID->device
 structure
To: Stefano Stabellini <sstabellini@kernel.org>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
 Jean-Philippe Brucker <jean-philippe@linaro.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Rahul Singh <rahul.singh@arm.com>, Julien Grall <julien@xen.org>,
 Michal Orzel <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 Joerg Roedel <jroedel@suse.de>, Nicolin Chen <nicolinc@nvidia.com>,
 Will Deacon <will@kernel.org>
References: <cover.1793726692.git.milan_djokic@epam.com>
 <9a738e6cf9c913131239a2518cda3fa9b3b3f53f.1793726692.git.milan_djokic@epam.com>
 <ce70a196-0fa3-2d9b-59f1-d1abd784d440@kernel.org>
Content-Language: en-US
From: Milan Djokic <milan_djokic@epam.com>
In-Reply-To: <ce70a196-0fa3-2d9b-59f1-d1abd784d440@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
X-ClientProxiedBy: VIVP296CA0124.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:358::11) To AS2PR03MB9587.eurprd03.prod.outlook.com
 (2603:10a6:20b:595::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS2PR03MB9587:EE_|WA4PR03MB658258:EE_
X-MS-PublicTrafficType: Email
client-request-id: 23e91e4d-ee50-4f27-8fe7-f35902c408a4
request-id: b9346f07-05af-4282-c277-08df5a46c999
X-MS-Office365-Filtering-Correlation-Id: b9346f07-05af-4282-c277-08df5a46c999
X-LD-Processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|22082099003|18002099003|10067099003|260925021311599003|260925022911599003|260925021911599003|261022075727099003|261021121427099003|261022113327099003|261021130227099003|261026140227099003|261026135527099003|261026121527099003|261022105027099003|261021135927099003|261021133027099003|261026130827099003|261021123027099003|261022115727099003|261102123227099003|261028144727099003|261009223027099003|6133799003|11063799006|56012099006|4143699003|13003099007|4133799003;
X-Microsoft-Antispam-Message-Info:
 36zFVGVVVB+wG9jYXNZIn8YLdiqEs2E5wHl0HVEJ3P9M1h2Il/nUo5g72FzPurA75QuSnz5Y2VHwwEM3dNsaDzPVpN1Wcu8gVNHbA6GEroIjOj+0lF9RxQ167u1p1BaQT2JCpAmxtPToR6mxZC3sM95QLxXtjtHmlB/wu86QABi/963ZEX4rHcpkdNa8HZzg0DrbICsk5BsZurk1gfyz0uedH7+sDLMo+05MwkIUuv/xJjBkeGMzwrccfgwD3XKqSJPRyNOXGjB02mOnXq9WNQ1FJo3S/zRDntkhirZaYAmqrtzlcLtU67h/DGZZy2z8Ce3HFysXUxlaF9oWxTeO4yYFZf0nR3XwoYEmo/+zt7mso3/ymL2TE3VeokpJTNnVev+BRmzCPDUqxbkbyqQ4U9DHeqBw8Vds6fw1/v/q7ygBaz5YrJPr5o8zu+lNFu5LK8fMFDn1g4FoHFIgO2i84GqBxf1DeyhHrKty/dwHJ9y0DwMnVUQXnJHhdW3F3+xu016yXhQ2eEXOBbEy/3f2v71orhMt3+BuZmnistkSmqMg+ERlfV7qj573cjzgzRK4W38YG2fReS3hFf+Gm4bPl0mAgdX89c2tgzQHe+Th79FgL5mTu6ttDNOoqYmOB2Zn
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(22082099003)(18002099003)(10067099003)(260925021311599003)(260925022911599003)(260925021911599003)(261022075727099003)(261021121427099003)(261022113327099003)(261021130227099003)(261026140227099003)(261026135527099003)(261026121527099003)(261022105027099003)(261021135927099003)(261021133027099003)(261026130827099003)(261021123027099003)(261022115727099003)(261102123227099003)(261028144727099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(4143699003)(13003099007)(4133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?MWtIcHl4MEoxejNKWEZZbjNqQXhhS0wvdUYxWFdHSElmY3h5VlJodGZpWFhp?=
 =?utf-8?B?RGdPM1QrenNVYnJFUEIzdmNtcVVMVXNCQURsUzV6VEM0OXFaUVhMWUlxdEpt?=
 =?utf-8?B?M2pXV0hzSjZJekxJaHpKRy9CdWYyamkwbG96TmRtU1loWnlFWjBObFhuSm1F?=
 =?utf-8?B?NGtOdkxNWFpyc2t1UUcrSG4wakZyd0FGV21ZYmhQbXkzb1NwNDFnek9pa3dk?=
 =?utf-8?B?MFBPRkhtbmd2OEVSd1BpcUxNZEEvem5wWXkvL25Wd0llOXhHcVJzZCt1VkNO?=
 =?utf-8?B?YzhpeG95cWk3Z1pXV2FON3N3bW5hOFA1ajl3ZWxIdVphV3piZlFCRThBVms2?=
 =?utf-8?B?cm9tOFZVeExRWjFmLzRnL1dtaWNUcks1N0JKOXFEL1N0U2V0dU5xcEdPMG1R?=
 =?utf-8?B?enNFdUJMSi9nUTlxUGUrdWp0dVZIbmExZmtuNk4ramp5cEIrZ3RYditCdUN6?=
 =?utf-8?B?RWozd2VBYWxnTHJiR01qUXJYVFB1TnhIYWtDT2VxN3FMZG04VkxJMGp5NWx1?=
 =?utf-8?B?YzhpbHJJMlR4NmtYcVcvVHcyS1ZqYnR4MXNxWXlxTTg0eHdjblJjcUwrSklU?=
 =?utf-8?B?Q1FEUG1wY0pxaEdsRkE2LzVpWnA0dHNQVkZjdW1HTXhxMmNUSXRPVUlVWUcv?=
 =?utf-8?B?U3Yzamw3SGFoeENJMWNpRGtHYjA2VWg2WnFMeUF4WjFGL0xmbEZwejUraUJz?=
 =?utf-8?B?YkhjeE5TWGdaUThXeDhSSmpqaFA4L01Tb3FYYVlHemJFcWFlUTQ2T0F4U3lk?=
 =?utf-8?B?R3lIYjQ0RmFvV01zZWFhMkgvcitpS0ZYUDRCZ3p0dlZZdElVTXhyWjY4OVll?=
 =?utf-8?B?UkQzSHZYVTRNNm9SUFNWSWQyVnJScU1uaFFWNUl2RGMrelBSZUdya1NSUkR0?=
 =?utf-8?B?WVl4N0l0YUF6eHlqbUtWNDEwWjA5eVBZT1FHbkNRYU5sNXA0dC9lT0FSd0NT?=
 =?utf-8?B?R3l5bTBydFA0eENONk1EZ3hqT0VaY1RGeTZxM2R4Q3poTHNDb3p3TG5qOGlQ?=
 =?utf-8?B?dWN2dGZUMnFKUzh2bnNBQmdaUW02UnB0dHBoVXZPT0M3aUJnbFl5UXpBNm1u?=
 =?utf-8?B?RUVnRDRHVG11c2hiL3ljNGNzdU9lblZ3YlpXV0loeEhjMmlTcGpHbGNFRnZY?=
 =?utf-8?B?MFljekFCajA1MUJ0M1hiN3hQOWgxSnVyZUpwT1BBbWd4djZoVC9rZE5rdndC?=
 =?utf-8?B?VFFBSFdzbHkxZmtLWWNncDR0ZUw0cnI2QkxhL2VtaVQwNlhwcUZhUmlRMmZv?=
 =?utf-8?B?cGNLZUZuWEp6VS9NNHEyWmtCQkFpNURzSFVoTmNmL2RSbXZGS2s3ZENkNkxG?=
 =?utf-8?B?ZlNZN0hRSURhNUU1T3I2YmVVVmJnemh3K1AySFQwMDNibStLanlGNEl4ZU12?=
 =?utf-8?B?ZGUvOUxILzZ4dEFrSTJwVDk1SE1uSXFCVGtGRzE2ck1VaU1ESEFqbDIvNmsr?=
 =?utf-8?B?ZndobGJHa3RJbHBmVjc1S1g3cGdENWpMMDVTb2RDOVpUK2ZoeXdlOXkrSXFF?=
 =?utf-8?B?WkpDNUlpY1k0WUxzd044dHE1VWswSE5PV0NlOGk1S1dzZHJCakZVM3hTSjhC?=
 =?utf-8?B?Z2dUSXhBMExNZGhyQytHekVPMHU1cWtFUU1qNkhQVlI4MkY4dnNVTFBPaFY4?=
 =?utf-8?B?Tmp5d2E5WEkwcFg2cTVKTnNSSzU3SXJIUXpKWUhvUk9lWmgya0ZKUGhYemZG?=
 =?utf-8?B?Q3J2dTJUUFRwNjdNMUpwTGVpQjNmTGt4RFBBMUhJOWtUWm52dDBiVTBDVkh1?=
 =?utf-8?B?N3hxS2p5MXJGZnJYakkzRjIwZVZKM2tpb0N2TkJUK05RaW4rdnB2cTNjMnRz?=
 =?utf-8?B?TEV2VDJzeDh1L0tpK0lXKzcyd2NPNFNiaTVaNElVYmxhZEVFbStyWjQ0S2lX?=
 =?utf-8?B?OVpkdHBwVmJod3hRS2RuMFNTb1BvQzk3K21BYWVVM1hrS3V1Zm5ra1I5YWNP?=
 =?utf-8?B?MXVDMHBOMGt5NmU2aWphRHI5cm0rYVRWTGp3RmY0N2NITUtjOXFOT0V0RXdZ?=
 =?utf-8?B?KzVjRXY2bXU0VGV4N0YyYnZOSDMzMENzVU8rNlNUZ3ZsSlE1bk1EVUJOK2V4?=
 =?utf-8?B?MloveGNMejc4S1hnQ3NiKzVvZWpCNGJtNStzWVlpR0szMGFMaVNPUDNINFVT?=
 =?utf-8?B?ZFA0L2dvOXVUbTAwZzJNVzA5bmxxbEpDQXZmMTZNVXdNWXptT0JlUDdJYjdz?=
 =?utf-8?B?VjBnbThieVlTaXRKR2swMDNxcW41V0VXakovTFRXTExnbGJ0c2wyNjZKNUFn?=
 =?utf-8?B?dUdwMk5ubjFLSzV0V09vbnM1UHdIcXdicFM1d0dOblpVQWxUQWpRWHZhYm1v?=
 =?utf-8?B?ZEtTemxjNnRtd3Fpa0hHeGZBdm5mTVlLYkpIRDA2MStNd2dndlUxQT09?=
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b9346f07-05af-4282-c277-08df5a46c999
X-MS-Exchange-CrossTenant-AuthSource: AS2PR03MB9587.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 01:00:18.7862
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GsMhXBauLUwFu8mJteRlyKr0s6ObgIZN1MCPvmodjdrXRgugaiqtgpHXlPdeCCH9t7KGwAS8sjmvZ5lUMqeTkA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR03MB658258
X-purgate-ID: tlsNG-4011c0/1797296421-528DDCFC-5CB5BEE7/0/0
X-purgate-type: clean
X-purgate-size: 13183
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefano,

Thanks a lot for your review and for updating the patches.
I'll include your fixes in this and the remaining patches.

BR,
Milan

On 12/12/26 00:46, Stefano Stabellini wrote:
> On Tue, 3 Nov 2026, Milan Djokic wrote:
>> From: Jean-Philippe Brucker <jean-philippe@linaro.org>
>>
>> Backport Linux commits cdf315f907d4 and b00d24997a11, adapted to the Xen
>> SMMUv3 implementation.
>>
>> When handling faults from the event or PRI queue, we need to find the
>> struct device associated with a SID. Add an rb_tree to keep track of
>> SIDs.
>>
>> Also handle duplicate SIDs, as bridged PCI devices may have multiple
>> streams with the same SID.
>>
>> The backport is adapted to Xen's SMMUv3 driver structure and types.
>> Fixes are also included in the master insertion rollback
>> and teardown paths to correctly handle partially
>> inserted stream entries and avoid leaving stale rb_tree nodes.
>>
>> Linux commits:
>>
>>    cdf315f907d4 ("iommu/arm-smmu-v3: Maintain a SID->device structure")
>>    b00d24997a11 ("iommu/arm-smmu-v3: Fix iommu_device_probe bug due to duplicated stream ids")
>>
>> Link: https://lore.kernel.org/r/20210401154718.307519-8-jean-philippe@linaro.org
>> Link: https://lore.kernel.org/r/20250415185620.504299-1-nicolinc@nvidia.com
>> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git cdf315f907d4
>> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git b00d24997a11
>>
>> Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
>> Signed-off-by: Joerg Roedel <jroedel@suse.de>
>> Signed-off-by: Nicolin Chen <nicolinc@nvidia.com>
>> Signed-off-by: Will Deacon <will@kernel.org>
>> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
>> Signed-off-by: Milan Djokic <milan_djokic@epam.com>
> 
> Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
> 
> with the a small change to call arm_smmu_remove_master() from
> arm_smmu_remove_device(), so that a removed device does not leave its
> streams in the SID tree
> 
> 
> ---
> xen/arm: smmuv3: Maintain a SID->device structure
> 
> From: Jean-Philippe Brucker <jean-philippe@linaro.org>
> 
> Backport Linux commits cdf315f907d4 and b00d24997a11, adapted to the Xen
> SMMUv3 implementation.
> 
> When handling faults from the event or PRI queue, we need to find the
> struct device associated with a SID. Add an rb_tree to keep track of
> SIDs.
> 
> Also handle duplicate SIDs, as bridged PCI devices may have multiple
> streams with the same SID.
> 
> The backport is adapted to Xen's SMMUv3 driver structure and types.
> Fixes are also included in the master insertion rollback
> and teardown paths to correctly handle partially
> inserted stream entries and avoid leaving stale rb_tree nodes.
> 
> Linux commits:
> 
>    cdf315f907d4 ("iommu/arm-smmu-v3: Maintain a SID->device structure")
>    b00d24997a11 ("iommu/arm-smmu-v3: Fix iommu_device_probe bug due to duplicated stream ids")
> 
> Link: https://lore.kernel.org/r/20210401154718.307519-8-jean-philippe@linaro.org
> Link: https://lore.kernel.org/r/20250415185620.504299-1-nicolinc@nvidia.com
> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git cdf315f907d4
> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git b00d24997a11
> 
> Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
> Signed-off-by: Joerg Roedel <jroedel@suse.de>
> Signed-off-by: Nicolin Chen <nicolinc@nvidia.com>
> Signed-off-by: Will Deacon <will@kernel.org>
> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
> Signed-off-by: Milan Djokic <milan_djokic@epam.com>
> [stefano: call arm_smmu_remove_master() from arm_smmu_remove_device(),
>   so that a removed device does not leave its streams in the SID tree]
> Signed-off-by: Stefano Stabellini <stefano.stabellini@amd.com>
> Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
> Link: https://lore.kernel.org/r/9a738e6cf9c913131239a2518cda3fa9b3b3f53f.1793726692.git.milan_djokic@epam.com
> ---
>   xen/drivers/passthrough/arm/smmu-v3.c | 178 ++++++++++++++++++++++----
>   xen/drivers/passthrough/arm/smmu-v3.h |  13 +-
>   2 files changed, 164 insertions(+), 27 deletions(-)
> 
> diff --git a/xen/drivers/passthrough/arm/smmu-v3.c b/xen/drivers/passthrough/arm/smmu-v3.c
> index c5c8c90375d3..c7f9ed93940e 100644
> --- a/xen/drivers/passthrough/arm/smmu-v3.c
> +++ b/xen/drivers/passthrough/arm/smmu-v3.c
> @@ -819,6 +819,27 @@ static int arm_smmu_init_l2_strtab(struct arm_smmu_device *smmu, u32 sid)
>   	return 0;
>   }
>   
> +__maybe_unused
> +static struct arm_smmu_master *
> +arm_smmu_find_master(struct arm_smmu_device *smmu, u32 sid)
> +{
> +	struct rb_node *node;
> +	struct arm_smmu_stream *stream;
> +
> +	node = smmu->streams.rb_node;
> +	while (node) {
> +		stream = rb_entry(node, struct arm_smmu_stream, node);
> +		if (stream->id < sid)
> +			node = node->rb_right;
> +		else if (stream->id > sid)
> +			node = node->rb_left;
> +		else
> +			return stream->master;
> +	}
> +
> +	return NULL;
> +}
> +
>   /* IRQ and event handlers */
>   static void arm_smmu_evtq_tasklet(void *dev)
>   {
> @@ -1060,8 +1081,8 @@ static int arm_smmu_atc_inv_master(struct arm_smmu_master *master,
>   	if (!master->ats_enabled)
>   		return 0;
>   
> -	for (i = 0; i < master->num_sids; i++) {
> -		cmd->atc.sid = master->sids[i];
> +	for (i = 0; i < master->num_streams; i++) {
> +		cmd->atc.sid = master->streams[i].id;
>   		arm_smmu_cmdq_issue_cmd(master->smmu, cmd);
>   	}
>   
> @@ -1295,13 +1316,13 @@ static void arm_smmu_install_ste_for_dev(struct arm_smmu_master *master)
>   	int i, j;
>   	struct arm_smmu_device *smmu = master->smmu;
>   
> -	for (i = 0; i < master->num_sids; ++i) {
> -		u32 sid = master->sids[i];
> +	for (i = 0; i < master->num_streams; ++i) {
> +		u32 sid = master->streams[i].id;
>   		__le64 *step = arm_smmu_get_step_for_sid(smmu, sid);
>   
>   		/* Bridged PCI devices may end up with duplicated IDs */
>   		for (j = 0; j < i; j++)
> -			if (master->sids[j] == sid)
> +			if (master->streams[j].id == sid)
>   				break;
>   		if (j < i)
>   			continue;
> @@ -1510,6 +1531,123 @@ static bool arm_smmu_sid_in_range(struct arm_smmu_device *smmu, u32 sid)
>   
>   	return sid < limit;
>   }
> +
> +static int arm_smmu_insert_master(struct arm_smmu_device *smmu,
> +				  struct arm_smmu_master *master)
> +{
> +	int i;
> +	int ret = 0;
> +	struct arm_smmu_stream *new_stream, *cur_stream;
> +	struct rb_node **new_node, *parent_node = NULL;
> +	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(master->dev);
> +	bool *insert;
> +
> +	master->streams = _xzalloc_array(sizeof(*master->streams), sizeof(void *),
> +					fwspec->num_ids);
> +	if (!master->streams)
> +		return -ENOMEM;
> +
> +	insert = _xzalloc_array(sizeof(bool), sizeof(bool *),
> +					fwspec->num_ids);
> +	if (!insert) {
> +		xfree(master->streams);
> +		master->streams = NULL;
> +		return -ENOMEM;
> +	}
> +
> +	master->num_streams = fwspec->num_ids;
> +
> +	mutex_lock(&smmu->streams_mutex);
> +	for (i = 0; i < fwspec->num_ids; i++) {
> +		u32 sid = fwspec->ids[i];
> +		insert[i] = false;
> +
> +		new_stream = &master->streams[i];
> +		new_stream->id = sid;
> +		new_stream->master = master;
> +		RB_CLEAR_NODE(&new_stream->node);
> +
> +		/*
> +		 * Check the SIDs are in range of the SMMU and our stream table
> +		 */
> +		if (!arm_smmu_sid_in_range(smmu, sid)) {
> +			ret = -ERANGE;
> +			break;
> +		}
> +
> +		/* Ensure l2 strtab is initialised */
> +		if (smmu->features & ARM_SMMU_FEAT_2_LVL_STRTAB) {
> +			ret = arm_smmu_init_l2_strtab(smmu, sid);
> +			if (ret)
> +				break;
> +		}
> +
> +		/* Insert into SID tree */
> +		insert[i] = true;
> +		new_node = &(smmu->streams.rb_node);
> +		while (*new_node) {
> +			cur_stream = rb_entry(*new_node, struct arm_smmu_stream,
> +					      node);
> +			parent_node = *new_node;
> +			if (cur_stream->id > new_stream->id) {
> +				new_node = &((*new_node)->rb_left);
> +			} else if (cur_stream->id < new_stream->id) {
> +				new_node = &((*new_node)->rb_right);
> +			} else if (cur_stream->master == master) {
> +				/* Bridged PCI devices may end up with duplicated IDs */
> +				insert[i] = false;
> +				break;
> +			}
> +			else {
> +				dev_warn(master->dev,
> +					 "stream %u already in tree\n",
> +					 cur_stream->id);
> +				ret = -EINVAL;
> +				insert[i] = false;
> +				break;
> +			}
> +		}
> +		if (ret)
> +			break;
> +
> +		if(insert[i]) {
> +			rb_link_node(&new_stream->node, parent_node, new_node);
> +			rb_insert_color(&new_stream->node, &smmu->streams);
> +		}
> +	}
> +
> +	if (ret) {
> +		for (i--; i >= 0; i--)
> +			if (insert[i])
> +				rb_erase(&master->streams[i].node, &smmu->streams);
> +		xfree(master->streams);
> +		master->streams = NULL;
> +	}
> +	mutex_unlock(&smmu->streams_mutex);
> +
> +	xfree(insert);
> +
> +	return ret;
> +}
> +
> +static void arm_smmu_remove_master(struct arm_smmu_master *master)
> +{
> +	int i;
> +	struct arm_smmu_device *smmu = master->smmu;
> +	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(master->dev);
> +
> +	if (!smmu || !master->streams)
> +		return;
> +
> +	mutex_lock(&smmu->streams_mutex);
> +	for (i = 0; i < fwspec->num_ids; i++)
> +		if(!RB_EMPTY_NODE(&master->streams[i].node))
> +			rb_erase(&master->streams[i].node, &smmu->streams);
> +	mutex_unlock(&smmu->streams_mutex);
> +
> +	xfree(master->streams);
> +}
> +
>   /* Forward declaration */
>   static struct arm_smmu_device *arm_smmu_get_by_dev(const struct device *dev);
>   static int arm_smmu_assign_dev(struct domain *d, u8 devfn, struct device *dev,
> @@ -1562,6 +1700,7 @@ static int arm_smmu_remove_device(uint8_t devfn, struct device *dev)
>   	dev_info(dev, "Removed master device (SMMUv3 %s StreamIds %u)\n",
>   		 dev_name(fwspec->iommu_dev), fwspec->num_ids);
>   
> +	arm_smmu_remove_master(master);
>   	xfree(master);
>   
>   	/*
> @@ -1576,7 +1715,7 @@ static int arm_smmu_remove_device(uint8_t devfn, struct device *dev)
>   
>   static int arm_smmu_add_device(u8 devfn, struct device *dev)
>   {
> -	int i, ret;
> +	int ret;
>   	struct arm_smmu_device *smmu;
>   	struct arm_smmu_master *master;
>   	struct iommu_fwspec *fwspec;
> @@ -1585,7 +1724,6 @@ static int arm_smmu_add_device(u8 devfn, struct device *dev)
>   	if ( dev_is_pci(dev) )
>   	{
>   		struct pci_dev *pdev = dev_to_pci(dev);
> -		int ret;
>   				
>   		/* Ignore calls for phantom functions */
>   		if ( devfn != pdev->devfn )
> @@ -1613,26 +1751,11 @@ static int arm_smmu_add_device(u8 devfn, struct device *dev)
>   
>   	master->dev = dev;
>   	master->smmu = smmu;
> -	master->sids = fwspec->ids;
> -	master->num_sids = fwspec->num_ids;
>   	dev_iommu_priv_set(dev, master);
>   
> -	/* Check the SIDs are in range of the SMMU and our stream table */
> -	for (i = 0; i < master->num_sids; i++) {
> -		u32 sid = master->sids[i];
> -
> -		if (!arm_smmu_sid_in_range(smmu, sid)) {
> -			ret = -ERANGE;
> -			goto err_free_master;
> -		}
> -
> -		/* Ensure l2 strtab is initialised */
> -		if (smmu->features & ARM_SMMU_FEAT_2_LVL_STRTAB) {
> -			ret = arm_smmu_init_l2_strtab(smmu, sid);
> -			if (ret)
> -				goto err_free_master;
> -		}
> -	}
> +	ret = arm_smmu_insert_master(smmu, master);
> +	if (ret)
> +		goto err_free_master;
>   
>   	/*
>   	 * Note that PASID must be enabled before, and disabled after ATS:
> @@ -1679,6 +1802,8 @@ static int arm_smmu_add_device(u8 devfn, struct device *dev)
>   	return 0;
>   
>   err_free_master:
> +	arm_smmu_disable_pasid(master);
> +	arm_smmu_remove_master(master);
>   	xfree(master);
>   	dev_iommu_priv_set(dev, NULL);
>   	return ret;
> @@ -1877,6 +2002,9 @@ static int __init arm_smmu_init_structures(struct arm_smmu_device *smmu)
>   {
>   	int ret;
>   
> +	mutex_init(&smmu->streams_mutex);
> +	smmu->streams = RB_ROOT;
> +
>   	ret = arm_smmu_init_queues(smmu);
>   	if (ret)
>   		return ret;
> diff --git a/xen/drivers/passthrough/arm/smmu-v3.h b/xen/drivers/passthrough/arm/smmu-v3.h
> index 93986886f28d..484483322178 100644
> --- a/xen/drivers/passthrough/arm/smmu-v3.h
> +++ b/xen/drivers/passthrough/arm/smmu-v3.h
> @@ -640,6 +640,15 @@ struct arm_smmu_device {
>   	struct tasklet		evtq_irq_tasklet;
>   	struct tasklet		priq_irq_tasklet;
>   	struct tasklet		combined_irq_tasklet;
> +
> +	struct rb_root		streams;
> +	struct mutex		streams_mutex;
> +};
> +
> +struct arm_smmu_stream {
> +	u32							id;
> +	struct arm_smmu_master		*master;
> +	struct rb_node				node;
>   };
>   
>   /* SMMU private data for each master */
> @@ -648,8 +657,8 @@ struct arm_smmu_master {
>   	struct device			*dev;
>   	struct arm_smmu_domain		*domain;
>   	struct list_head		domain_head;
> -	u32				*sids;
> -	unsigned int			num_sids;
> +	struct arm_smmu_stream		*streams;
> +	unsigned int				num_streams;
>   	bool				ats_enabled;
>   };
>   


