Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F43E606A31D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=ZxeLNZLH
Received: from list by lists.xenproject.org with outflank-mailman.1519715.1707945 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbKfd-0000kO-I2; Wed, 09 Dec 2026 16:37:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519715.1707945; Wed, 09 Dec 2026 16:37:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbKfd-0000kC-DB; Wed, 09 Dec 2026 16:37:33 +0000
Received: by outflank-mailman (input) for mailman id 1519715;
 Wed, 09 Dec 2026 16:37:32 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xbKfb-0000jn-NJ
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 16:37:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbKfa-009wRT-R9
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 17:37:30 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1983c2-bab6-0a2a0a5309dd-0a2a45078e2e-10
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 17:37:30 +0100
Received: from [52.101.53.24]
 (helo=BL0PR03CU003.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1983c9-b4ea-0a2a45070019-3465351824af-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 17:37:30 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by DS7PR03MB5654.namprd03.prod.outlook.com (2603:10b6:5:2c1::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 16:37:27 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 16:37:27 +0000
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
 b=u3tWAkgIE8DcYEgKKcm6G8fAX607tz7GbFgE/K/NRp65ckqIfHfLI6tEgUZ1suAHoS4qSaWARHiP/FwA+CNcGKPyAcI1sf1+ywf3wm7wBeWdInxo0jYOFtU5KOpY5fN9hnJknIi7wdpa1ZGZAahCpyNpy+Rz1eswHAE62CSb2mXvjv5uxAZ2uoBIEVOTU9e1CtAGrufaIOVhvXojJZSb/2jVlQm2tSjU4500pkw0swjLB7zZ9cKtABZNvzEX9nRp1CUmez0WgDDYNEEZyv18BLEkZRSk8/hlbgoceLgr7pMcHzSBfqedSnZ6996mHrljv0cu60NCrmSgaCCfnHu7Xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=53h/t2Iq/X0jXytR5n28GegIxagTHo1BUPtVy0/DRQs=;
 b=hsxLqoudxY6Mwop9/Z6nwY6Bc46ObOOpRINJwcZitbXVA8VuXUsb/2q5V9XZ4EY612v3BLtOzRBATbjmJfjzDa8yaDeyLN8+6feQfplRqgDjyejPyS7qnSAnsALX6fBvpOr+TrwGdL9D+utl0ZFVARRfAu9vnRzw5GggnSr8Ln5WIhbNKBkPb2K7uNtxGUrKMh8K5VcM4tbbtOVD6AhHiik4Ny7/fFjUoD5L2dEeDdLblq99c8kwYbsKQRr3eUkVNQB/5CIMk8wk1z2cuiEx+C/vdnf5izfSSZ8pIYOmMTB0peRt9sEuDWzQVaIvJHrYoDvKjW74ovYFYf/iv1EFtQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=53h/t2Iq/X0jXytR5n28GegIxagTHo1BUPtVy0/DRQs=;
 b=ZxeLNZLHpAk/LQg4L2weykeW3O7qOSXAuUkX4RmDAj11/jiXxXDWf+fou4aP77/9zsDKw3m4VSzffVMRakrIvL0YSiVnDadrbULzNWDIPHr70m+mj++gAthsfwv84aP8qEkdcY/Zmc8VBYBoH89zaLEg6qRXkPbk0dYlcJz9Ge8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <441b7349-630c-48e8-b21d-5b6c99123759@citrix.com>
Date: Wed, 9 Dec 2026 16:37:24 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
Subject: Re: [PATCH] x86emul: EVEX embedded broadcast + masking
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <99289f50-6b8f-4230-a971-547e5abafff9@suse.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <99289f50-6b8f-4230-a971-547e5abafff9@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P265CA0093.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2bc::18) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|DS7PR03MB5654:EE_
X-MS-Office365-Filtering-Correlation-Id: b77c4511-6184-4446-f023-08df5612b5f9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|10067099003|18002099003|22082099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	GfUb9YjMUdPKnIR9py88Ervi4owf7rHpgPqaWUgN7qEQOwOUUXe9jRXOqFHVZKbuT4TT0ouNAarYoltEeX7NQgxPvt84ksN6Zbst7BEI1bUyQhmHAW1toS5rrMiACUvX0YrGXeIf365QK6vYVHQ+pG5qH96v00UpUeM0rVbNM3o5v6cCnapkghbhLfw6nsmcEvCSVvjjpSjxGtIdBG007T4SOjRi3/0Rwsm9dafGqwxgrqZxcLCc0TNokACkz7L4+cp4S+GrsruPrlQApFqHUukSxBYUgBEtNFrXatQ/GuNDdWREYPlzn/2iLh6RUNk9ObPHSaXHsx9tRL7xFEjCGIFse3ZnMIk3VaMG0NsTafCQKwbU3l8Hqk76H/93k9MCZm5AuEydQEwjqV3AkuCKDvH7LEwIgQmQA8JxqBJBRq7el+lSWuGP56mfLxPDjQXFA7PgxjfulCMUO7ovs+vkmRdtYBxFpLphZ/eKgsGwSuFmd1WHqs1rQp9UHYTViDChd/D7GCPAh5XQOw48jZlSo8PuMJnA7J1Ty4BmWqFvVXqxmTtnHOhg+JM2TZTjo+LHopGBmcZFWqLG7v1DJu3yKqaekOyRXik/h3HZBcDkjkUGMOtOMdwwzNKHCLxqgzxIB/g3FkmA/0bLWk++dR9/NqfRcpymCsX3M+IElgS9xOI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(10067099003)(18002099003)(22082099003)(261026121527099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OWxFL09sMEJBMzNnYXFoVXJLbE1aN1hHbGFmVEpHc1RGMEhMY2tYMjdBamRy?=
 =?utf-8?B?cExyZjJoTTNyQmNZbTZESGFGTjMxaWhpelBRcWx4TDRCYUYvUW5oMWlrQWYy?=
 =?utf-8?B?WXc5TFk0UzMvbDdwOVFLNXAxOThEUW0yT0x1a2l2OExJSjJqZXRDMHg0VENl?=
 =?utf-8?B?NFlndlY0UnBxUWFnTGszQVZlUVM4RFlRdk1vczlQZkNyOStScmZzZFV5ZEFk?=
 =?utf-8?B?ajNib1k4ZEpQZG00Q2NPYk1xa1dKR2ZoSnZzampKK21rQ0xDOW5BMVRRdVdX?=
 =?utf-8?B?UzlLa0piYk8vNjBJMWRnRHNkb3h1V0pmbW9zbXpodUtFdjFSNVNPQU41a1Za?=
 =?utf-8?B?a2RGV1QzWTZNT0J3VkpNQkJPNThZd3p3ckJmY2ppYmVpbDNpa3VIbkplUW53?=
 =?utf-8?B?aGQ2R2hXd3NyOXdMNUFkZjVlZWlQUHlQTmQ4MlFtSUpsL1B4MzE5c0xtUk1R?=
 =?utf-8?B?MlZqNTM2SkNQWWVqNURZWXJTVGRWR2J5YzV6ZFR4cE1NZ2xwbWxPTlMzN3FP?=
 =?utf-8?B?Ylp1TG5VZGorWnFuT2VRZmVUN3hvWlZjQ2JjQ2FxU0hOS1pLSXJUYkdGSVdJ?=
 =?utf-8?B?Z0V2emdzMDdHejRoQjdybFNyUkNWMTU5RVE0QTVXRjBVZW1tRUdRU3lMd3R5?=
 =?utf-8?B?UWhUSmhSR2k5MEVMakdSSGUwaTRBam4yRUFlM2hqUWxBMXVieU5xREFjZGF5?=
 =?utf-8?B?TCszUlhMNXVndnZrWHA4ZlREU0cwQkZqaGNvbkxJYjdBcFI3UDJnbmtNeUYx?=
 =?utf-8?B?MGNwZDFUb0U2V2xqUmdQYTU3QWswQ21DbEI2NEJXOGlJQTQ0eWVrRjlYd2Vu?=
 =?utf-8?B?ME9FZ0JPaDhyRTBjbEVrR1J3bU5XdmZoR0tRdmxjZXdjMTk4M3Q3MVdjTkZT?=
 =?utf-8?B?ZjF0dWZ3K3VWNmRGR0haNGdLV1B5MS9jWXpTUS9wOTBwUE9MUnJrQmRHWTZQ?=
 =?utf-8?B?SXJUZlRZN3RwZGt1WDdFNk52dktPMXUzN2I3YXhrRUlQTmtNNzRnRStvSE1l?=
 =?utf-8?B?Vm9QQlViUXBMMThMOW1YMkV0WmlDZi95UVA5VUVjeUFRYTlXdzZwVUM4a0dn?=
 =?utf-8?B?OEd5QkxmWXhQSjVZUmFrUDZuMlIvODlTQ2JpamJVbm9GcXQvVEx1eWtmUkVm?=
 =?utf-8?B?eXZEWmtGN2MzcSs4NkNQc21EdGx2UjJONHRLa3d5V3RhdkI1WS9ueUs2YzRX?=
 =?utf-8?B?TjJvb0Jpb3d1V09UdHE1dGNxTlhDQlNSZGx2VDRIdzBDbXBhajVJdVpzSm5I?=
 =?utf-8?B?UVF3MGM0NCt0MTZOQzlyZlg4VVhBdUppVlIwKzEvazVSUmF0RW54YXpNTWFs?=
 =?utf-8?B?aXpYNHh1V1lIbThPTFZ2elc0cXdWejdkV1B5WDk3VHVLZjlIUCtNMmJLVUpJ?=
 =?utf-8?B?MkFTNExuU0o1ZjNxM2wreWZFcXBFSFpjU3hyVEQ5TGgwTWVuTlRJLzZhdkwy?=
 =?utf-8?B?bHRGMWFzK2p4Y2w2NGY5TU5wUnZ2Vk9iYTMyeUFoQUFZUFhZRFJkcFFqWHZH?=
 =?utf-8?B?MlB5a2R2eEF4Z2FwdU9qZ1NBeWxmSEc2SHhDc1VRWWdHcDY0Vk5rRHQ4YWUv?=
 =?utf-8?B?WDg3OFhXeUJ1UlRXVlNqQXpuNHJDNkxLSHprUkROQTJCZGl6NXVodUdFWnhx?=
 =?utf-8?B?SE9FU3BnWVpwQXVxSmJvWEVFcldDYmx1NE5Xb21HNnpHNzhHMWdLQnhDa2JJ?=
 =?utf-8?B?dW9vWkdsS1orejNoR3JBOVFKK1lXMUg5VmQyYWZlQk5jTExGTnFRTlpNY3FL?=
 =?utf-8?B?K0ptbHFFWHllV09XM3Z3S1piS0FocjdWRWRjQjZRekdLWnBQWUNTeXQ2YlFv?=
 =?utf-8?B?d2V3NFJhQ2FGcnAvT1cyRUVJd1JlajVodWtvTk0zT241dFlLSU1LYnpBSzU1?=
 =?utf-8?B?SjJjQnRaSlNCKysrMlJreXV5M0V4cUhlOGNuUGJDeEh5SlZ0UGlpVm9HenpW?=
 =?utf-8?B?ZXQyMGpGOWtNVzA0Sjg5UFp1M3Jyalh5TEVRcGV0YTBHSXhkeTdoYms2azBQ?=
 =?utf-8?B?Z2pIaEtBMWhhVzQxVXB0Q0YzUTJON0ZJVHJFTVdWZmN6TGpYb0ZBQjJzdVdH?=
 =?utf-8?B?TGtSalpjVERYQnFhZ2xLTElDNk9NTEsxa01DOHdjUXFHalg4Sm9LdFdnRVdI?=
 =?utf-8?B?VVdYdG5oMVJJQ1ZGNDFOd2R6YmhmbG8reklHb1IyZENTbUF2WndYN2NXS2Fn?=
 =?utf-8?B?V3dveEdRWjhRU3NKdFFvWnVacEZwVnNLajF6UDlXSmtGTXdMU1RjSHFjMXNF?=
 =?utf-8?B?YVVnd0tLNnhBWjBpanRoU0djNU02NXcwYlJuWnhUMk1nMUd5L3N0Yzc4Y0VJ?=
 =?utf-8?B?SlcxV1Ntd0JqUFJGUHlRNXE3MWZmcjJaL1dhNXBqZFdxWSs2d2doeWh2eDh6?=
 =?utf-8?Q?/OonDSNXE0ry8wRY=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b77c4511-6184-4446-f023-08df5612b5f9
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:37:27.4550
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sYikPKcYAcbwd5V8+RuHwDiFhidGF4XOZM8NBMBiRjxIZRORgPKLHjf4i2dPg3j+OJncY8sa/PA+bDi2FFGi4Q1TVbxlEud6/lgS2YZAk7E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR03MB5654
X-purgate-ID: tlsNG-ef75cf/1796834250-A7AD0AE4-92D9ED69/0/0
X-purgate-type: clean
X-purgate-size: 625
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/12/2026 12:56 pm, Jan Beulich wrote:
> The shrinking of op_bytes to elem_bytes comes too early: The op_mask
> adjustment (and calculation of full) need to be done with the unaltered
> value. 
>
> Fixes: ae9bfa9bc1 ("x86emul: support basic AVX512 moves")
> OSS-Scanner-ID: ANT-2026-0O1X9STY
> Signed-off-by: Jan Beulich <jbeulich@suse.com>

Acked-by: Andrew Cooper <andrew.cooper3@citrix.com>

> ---
> The test harness addition is taken (slightly altered) from Anthropic's
> report. I have no idea how to indicate such by whatever tag.

I think the tag alone is enough.  It's just test code.

~Andrew

