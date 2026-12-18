Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E211B606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=BUHHIZOh
Received: from list by lists.xenproject.org with outflank-mailman.1540006.1717941 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeW8v-0001qm-Sc; Fri, 18 Dec 2026 11:28:57 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540006.1717941; Fri, 18 Dec 2026 11:28:57 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeW8v-0001qf-Pv; Fri, 18 Dec 2026 11:28:57 +0000
Received: by outflank-mailman (input) for mailman id 1540006;
 Fri, 18 Dec 2026 11:28:56 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <milan_djokic@epam.com>) id 1xeW8t-0001pE-To
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 11:28:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeW8q-0002aU-DZ
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 12:28:52 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <milan_djokic@epam.com>)
 id 6b2518d6-8faa-0a2a0a5109dd-0a2a450ccd2a-48
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 12:28:52 +0100
Received: from [40.107.130.91]
 (helo=MRWPR03CU001.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <milan_djokic@epam.com>)
 id 6b2518f3-f479-0a2a450c0019-286b825b3224-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 12:28:52 +0100
Received: from AS2PR03MB9587.eurprd03.prod.outlook.com (2603:10a6:20b:595::7)
 by VI0PR03MB11532.eurprd03.prod.outlook.com with HTTP via P2P;
 Fri, 18 Dec 2026 11:28:48 +0000
