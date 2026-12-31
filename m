Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4180B606A683
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 11:44:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=g7lHxQby
Received: from list by lists.xenproject.org with outflank-mailman.1553539.1724849 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjEa7-0000xS-2V; Thu, 31 Dec 2026 11:44:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553539.1724849; Thu, 31 Dec 2026 11:44:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjEa6-0000xL-W4; Thu, 31 Dec 2026 11:44:30 +0000
Received: by outflank-mailman (input) for mailman id 1553539;
 Thu, 31 Dec 2026 11:44:29 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xjEa4-0000xF-3x
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 11:44:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjEa3-00Bo8p-Cl
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 12:44:27 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b363fe3-8faa-0a2a0a5109dd-0a2a450ad56a-44
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 12:44:25 +0100
Received: from [52.101.125.90]
 (helo=TYVP286CU001.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b364016-f2d2-0a2a450a0019-34657d5ac896-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 12:44:24 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TY4P286MB5360.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:265::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 11:44:20 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 11:44:19 +0000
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
 b=CpRvoOLLbDDd4jNZmnze9pYiLcnsAlTeXqWWUmMJmA+2e4adp7YwnZu7gXqGvx9I+Cq5QxNef23AsSlnWJ0zFJdlagwXebHtSIQ1AYE/5Z7wtk2BoYkOHCjLx7yCI2X9cS4veISCwBSmM8Nijrd/19bs//Y536HbzJ9ihZg5KRv/7JKD18VHvHXvHvecWcqNbMbuDsDd7kOXhG9y9gXnimw5wkvPsbBSjrC7gr2ZpJc15sAocONZbTNPcTN+Jc/IOsKeYpozW+VOEP9r4m3T4YuQmtr6+adOWhcvLsVNX7gBoLjFBUanzwZACNI0nQXDe55P8RTQwUlyEGBj1HJvfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o1YXSydBVZNgsmgRcTbRAkK7BHvFCVoOoS8nD9loofk=;
 b=FjIB3bT5rMZ7tq5/DBIAsg57Wa42+UIBq9gNlkDPPqxE4ArYiBMCyejIJTOWNiMqOSkGymjIBkh1Ujyufi4cGGagl8A15uj9b7rJceWlAtImNBGbGc8u7xP2pksrX0mO326zwPpC82y8ZZjbtJ1u1YLVSIqzmjPntd66UnVkDotf0cN+0kvrtk0hvoLIQctkPW0fVQTsogIi2CFGMFdCQdA9A/S5Ou3l2lr/GrIVz5+Q6OKqG2ZgCO8C9GC/1tblRBEhDVHe+cPH0G43iowYIHdFvHlh2rgY/YKYgyM4e8ssN7+2TqmWBJu1w47hj/4CxGHHS40Nl/B0TJ31igEOEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o1YXSydBVZNgsmgRcTbRAkK7BHvFCVoOoS8nD9loofk=;
 b=g7lHxQbybHKrvanMgU0Ge7UqvoKAYwQLp7cUvHgRRfEZL09uaoZ9htWC9sZWpWqSdkuJf4zgGFT0MiaUS/63ZqUCxHS3nlH8cl3AW+a7i7coZv65Kx6yi+2avYvylcDOXQ1v+UhKf4qtFvRgYDIZYxaSZbm/Xz4skqRgMxFiJVM=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: Jan Beulich <jbeulich@aol.com>
CC: "michal.orzel@amd.com" <michal.orzel@amd.com>, Stefano Stabellini
	<sstabellini@kernel.org>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, =?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?=
	<roger.pau@amd.com>, "xen-devel@lists.xenproject.org"
	<xen-devel@lists.xenproject.org>
Subject: RE: [PATCH v4 02/30] xen/arm: Introduce CONFIG_DEVICE_TREE_NUMA
 config option
Thread-Topic: [PATCH v4 02/30] xen/arm: Introduce CONFIG_DEVICE_TREE_NUMA
 config option
Thread-Index: AQHdkT1vmxYFVtZ8+0eALpXvSa0Gf7dqay+AgAvtQ/CAAGl7AIAAUz5A
Date: Thu, 31 Dec 2026 11:44:19 +0000
Message-ID:
 <OS9P286MB72221A679B7391DB820743B0822FA@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-3-taka@valinux.co.jp>
 <22e47098-2b24-42d2-8284-0a24281b3649@aol.com>
 <OS9P286MB7222F14ECD1AB56126369461822FA@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
 <0925c2c4-c98e-49c2-a441-438128853365@aol.com>
In-Reply-To: <0925c2c4-c98e-49c2-a441-438128853365@aol.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|TY4P286MB5360:EE_
x-ms-office365-filtering-correlation-id: 85bc8a95-2098-4ec2-25fc-08df6733681c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|261223233116899003|366016|376014|7416014|22082099003|18002099003|38070700021|261026140227099003|10067099003|261021121427099003|261022105027099003|261102123227099003|261028144727099003|6133799003|4143699003|56012099006;
x-microsoft-antispam-message-info:
 9vj3FiwvhwwFvtTe6Idb0cDb1fY5PVSQJViygbktdltXOIIHXVXKvrVRTI/JJ0Xt8JCVBz493bPhfiAFz7YhKKPqrx8yILGThej1Oc1uui12fwNSZKJ/OWBcE/fiUILA4m23oVzjKXlWOxlcppmj1SVKteexBYX7FOHrMerx0bWpGKYiTbjV0Z7Wh7b57mBeNlV0gZtM5XN/7n0NUYmSyuujQ2+YvQu1NRwRim7D6fZU41HfAX4zNS/vQ2XqwIGPsNfSgYFv/J1GOYnMlvQz6qbOQVa+ptRf81vTdm/LybVXs9e0epBMX8mDPXI8ERykCWNksBMQXJa4Idb1mT0DnNs2v1ak0jxiwOrwbqwjyfWDX4PBsNOqMc3iFFtmIGS0s/qYkJi5eX9FwPqHQwMP4Qow5W1OhHE4GbCW4DB+BraHHmgYR//BFdZmRym0pzJdkOyFR1tEL8EG6C7djtR+bLu2Ti1xxZ6woR4psSzULvbtEik/SG21on9ZxPsadgvudeHY2XH5ytYlt6um4nMXRHZ6w+umwAL0exJUcjo+EupTuW4PdiwHBAYbQhQJgHmkbImgaKNkDwJ4QmINPcWsztatGRhu3acW4TlYNzIjTwTY+5dOOBxy+sQaT66utQfGYL3eghCvo903jqRtoz1/VYjpU1wwhHw4oURl2uqdKW4bPFA/t6CoJ0Bzdw5DUB47LQr282xmBRsVnDf4ZAJlFrPlsVFelNDoJ2fKq7unHHA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(261223233116899003)(366016)(376014)(7416014)(22082099003)(18002099003)(38070700021)(261026140227099003)(10067099003)(261021121427099003)(261022105027099003)(261102123227099003)(261028144727099003)(6133799003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?OVFTZURiVGVDWTcyV3BhQ3FRMW1lam9YR291a01aRjk2blFBY1ZueXFyOEhu?=
 =?utf-8?B?YUpoYlRDK1NpNlJoWHFwaWszaEFuMDI4SGhBOTcvOVoxSmVFY2xpclNSWXA4?=
 =?utf-8?B?Ymsrb0VtNGdnZUpvamRtbm8rZk5FSTlVblQwL0h0MWNxRExhdDVOc1pLSUVh?=
 =?utf-8?B?Mm45UVc3SHYzSk01dEFvNVd6UTBQSUtUR2pTSExWVGxqSXFpMUxsTXpkdUFB?=
 =?utf-8?B?UDVKV09ycmVNWTNhWTlzdHg3cmVNc2JYMFlNM0JPYmFIYmJqTDFKS1BQazdv?=
 =?utf-8?B?cExidVkyeWU4SU5OeXFjU2hKM1lFQUxHOXhhSy9OUUd0c0trNVcwSWx1KzVY?=
 =?utf-8?B?T0xSUjR2NTNiaWYvTXJHa1o4cDBPaTNjU3R4WHZiYUQxRmhDcG5Dbk5oNE03?=
 =?utf-8?B?Ym1RaE5qbWZWdU5QSFBLMkFSVXpLVW1EaSszM2w2Ry9zamRsQ2htVmREZ1VH?=
 =?utf-8?B?VGJ1U1ByeXlGenlUaHluMzQ2ekd2UUp0cXBuL09ST1FtRWhPV2ZkV2tGVTBQ?=
 =?utf-8?B?dEVqTmJxTC9xT29uNk9vb2E4d0U0QUZQZE54YXUyY0M3TFNaY3hqbnZxZHhs?=
 =?utf-8?B?SnY5bElrWVU5MFVEa29YMGVWLzVJR1BDUlJnWFQxLzJJMmZKYW1iM09nSHFU?=
 =?utf-8?B?amlmZ1FSa0xTSFJPOG92UGN6M1hUYXNkYnpSanJqdDIvalNqd3A0aXRoMUVU?=
 =?utf-8?B?S1BIMWlmeUQ3bUxIMng0S1Q0QzBnWVFjQ0MwTG94UTlqc3diV2NrZGtadUFM?=
 =?utf-8?B?c1Q1MkpRYVZNM0VNY2x5ajFIenlIOW1ZL09HRE1CK0JBRDVYK0tacTdCL3A3?=
 =?utf-8?B?MGlwL1lPTUN0Q3BiM1h4Y0p3Z04wdVJUVUNLVEREcmNMT2xtSHhvenBuZEZ5?=
 =?utf-8?B?eFB2TVNuby9OdnNaSWMyZ1gzSmpqM3FVd3FzYkVDalU3dFRicEF1cjB2Ylc2?=
 =?utf-8?B?R1llOVhpNFM2K1AwNEdJMlU0d2MydG41WGxpcEs1Rm1XWjNmbVUzY3dtRWJp?=
 =?utf-8?B?WWEzRXRXSEo4UE1NR2RkbEhyYjkvR3dZSlUvSEtJWXhVRk5zOHoxcWJIcnMv?=
 =?utf-8?B?Kzc1RUhvSDh0clQ3RWFKamNQQzFRMTJGUXBFamtNZ284cFordThzRG9HYmJr?=
 =?utf-8?B?RXNKaDlCaUNTWEMrKzBTcnVqSGtHVERLdC9YMWFxajQ0d2pTY1FYcDJ6MVRC?=
 =?utf-8?B?aGxmMkFPV0gyTDJwdkhXczlYWmRHT3VGK2VNU1RYUFdsK0RwSWZTazVac2NH?=
 =?utf-8?B?R1hPMXdhRFpWNDVFUWVhbXdQcmZrcVdYNDlXVU0rMGNVVFFqWnlGV1BaZllt?=
 =?utf-8?B?NTJXSURBQmhpaEhFaktEbDByMHpsRUh0Y21yS0RXMjhSQUo3aUdsVm9jWUxS?=
 =?utf-8?B?c2h0aW1iOFFXKzFGb2JqdHRmYm01MzNScFJxdVh1bXNKUE56RDFJaHNLWGhu?=
 =?utf-8?B?dVlFeUtxUndXK1EwVUNJQVNXcDBYVnB4T2dHZE5ZRHA3dHhydXU4U3Y3alRQ?=
 =?utf-8?B?cFRpeGxLWmVZRktNTUtmOEdiNy9zamNMRmVaUEE4aE5mbVlPVWFYMWtRL3hj?=
 =?utf-8?B?UUVBTlRtRDFKcVJkaFpSUzcyN3NiNWduZnQ1Yk5Db3poOS9nMHlFa3dWVEdl?=
 =?utf-8?B?L0x4bG9sWEI0RVE0a3gzSGNDUmxSVUc0MjVaZ0YvOWExNWY1c0NVK3VtbmFv?=
 =?utf-8?B?aHBDSCtEUWlQYm13ZjNGNjZya1V3M0RLWTF1bDdMaTZ3QjJiMUFubFc4OGlh?=
 =?utf-8?B?ejhlZktZWXFYWFd1K1A5REQ4eTZZSGp0dDEyNUdFSFJrWkYwUjU3Zk51Nkwr?=
 =?utf-8?B?L2VJTVRwS0F6RzlyMVgrbTludkVlOWMvRUQ5TjBJdkFHdmVkMTVvaDBOM0V5?=
 =?utf-8?B?Yk9BNWE0eEU2SDg3bWJ1ekM1ZHEvM1Vhd05pTldVY0gzTTRSUEQvblZMcEdJ?=
 =?utf-8?B?eDZoMEk1dUVxMDlCcjhmaVRLeWQwd1RJUW9td0IrVlFiK2dwRmpQeXA2SVJH?=
 =?utf-8?B?ZkhkbWRTQ1l4QkxmcDFoOHZ3WGdjWndzRFRqT2k0RjJ6Q01aNGRhUVJZTUhY?=
 =?utf-8?B?eW1DMWtOaTlXYmdYNnkxZ1NYWnhmT3cycnlUTU1lbjBHb09BdXp5QUUreFlx?=
 =?utf-8?B?dEF4dzNWTElLVHdpbG9tdDM2SzZrMVNVS29iVlZ1TmlqUlB2eUZRYloyMG5y?=
 =?utf-8?B?SDNtTzJwdUp0QkFmQ2tOR1BxMFk3VlpWVHpWY1RQTE9jT0hyUjZnV2kxbndP?=
 =?utf-8?B?L3FuMGE5ZHg5cXJIdzEvdkJJZ3Y5ZTFvYzVSNjFCVUlBUzUvdVpNZFFrNWlQ?=
 =?utf-8?Q?VTGiVPlh9X1euNVkvU?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 85bc8a95-2098-4ec2-25fc-08df6733681c
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 11:44:19.6941
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: THhgtrwJ9DmWZcQ5ULzvty5p/3Q5C6zNhR4v0Qhoctjb+W1FWBFB66ZOcBO4xqkX8YB4VGxU1JTWU+3NOCO3yg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4P286MB5360
X-purgate-ID: tlsNG-4011c0/1798717465-589C9CFC-5152228D/0/0
X-purgate-type: clean
X-purgate-size: 2284
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSmFuLA0KDQo+ID4+PiArY29uZmlnIEdFTkVSSUNfTlVNQQ0KPiA+Pj4gKwlib29sDQo+ID4+
PiArCXNlbGVjdCBOVU1BDQo+ID4+DQo+ID4+IFdoYXQncyB0aGUgKGxvZ2ljYWwpIGRpZmZlcmVu
Y2UgYmV0d2VlbiBOVU1BIGFuZCBHRU5FUklDX05VTUE/IEkuZS4sIGFzDQo+ID4+IHlvdSBoYXZl
IG9ubHkgQXJtIHNlbGVjdCBIQVNfR0VORVJJQ19OVU1BLCB3aGF0J3MgIm5vbi1nZW5lcmljIiBh
Ym91dA0KPiA+PiB4ODYnZXMgKEFDUEktYmFzZWQpIHN1cHBvcnQ/DQo+ID4NCj4gPiBDT05GSUdf
R0VORVJJQ19OVU1BIGlzIGludGVuZGVkIGFzIGEgY29tbW9uIE5VTUEgaW5mcmFzdHJ1Y3R1cmUg
Zm9yDQo+ID4gQXJtLCBSSVNDLVYsIGFuZCBQUEMgdGhhdCB3b3JrcyB3aXRoIGJvdGggRGV2aWNl
IFRyZWUgYW5kIEFDUEkuDQo+ID4geDg2IFhlbiBkZXBlbmRzIG9uIHg4Ni1zcGVjaWZpYyBtZWNo
YW5pc21zLCBzbyBzaGFyaW5nIHRoZSBjb2RlDQo+ID4gd2l0aCBpdCBpcyBub3Qgc3RyYWlnaHRm
b3J3YXJkLg0KPiANCj4gVGFraW5nIHRoaXMgdG9nZXRoZXIgd2l0aCBlLmcuIC4uLg0KPiANCj4g
Pj4+ICsjaWZkZWYgQ09ORklHX0dFTkVSSUNfTlVNQQ0KPiA+Pj4gKw0KPiA+Pj4gK3N0YXRpYyBp
bmxpbmUgbm9kZWlkX3QgZ2V0X251bWFfbm9kZWlkKGNvbnN0IHN0cnVjdCBtZW1iYW5rICpiYW5r
KQ0KPiA+Pj4gK3sNCj4gPj4+ICsgICAgcmV0dXJuIG51bWFfZGlzYWJsZWQoKSA/IDAgOiBiYW5r
LT5udW1hX2lkOw0KPiA+Pj4gK30NCj4gPj4+ICsNCj4gPj4+ICtzdGF0aWMgaW5saW5lIHZvaWQg
c2V0X251bWFfbm9kZWlkKHN0cnVjdCBtZW1iYW5rICpiYW5rLCBub2RlaWRfdCBuaWQpDQo+ID4+
PiArew0KPiA+Pj4gKyAgICBiYW5rLT5udW1hX2lkID0gbnVtYV9kaXNhYmxlZCgpID8gMCA6IG5p
ZDsNCj4gPj4+ICt9DQo+ID4+DQo+ID4+IFRoZSBuYW1lcyBvZiB0aGVzZSBmdW5jdGlvbnMgbmVl
ZCB0byBiZSBsZXNzIGdlbmVyaWMuIFRoZSAibWVtb3J5IGJhbmsiDQo+ID4+IGFzcGVjdCBtdXN0
IGJlIGluIHRoZWlyIG5hbWVzLiBQZXJoYXBzIHMvX251bWFfL19tZW1iYW5rXy8sIGFzIHRoZSBf
bm9kZWlkDQo+ID4+IHN1ZmZpeCBhbHJlYWR5IGNhcnJpZXMgdGhlIE5VTUEgcmVsYXRpb25zaGlw
Pw0KPiAuLi4gdGhpcywgaXQgc2VlbXMgcHJldHR5IGNsZWFyIHRvIG1lIHRoYXQgImdlbmVyaWMi
IGlzbid0IHF1aXRlIGFzDQo+IGdlbmVyaWMgdGhlbi4gSSBoYXZlIG5vIGdvb2QgaWRlYSBob3cg
dG8gbmFtZSBpdCwgYnV0IGxpa2Ugd2l0aCB0aGVzZQ0KPiBmdW5jdGlvbiBuYW1lcywgaW1vIHRo
ZSBLY29uZmlnIG9wdGlvbiBhbHNvIHdhbnRzIHRvIHJlZmxlY3QgdGhlDQo+IHBhcnRpY3VsYXIg
YXNwZWN0KHMpIHdoaWNoIEFybSwgUklTQy1WLCBhbmQgUFBDIGhhdmUgaW4gY29tbW9uLg0KDQpJ
J20gbm90IGF0dGFjaGVkIHRvIHRoZSBuYW1lIEdFTkVSSUNfTlVNQSBhdCBhbGwuIElmIHRoZXJl
IGlzIGEgZ29vZA0KbmFtZSB0aGF0IGNhcHR1cmVzIHRoZSBjb21tb24gaW5mcmFzdHJ1Y3R1cmUg
dXNhYmxlIGJ5IEFybSwgUklTQy1WDQphbmQgUFBDLCBJJ20gaGFwcHkgdG8gdXNlIGl0LiBJIHdv
bmRlciB3aGF0IGEgZ29vZCBuYW1lIHdvdWxkIGJlLi4uDQoNClRoYW5rIHlvdSwNCkhpcm9rYXp1
IFRha2FoYXNoaS4NCg0K

