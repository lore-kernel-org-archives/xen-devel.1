Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F84606A330
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 03:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=PtqsJosD
Received: from list by lists.xenproject.org with outflank-mailman.1513647.1705185 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZKMt-00049T-Q6; Fri, 04 Dec 2026 03:53:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1513647.1705185; Fri, 04 Dec 2026 03:53:55 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZKMt-00049M-NT; Fri, 04 Dec 2026 03:53:55 +0000
Received: by outflank-mailman (input) for mailman id 1513647;
 Fri, 04 Dec 2026 03:53:54 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xZKMr-00049G-9S
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 03:53:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZKMq-00FzmX-Hi
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 04:53:52 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b12392f-bab6-0a2a0a5309dd-0a2a4508a01c-24
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 04:53:52 +0100
Received: from [40.107.74.91]
 (helo=OS0P286CU010.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b12394d-f659-0a2a45080019-286b4a5b7d1c-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 04:53:51 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS7P286MB3771.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:238::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 03:53:46 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 03:53:45 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=valinux.co.jp header.i="@valinux.co.jp" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:x-ms-exchange-senderadcheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xtBDMlfygyAyRvXNonqjX0TBZw9rhR+mFnUtxK3X9qEG75aXAxW9QeifMWWI3OB0hOXHgZ+9gJAsuvAd5PRDz2B5nKFF7cJ1vxMPJ0RVBdVlODMthD0F4LYd/4gABBSNBryQygdC3fqgB/6zlY12qDsDP9VmyDojGF8/gyOB+lD+k3kNtY1qzIFlu488FZdVruwk+rJ4poC9kKXsHj7N16nt1/asWr7IWGsdsn+5hi4yF8q+R8jCLsdfh70bKr4I6ar1xO5jcDFGCkoEiB3gQWKzyPWFTam95LfXSfamNVOgd+3RRRPicsbStK+FQ2CRNaEztx1yaduph0p2EvWQhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7NgXfK+fP8EYJ8FthGLVopBcIYeLIEn5NsRuf0b8vTk=;
 b=SIw7lHCi+nS9BrLBPg5nknFBVV51ALHhhyDVn11QQ4roaCA7wkvHcvEin+jqoJolR8YFU7T4iPGe/VIoXGzqub/PBsjLBv7BDd9UciKSTJnrLpaTRwl3fdDoqRPkPsAnwJ2+uamsMuJQbn+7UTMQ3IX6ntFt3J614f1alv7aIVBAM/Ax//TCwqSEmqodJ1vqfCVCJJwbqKl5KLAxGHkSdu+DcAkkkT+G+NDAN1atcWEz3cBgrQjkaoTkAgh+xmz9gCfI9u282vgm8hNcWbw4uQ0AIXWADjWEG0SbeMR2vPBFHEggxp1WrJHPdGuKKE7AGCuHpj2l2aA54LhzxfdmJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7NgXfK+fP8EYJ8FthGLVopBcIYeLIEn5NsRuf0b8vTk=;
 b=PtqsJosDYGG4ppCMmrJVe7X0w5AGXTzvhiBrxJmfuDZrE8/z96Dd/Q693TE1kjfcwhICRpE72d0a71PX5tAoO/I9rMxleg+YBrdbeNME6VoXG+RkLZvGSlgaODU0vwftDPxco5wsSAZ2VknnxMUkxx0kNPCpUvqYDXBx9iQl9Dc=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: "Orzel, Michal" <michal.orzel@amd.com>, "xen-devel@lists.xenproject.org"
	<xen-devel@lists.xenproject.org>
CC: "jbeulich@suse.com" <jbeulich@suse.com>, Stefano Stabellini
	<sstabellini@kernel.org>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, =?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?=
	<roger@xenproject.org>
Subject: RE: [PATCH v14 1/4] xen/device-tree: Add Device Tree based CPU
 topology support
Thread-Topic: [PATCH v14 1/4] xen/device-tree: Add Device Tree based CPU
 topology support
Thread-Index: AQHdgi850dIuVcPBQ0evEBLmEyy227dLOF8AgAEIyaA=
Date: Fri, 4 Dec 2026 03:53:45 +0000
Message-ID:
 <OS9P286MB722269F0C5570441896A3A7A824A2@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261202073135.160416-1-taka@valinux.co.jp>
 <20261202073135.160416-2-taka@valinux.co.jp>
 <8bcaf58e-28ec-4262-b3eb-5c8c351efa31@amd.com>
In-Reply-To: <8bcaf58e-28ec-4262-b3eb-5c8c351efa31@amd.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|OS7P286MB3771:EE_
x-ms-office365-filtering-correlation-id: 35e889b6-512c-4c5d-cd5d-08df51ba3243
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|4143699003|261009223027099003|18002099003|22082099003|56012099006|10067099003|38070700021;
x-microsoft-antispam-message-info:
 dhzHWO5ktAzNqs0JFlOlSu0NHimWt04W+lOh7vN8xSy/n0QIumgQmmRRE7fNWG4DVTYfonQtg+bDWy9NS/9KUC8bwT6Vtkk3r4iwkV3FLZ7Ps08SJW8DGzbNq6nEae+XEYyXO+Ti8lixeSlNbzHROXYiV0+00PTZvOWdrvWPlr+L2p6lO0CwdMTGL3b0cr/pH8UykqFmHljWXp11jDlDNaHmxwZe+MH/L96gt4mfkyD1O4qVUCfpT1kVj1Xb0gQIEAox2NwIMlinBJh0D4uLrC2GZu/xIslfHqtXrc1UkqVetLnsadLnOwNDDBGGQXGm/yhbvgsBBNaYFVPZSwwXg2x4lH972FPfleHol+ZT6Frf5tWCpyq8fPg/NXx+Ykw3PUvrbON9iMTFIU5VQmB17+5qYxccByQYlLFZ0SalnHRP69tKRKQHwveICdVoWAp4M4L+wiKb8pmq8JxBSEyDPnmuYw/C6Fpk9x2YG6IV4cxzFIcG8RkOTlbZFQGXRhvU7kDzVcdx3ZCTSEgN9W2wHVQQm2Hi3yhtLRQ8aXP0r65PuNdHgca+EecClOxbPweKzrR/NzhvB+gBm91R+KYXUttZaJCOrYRhONPwVJm8DUnFRLVFw82vDjGCj/0WmtDPPHDyx61W6Sq2SlGJ8wD+wVKlc62DdcgfjVFVJOqlMDNr+7+31mZ+XDzbUM3Zu6dGJT4DKInfjgpga1CWfqQ9UUYqMolr7p49FZlYJRrHuPQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(4143699003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?Y3JFT2NSeEJ5TlgzcnFIcFBFNVJOQXJmT01ubXVJTnV6dnJpQ094THYyTWJx?=
 =?utf-8?B?emVtVWVrQnNMdXpCOHo5Ynl0c3dUMGZXNDhueXpNdlpXMTFwRGZjeVNTSXFD?=
 =?utf-8?B?aHpzUy94RU9yVndyTE5rYlV0OCtXQ3grNlRoY2hjc1NKamxSVVlGSGpocUNB?=
 =?utf-8?B?ZS9hWU03ZWhPcXFhWko2K2x2LzkzZlIrSllRRUx2Z2diTzB3Mm5GY1V3ZENp?=
 =?utf-8?B?N09EUnBha1JCbGlYbm9VYWYzTDV5citGN2U3VWVteTdpZ29hLysrOE1XTnRS?=
 =?utf-8?B?eWhHSDgzRVI0UEw2dGtmSWc0TVlqU2tSenowRnVvaW96c1lvUGQ5MUFhVU1C?=
 =?utf-8?B?TytDZXltYm5WcngybWVaWEM4QUZ4UmJrWDBKN0g0YzZlRnBqYnpqckQyOUQ1?=
 =?utf-8?B?bXFMUDIxY1hHNVRrL2EyNjFMVVBqUXhqK0F2d01kUGpEOEtzc25yNURjclcx?=
 =?utf-8?B?TGkzc3pWZnB3SlMyMEprUDlmYzQzVmNjSW1menBYMlpWemt2Qm13QU5LRFNG?=
 =?utf-8?B?bHJKbDNYNDdHUlBWWnA3bXk3b3Q2UzVHeFk1bVUyaXNoVlozUWFoQlJrMU5N?=
 =?utf-8?B?WmRYOXdvbWxiaDlTaUxydGJQTmw5SlBJMDJsY213U2pZb3E5eEVlM0Z5Vmkz?=
 =?utf-8?B?a0swazVkN2E1N3FDRjcweGd6SXR3dzNNU3JjQnAwV1haclNTeGVlaTlDTzhj?=
 =?utf-8?B?M0Z2WHFzb3l1MThlbDIvdGVSbW1nNmFuSVg4QWw5TWZiWHZkd21TZ0EzemJu?=
 =?utf-8?B?UjV1VkhYQzNQS3ROWkxZelBURUJoc1cyUmxqZENGWXVMY28vSEJ0NmZuSDk1?=
 =?utf-8?B?b0Z0TVFpNlJGTTJYMFhKdUF0aTlJdHhJMHh4YVpMOUJrYk4wcVRCV2dMa0tv?=
 =?utf-8?B?Rm82QU9PcSs5Ly9zOTg5ZHJGaTZzN3JSZ3VUS2lIMktmeTdlejVjMDU5YytQ?=
 =?utf-8?B?ejlXb1RUK1JYRlZEa2pFSjhmUVpvZlBMNlJuTUNjeGJpcUdLdStFUUtIVDVI?=
 =?utf-8?B?OWJEcUVMRzN0akFmY0ZWbGtiN3lzNE9ha081REVjcjlGWExpcUFaTE1iZTRr?=
 =?utf-8?B?dGIrSWFqZ2lJeVU5QTk2aUFGc3lUMURiME8vK0l3cVkvSUYvMGhoNklSVjZn?=
 =?utf-8?B?czRHOGFvZE1UaHIwVWVwRS91eGx5VnN6UnlFT2tyTkdwN1NaYmpsQkxPYk9K?=
 =?utf-8?B?YjMvUm90OVNrS2RLZXBFSmxTcUoxRTVtcnQ2aEw3VkFKdWd4RjY0QnVBNGVD?=
 =?utf-8?B?NFNjWG9wTHR5b1pUdFpVQzBRQlkxUTE3L1Q1L2MvUnlpNlBya0RQMUp0Q3dE?=
 =?utf-8?B?ZEJKazQ4a2FrVmQ5dWJEQ0VrS0sxbi9EYi9leG5EVHlwUElzRFJnSjVab0xt?=
 =?utf-8?B?ZWE4bEhiZ0VpNER3TlUzdnNRSURwUXgxY3FQRnhFeXlXYkpXZTRpRXRsQ254?=
 =?utf-8?B?cC8wWFFoK2l1bU43MXVnYkgyWnM2bWNHd3VlK0o5N2gycmJhS0JjQko4SUVw?=
 =?utf-8?B?SVNmNjNUUXVTdFZWUTEyU2lwcDd2Q1hMMkNsL2NEVkhVOUU4NXRvU1Q0Q0dL?=
 =?utf-8?B?OSt3enVKc1QrSGIvc3JDeVZYdUhsMGVUY2hLQkp1b3ZSSmFMdTd4cDBwZ1A1?=
 =?utf-8?B?M2ZVdVg3amJwa2ljbU80MkFLM2lKZ1ozaG1GcVVTUlNxUWtqbitIcFJ1dDhF?=
 =?utf-8?B?VmhmcUVWUFdHbkZrTENKYmpNTnRmbHpudVNBS3NZN0x6VXNiekprQnVZcFFU?=
 =?utf-8?B?c0tEbFM4WE9sZXpFK0VNVjIzN1J0MnNnTHVKYldRRWZtYVNNNkszQ3ZLRXdj?=
 =?utf-8?B?QytWcmJmWDZseWQ2dnJCSDB5NksyakdTNWJ2dVU3MndhenB4bCtLWm8wcXZs?=
 =?utf-8?B?ZXFIYnRlZnhMZStLakZqNHE2cGZKVVNJKzZRV0szdmxYOWpFMTZYakN6MHhz?=
 =?utf-8?B?cGRjZ3ZuYVA4NXRxQWhwRnFSWW9vV3Yzd3FnYW41bHI2QzhtWVd5Si9XQndL?=
 =?utf-8?B?M0pMNTg4ZTE4Ym12S2ZvaU1DYjB1TFlNNWIrSTdqN01GN3FkUTlHSXVIRFBu?=
 =?utf-8?B?NmsxbXdqMVd6aTc0MnMrbUNxYzlDcmJIUHlhYnROVyt0bmtoN1lpL1VWQWNi?=
 =?utf-8?B?N0hHZFlqbEVQT3Z0S21PSzVoZW1PWmZIeE14OU1vS256NlVQQXBMUTJiOWFh?=
 =?utf-8?B?TGJmV1JHOGp0QnhXb1FJcW5uRDhwNlFrVXRESytaKzk0OTFhMC8zMTFPQ2Ez?=
 =?utf-8?B?RWRaZzZjMFJmM3RjNlpwRkNwTDFIaVowWlF0bGZxU2hvSmYvZWZVd1dtelRG?=
 =?utf-8?Q?AkzxK8X5Wxqdd1Sgae?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 35e889b6-512c-4c5d-cd5d-08df51ba3243
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 03:53:45.8593
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7jK8odLSMf2DtlTDqSmwfnnB6ZX/3OYbM/qXjb2oPRCSNNR6zpwH/9josl/6XlmXLsmL1eL4Buu6+LtAYZByXg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7P286MB3771
X-purgate-ID: tlsNG-c1860d/1796356432-D715E87B-7CA068FA/0/0
X-purgate-type: clean
X-purgate-size: 1084
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWljaGFsLA0KDQo+ID4gK3N0YXRpYyBpbnQgX19pbml0IHBhcnNlX2R0X3RvcG9sb2d5KHZv
aWQpDQo+ID4gK3sNCj4gPiArICAgIGNvbnN0IHN0cnVjdCBkdF9kZXZpY2Vfbm9kZSAqY3B1czsN
Cj4gPiArICAgIGNvbnN0IHN0cnVjdCBkdF9kZXZpY2Vfbm9kZSAqbWFwOw0KPiA+ICsNCj4gPiAr
ICAgIGNwdXMgPSBkdF9maW5kX25vZGVfYnlfcGF0aCgiL2NwdXMiKTsNCj4gPiArICAgIGlmICgg
IWNwdXMgKQ0KPiA+ICsgICAgICAgIHJldHVybiAtRU5PRU5UOw0KPiA+ICsNCj4gPiArICAgIG1h
cCA9IGR0X2ZpbmRfY2hpbGRfbm9kZV9ieV9uYW1lKGNwdXMsICJjcHUtbWFwIik7DQo+ID4gKyAg
ICBpZiAoICFtYXAgKQ0KPiA+ICsgICAgICAgIHJldHVybiAtRU5PRU5UOw0KPiA+ICsNCj4gPiAr
ICAgIHJldHVybiBwYXJzZV9wYWNrYWdlKG1hcCk7DQo+ID4gK30NCj4gPiArDQo+ID4gKzw8PDw8
PDwgSEVBRA0KPiA+ICs9PT09PT09DQo+IExlZnRvdmVyIGNvbmZsaWN0IG1hcmtlcnMgZnJvbSBh
IHJlYmFzZS4gDQoNCk9vcHMsIG15IGZhdWx0LiBJIHdpbGwgZml4IGl0Lg0KDQo+IEFsc28sIHNl
dHVwX2NwdV90b3BvbG9neV9pZHMoKQ0KPiBiZWxvbmdzIHRvIHBhdGNoIDIuIFlvdSBuZWVkIHRv
IHJlc3BpbiB0aGUgc2VyaWVzIGJ1dCB3aXRoIHRoaXMgbW92ZWQgdG8gcGF0Y2ggMjoNCg0KT2th
eS4NCg0KPiBSZXZpZXdlZC1ieTogTWljaGFsIE9yemVsIDxtaWNoYWwub3J6ZWxAYW1kLmNvbT4N
Cj4gDQo+IH5NaWNoYWwNCg0KVGhhbmsgeW91LA0KSGlyb2thenUgVGFrYWhhc2hpLg0K

