Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A12C606A33F
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 10:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=xLQpBjFV
Received: from list by lists.xenproject.org with outflank-mailman.1521119.1708637 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbbDR-0005Gc-VN; Thu, 10 Dec 2026 10:17:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521119.1708637; Thu, 10 Dec 2026 10:17:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbbDR-0005GV-SW; Thu, 10 Dec 2026 10:17:33 +0000
Received: by outflank-mailman (input) for mailman id 1521119;
 Thu, 10 Dec 2026 10:17:32 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xbbDQ-0005GP-Bd
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 10:17:32 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbbDP-005CY7-G6
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 11:17:31 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1a7c39-2eae-0a2a0a5409dd-0a2a45089b54-6
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 11:17:31 +0100
Received: from [52.101.85.62]
 (helo=BYAPR05CU005.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1a7c39-f659-0a2a45080019-3465553eb2b9-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 11:17:30 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by PH0PR03MB6654.namprd03.prod.outlook.com (2603:10b6:510:b5::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 10 Dec
 2026 10:17:24 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 10:17:20 +0000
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
 b=VN/IGJ4JTbIHYXACVQcIAZ2eaOtYYfVDZMHxIbSnzo1630sz3ZdGjgpSU3GmHpGTSFChzA0Nkm0702pk32tTZlCs9G6u9w/CbcALxf/9JWm9tf9Kay8G95WnwBDJbNf2CcnVFj5lbhBKztXksXNa/DyvV72e/dH01xTvWjj2IQyCK3Ejd2Auhxud1+S1S30A51126UxvdR3oGD8Pd2K2DZ4vwQGn/eOria3yXnqPTQHZtmaTPRfLS0pGZkUt4HTfoy7PI0ioW94y08hF/JDijg7oeP8pKVnZvzF3qMPDX+2QUcnO62nWLFvKiyW/oe4hwxS9olDPcs+UprWYerf2XA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yYOYMuY8ekOy+EaYQYVel2n2ungcf+WA5twy5h2c+0w=;
 b=PJp7HYYeiFXE6pV0+C0OXo0GkzLFqEe7mZNzTHoYEpI4kJvUwe3x/WXYV4T3YRbMDLEOSNYrju6G5eYfTrTOjWObEtEw23RSiXkDudfASmRrHyaUbeaAfz1AH+Zmgd54Mt5unwNQBJsZPJHY6ByYp3xLXkTsZQFENGJ7WwVU3Jol4nuCcyY/4klvj2epIWEdJkF9TaquDArKRM+TAIveii5lFOyRmPnWqPKx1J50aHU+nKRuBkb4w6fzd6EhIUTyTwq/bEjcErWai9VYMWnWVMspwtL+KcD7sqHhtMHEkG+PUw4pw4XyyzeAwlbeZ3jxHO+lffqQbc/ZPzvqWEY/gQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yYOYMuY8ekOy+EaYQYVel2n2ungcf+WA5twy5h2c+0w=;
 b=xLQpBjFV6GY3ONxD628hBAWGoB9ujwzFuka4FFdFmvpSmXZLiOw8rJSeLTwjU5BF7qMoOMSW85gWCCn5ga7ac268GEloEj3OrhYkwNb/6LOrxuEsMwGGhL2S/Cqb1SWSgPanpqu55BtFIIQ8JRXpIdo7zyKlP7sIzaFifHZWL1E=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <daded814-c11b-4faa-acfc-4209c499c02b@citrix.com>
Date: Thu, 10 Dec 2026 10:17:16 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, Jan Beulich
 <jbeulich@suse.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Teddy Astie <teddy.astie@vates.tech>
Subject: Re: [PATCH v2 1/6] x86/vlapic: Assert the vLAPIC always exists
To: Ross Lagerwall <ross.lagerwall@citrix.com>, xen-devel@lists.xenproject.org
References: <20261210091428.1754368-1-ross.lagerwall@citrix.com>
 <20261210091428.1754368-2-ross.lagerwall@citrix.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <20261210091428.1754368-2-ross.lagerwall@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P123CA0290.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:196::7) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|PH0PR03MB6654:EE_
X-MS-Office365-Filtering-Correlation-Id: e54dc544-afbf-40fd-6f2d-08df56a6c6ae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|18002099003|22082099003|261021123027099003|261102123227099003|261021135927099003|261026140227099003|261021121427099003|261028144727099003|261026121527099003|261022105027099003|261022075727099003|10067099003|56012099006|4143699003|11063799006|6133799003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	y/NGOa+ZpNkD0RLgZRVH75z74YRXYp5sKxC17I9gOTSUlShsvywur4VlELqTiClvgJKG6IHH+JtOUMEakhsb+4liolAgV2hdq3HSbvlOvY/EcfRiKGTG+f5WouNyuOz7Izr8Bh+3MaGQP9/dfY4fVQoDSIaRmPfomqrpqmKeJomWJxCoFYzQOTv7+NcHrQM3Edw34SPfZ29NPzI4bbjj0gdMwjYbRrgCQrT8xHr6uw0p+5kEVhPkz7X30gTtcWgI+KGMfZDaSdVNVE7g/T1zhRD7/eQJ95FN+ZuewZAS66Ry17cdRp2s0QwzyNO7Eis7s6Ly7o0sXPo2tfL+AY8KqlatNE4SyxaICavhLYwLQM+oKr7g/PRGmN1mkb+KqSBm7+YLbMkswM1HxuZIp0hpFrwP0h1bQI4lrmiN55JwJF1JieikjcHCFjhzHpTqzahfCx6W280shRYP+5yy5F9N2teUxkVbyAMMnkm8+eI9zbHQKGNvwR1KaJQ4h8DDeQ5MMiMMSJyzwGxyV39UcIp8RhXlDYOQ17ex2fMA1MR7Uaf4ubDDA/cg37HsAyS6oU3c1xpNSaV+juxvKX4Az99ZwjdFkQJ/ojeWoeMZsQn0pp21nSTYY3Y6loHmS+GzLPekd21/s73H5IRT7zS4rb8unb7TrnkpBZfeQ91R/UOtLdQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(18002099003)(22082099003)(261021123027099003)(261102123227099003)(261021135927099003)(261026140227099003)(261021121427099003)(261028144727099003)(261026121527099003)(261022105027099003)(261022075727099003)(10067099003)(56012099006)(4143699003)(11063799006)(6133799003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WWVTT2htRVFzVlJpRkNDdzBGWFZOT1BieWRLUVc3bWRSOWVlMU9hZlhMVXFz?=
 =?utf-8?B?SWhNQ0k3RGdYMEs4TUJGT2QxaEYraEcraktmelhjeEE4ZlduOHByQ0RJN0xs?=
 =?utf-8?B?d3dEL0FZMS9RNmo1NHVzdzZFbTJxTlpDWit6WDZXQk1kWkhLOTBaTEpPV3hM?=
 =?utf-8?B?M1RzNVVjYk9leWlRaENmd2x5a1had2h0Z2NwWENQMXFRMUpSV0UrdW16VEZF?=
 =?utf-8?B?Y1J3QzZXcjExR2o5WjMzRWhUYmszRWd3bUhNVThxUzA4ZE01R3J1Vm8va2pF?=
 =?utf-8?B?RlJFOEoyeVFSMHkyTFFpbDUxbGs3c2NXbS9yQ0sxN3hyTlVIaFRuWXdMOW1y?=
 =?utf-8?B?WUJvaERPMkNiRDMzVGFYOTNVTS9LaEVDS2xOV3RWWUR1MXp3S0hLVkhhbWVk?=
 =?utf-8?B?U0FwZVhocGtqbURxTWtLNWlUR0x2a3V0ejZVVDgzYlhFUC9BalVLS0JDd1ZP?=
 =?utf-8?B?KzIvVFpvdmlsZkNTeXIzRUNONVZEbGlxSzRDWXpzcXdHOS83QnloMWpiSmlX?=
 =?utf-8?B?UDJtWEFNUERWdXFpSXhwSEk0aDh1Q0Mrc3pOZnc4YXpmT1NqbnE3aHZiUlc4?=
 =?utf-8?B?TlNLQWgyMmhockhZNjdlZzNGUm5GZmZmZFJOUEYxUnJGanlURSt4M0ZCOVJm?=
 =?utf-8?B?SFRjQmlXbGc3Sjc4UWI3SC9KcWJnRXlnbnZOMmlmdnJQSEtsdXJWRHR6UzNB?=
 =?utf-8?B?a0Z6aDFTOEN1dHEydWJYcTlSR1dHdEhJR2Vtb3NBRk5hY1VybVhNU3pnSkpx?=
 =?utf-8?B?THBCVlcyODJLT05oNm4rdkVNaDVoaDd6ZEs1WWs5S1ZJbnpvVjRJZVJreklL?=
 =?utf-8?B?eVZPNzF6UzIvR2h3OHR6ZzBmaFZSQmZKRXJwdWNYK2xlclkycGRwMXJBVkxw?=
 =?utf-8?B?enRsKzEzamxBVWpoUnJnTzR3d283L202dHk2c3RKYmxJa2JCUXE3eEhRVzJK?=
 =?utf-8?B?YklLbGExK3UyaUFaSlFrWnNRWGlPbmVvQTBYLzZ4UllCUjVMY0xiaHJYM2Jw?=
 =?utf-8?B?NzNuUDUzbmgxQldTWFZoTlk1c2Jncy9kaE9RWjZLbWdsQzV1TUlYeTE5bXFh?=
 =?utf-8?B?bS9LTnZjUGl6NWhJaDFacmRaOUtYZGxRMlRLdm1iMk5GNGMzaFlHMUlXYnFG?=
 =?utf-8?B?UThpVjVSVXhpTldQNE0rVjZCR3FKZUtnVTh3bFkvVFNvWkNBbVo1QzI5Y1R1?=
 =?utf-8?B?ejdTeWdxbG5hZTUzMUhoRm5yL1pLZmcxMjNWL0k5Zm9MdlZ2dWZ2eVhzbDBk?=
 =?utf-8?B?WkQ3RWlCV1ZkTmlEZmFvS1lCOXN4ejFkMHVrQ3lsTVVtb2c0a3YwQjFPWU1o?=
 =?utf-8?B?UXFqR1NwNjMzMTI5VE83eEFwWTZrajgzMzJhV1pOa1l2QjhVQmRVbFQrWW9Z?=
 =?utf-8?B?bkZ3V3M0SlA5WE9PUU95UGt6a0hka3lOT08yU2szL0w1LzA4NlAxMDdPMWJu?=
 =?utf-8?B?elQ5LzhVTExrUHVWMDd0anlPSUJtNW8zUmFjVHd0TjlpYVdoeDRub3FiWldr?=
 =?utf-8?B?WmxIc2txa2hITUMzQVJZWmhQV0N6Yk0wRStiNGU1b2JnSGxna1NuZzdPcUVR?=
 =?utf-8?B?b2diVmlreHFpZ3BDZjBHQjZhd2dhZE9Vb2FpVFIvZ1UrYXVWL0QrZHpxeERI?=
 =?utf-8?B?Zi95elVCdWV1RVJ2QktEU01TR0pnTTUvQkJuYWxZNkdsa0xMTFdJRGhCS1Rh?=
 =?utf-8?B?azdJRkg2a1BlQlRWK3R6QzdLUnpTWVNiUjkxM2c5ZzVtTUtibVNKYWg1WVFI?=
 =?utf-8?B?WUdpeDdFclEzTVppOGM0Q0ZpZGhXd09wck5qbjV2d2xLUFdVTEFGNm13S0Q0?=
 =?utf-8?B?bitMQ0xrYWlWek1vQmo3U0FaSnAzNDgwMWZVb2x2QXJWRGhiZmQ1SXFKRDlV?=
 =?utf-8?B?bW5pNVdxQ0ZUN0wxaXl5YXhHczNCSHh0ckpreWxodm05c3VFVVNtYk0wa3Zj?=
 =?utf-8?B?WCtjMTFIeEI5RWFkV01tRGQ4bnQ1alp0S1prczNUSm51Q2t2MXc5RFY4VGhF?=
 =?utf-8?B?MU5qMDFqZ2xQUVo1QU14YklzZEQxTGRzZ0ZTa2NEV2loS1ZNSUhoekorMHZr?=
 =?utf-8?B?c3dNV2N3ckZyUFJsbkNkeTcvL1pyeGZxdW9wUGdTalBpME9lV1Z2d2QyaHRY?=
 =?utf-8?B?bGZWM1JyeUdJbG5qSjA2OVY5aGVXODNYZmY3QnNrWjRXVDl5VlpSOVBxclAw?=
 =?utf-8?B?cnVWQTVYWTh4T0VaQ0FqNUpBMC9tb1I5RlVScE5yZFVQRHNBUUhrRGJackdT?=
 =?utf-8?B?eVF3V3RiQWlFYm53LzBtVllJWkpoUGJKc0E2eGtqczFXLzRETkFsU3h5ZU8x?=
 =?utf-8?B?Tko1Y3BlVXdsSVc2ME1hdzVjNXpKVUFkdkZqVG4vNU5RanluZmFOcFNidkFQ?=
 =?utf-8?Q?zV6CrLsvYBmZ8Lfg=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e54dc544-afbf-40fd-6f2d-08df56a6c6ae
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:17:20.8542
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mR+QEinPIdPUJnd2Y3sSa0whyWjAaWaSo7kqAY9pFmLWGW71ZHeICQ2800AAY6JfpmcJhb2rHzJqNNbp/AL0hIlgA3eGZJLLHcuSIbQblis=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB6654
X-purgate-ID: tlsNG-c1860d/1796897851-CD54C87B-25A14CE0/0/0
X-purgate-type: clean
X-purgate-size: 1887
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 9:14 am, Ross Lagerwall wrote:
> HVM domains always have an APIC so the register page is always
> allocated. Remove the misleading code indicating that the APIC may not
> be enabled and replace it with an assert.
>
> Signed-off-by: Ross Lagerwall <ross.lagerwall@citrix.com>

There is more history here than perhaps you realise.

The original PVH lumped vLAPIC together with all other emulation as "not
wanted".  This is why there's a control for it in the emulation flags.

Then XSA-256 happened.  This was a CR8 bug, whereby skipping the vLAPIC
setup causes us to not intercept CR8 at all, and guests wrote the real
CR8 register.  The fix was to disallow creating PVH VMs without vLAPIC
emulation enabled.

To do nested virt correctly, we will have to fix all of these bugs,
after which it would in principle be safe to permit this configuration
once again.

As I argued at the time, the LAPIC is different to all other "devices"
because it's an integrated part of the core.  CR8 really is a forcing of
the architecture to have an interrupt controller, even if it is
expressed in abstract terms, and there is only one; the LAPIC.  Since
that time, even more hardware acceleration has appeared which depends on
having the vLAPIC configured properly.

Up until now, the only thing blocking the vulnerable configuration is
emulation_flags_ok() in arch_domain_create().  If we're going to
formally kill this configuration, then I think we want an explicit check
in arch_sanitise_domain_config(), and probably drop has_vlapic() entirely.

Personally, I think running an HVM/PVH domain without a vLAPIC was a
fundamental mistake and should never have been allowed in the first
place in the PVH design (I use the term extremely loosely).  I'll be
very glad to see yet another early PVH mistake be purged from the codebase.

~Andrew

