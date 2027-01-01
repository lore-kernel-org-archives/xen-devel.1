Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69E41606A31F
	for <xen-devel@archiver.kernel.org>; Fri,  1 Jan 2027 00:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=ClIjJL+f
Received: from list by lists.xenproject.org with outflank-mailman.1553959.1725021 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjQRE-00019r-5K; Fri, 01 Jan 2027 00:24:08 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553959.1725021; Fri, 01 Jan 2027 00:24:08 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjQRD-00019g-Ut; Fri, 01 Jan 2027 00:24:07 +0000
Received: by outflank-mailman (input) for mailman id 1553959;
 Fri, 01 Jan 2027 00:24:06 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xjQRB-00019a-Jl
 for xen-devel@lists.xenproject.org; Fri, 01 Jan 2027 00:24:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjQRA-0032A7-PG
 for xen-devel@lists.xenproject.org; Fri, 01 Jan 2027 01:24:04 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b36f1f7-e002-0a2a0a5209dd-0a2a4508cb76-28
 for <xen-devel@lists.xenproject.org>; Fri, 01 Jan 2027 01:24:03 +0100
Received: from [40.107.74.112]
 (helo=OS0P286CU010.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b36f220-f659-0a2a45080019-286b4a70a1e2-3
 for <xen-devel@lists.xenproject.org>; Fri, 01 Jan 2027 01:24:02 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TY4P286MB6543.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:33d::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.10; Fri, 1 Jan
 2027 00:23:58 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0779.010; Fri, 1 Jan 2027
 00:23:57 +0000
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
 b=C/g8FPAmit3PK5OLb2tLZ9CdIH5lViKRsAVpviF9U6322Niw/so99Q859t1ebFQkfB0/Ai6CAfrQrKQGG9likLlHPMlWvDMEXFrbd8dxeNjUFHvVAWUgY4prMEVKe0/ijyI/h3sEjfrIfQPghh0fox20zfcgar8UZ8Sd0TtAh+NdpyRQQBm9bH+OCA58+xY3Z0JvQkKlpuOMt2W7wresG6Hj9g1tAW3hBROo/Ha4hgU3kk6TgmYtrbgFJXDNi4YbfLe7sBCJX7sJW1c3lrNjSrL4RHVqcX1pq7S+6sNcjqk1mpoNqvlKrsCY5/PxOdQq1ZWg5i6EYyn/fHW4VFxk3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eJEnQ9knRegEl8tdLMt6BFuE7HBWTOnHqDIsDVckNeo=;
 b=fbud8KjBQXzYjjAVsVrnc/dNDsp7aHnBk6SibNiCS8eCwf1ydKzfpj+8V9aDRsXagurqbcDeXYLvq8FVTBwOp3WuwJf3AFZ3e9sQnIQr2rmV/EkN4ObtzPeWRWsWWyr/9jkaLlz16LCmtXjae07CnkYiU/HHem0gcBo22c9JHoEB1B6zk4GWuZbm0ta/aKjumJ5bbH+6vN6MlMoJ2zW8BPDehU5F/yqcGbRnkg1z4yfCYyb0Ws+rPUuXNZsCBlF7jEC0d5Tp/lzRNOGCVseescealJkQqphbqPxNgm2J1o0j0pKPtwhhnldyC1zrhZoSWjzr/sflnWRmyzEN1Rl26g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eJEnQ9knRegEl8tdLMt6BFuE7HBWTOnHqDIsDVckNeo=;
 b=ClIjJL+fE53P91jg6f+HO0y6Baq0ihTFLqLO7HIll/FZ/MLXmqp/um26tugaVZjPP50wUQ/snW0l51KdThcaTPfli451td8XvbRBmH6A4wE97105mP6zDsRUu9QviPOf06pO8hyDEQl/FRHRUd46Y/Lvu7dmpS6/G08uwj770Vg=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: Jan Beulich <jbeulich@aol.com>
CC: "michal.orzel@amd.com" <michal.orzel@amd.com>, Stefano Stabellini
	<sstabellini@kernel.org>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, =?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?=
	<roger.pau@amd.com>, "xen-devel@lists.xenproject.org"
	<xen-devel@lists.xenproject.org>
Subject: RE: [PATCH v4 10/30] xen/arm: acpi: Initial framework for ACPI NUMA
 support
Thread-Topic: [PATCH v4 10/30] xen/arm: acpi: Initial framework for ACPI NUMA
 support
Thread-Index:
 AQHdkT15CRb7nXQkaEiA5rse1EuNdLdq3SKAgAud11CAAExxAIAAV8/AgAAyKYCAAJh/8A==
Date: Fri, 1 Jan 2027 00:23:57 +0000
Message-ID:
 <OS9P286MB722240BBE4E27F8E1AA56EB2822EA@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-11-taka@valinux.co.jp>
 <83a433a1-eaa5-4d51-8690-218c92a27fb6@aol.com>
 <OS9P286MB722250889217E42FE0E4D544822FA@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
 <cb4a4755-5539-492e-875b-d78723b6c5e3@aol.com>
 <OS9P286MB72228B16C6BF7E046A564022822FA@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
 <f175ca70-336d-40da-9d93-70318893b82d@aol.com>
In-Reply-To: <f175ca70-336d-40da-9d93-70318893b82d@aol.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|TY4P286MB6543:EE_
x-ms-office365-filtering-correlation-id: b760d070-9fbc-4baa-7088-08df679d86c7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|261223233116899003|18002099003|22082099003|38070700021|10067099003|261026140227099003|261022075727099003|261022105027099003|261026121527099003|261028144727099003|4143699003|56012099006;
x-microsoft-antispam-message-info:
 MGYh66u65Mh/Tx8XnJYoS9S9iQzfxoq7IGWeGnCQKtLT2fGURg9qzuhMHX/vZ0wTWIjrySL92uz6xuH1jJWhShfOM3MeJ0Mbq+Z8I7+Itk0eY0OmNGiv0qax34V+LJTMd1wbTiXu2B9WpFiXKJMC527rZFQ5pYcEVX2ha0aofB8jvcGWAfOLSgzzzpHPxjgNmJLf42lWh22t5lpU6qM6XUG+Klm1AuYOwRPOVCArCgiRocC/olkK0lrPYYMch9dprItD1oTHugIWDO2wszNBjbQ7S2YJd7DLB4sTzebMjZ3IrgID10NOwZSUrPWlSRY2hefS48A23ZUI+xd8VZgzUtk2Anzrj9kM0XJ/A9T2fu6nKzt7IuM0WIdI3HzP6qOTjHltY6VeOEuk0lXVEz5F9elbU0WEp/7w1s5tzPWc1ExMBe4FQXfpydLbu3vi9vBDRa5VPNMalxsdpTMHR8YyWA/auolBw4vZvu1IA5HJq5xfn5fxsyurnhK5cd2cdiAVQyhfWLLbCp2eRPRb73U4eZWkvMRaw6sZlPuczlN8V4u4LshwTzAoUCHkSi/UuC4lLL48OyPaw6E7mis87YMMZt8WqUgpEVgOmpWoA9vR5sjreKXzHJe6IoGvq6Qc7rD4et5FE2Sgwbv+87LmUPraC8gbsIvqy+lqHYnOHNNsiNmK9IQbf1b0LH8vZQum+YUfgNfA0VEGofYXfdXdONE+Ef+AarT02g0SY5vrk8rv0mU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(261223233116899003)(18002099003)(22082099003)(38070700021)(10067099003)(261026140227099003)(261022075727099003)(261022105027099003)(261026121527099003)(261028144727099003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?TlBmMjNaV0NGaWZLd3IwcExVNC83cXZud3l4ZkVwNGJjNnhPUU8yNm9nNWdP?=
 =?utf-8?B?Y1RkUEUyZWgvV3RPVkhhNjF2QUovOFp3YlFOaTJVZGhOMkxFTmhhTnJ3Y1V1?=
 =?utf-8?B?WXQrMmNBYWw4bjkxN1IwMFFDVnpJWnkrSDd1dFdXTjk2dDRPNE1rUHZoN2Jl?=
 =?utf-8?B?L2FHN1FaSmR5T2o1ZndaT3B0S0h2VEExNVpXZzFoVHJhQWZwNVJCTWswUEZy?=
 =?utf-8?B?MzIzOHdYMDdpaFFXaVJldjU0V0xaVUJtcTFCZGtUZHk2SzhkOG9RUlo3N2tq?=
 =?utf-8?B?LzhZQy9BNHQ4RFBya0hmcXMyTG1OZ29yWFpncFJDeU4vaFdmUHAraU5jckZo?=
 =?utf-8?B?T2JETldHWmhZbkVEQmFHODNQNEJhd1cwWEM3SlhycmVxY1ZLNmtlVjFvVkdp?=
 =?utf-8?B?S1RZVnI4anBONTYyNHREYVdHUlJQUUQ4QlVRamJGQ0Q2Sm1jeWFTVjJtb1hE?=
 =?utf-8?B?c3lxa2V5aC9ZUnJMNnFrL0NsU3dzZjdqdG5jVlpibUsxZ3AwbTN3eGJxbmNY?=
 =?utf-8?B?ZWZLbi84eWllUnV6ZkRhQnJ5TDJ1UXpVOUszTWlPWlBmSFdSMWEzRmVKcDVJ?=
 =?utf-8?B?ck1NTXFhRk9Fc0l3SXdQMnA3NUtZZ3d5cVpiS0JDTTl4TWVGbHBmcEpmREI1?=
 =?utf-8?B?RUc1Z3ZvT2NKUFh3U0M1TGZBTlgremhiNW1MOUlKZUpkQWx0SnBZajhaZ2xD?=
 =?utf-8?B?eThqck5Id0dyZGZpMWoycmtMVTJqMHNUaExoaEhZNmFYaWFWTjdteHlVbEx3?=
 =?utf-8?B?dlF3R25iSElGeTN0RDdUa09DUWhwdGlIRUJIY2o2U0JMb3F2WG11TnNrWkFQ?=
 =?utf-8?B?TTRXRmdJNkUrS1N6ZjJkcjVCamFQZlVoNHRvS3VrWE81YitndTA3WkZncTQ4?=
 =?utf-8?B?aXhJNFB4ZnNzTzdhUUhOWU04OGFyZmxtdElLSDZZbU9oNWRqb1lwQzNCajQ5?=
 =?utf-8?B?RFR3WnFmODdRa29uakp5VWxkOG5tSnhkS1VtNmFINEgxQzhlMXU0T2ZBR3Ra?=
 =?utf-8?B?WmcrVi9scHd6MDg1S0tUWjhFOUV2SEVBSk5tTXUxTUhQb25jWEJQN1EwaWNS?=
 =?utf-8?B?YnMrdWZtNzdTZ0NFZEVpd1lDMkxHUDVPME5GWlIyNVBHVzNHMEVJSnZZM1Rt?=
 =?utf-8?B?N1BSWGlrcEtYVEswc1FjSXgrMDFjMnlQMFhOL015R0owUnN2WGpIUVN4bHln?=
 =?utf-8?B?a3FvQy8zTWR0MnFhcFdDR1ovQTRpYWlya2dqMlV5dlVDdUdpNDB1RUFnTm9R?=
 =?utf-8?B?bmZnTG5SQzVJRTR5THE2SXRxN2JNZHNCcUhrcWtCbjQyNURjdDI0TExZMEJU?=
 =?utf-8?B?NTJNNjY0ZldaVmdabDd2K2JqOXBqdjRGY3kvd01hQjBYT1VSRUtvQmZXNjlY?=
 =?utf-8?B?Q1dTb1NGdStEQjBwNlJZTHlDUmJIaDA0TVlIZEFSTFdQZ2poNVBTSCtqMUNK?=
 =?utf-8?B?Mm9yaEJHTlJPK1ZkbUkrbzBQTVRzRWZMcWtMaVpYTWRuTFZ6WDhNVGhiUmpa?=
 =?utf-8?B?dlN5aDFpQXA2UThJa0RyZzVkdVJLWWFWek1paUpYalJnQzBZUEdCZVBkSXdS?=
 =?utf-8?B?bHZCbWtoNUZyUmVjWTlja0hWUzh1Q2pIUHN1L1VTN3Vyc1luNlRad1NRcU9w?=
 =?utf-8?B?UmdDck5uUVJNVTFIbTFlZlBwcW0xV044REpyYXovUEhUK2xhT0pka0k4QXJE?=
 =?utf-8?B?bDk5M3hqNE4zMG9BN29aWENBMXhPZDlFZitNdFZjQ0tSSjdoNHZoSTVVL1Q3?=
 =?utf-8?B?Q0JMTG9lM0VzTW4wL3l3TytEVFU1YzBVb2tEN3hNS0JSNSs5N1l4eHdlYjNS?=
 =?utf-8?B?elNsUldWMWsraVAzSGhDSlVVbmFxc3VzTEZ2WWhKMFh6QlNxK1RhK3l0OFBi?=
 =?utf-8?B?Q2tOYW9PTXhUa295MEtweTBVYzlhNUk5dnZ6UWlKRStRdzFESXN2RjdvaDA2?=
 =?utf-8?B?TWRNd3dTdHo3aXpOOUNpWXArcTRBdnYxTVdkT0I0eVFhcy93NkhzMGwyVmNo?=
 =?utf-8?B?d3pha1NWdEl2TTkrM3RCZTllRE03bjZPUVpMZlBEekZkb1JxckE3MzVUY0NS?=
 =?utf-8?B?cmxGdGVUTkN0L2FiTE03Ym9JSVlyRHhoTWN5eVdLOTNrZzJweXZ3S0djY05D?=
 =?utf-8?B?LzZ6bmR2dEl4dWgreVNLTW1Zb0V5ZmpqYnVkaTlsVFpnUVBJQjNYbEkxaXhk?=
 =?utf-8?B?N2hNUEg5VElvdlBxc2VuRWFVTk5DNWNFNGxWS3FFQ1pycFVzYkxtWjhQRHl2?=
 =?utf-8?B?bnhiUlR6SVlyOTh6cjV0Q3RSemk0TzVqVWFFQVYzMmd3elJZbmxnbnFjTERD?=
 =?utf-8?Q?bB1nOXHy9D2lB+BDTm?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: b760d070-9fbc-4baa-7088-08df679d86c7
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Jan 2027 00:23:57.8029
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: k34SWDqtH9Odi0yCBi+xM4pp1JZ+kn+IgtcKCn9GVTMQ5/UsTqyZVBadTy1tlJsPJMINH0fwMMU5ySD+//MXbw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4P286MB6543
X-purgate-ID: tlsNG-c1860d/1798763043-DFCD387B-222C8574/0/0
X-purgate-type: clean
X-purgate-size: 1804
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSmFuLA0KDQo+ID4+PiBJIG5vdGljZWQgdGhhdCB0aGUgQ09ORklHX0FDUElfTlVNQSBmcmFt
ZXdvcmsgaGFzIHg4Ni1zcGVjaWZpYyBwYXJ0cywNCj4gPj4+IGJ1dCBmb3IgdGhpcyBzZXJpZXMg
SSBhdm9pZGVkIG1vZGlmeWluZyB0aGUgZXhpc3RpbmcgZnJhbWV3b3JrLiBXb3VsZCBpdA0KPiA+
Pj4gYmUgYmV0dGVyIHRvIHJlZmFjdG9yIHRoZSBDT05GSUdfQUNQSV9OVU1BIGZyYW1ld29yayBh
dCB0aGlzIHBvaW50IHRvDQo+ID4+PiBtb3ZlIHRoZSB4ODYtc3BlY2lmaWMgY29kZSBvdXQgb2Yg
dGhlIGNvbW1vbiBjb2RlPw0KPiA+PiBJIHRoaW5rIGl0IHdhbnRzIHRvIGJlIHJhdGhlciB0aGUg
b3RoZXIgd2F5IGFyb3VuZC4gVGhlIG5ldyBzcmF0LmMgdGhhdA0KPiA+PiB5b3UgaW50cm9kdWNl
IGhlcmUgc2hvdWxkbid0IGJlIG5lZWRlZC4gV2hhdCB5b3UgbmVlZCB0byBhZGQgcGFyc2luZy0N
Cj4gPj4gd2lzZSB3YW50cyB0byBnbyBpbnRvIG51bWEuYywgd2l0aCBleGlzdGluZyB4ODYtc3Bl
Y2lmaWMgbG9naWMgYXMgd2VsbCBhcw0KPiA+PiBuZXcgbm9uLXg4NiBsb2dpYyBzdWl0YWJseSBj
b25kaXRpb25hbGl6ZWQuIFByZWZlcmFibHkgd2l0aG91dCBhIGxvdCBvZg0KPiA+PiAjaWZkZWYt
YXJ5LCBidXQgcmF0aGVyIHdpdGggYXMgZmV3IGFzIHBvc3NpYmxlIElTX0VOQUJMRUQoKSAocGVy
aGFwcyBhbGwNCj4gPj4gdGhhdCdzIG5lZWRlZCBpcyBoYXZpbmcgc3VjaCBpbiBhY3BpX251bWFf
aW5pdCgpLiBBdCBsZWFzdCBmcm9tIGFuDQo+ID4+IGFic3RyYWN0IHBvdiBhbGwgb2YgdGhhdCBz
aG91bGQgY29udGludWUgdG8gYmUgdGllZCB0byBvbmx5IEFDUElfTlVNQQ0KPiA+PiAoaS5lLiBh
cyBmYXIgYXMgZHJpdmVycy9hY3BpL01ha2VmaWxlIGdvZXMpLg0KPiA+DQo+ID4gTWVyZ2luZyBk
cml2ZXJzL2FjcGkvc3JhdC5jIGludG8gZHJpdmVycy9hY3BpL251bWEuYyB3b3VsZCByZXF1aXJl
DQo+ID4gI2lmZGVmcyB0byBzZXBhcmF0ZSB0aGUgYXJjaGl0ZWN0dXJlcywgc28gSSB3b3VsZCBs
aWtlIHRvIGF2b2lkIHRoYXQgaWYNCj4gPiBwb3NzaWJsZS4gSSB3aWxsIHRoaW5rIGFib3V0IGEg
Y2xlYW5lciB3YXkgdG8gd3JpdGUgaXQuDQo+IEkgZG9uJ3QgdGhpbmsgbWFueSAoaWYgYW55KSAj
aWZkZWYtcyB3b3VsZCBiZSBuZWVkZWQsIGl0IGxvb2tzIHRvIG1lIGl0J3MNCj4gKG1haW5seSkg
YSBmZXcgSVNfRU5BQkxFRCgpIGluIGFjcGlfbnVtYV9pbml0KCkuDQoNCk9rYXksIEkgd2lsbCBt
ZXJnZSAyIGZpbGVzIGFzIHlvdSBzYWlkLg0KDQpUaGFuayB5b3UsDQpIaXJva2F6dSBUYWthaGFz
aGkuDQo=