Received: from AS2PR03MB9587.eurprd03.prod.outlook.com
 ([fe80::daa7:3b97:acb3:67d5]) by AS2PR03MB9587.eurprd03.prod.outlook.com
 ([fe80::daa7:3b97:acb3:67d5%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:28:48 +0000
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
 b=Vh+C7k56VHoItwo6mWARb/tB37rmjrgh9dfTx5+Yp3mT2f6b+doxrhcHkryRlUyA0SMKtEm+J6Sq/9RNVmlyNN6PsHfhEbs7tqlWT1FbbiJnx5vbU3NABBI5F0rAeBRFx5HHn9tqforXRQHD3iyoXQhTyduNuQk7nPbaylNta09HFVE/SQqliM7Tc/6tgBGGdQUSyMoqF61ezChaDxB5HyXqY6CKetDp6hw8QhBuFLd4u/sz1wx9eml3CownKmVB9+aAyOo5Utj3d80zpBWwV9Yv6gvd1bsdBBmoGjckb6eeRa2YsNeaEcKhtfbLZvwbXgwPBd13JSTipV+JqY5muA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xZ9IXZf1DOLHytOXc9ogPLfkIRUWwCE36s0p+574W8Y=;
 b=e4fiLaXaB+/eeObKUm7vvZmF6bP1XA7gCSjvgQY9+vIIjmAUZXnTd3yKFjU7WXWSPqoP7zjO7pC8GtPO7E1Kcoi+J6tCe3jy07xp/w3DiskKD8b6pM3tS048BdeO/WSDkD25ZSzjNmfzyLu6CcUkz5JiAEQK7OmcYDVjgvcEBgwgls+51hoQWd+tXqyvCNRX2HERB9Evx4OXM45CIHSfWl1ny1bbskxtFaliIVV0Hjhwq5b+fuAlep8i6XCc02MO/6n4eErK4zZps1d4+4CDmkULGWBS7HtfdpLkY4UkS2tbNnIHtgFnoXc6pk7gIHMoy810NSSFEtidTHb9HkINCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xZ9IXZf1DOLHytOXc9ogPLfkIRUWwCE36s0p+574W8Y=;
 b=BUHHIZOhmxd03466tZdmcRv5N5dMsABEkOJlUZO4fTO0rfy+FsQ6UTnE6my1i0Uepxdcig3lwyvfbR0CkOSMb68kCeht3QNR0MubX5H6whyynmPnPkqLurUwGz2trXyybSLHR6YY3fe5NGJRmS0YFAct8TMPj2ahnE+acytBYrUbUjhMMHd3FO1QD86jKqje+FsVUgzEZHmLnIQCcWUpVunn/obw09EuCf8i6NR5n1aGD17BfKCKAV2rUwZKGLT2tmi4OGMTPI1Ux5tXnx0t7xmeHUiIjLMTAcNfEmPkCJNCayHTxYUm/7R7HuBU/OlAMjptu2HPBqUVsfsuv1jYRg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
Message-ID: <94b9e507-06b9-4938-9de0-0c9a9f9e8591@epam.com>
Date: Fri, 18 Dec 2026 12:28:46 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 09/22] xen/arm: vsmmuv3: Add support for cmdqueue
 handling
To: Julien Grall <julien@xen.org>, Stefano Stabellini <sstabellini@kernel.org>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
 Rahul Singh <rahul.singh@arm.com>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
References: <cover.1793726692.git.milan_djokic@epam.com>
 <0488c1435bfadbbf95e0f17f3a2a62ea26d1aa85.1793726692.git.milan_djokic@epam.com>
 <4c199306-a372-b083-c998-875f40805885@kernel.org>
 <f8a39e90-797d-4d9e-a486-b66fbe0feff1@xen.org>
Content-Language: en-US
From: Milan Djokic <milan_djokic@epam.com>
In-Reply-To: <f8a39e90-797d-4d9e-a486-b66fbe0feff1@xen.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
X-ClientProxiedBy: VIUP296CA0042.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:34d::6) To AS2PR03MB9587.eurprd03.prod.outlook.com
 (2603:10a6:20b:595::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS2PR03MB9587:EE_|VI0PR03MB11532:EE_
X-MS-PublicTrafficType: Email
client-request-id: b3702700-78e3-420c-ab38-3c433bcc1d6c
request-id: ad9d65f5-47ad-4f7e-2bff-08df5cfa15b6
X-MS-Office365-Filtering-Correlation-Id: ad9d65f5-47ad-4f7e-2bff-08df5cfa15b6
X-LD-Processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|4143699003|11063799006|261026130827099003|261021133027099003|261021130227099003|261022075727099003|261026140227099003|261021123027099003|261022113327099003|261022115727099003|261021135927099003|261026135527099003|3023799007|261022105027099003|261026121527099003|261021121427099003|4133799003|18002099003|22082099003|260925021311599003|260925021911599003|56012099006|260925022911599003|261009223027099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 12mfuJW5dZ/doQfZ1GQuMgTedZRTUcOfKLrjxEPaFdP/IQ5pk7UYps0d5i3IM0pHSWhz1ch/8vF1r65HHE7nfMYy60Ajvu4ZSZBIYxVV+fqTabF7GpmqNPXPWUyULF0SbLTV5PuNMdU51LMK/y/JBkQB6dfTEk8CyWhURs+Fb9VB1QBEeEZaR0UdpoyFIJpYEGxNm+9gHN3AF2Osz4bnujUmWt5TvncUg38oNIAytaUlEGfZ2XGm/XAnS54YrJtkaMjJENrYXnJBJmXWavxqcB8uLHbpPBDSSVFDynmBJTyp+MNJviUsCrMvMPpjGrnzw5nXI6PLGLEkzFo+4bjqTg5ymxl+SKNngM7KpxQBnZ44qLtzlm28bA1K44d0vAlFNuvzg9TR7obnp/x6wNA2m7N2nfxRcNBzTrVc8+I0AlDo1aKDEhdKcW9PK/x0Ir2WDZTmKecWA2Bnxb8mLtjw6+Fv+DgSL4Ag91Ir7ynzbSh4Hl05ksYeNCky9qi+mGqY5ViPF7YTiEXxt8GDZ206juklBkWEo+nDOuJ4JCM8oVBX+u82WkV1u9aXsCOhFVnRl/ioQyFbT6USNcJkbaiqzvNzr3mSVRJAwQyRDi/jzByHgJ6TMuuApUwlocdG/lHR
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(261026130827099003)(261021133027099003)(261021130227099003)(261022075727099003)(261026140227099003)(261021123027099003)(261022113327099003)(261022115727099003)(261021135927099003)(261026135527099003)(3023799007)(261022105027099003)(261026121527099003)(261021121427099003)(4133799003)(18002099003)(22082099003)(260925021311599003)(260925021911599003)(56012099006)(260925022911599003)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?UE5SUnoySUJrTVMyaUpmV1ZnSlUvcFp3MnRjWU1SOFZvTHZiaWJPZWFoTldY?=
 =?utf-8?B?NjlyQWNqVlZhaks0aXBVZWRnSUFOa3hzYzhWZE9xV0R0ZU1QcmhHVFJqK2Vi?=
 =?utf-8?B?ZmNpdm5rQU9PNXhaTWJweHZIVlBsSmtuY05BNjh0Z3pFOE1iSEZYMk03MGRz?=
 =?utf-8?B?MWVubU5Yc2QvcnczUkorbjFyWjUxaWJSOC9wMmRuS1dIWlV2MlhzUHJHSktS?=
 =?utf-8?B?dmY1UndTS1pITEEzTDhpQVFicThrTm40K1h2NG53RnRYWlJic2xoNkl1Qk1i?=
 =?utf-8?B?ekZHV0p1QXNUQXYvYTI4NmFsZ3Z2aU1IOU1QNTlOVkZONEFybGJPZjNCVVZV?=
 =?utf-8?B?VEZ2bFluTisyWW0xUEUyTkVJb1lHYVN4MDI2a2pJTkpEUzNDaGJDVnFEOGty?=
 =?utf-8?B?YnI0TFVLQjNZd3B2RmdBZVMyWHVmNFA1ZytFdnJCcmZBdG1WSmdZN3o1M3hB?=
 =?utf-8?B?bjgwc1ZNOFRLOUEyd0hqWDVmZ21lZ21DVnJneThQaDZGVEQ5VDNDUzZKbFN2?=
 =?utf-8?B?QnJVb1E3K3JGQzc0SnNhbm9QZHN2aDZYRWI5dkJscE5ZVkZ5Q3Q3ZHVHdTRt?=
 =?utf-8?B?YW1aN3JqTUdIelQranZyTDA5dVhMSE1hR2xMR1ppRGFmK3JIT2lCcE45aUJo?=
 =?utf-8?B?NXB5Y3Nuai8vTnIreXdIakRYUWJxQk1lbk5zMmdwTnBySW1MU2lSWncvTVFP?=
 =?utf-8?B?YVNCL05zNHJGRnNFSjFySHdMcHRReTd6eENPa1dCaE1ueWhvU0U2bmpPekMx?=
 =?utf-8?B?aTdGWEY5blpBYVdJd2VLa1oxaURWRkdwWXNmSytEVTliR0FKQ0NZOHhNODQ0?=
 =?utf-8?B?R0hrc3pnNWQxOTNFV2MrajcvV2NxV25CV2pUTG1IckJYT0xPN1ZYcDdyR2pR?=
 =?utf-8?B?VEFVdUpabGFxZXZtVFlVUW5xSVlkMHVzMnR5UWZiUWtSQ0tPUTY2VEF3R2tl?=
 =?utf-8?B?MGNNNURSMVpTaytsbmYyWkRWOHJmcmw2b0JzNDk5U1FBNzlXQTdkdmljckds?=
 =?utf-8?B?eTNoU2NXNjZjOU5aOXpGNmw4cWVPY2xXa05oWnZmR3l4TUl0VmZ4cXdaVmFU?=
 =?utf-8?B?a0h1bWhkNEV2Vm9HTUFvOFhRNllLeTgzNkNDZVpzOVJhTmwyN0RGdDJBVEw0?=
 =?utf-8?B?UkxyZ0xxOEhkVFE0ZHpDWXQ5bmpORk5TcHh2T1hRbEN1UUNjS1Btck5oQUE0?=
 =?utf-8?B?QlA3b0pLc09hblZKTVBTVStEQ2pXOXMwNzNISzE5SXd1b2NIVUJ2UndqMEdN?=
 =?utf-8?B?R09hN3k1R2EvZEVFZmpaZHVlR2JtVG4rYlhUTms5Nm1GNkg3dXkzWlNWU0Vy?=
 =?utf-8?B?d1dBY1lybG0wS1BhZzFMQUMxQktFQ0lSbUpQMlQ5RER3U25iZ1VTREtSakxp?=
 =?utf-8?B?cVRFdjJtK25oblRuT2xkaStpRkh6eEVuMXVRTTlYbHc4cG9UelpXZlhiM09M?=
 =?utf-8?B?aG9GMXBmMlIrT1FUQklpdVdEa1lqby9pNzlVNk9icjJ6UjNFcEp1TFhqbWs4?=
 =?utf-8?B?VExiNjJvZ1djM3lsLzFLV0pKYlVtY0wreVFvK3Bpd3JnS3FRUFFoOVpsVTlF?=
 =?utf-8?B?bzJ0eVdQbXlpZEZOWkxTL0NxYXJEdVZ5MmIvd1dZeTYyVFBNWHZxQTNya2wv?=
 =?utf-8?B?Qk83anh0eStHdHhVZU13cU51dkhnYnJPTC84dklOS2pPWVMvU2t1cWFGeHcy?=
 =?utf-8?B?Mlp1TURBS3MwbWtEMGErZ2NrdlhTenNabXZHUFYxMFIyZzdST2JXR0tJSGtB?=
 =?utf-8?B?K3FwYkxDU0pGTGNKS2VXcFMwNllnWjgyQUtRQVBOM2tycC9reThUUllZRGR6?=
 =?utf-8?B?VmdQRDV3UXNlcGhmOFJnNC81OU9lUGJrYWxycVR3NFNIWHdSbmkyQ3M5dmlF?=
 =?utf-8?B?VFp4WFpCOVM4Y05jWm42eEIyRklUNTNUSGpkZ2pWRVowWDhvVFYwU1puanpa?=
 =?utf-8?B?bkp4QURWdXBuck41L3FuaTBIU2ZmbXZhcFRBRVZ5aXVMVFNOUkNUaVV5UVhY?=
 =?utf-8?B?cHh1eFovc0J4R2NRWlJKSU5DaDRwTlJwNXpPZ1ZwRWp5dHg1YnRvcjIzTUxx?=
 =?utf-8?B?OC82Wjh5a3ZmdjE1QXV2WWhxYnptVjlWc3F2WkVEKzRnR3RxWHZ0SXozU040?=
 =?utf-8?B?bFZoM0t6NVVHOXFaeXRQYVMzclJpbHduK3hjc0YwaFJtZnp3MGl1aWYxTHd6?=
 =?utf-8?B?YndWaHg1OHR5d01FQW9zZUhwVWVOMFA4MGlCZWk3Kzg1RElwclVIMlB1aE83?=
 =?utf-8?B?bUVqVVdTVlBJZnN5bFIvUHUyeVRtMStIZFlOaWh5bmN5QjIvMlVRSFk1eTRr?=
 =?utf-8?B?eUp5RXFSRThhdXBIUUMvcERiS3l5ZXdPeUp3bS9vUjRxUXNmMFRIZz09?=
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ad9d65f5-47ad-4f7e-2bff-08df5cfa15b6
X-MS-Exchange-CrossTenant-AuthSource: AS2PR03MB9587.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:28:48.7116
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Sxn97iQkKr7mba31fpQntR75M3sDHqXY+8c2Lx0KFsPIrknk6WD5fwPCRRyyUcmiWbVb7S9Nt5DJ2E8sDYO1AQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR03MB11532
X-purgate-ID: tlsNG-d25034/1797593332-016C6A5B-64ABF520/0/0
X-purgate-type: clean
X-purgate-size: 3941
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julien, Stefano,

On 12/12/26 04:43, Julien Grall wrote:
> Hi Stefano,
> 
> On 11/12/2026 18:25, Stefano Stabellini wrote:
>> On Tue, 3 Nov 2026, Milan Djokic wrote:
>>> From: Rahul Singh <rahul.singh@arm.com>
>>>
>>> Add support for virtual cmdqueue handling for guests
>>>
>>> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
>>> Signed-off-by: Milan Djokic <milan_djokic@epam.com>
>>
>> arm_vsmmu_handle_cmds() should handle at most VSMMU_CMDQ_BUDGET (256)
>> commands per call and leaves the rest in the queue. Otherwise one write
>> to CMDQ_PROD could run up to 2^19 commands inside Xen. Reads of
>> CMDQ_CONS should call arm_vsmmu_handle_cmds() too so that the queued
>> commands still make progress. See below.
> 
> Can you explain how you came up with the budget? A lot of the commands
> will be forwarded to the physical SMMUs. From my experience, this can be
> quite expensive depending on how we emulate it (e.g. we may want to add
> a SYNC after each command). So preempting after 256 commands seems quite
> high to me. It might be better to preempt every 5 commands at most.
> 
> Also, even if the preemption is lower, a guest could in theory call
> CMQD_PROD in a loop. So I think we need to understand whether we also
> need to add a budget per pIOMMU. I am not asking to add it now, but I
> feel it is a bit premature to remove the TODO for preemption.
> 
>>
>> ---
>>
>> xen/arm: vsmmuv3: Add support for cmdqueue handling
>>
>> From: Rahul Singh <rahul.singh@arm.com>
>>
>> Add support for virtual cmdqueue handling for guests
> 
> This commit message is very light. It could contain some details on the
> decision taken in this patch (see below).
> 

Sure, I'll add more details to the commit message.

>>
>> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
>> Signed-off-by: Milan Djokic <milan_djokic@epam.com>
>> [stefano: handle at most VSMMU_CMDQ_BUDGET commands per trap and
>>    continue on CMDQ_CONS reads, so a guest cannot keep a pCPU in Xen
>>    for a whole command queue]
>> Signed-off-by: Stefano Stabellini <stefano.stabellini@amd.com>
>> Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
>> Link: https://lore.kernel.org/r/0488c1435bfadbbf95e0f17f3a2a62ea26d1aa85.1793726692.git.milan_djokic@epam.com
>> ---
>>    xen/drivers/passthrough/arm/vsmmu-v3.c | 136 +++++++++++++++++++++++++
>>    1 file changed, 136 insertions(+)
>>
>> diff --git a/xen/drivers/passthrough/arm/vsmmu-v3.c b/xen/drivers/passthrough/arm/vsmmu-v3.c
>> index e471b3c44e68..d0ad8eebc711 100644
>> --- a/xen/drivers/passthrough/arm/vsmmu-v3.c
>> +++ b/xen/drivers/passthrough/arm/vsmmu-v3.c
>> @@ -8,6 +8,7 @@
>>     * This needs to be fully handled in the future.
>>     */
>>    
>> +#include <xen/guest_access.h>
>>    #include <xen/param.h>
>>    #include <xen/sched.h>
>>    #include <xen/domain-layout.h>
>> @@ -57,6 +58,56 @@
>>    #define SMMU_EVTQS          19
>>    #define DWORDS_BYTES        8
>>    
>> +/*
>> + * SMMUv3 command definitions
>> + * Some commands are fully handled by the emulation layer, while others are
>> + * currently treated as architectural no-ops because the required behavior
>> + * is either implicitly guaranteed by Xen or not yet modeled explicitly.
>> + *
>> + * Emulation handled commands:
>> + *
>> + * - CMD_CFGI_STE
>> + * - CMD_TLBI_NH_ASID
>> + * - CMD_TLBI_NSNH_ALL
>> + * - CMD_TLBI_NH_VA
>   > + *> + * No-op/Implicitly handled commands:
>> + *
>> + * - CMD_SYNC
>> + * - CMD_PREFETCH_CFG
>> + * - CMD_CFGI_CD
>> + * - CMD_CFGI_CD_ALL
>> + * - CMD_CFGI_ALL
> 
> I think this would deserve a bit more explanation on why they are no-op.
> The comment could be a summary of the long version in the commit message.
> 

Agreed. I'll expand the comment to briefly explain why these commands 
are treated as no-ops in the current implementation.

> Cheers,
> 

BR,
Milan


