Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E217606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 04:06:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=WstCQg17
Received: from list by lists.xenproject.org with outflank-mailman.1509275.1701928 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYbbc-0004h9-HY; Wed, 02 Dec 2026 04:06:08 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509275.1701928; Wed, 02 Dec 2026 04:06:08 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYbbc-0004h2-Eu; Wed, 02 Dec 2026 04:06:08 +0000
Received: by outflank-mailman (input) for mailman id 1509275;
 Wed, 02 Dec 2026 04:06:07 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xYbba-0004gs-E9
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 04:06:07 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYbbX-00EUeF-Kz
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 05:06:03 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0f9928-2eae-0a2a0a5409dd-0a2a450cc9f2-2
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 05:06:03 +0100
Received: from [52.101.125.100]
 (helo=TYVP286CU001.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0f9928-f479-0a2a450c0019-34657d646b11-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 05:06:02 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYYP286MB4563.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:193::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 04:05:57 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 04:05:56 +0000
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
 b=JSVxdxTcoNLJpNdav5L3eNq1nhKqeRlNN42KpfSmkQk2Gs567rkxG+VCxQHPSpTyzXdom6YqorfYAFPq/iZZ8KoTqWAiED6aIu5PnicodjjH16Gx8uKVh/e7FMau3kJx0N0kKF93CPorW3G6EvIXERsMOflMpi8VEJiodmaJfxb42DlWSPLwBihooG8uOhYibdL17/OHiNEwFubBq71hh6iUnovYAckxQsIfeury7+6XQMXtO+Vfl6EuX0/vJ5e9xos+E8DtQtXtsO3VnhN+3KDBqPbzl0fqdPEcViAIUjj3um4CsmzkD4hHLhikmIOH4hNePz0ZadFRGN0oAKzGWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c6zR+GzXI/3ox77nB52Yv7ao4SyQ/wC7Iz/xEIfo/Po=;
 b=OfWmsH9cZeyOWUvXxSgmUMTGIcDcsOYxmcxA04s0zN9pcDHszBEvMo+DXbj9MjYJYZ6X6mh+UX89th/iqTvo63zsXxnEE9Ijl2CMfgbEedPrSbwqmZFA2d58elbWThYLcbN3rIM8zvwXvqjOkH9fJSYLcRhtE7s5oOkDoxT3Vwty9N+NqWqUuT4H9U4uzUid9f+Di+UXP5MyYg+BI7+0g2dPDCRzUUg0FTvIyTeGbrSiP12HAiJ6hw9VG7RUtZuB1JmtAcvPKn+Q1oGmDeGF+3XL0wjEaG7BxlD4MrWn0KSkPpxOhknM+aR0x1rYlnQdSEPLS6tWP9dq4J4CmOib+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c6zR+GzXI/3ox77nB52Yv7ao4SyQ/wC7Iz/xEIfo/Po=;
 b=WstCQg17I5ICEy7olp8FqUiATtS9TDSaH+2SJiQUzeC2LdXF50IeT5qDtHSm+szuQNrkUQHxSIZ6mMThTP1ymOqVVatx6ueUx/36nGAXuXN0L7uLwdSwxgu9xy2MfSJEMlo6whQdRRDIx0EsffAhgqGY0t3lmBlxrTFxTsRoOmc=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: "Orzel, Michal" <michal.orzel@amd.com>, "xen-devel@lists.xenproject.org"
	<xen-devel@lists.xenproject.org>
CC: "jbeulich@suse.com" <jbeulich@suse.com>, Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>, Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	=?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger@xenproject.org>, Timothy Pearson
	<tpearson@raptorengineering.com>, Alistair Francis
	<alistair.francis@wdc.com>, Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Connor Davis <connojdavis@gmail.com>, Oleksii Kurochko
	<oleksii.kurochko@gmail.com>, Dario Faggioli <dfaggioli@suse.com>, George
 Dunlap <gwd@xenproject.org>
Subject: RE: [PATCH v13 2/5] xen/sched: Link CPU topology to scheduler
Thread-Topic: [PATCH v13 2/5] xen/sched: Link CPU topology to scheduler
Thread-Index: AQHdgJg6rRcDsYRxGkWc9cyOtEtwn7dILEeAgAD0fKA=
Date: Wed, 2 Dec 2026 04:05:56 +0000
Message-ID:
 <OS9P286MB72227567EA80FF1A0834B86D824C2@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261130065721.95202-1-taka@valinux.co.jp>
 <20261130065721.95202-3-taka@valinux.co.jp>
 <fd3e03ab-d06d-4e81-b196-e75fcdd21ca5@amd.com>
In-Reply-To: <fd3e03ab-d06d-4e81-b196-e75fcdd21ca5@amd.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|TYYP286MB4563:EE_
x-ms-office365-filtering-correlation-id: d2d72370-1337-4731-a6a1-08df502990b5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|4143699003|18002099003|22082099003|10067099003|56012099006|261026121527099003|38070700021;
x-microsoft-antispam-message-info:
 RgWkf1dUUnYfz7HP/peUMN3I6OS/4iHN/7zh/o2I839D8pnub6yYD1NIE5Y8fNTXFlSNC310gxaUROKLYN+0pZ+uvXJ4CJiCQ/B9mMnkOpwXbg0D/Gb7HuUFUxCbwUtnN0HcmQ73sxkh2sAEtPHpaEGUMd715dBlw+j5Wct8pH+RTspMMro7/4TLoFEJPwPy+DTzaU+hqitkRmSE2rCB3vovp0CiQaVeSDA+H8JfiYTdUiuxS7VQ0kJHo4BJ2WSMdTuUO0rmipDIc7haB7QamCkxyCL9O9Ej3hIX28ZrzNZvsldRcci/87VXAM9c77jz22CrcKO+R5ccUUprishKZWlHGxiTczPPAyh06b3Bj1XwGBcIfV4WIZoAgX5NtBoNGz7/NooxfXYTVjCZ32w33gtwOlES6p19gTWPbxk5CrZ1jnqYJqy5Kbgje3b/OPBN55UOoPJTy4fSskJNb1koGfzEqQv/ynVRGPo6kAdu9zLDJ+2RkIazBoic5dKJ1QkxgLKKOy++lyTbFxLqR7DgZUQrAsFaxsgrojiSMIgWHie0fDYPJ7fCc7o7/jGJpO9mDnJPED0SWupmmNVgkkA89Aidk5q68CysUtKnJnK7aSquo8kL9rL3p4unP2Iw1vF6cQoZq97OS0HdSMJrHPYm0a7rid4ITUQWXxiDMGag2DGmX4FfmwklVZYsSxa3fznUHvdAlRcZU0O6+sqaBhsgMZkrPVXbrDuEdTWyVIfw1M8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(4143699003)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?cHp0L3E4QUQyK2czSGVUTm9xUStPVms0czFNelFxeWZIWVVndk1Pa1E3RjVq?=
 =?utf-8?B?SFlISEM1dXcvc09DVnAxNHM0RjFOeXpRRTZxamtUaGtoQm5OK1R0a3ZwanF5?=
 =?utf-8?B?OUl1NEl1M1EvNVhsbno3YjdHK1ZwTGJWSldyMTNyVnZBVTZ4YkhMNVZSZ09v?=
 =?utf-8?B?Nk9PbGJSemZNRnJyRDJpdmltNDErZTNpV3BJL3R3UUUxcndNSEFldFpBT2Jq?=
 =?utf-8?B?Z09UTU50RzNkYmdmdlk2VGZCc0wwVm1EYVdpNmNTQVhrYitoOUZyTWxhT0NF?=
 =?utf-8?B?aGdDZ3BhdVVGaGFRKzhLb3JvN0tyM0JLalB5elpVcHFGS240aGJ0WnNSemhM?=
 =?utf-8?B?MlRxcWFxY3JFV016MUdzb2UycWNsNHBWckh1U0hVa2FyYyt4OGVIeDk0b3Yy?=
 =?utf-8?B?NXljRTA5TWgrSUMxSENpeU03bHlTemJUUHJONVFvbFhBcitGZzJBMnFlSzJZ?=
 =?utf-8?B?TitZcVVCY3VleTRrbmp5YVRzeTg1NS9rcmhWUHNLTTZRdXo1NXgzWkNzNHpu?=
 =?utf-8?B?aFdaK21YbHI5cFNwb3psY2cra0tncTI3UWRSMHJRMXRmNm4xc2lCRlVJdElm?=
 =?utf-8?B?N2hvQjNvRW1iQnFSWXBFc2QyREhQaW95RGttdTltVmMyZk9XdlBQUnh1TExD?=
 =?utf-8?B?aC9KMWN4M0JWbE1TUlBvR3l1aUF4YVpzNFNTZkxHYTM0YjBLdTVlcWg5VTYv?=
 =?utf-8?B?VEh0TmF4Y2hIaWQ5MVFnWDlURFFvSHBuSkxjakdzdXNzR3ptMzNZYTIrRk1D?=
 =?utf-8?B?TmorSUUrQ1lwT0NvZDJWcnk0NWVPME5ZbWlPTkk4MlZDb3ROV01aUVVYL0g0?=
 =?utf-8?B?L1V4bFRiaDNNa2FpK0dEeUs0OWNWZGlDd25LdWFzbEdsWGZxQndDVThmd0lD?=
 =?utf-8?B?c3pMTjBIb2xNb1ZabDlVdGo1dWJzNmtCTDJXNCt2ZGZScnFDdjUxU2FKUUZI?=
 =?utf-8?B?R2dxNGdIRHFlZndjbVd0NksxVko0Z3B5NUdEeHpTN2M5MWlJOStLdjB4ci9G?=
 =?utf-8?B?REN0bXRrVmJtS2pKQzI0cmg2S0YybGlJNnk4NStlUDlkdnhHUGZjV28vbnky?=
 =?utf-8?B?RGY5V29ySVVEK0ZET2J2L3dpeXhKYm9lTllnSksyTU13YndTZGZWb29oSHRC?=
 =?utf-8?B?MWl4SURvWUF5aEg5cXkxSVBjLzZ4c3lYbU1nNTV1YW9HOHlwNzBubGhvS1ZL?=
 =?utf-8?B?QWtta0lkcHVTVnp1NHk2MTZwT0hJT1VLa2thclR4cWlFQnF5T3dsS3IrTlo5?=
 =?utf-8?B?M3FUNWtVTzZ2cnpkaWJ3R0x6eGZycVExak14WXJXVXpHQk5VU2lNMlNFMWhP?=
 =?utf-8?B?N1JXVjErS3NpRnhvbXNlUjl5ZTBmVjdLWEtSSXJ6anlHOEUydWt3aWR4S25U?=
 =?utf-8?B?Rkx2SFc5TENYNmQ2bTJacUpxZ1k2bkhxNE53NlZnL0hMMkhlLzAyTTU0SDBE?=
 =?utf-8?B?QnZoL0V1YmlnclFsN2JLMG9WUDU2YURrTUpoME5QUUN0Uy95OEh1SDh2aXdJ?=
 =?utf-8?B?MHVWMmlJUnhEZzNhaGdVcUlNeS9kQTVlQUpOSDlTWWh3eDFwNDU4VzJqRnN6?=
 =?utf-8?B?Y3hnQS8rM0lpQlYreGZDNFNhV3hHeWQ0WWgrLy8wZGhVOTJPbTcwM3Q0Mnpy?=
 =?utf-8?B?TG9KdG1mSFdxYnZ6MDBIb2lPQTRrVTk4MTYrOE1VOUFMRXJJSG9YRHVqZGdn?=
 =?utf-8?B?V3JUa2tnM3VIWDF2MDViSWdrY3NreFZ5V0dxYzlWNGU5OGpiSGdMekV0V0ZV?=
 =?utf-8?B?ZnhTVWVpdmVvQS82bTBmclFuMEFZMytBZkMxRzRXbWJTTFpSSjQvUVpXTnh5?=
 =?utf-8?B?WGpWNWpFc2VZbVBYZk9wcTh1c0cyRVhlcXgyMnZDQ2FoSDVKTEVoSnFRK3cy?=
 =?utf-8?B?aTZWVGtsWVNPSE9hcTEzVVFweStWdHlYOW13NE5qNWFFNXQ2aytVdXJGR0dR?=
 =?utf-8?B?QkZnTEJlbWxjK2s1cUJpcFg4cFVkaVZiVGxyTHczZjJ6Wk8xWVRvZHJUUGhT?=
 =?utf-8?B?OXM1MFRtUGsyNTVhblJUbWFoQkVmM3A3ckl1SEhHT3E5cTZGTjVqRnUrajRr?=
 =?utf-8?B?QVpHVDFqYlBkUXNtNlVoZENXc3diZEJIRWRzV2pqMjlPM1d3b2c0UldIZVBx?=
 =?utf-8?B?cHE0c1NYam5ud21UTFpiS1A2VWZRRHZZZTZEU3JadE1LTnRNU1FpYzd0YWpV?=
 =?utf-8?B?Tlc1QzlHTmZDRUtDQnJBTStqR0NPTDFQU1dVZU41UTdsZVRvbGhEeHpiczRa?=
 =?utf-8?B?VllCekFtUGhsYjRRbjBBK3dsYnRNUjlyODRiakdwNTRjY3UwNHg0TGg0YTZW?=
 =?utf-8?Q?/NFqWAwddCCmR++Vgq?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: d2d72370-1337-4731-a6a1-08df502990b5
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 04:05:56.0822
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ef7CW1Q3Al4AqWth7CiNFhpxr5yWeFc/gkBW2taBeL24aDTWT4gSakdjT7Y7KCX5r505Gl/Jj0nvFgbvQsn5zg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYP286MB4563
X-purgate-ID: tlsNG-d25034/1796184363-036D6A5B-D4D7FFF3/0/0
X-purgate-type: clean
X-purgate-size: 2050
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWljaGFsLA0KDQo+ID4gZGlmZiAtLWdpdCBhL3hlbi9hcmNoL2FybS9zbXBib290LmMgYi94
ZW4vYXJjaC9hcm0vc21wYm9vdC5jDQo+ID4gaW5kZXggOTdlMjI3Y2Q5Mi4uNDExNjJmOGVhMSAx
MDA2NDQNCj4gPiAtLS0gYS94ZW4vYXJjaC9hcm0vc21wYm9vdC5jDQo+ID4gKysrIGIveGVuL2Fy
Y2gvYXJtL3NtcGJvb3QuYw0KPiA+IEBAIC0xMDMsMTcgKzEwMywzMCBAQCBzdGF0aWMgdm9pZCBz
ZXRfY3B1X3NpYmxpbmdfbWFwKHVuc2lnbmVkIGludCBjcHUpDQo+ID4gICAgICBCVUdfT04oIXBl
cl9jcHUoY3B1X3NpYmxpbmdfbWFzaywgY3B1KSk7DQo+ID4gICAgICBCVUdfT04oIXBlcl9jcHUo
Y3B1X2NvcmVfbWFzaywgY3B1KSk7DQo+ID4NCj4gPiAtICAgIC8qDQo+ID4gLSAgICAgKiBDdXJy
ZW50bHkgd2UgYXNzdW1lIHRoZXJlIGlzIG5vIG11bHRpdGhyZWFkIGFuZCBOVU1BLCBzbw0KPiA+
IC0gICAgICogYSBDUFUgaXMgYSBzaWJsaW5nIHdpdGggaXRzZWxmLCBhbmQgdGhlIGFsbCBvbmxp
bmUgQ1BVcw0KPiA+IC0gICAgICogYXJlIHN1cHBvc2VkIHRvIGJlbG9uZyB0byB0aGUgc2FtZSBz
b2NrZXQgKE5VTUEgbm9kZSkuDQo+IFRoZSBjb21tZW50IGFib3ZlIGNwdV9zaWJsaW5nX21hc2sg
ZGVmaW5pdGlvbiBpcyBzdGlsbCBzdGFsZSBpLmUuIGN1cnJlbnQgWGVuIG9uDQo+IEFybSBhc3N1
bWVzIHRoZXJlIGlzIG5vIG11bHRpdGhyZWFkLg0KDQpPa2F5LCBJIHdpbGwgcmVtb3ZlIHRoZSBj
b21tZW50Lg0KDQo+IEJUVy4gV2Ugc3RpbGwgaGF2ZSBhIHdhcm5pbmcgaWYgd2UgZmluZCBNUElE
UiBNVCBiaXQgc2V0IGFsdGhvdWdoIHRoaXMgYml0IGRvZXMNCj4gbm90IHJlYWxseSBtZWFuIHRo
ZSBDUFUgc3VwcG9ydHMgU01ULiBUaGF0J3MgYmFkIGJlY2F1c2Ugb24gZS5nLiBBNzggd2hpY2gg
aXMNCj4gY29tbW9ubHkgdXNlZCB0aGVzZSBkYXlzIGFuZCB0aGF0IGhhcyB0aGlzIGJpdCBzZXQs
IHRoZSB3YXJuaW5nIGlzIG9uLiBUaGUNCj4gd2FybmluZyBpcyByaWdodCB0aGF0IFNNVCBtaWdo
dCBpbXBhY3QgdGhlIHNlY3VyaXR5IG9mIHRoZSBzeXN0ZW0gYXMgc29tZSB0aGluZ3MNCj4gYXJl
IHNoYXJlZCBiZXR3ZWVuIHRocmVhZHMuIFRoaXMgaXMganVzdCBhIG5vdGUgdGhhdCB3ZSBzaG91
bGQgZG8gc29tZXRoaW5nIHdpdGgNCj4gdGhhdCBpbiB0aGUgZnV0dXJlIGkuZS4gcmVtb3ZlIHRo
ZSBjaGVjayB0aGF0IGlzIGJhc2VkIG9uIE1QSURSIGFuZCBkZWNpZGUgd2hhdA0KPiB0byBkbyB3
aXRoIHRoZSB3YXJuaW5nIChlLmcuIHVzZSB0aGUgY3B1IHRvcG9sb2d5IGluZm9ybWF0aW9uIGlu
c3RlYWQpLiBObw0KPiBhY3Rpb24gZm9yIHRoaXMgcGF0Y2ggc3BlY2lmaWNhbGx5Lg0KDQpJIGFn
cmVlLg0KDQo+IFdpdGggdGhlIHN0YWxlIGNvbW1lbnQgcmVtb3ZlZDoNCj4gQWNrZWQtYnk6IE1p
Y2hhbCBPcnplbCA8bWljaGFsLm9yemVsQGFtZC5jb20+DQoNClRoYW5rIHlvdSwNCkhpcm9rYXp1
IFRha2FoYXNoaS4NCg==

