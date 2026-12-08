Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C49606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 00:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=YZnMKdvP
Received: from list by lists.xenproject.org with outflank-mailman.1517771.1706491 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xajR7-0000rW-1k; Tue, 08 Dec 2026 00:52:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517771.1706491; Tue, 08 Dec 2026 00:52:05 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xajR6-0000rI-Rx; Tue, 08 Dec 2026 00:52:04 +0000
Received: by outflank-mailman (input) for mailman id 1517771;
 Tue, 08 Dec 2026 00:52:03 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Volodymyr_Babchuk@epam.com>) id 1xajR5-0000rC-79
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 00:52:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xajR3-003r2U-I4
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 01:52:01 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Volodymyr_Babchuk@epam.com>)
 id 6b1754a6-e002-0a2a0a5209dd-0a2a4507c4ce-6
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 01:52:01 +0100
Received: from [52.101.72.100]
 (helo=AM0PR02CU008.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Volodymyr_Babchuk@epam.com>)
 id 6b1754b1-b4ea-0a2a45070019-34654864da1b-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 01:52:01 +0100
Received: from CPHPR03MB898771.eurprd03.prod.outlook.com
 (2603:10a6:380:103::22) by PAVPR03MB10179.eurprd03.prod.outlook.com with HTTP
 via P2P; Tue, 8 Dec 2026 00:51:59 +0000
Received: from CPHPR03MB898771.eurprd03.prod.outlook.com
 ([fe80::b1eb:5d5a:534f:c044]) by CPHPR03MB898771.eurprd03.prod.outlook.com
 ([fe80::b1eb:5d5a:534f:c044%7]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 00:51:59 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=epam.com header.i="@epam.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:x-ms-exchange-senderadcheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LjuNf9UNWaGAm8Pc5nJ2FRc4FjxqDAmfN5kuMdTEZ1xcIKsKhWi7PtdF4GdPBfI9DOBHHGpBECJT/DDc25V8B6gMNC9Y8eoi5QzDoM3vtQdjxcrVwgoESHcOTb94Ai2y0j7TaOkNBkJnN77qx/YtRJmu2Rc4eXqctJZiVtv7t2BdBdp4gF61y0uP2ls9YnJT4GbzLCCeQNENjS3p+wOf09Lfw9mpGJXNPFU3TWVY7wmVlTC6Lmtfl91hddr8AXl/L809nVW/m3z/fcNJ6WA07uGdmJG13V0wQTdg07+nxjsvq+R4wnmnNki6upigJu66ZZkx5zcuVJ9N/lY4lzEc0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fn5YJN1Ad3l6lW5vJzlDqifnTAVGp/aRdAS5P3VkTXo=;
 b=tz1FB8pnlYnIEKRHdVEX4hlQnJorANIOo0YPx/5Azs9fj/YkN9fos+cWmEuJMc1dNlsVy9F+/vPYogxNOuivrxykXrF0/v3//GV0pxEVdNIHZ8eeCbbxxzmLL5+wHgnFLVkjQvVR1+So79FEG0CgcjiwrnORgHQl5fvJ/7OCdlR6UjH7zXysepup19AulyzwUJaIGcwF5lvCgVQ+NnUUrcRWaA3ZZfy8tzhAzJeVlDSSswadg4ueXHqGbQijCSE+Vda3cVt0+FnrpN3w3G2G1LIaC4Br6ToRS0XrKNR6eK4kNYZtDyR/4LANaxXigb9vhM7AdLU9228E9trv/TzeUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fn5YJN1Ad3l6lW5vJzlDqifnTAVGp/aRdAS5P3VkTXo=;
 b=YZnMKdvPdbHJqKNWcCv8JWLx0oCVVoLkOn85yiDDjrNi/WNw4vnY8HGM3njKPYVkY+c5zhcYJcVjLsN7KNaSgpuqR1mdnbDMNixeZMXwcKGujGvVi4t6uDneMNqiCnzq+vvSnmV1FPo1JVHojHIArmJVt64Wcgd5THkQpMBbf1EzEKSNxuJwh1/xXVLflwsfuhxLv73ZNW5kYLkW8PDQxG5w5cTB/XAgNITYSOYb0HtlWOkg6or1yL5fU+aXWmjhCX4YLR/pT/kUnH1oeu/IiBMkjZTBxmARx1TGIICm5T6Cq7J+WkUMyCDQHtj7ejzfCtpst0czexO9lkJTyzAGog==
From: Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
To: Mykola Kvach <Mykola_Kvach@epam.com>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, Stefano
 Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, Bertrand
 Marquis <bertrand.marquis@arm.com>, "michal.orzel | Guest"
	<michal.orzel@amd.com>, Andrew Cooper <andrew.cooper3@citrix.com>, Anthony
 PERARD <anthony.perard@vates.tech>, Jan Beulich <jbeulich@suse.com>,
	=?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger@xenproject.org>, Jens Wiklander
	<jenswi@kernel.org>, Rahul Singh <rahul.singh@arm.com>, Mykyta Poturai
	<Mykyta_Poturai@epam.com>
Subject: Re: [PATCH v15 00/15] Add initial Xen Suspend-to-RAM support on ARM64
Thread-Topic: [PATCH v15 00/15] Add initial Xen Suspend-to-RAM support on
 ARM64
Thread-Index: AQHdhjvTs9IJhb4px0SwyRhywhmQY7dSUC0A
Date: Tue, 8 Dec 2026 00:51:58 +0000
Message-ID: <87zeugfvbn.fsf@epam.com>
References: <20261207111141.115311-1-mykola_kvach@epam.com>
In-Reply-To: <20261207111141.115311-1-mykola_kvach@epam.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: mu4e 1.14.4; emacs 31.1
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: CPHPR03MB898771:EE_|PAVPR03MB10179:EE_
x-ms-publictraffictype: Email
client-request-id: 71446e42-03ce-4b6e-a4fc-a56546f7004e
request-id: 8456229d-55ba-4d06-ac1f-08df54c576e0
x-ms-office365-filtering-correlation-id: 8456229d-55ba-4d06-ac1f-08df54c576e0
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|42112799006|1800799024|23010399003|366016|11063799006|5023799004|6133799003|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261022075727099003|261026121527099003|261021121427099003|261026140227099003|261028144727099003|261022105027099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 kmnISJwK4e+hQYYq3vvP8in8c6DZgKOSm+3LSlDnYEUWbVR4HXZNDMgjzc1W4kq/yJNoqR0+NtVNY3lvc+e6UgDjD94u5vqEzbH+PcvGMDZ99y0ex4NnAah7Cj1dr4gX9E1D3XA/mOYpT4iwO++InnRl3XcUNdAnAOJHDGb+t+bhuPKX5lRH9CJ9RI2vbQck4lv+Xi6q8/aywvaHfJ0Hc1z1UyVCA529p6FTlZWKGy4yysu/CyvvRIlJZEr+1YBuL53b5w7kpYJWodiHDMp66Xc8uk+yNv25YHSBjORfU5JFQJAuW5f28emr/MsvKmOhWxJ+OC5b45nP60w9L4maM+AUs48bDxY5dmYF0JusAedESrSvHiTBOIbcZyRDqtjoqiHJHDlXc2c8a276G9PjmOjPj8c5fL5Oe8fbBkH6KWaEGHI3O8asa5pd68Zi28MJc/6gqe3pSfx2B6ldqvFg+sEzCQZfsPYhc41yo04G3oleLpAIr6RXSrkq0auFH+VWTSmX+5r5m5Bp36Q+ZKqWftBI1UtRj14LDLGGYlHBExYxbGYo6VCbb+kqu0vo4MmSsoF6qEMnHtR5sW+mIW1O+nu5+x3e8/f/J3WsdgmF9LZJJnoZSo50kzuERHCR2o0+OA8f/jhzZkMgHQDo8vWNVwPBHS0nLDSjzV9NrajQUKPbaytXWHxj/S7Rb8mWop2oLIgM1LEl/qJDsRlrh1/nS4z1oGqqW86b8nZzYI/4zPo=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(42112799006)(1800799024)(23010399003)(366016)(11063799006)(5023799004)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261022075727099003)(261026121527099003)(261021121427099003)(261026140227099003)(261028144727099003)(261022105027099003)(10067099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?SldFczJOazRRY2pobm8ybjA2SG4raVV0RE0vT2Q4bW96ZjB5R2JtNEE0Qm4w?=
 =?utf-8?B?Rk5UNEJLVjdhTjRYTTJHdGRwTnBvL0d3NFVaQWNqUmtCUzAybVM3T2VNNUsz?=
 =?utf-8?B?cGdCMEx6bjI2ZTRWUUZDQ0dFUy9ORkJmd3FxblJJRnlLWG5SajZzSnpLcVhv?=
 =?utf-8?B?amN1aWdEUFNpVVlXTXVyMVRLMDFYMDcwKy9kc2NROGJxTC9MVDMvTEFKdXNN?=
 =?utf-8?B?TkFlbHZzQ0crN0phL0NQRzhteEt4OEZxcUdVclJOVUI5K0Y2SEM0a1NBcU5x?=
 =?utf-8?B?Rkd1RlpKdWlIcm9WaVhIR0VYZXZYMVgxS1E4bS82T2FyUFBzYnJDSUFxUXNF?=
 =?utf-8?B?TGdYWEF3aC9Hd3VJYTVaZ3JMNzFHaUhvczhtVkM1RTBuU3huZ1FyaWhCNVg2?=
 =?utf-8?B?NXBuZURJMEdkSFkwaWRFWi9mWWh6aUU0RlNmNC9pMGxFMllKNFkxK3NsY0Vj?=
 =?utf-8?B?TnBoZUhFcGh4dThVN3ZlTEM2ajRjRXhQeVFCbjU4VVdRWENOS212WWJwRy9m?=
 =?utf-8?B?QVc1alJFcUNPcVl5T1hmOVUvaDNNY1BaK3B6RFBReFRFcm4yV0NtNUhCZFpJ?=
 =?utf-8?B?Wnl3RkNXTjVxUHlGZWFGbmFZYW1RUjRyVTY1aVN4cWpaL1pJYStFQ3pGODI2?=
 =?utf-8?B?RHZ0RUtmMzY1Vk41QmRJdTNpQzFJenk4WExLc2R4ei9lV0hPQUp1b0c5UWZl?=
 =?utf-8?B?RlFJdWcxSThJWCthSkVwMzkrVTA3NGs3OHJ4VldvTzlsbzlUTGhZNUdxR3c2?=
 =?utf-8?B?K3B1OWE3bURlSUVkc1lsV0h2d0Q0dU5vdlJtMEtUcHR6K2lYTFU5Wjk5OUFx?=
 =?utf-8?B?OVhSVVBBMzJTRHkrSmExYjRCZXk0bDBYb3FPU3hMYkZ2U0lQdXd5VlFMUkp2?=
 =?utf-8?B?cSszdktGb2VjMjYyZm1FNUlnSFdpbXdxdUhXV3FRWlBQZFFNMVJpYzlaUk5W?=
 =?utf-8?B?UEVyaVh4VldnMDVRMmk1cEFVWTZ0N1NXVjJCK0ZIMFJiaTR3QkVLc09jU0hK?=
 =?utf-8?B?RWRKUkNnb3VZRHY2NnBndkFmL3FHQ3B5NU1pdjQ0QTFjdUd4a21JK0VxT0c5?=
 =?utf-8?B?YnFkSTVCZzJDdEduanFYMllUZzdPcDlPUWhaU3IyYXk0aWZXazVJbkZhL0xF?=
 =?utf-8?B?ZFJTamVNQ3VmTkVoVkI4NDJHR0xvUCt1OWlCUy9kWVUrVUM0WjduVnduTGR4?=
 =?utf-8?B?em1Hcnl4bzN3NjlBZmZFeDNnaXB5MVpEaStLLzdReTY4djYzSjZBODNxMVN2?=
 =?utf-8?B?cXNpR29KS2JOemJDOGxOQWdkVGw2K0NscjdpV1ArQXp2UTZXb2xpb3RzU0N1?=
 =?utf-8?B?bW44OGQ5dXNnUWxFWHNwaUNQZlJPU2ExTTg1SEtDYXJnb004WXVJdG9DN2Jj?=
 =?utf-8?B?QVlLRXFUMUFUNlp0TUVkT3duYVpSZ21LaHpzR29Ka3JwSXhCY1JZaVREdGd6?=
 =?utf-8?B?SXNIbDZlb0FFU1cxN1FsWVc2T3JxVC9RbXBlbm9veW5ZbnMyMitweEZoTkFs?=
 =?utf-8?B?SXprelVHZmJKT0NpblRxdlBScDBDWTdRV0UwaTE0OU1Lcy9GL2ZKQk5Hd2Nx?=
 =?utf-8?B?SnI1VllEek5COUtoM1laY0tpVVZXTVpBdjBOSjVHWHhSWXUybmJrMzcrcVB1?=
 =?utf-8?B?dGtVbk1kVy8vcUJqMUZwdmYrNTY2dnhhdnQyRTVVQk51RExTZ201V1QydFRs?=
 =?utf-8?B?ZG9RSUhMMkpuSFRzUFBrZHNkTUFpSjNwSmQrMXFRS3ZPbURwTko0WnkyeTk1?=
 =?utf-8?B?a3dlQm5XMUtWM3Y4M3dGdGJzNS9YckxQK3NISmZxQVE0ZlBzZkJqb3oyaW5x?=
 =?utf-8?B?ZXJBdkZGVVJLb2EvOGJRbUpLWU5JT3hFRGExZkhHaEwrNm1DdmxKQlFQYTds?=
 =?utf-8?B?VWs3WGxpdzYrMDhRNVFoeElWRWRaYUxxRk02Qmc1TjFuR2NPVXQ4VTBsbEI3?=
 =?utf-8?B?N0tKMmZCN2tSaTdORytLL0lYQVU1b2hNZEhrRVdTOFhvbmhQMUhQamRCUHR6?=
 =?utf-8?B?aUJUOTBBdmVzVzd4NmlURld2a2JSQTdZejVJOEczeVNvbzI3N25jNkNiakdi?=
 =?utf-8?B?VGtOY01zLzR6YmJxazhqSUtMMkNjSjFjeU9mOUF5SisyZWlzdTBEdmd4MHp4?=
 =?utf-8?B?QmdvdWhXZy96MUJIdjBTZklSaU0yOUN3QjFkVTNyNlVDbURDQTFzK2VQa2NF?=
 =?utf-8?B?YXp1cjVLS1FPTkdYb0YzanJ3eERUdW1pOEYxbUtieTZaUHBCTkJEUTFxTHZh?=
 =?utf-8?B?SFZqd0Yxd3Z3QlptSTFDYXAxeThId1BqTVMyOFZLejVIRE92ZGtLejFnU1F3?=
 =?utf-8?B?dVB2UzBmSnFYa0JhbWxWUm1RSTRxV2liVEcrV1pGOFlZYUF5ZEUxV2QvK1NQ?=
 =?utf-8?Q?rFdJmBCllVd7o1wY=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CPHPR03MB898771.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8456229d-55ba-4d06-ac1f-08df54c576e0
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 00:51:58.8973
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: aTib/2orMniZijE2FoUGHmFn98wOybWThfE2H/fGLHbreQRCzGLvTuYQOxmaoqwOBoH/X89nf0r41i+8blUqQ26bjYPUQqS/KdpNGGVlnqY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR03MB10179
X-purgate-ID: tlsNG-ef75cf/1796691121-A5EC6AE4-3766538A/0/0
X-purgate-type: clean
X-purgate-size: 4254
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTXlrb2xhLA0KDQpNeWtvbGEgS3ZhY2ggPE15a29sYV9LdmFjaEBlcGFtLmNvbT4gd3JpdGVz
Og0KDQo+IFRoaXMgaXMgcGFydCAyIG9mIHRoZSBBUk0gWGVuIHN5c3RlbSBzdXNwZW5kL3Jlc3Vt
ZSBwYXRjaCBzZXJpZXMsIGJhc2VkDQo+IG9uIGVhcmxpZXIgd29yayBieSBNaXJlbGEgU2ltb25v
dmljIGFuZCBNeWt5dGEgUG90dXJhaS4NCj4NCj4gUGFydCAxLCBjb3ZlcmluZyBndWVzdCBzdXNw
ZW5kIGZ1bmN0aW9uYWxpdHksIGlzIGFscmVhZHkgaW4gbWFpbmxpbmUuDQo+DQo+IE5PVEU6IEhv
c3Qtd2lkZSBzdXNwZW5kL3Jlc3VtZSBzdXBwb3J0IGlzIGd1YXJkZWQgYnkgQ09ORklHX1NZU1RF
TV9TVVNQRU5ELA0KPiB3aGljaCBjYW4gY3VycmVudGx5IG9ubHkgYmUgc2VsZWN0ZWQgd2hlbiBV
TlNVUFBPUlRFRCBpcyBzZXQsIGFuZCB0aHVzIHRoZQ0KPiBob3N0IHN1c3BlbmQgYmFja2VuZCBp
cyBuZWl0aGVyIGVuYWJsZWQgYnkgZGVmYXVsdCBub3IgYnVpbHQgaW4gc3VwcG9ydGVkDQo+IGNv
bmZpZ3VyYXRpb25zLiBUaGUgc2VwYXJhdGUgSEFTX0hXRE9NX1NZU1RFTV9TVVNQRU5EIHBvbGlj
eSBiaXQgb25seSBjaGFuZ2VzDQo+IGhvdyBBUk0gdHJlYXRzIFNIVVRET1dOX3N1c3BlbmQgZnJv
bSB0aGUgaGFyZHdhcmUgZG9tYWluOyBpdCBkb2VzIG5vdCBlbmFibGUNCj4gdGhlIGhvc3Qtd2lk
ZSBzdXNwZW5kIGJhY2tlbmQgYnkgaXRzZWxmLg0KPg0KPiBUaGlzIHZlcnNpb24gaXMgcG9ydGVk
IHRvIFhlbiBtYXN0ZXIgYW5kIGluY2x1ZGVzIGV4dGVuc2l2ZSBpbXByb3ZlbWVudHMNCj4gYmFz
ZWQgb24gcmV2aWV3ZXIgZmVlZGJhY2suIFRoZSBwYXRjaCBzZXJpZXMgcmVzdHJ1Y3R1cmVzIGNv
ZGUgdG8gaW1wcm92ZQ0KPiByb2J1c3RuZXNzIGFuZCBtYWludGFpbmFiaWxpdHksIGFuZCBpbXBs
ZW1lbnRzIGluaXRpYWwgQVJNNjQgaG9zdC13aWRlDQo+IFN1c3BlbmQtdG8tUkFNIHN1cHBvcnQg
ZHJpdmVuIGJ5IGNvbnRyb2wtZG9tYWluIFBTQ0kgU1lTVEVNX1NVU1BFTkQNCj4gcmVxdWVzdHMu
IHZQU0NJIGFsc28gZXhwb3NlcyBTWVNURU1fU1VTUEVORCBhcyBhIGRvbWFpbiBzdXNwZW5kIG9w
ZXJhdGlvbg0KPiBmb3IgYWxsIGRvbWFpbnM7IGF0dGVtcHQtdGltZSBob3N0LXN1c3BlbmQgcG9s
aWN5IGZhaWx1cmVzIGFyZSByZXBvcnRlZCBhcw0KPiBQU0NJX0RFTklFRCByYXRoZXIgdGhhbiBo
aWRkZW4gdGhyb3VnaCBQU0NJX0ZFQVRVUkVTLiBBIG5vbi1jb250cm9sIGRvbWFpbg0KPiBuZWVk
cyBhIGNvbnRyb2wgZG9tYWluIHRvIHJlc3VtZSBpdDsgb3RoZXJ3aXNlIGl0cyByZXF1ZXN0IGlz
IGRlbmllZC4NCj4NCj4gS2V5IHVwZGF0ZXMgaW4gdGhpcyBzZXJpZXM6DQo+ICAtIEludHJvZHVj
ZWQgYXJjaGl0ZWN0dXJlLXNwZWNpZmljIHN1c3BlbmQvcmVzdW1lIGluZnJhc3RydWN0dXJlDQo+
ICAtIEludGVncmF0ZWQgR0lDdjIvR0lDdjMgc3VzcGVuZCBhbmQgcmVzdW1lLCBpbmNsdWRpbmcg
bWVtb3J5LWJhY2tlZCBjb250ZXh0DQo+ICAgIHNhdmUvcmVzdG9yZSB3aXRoIGVycm9yIGhhbmRs
aW5nDQo+ICAtIEFkZGVkIHRpbWUgYW5kIElSUSBzdXNwZW5kL3Jlc3VtZSBob29rcywgZW5zdXJp
bmcgY29ycmVjdCB0aW1lci9pbnRlcnJ1cHQNCj4gICAgc3RhdGUgYWNyb3NzIHN1c3BlbmQgY3lj
bGVzDQo+ICAtIEltcGxlbWVudGVkIHByb3BlciBQU0NJIFNZU1RFTV9TVVNQRU5EIGludm9jYXRp
b24gYW5kIHZlcnNpb24gY2hlY2tzDQo+ICAtIEFkZGVkIHZQU0NJIFNZU1RFTV9TVVNQRU5EIHBv
bGljeSBmb3IgZG9tYWluIHN1c3BlbmQgYW5kIGhvc3Qtd2lkZQ0KPiAgICBjb250cm9sLWRvbWFp
biBzZXF1ZW5jaW5nDQo+ICAtIEltcHJvdmVkIHN0YXRlIG1hbmFnZW1lbnQgYW5kIHJlY292ZXJ5
IGluIGVycm9yIGNhc2VzIGR1cmluZyBzdXNwZW5kL3Jlc3VtZQ0KPiAgLSBBZGRlZCBzdXBwb3J0
IGZvciBJUE1NVS1WTVNBL1NNTVV2MyBjb250ZXh0IHNhdmUvcmVzdG9yZQ0KPiAgLSBBZGRlZCBz
dXBwb3J0IGZvciBHSUN2MyBlU1BJIHJlZ2lzdGVycyBjb250ZXh0IHNhdmUvcmVzdG9yZQ0KPiAg
LSBBZGRlZCBzdXBwb3J0IGZvciBJVFMgcmVnaXN0ZXJzIGNvbnRleHQgc2F2ZS9yZXN0b3JlDQo+
IC0tLQ0KPg0KPiBQcmV2aW91cyB2ZXJzaW9ucyB3ZXJlIHRlc3RlZCBvbiBIM1VMQ0IgKFItQ2Fy
IEdlbjMpIGFuZCBPcmFuZ2UgUGkgNQ0KPiAoUm9ja2NoaXAgUkszNTg4UykuIFRoZSBlYXJseSBV
QVJUIGZpeCB3YXMgdGVzdGVkIG9uIE9yYW5nZSBQaSA1IHdpdGgNCj4gY2FjaGUgY29sb3Jpbmcg
ZW5hYmxlZC4gVGhlIE9yYW5nZSBQaSA1IHRlc3QgYnJhbmNoIGluY2x1ZGVzIGFkZGl0aW9uYWwN
Cj4gcGxhdGZvcm0gYW5kIFVBUlQgZml4ZXMgb3V0c2lkZSB0aGlzIHNlcmllcy4NCj4gLS0tDQo+
DQo+IFRPRE9zOg0KPiAgLSBFbmFibGUgInhsIHN1c3BlbmQiIHN1cHBvcnQgb24gQVJNDQo+ICAt
IEFkZCBzdXNwZW5kL3Jlc3VtZSBDSSB0ZXN0IGZvciBBUk0gKFFFTVUgaWYgZmVhc2libGUpDQo+
ICAtIEFkZCBQQ0kgc3VzcGVuZC9yZXN1bWUgYW5kIHNhdmUvcmVzdG9yZSBSLUNhciBHZW40IFBD
SWUgT1NJRCBzdGF0ZQ0KPiAtLS0NCj4NCj4gRGV0YWlsZWQgY2hhbmdlbG9ncyBjYW4gYmUgZm91
bmQgaW4gZWFjaCBwYXRjaC4NCj4NCj4gQ2hhbmdlcyBpbiB2MTU6DQo+IC0gUmViYXNlIG9udG8g
Y3VycmVudCBtYXN0ZXIsIGFkYXB0aW5nIHBhdGNoIDE0IHRvIHBjaS1ob3N0LXJjYXIuYy4NCj4g
ICBObyBmdW5jdGlvbmFsIGNoYW5nZXMuDQo+IC0gQ2xhcmlmeSB0aGUgY29tbWl0IG1lc3NhZ2Ug
aW4gcGF0Y2ggNCBkZXNjcmliaW5nIENQVV9VUF9DQU5DRUxFRCBhbmQNCj4gICBDUFVfUkVTVU1F
X0ZBSUxFRCBkdXJpbmcgc3lzdGVtIHJlc3VtZS4NCj4gLSBBZGQgcmVjZWl2ZWQgUmV2aWV3ZWQt
YnkgdGFncy4NCg0KVGFraW5nIGludG8gYWNjb3VudCB0aGF0IHlvdSBnb3QgUi1iIHRhZ3MgZm9y
IGFsbCB5b3VyIHBhdGNoZXMsIGlzIHRoZXJlDQphbnl0aGluZyB0aGF0IG5lZWRzIHRvIGJlIHJl
dmlld2VkPyBPciBhcmUgeW91IGp1c3Qgd2FpdGluZyBmb3INCmNvbW1pdHRlcnMgaGVyZT8NCg0K
Wy4uLl0NCg0KLS0gDQpXQlIsIFZvbG9keW15cg==

