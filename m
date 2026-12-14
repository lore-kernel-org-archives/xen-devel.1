Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 520F5606A324
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=igdKwOM9
Received: from list by lists.xenproject.org with outflank-mailman.1530698.1713357 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCIW-00066m-S5; Mon, 14 Dec 2026 20:05:24 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530698.1713357; Mon, 14 Dec 2026 20:05:24 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCIW-00064A-23; Mon, 14 Dec 2026 20:05:24 +0000
Received: by outflank-mailman (input) for mailman id 1530698;
 Mon, 14 Dec 2026 20:05:22 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dmytro_prokopchuk1@epam.com>) id 1xdCIT-0005cU-Rq
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 20:05:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdCIT-00EeLX-8F
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 21:05:21 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204bef-e002-0a2a0a5209dd-0a2a4503e104-8
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:05:21 +0100
Received: from [40.107.159.77]
 (helo=OSPPR02CU001.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204c00-fae8-0a2a45030019-286b9f4d73b2-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:05:21 +0100
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com (2603:10a6:20b:3de::17)
 by MI3PR03MB383131.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 20:05:19 +0000
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba]) by AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba%3]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 20:05:19 +0000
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
 b=sMd3JhFI6DUIOEaME/OhM7KR6py35/dYm74wdLi7Z4TAVF+ki/EM5FOUeWe6iEmIa1p3cij5BrmzzC6Ds8SjxCySEphySXGPjMSPfz42AyXCwENMg6yfIuWX8bzrf6qZFxuSo9V14DinKB9lNEyqbHmg8ZTXCat7Ck2SonMGNjG9RfRrTo5PiUVxwUfqwhkSxpHv3IfXiPip02wXJUiLEUgZYCdlFI8MxpFIlR4c/VtAqKevG9Aeoz+Eh0AIad9bdRG1o/1GH6b2VXl95bU9jPPTsjNr+b9fj7bl0hbvmPjSvrhxuXf8FO1VcVrysNAnbJnH2L/PBd2R14Yw3lr8Ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mEESOF/92+aEkhbQ6urg9nH3qzSyuGj75AOtsRgH7YM=;
 b=h4yo2lFXgWPU2kwYO9YmaAZGGeuWDR0mMHGrM/H28YW5UEM8+wxxi45R4QPe9+vV4CIlCWitNxWo9kV9yYVj77MrcofQ76I44XoDdDD2VDWVGDU7/7PC08tJ1tOm8sqSiWf9CMWGhZpWKFDGexuniTTjy+PEvhPqVwWlj8Rag0+urH5OEmfS59Xi2jqa4jzupy6uxs4x9Tz0cknPhqiUwQDVd/SjXbdXaOESZkTyqmSYSdknKSpkg/gttQo6MXOF5hLwENp4uaRnac9iS59LIOAVTuOkCvACQAOWWXMAeqr4yTqwJKDPKBODuTnNPpyEwHbu/zztlThuho0BRAleag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mEESOF/92+aEkhbQ6urg9nH3qzSyuGj75AOtsRgH7YM=;
 b=igdKwOM9CBd4J9ZLkDFFOTl3SHZietoqXe6VL+Ezs7VShAOgrZVyd+J7iT5PDPhck7W1F1UzEq4JGKweJHlHc+GGI7HeeyYF9DrQo7DWWVwdCfAhMnZrjaPtIdpzqjHNQlHCNYNdeVpmaRSJbSPwGtvLIdlG2nZ+p3NbBzEk2KH0W8v7nH50rDWnnSZXD5ucVwfWzMDp2JRvRJX1EKRSs3hOmGvcGGQ5wMuHpn5Y+r5ZbrjoE4ZrACNGY+ZmioD4JqJyaXpT/zNdJMEZrnFtanRLbaypuvajpK67OaRiGTT6LETnNbF0LRzWIskadKepzec8OZ0o/tVdtaz/SQ98Pw==
From: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>, Jan Beulich
	<jan@xenproject.org>, Andrew Cooper <andrew.cooper3@citrix.com>, Tim Deegan
	<tim@xen.org>, =?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger.pau@amd.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 18/21] x86/shadow: address Misra C:2012 rule 13.1
Thread-Topic: [PATCH 18/21] x86/shadow: address Misra C:2012 rule 13.1
Thread-Index: AQHdjAZs5/FEhli0GUyZcbnj3g6eSA==
Date: Mon, 14 Dec 2026 20:05:10 +0000
Message-ID:
 <338f0076aaca6cd77afae458fa98f3bee75ccb69.1797276215.git.dmytro_prokopchuk1@epam.com>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
In-Reply-To: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
Accept-Language: en-US, uk-UA, ru-RU
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: AM9PR03MB7526:EE_|MI3PR03MB383131:EE_
x-ms-publictraffictype: Email
client-request-id: 36df5463-2829-43ab-bad3-e386960d6017
request-id: c6542192-5fa9-429b-1338-08df5a1d9413
x-ms-office365-filtering-correlation-id: c6542192-5fa9-429b-1338-08df5a1d9413
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|42112799006|10067099003|261102123227099003|261021123027099003|261021121427099003|261009223027099003|261026121527099003|11063799006|38070700021|56012099006|18002099003|22082099003;
x-microsoft-antispam-message-info:
 6QCHXKlXxV0T5zl8egsp3jMrApPMVyObyQRZa/BVql8/gAJYCI/FNl2nSNGAS3pqvoO7ibdIuaRA5htKdCNiZZlz9uiRntAvU1wyl1j4MB/bQm215T7VGB0OWh5RGz4JWIuKOTRiwfk7ddoY5Qq4RVKqsjDxx93FVCQZPRwBfrwIpqBNM+aJHXQTCGx9xyUOqKOl9uKcrj6gHzrPztqs6f5DhyEEWcZdgCs/IvzrHcQwu8yZJvpR3wknuQSFz/xGCSvfphrAOdjzjbxOXcUcF3/im+KpdrxR3qj/dM6mj6icul/giNbp50AhdIZ72BTBHz42XCoi2r+mRz4dC3Tcp+AMbOvmk2v+UAVWmsRBjmMCChkzv1Tp1PKiJ9qILMj8bOQANU8btwliRIOWPNB4lnpfb2EA5vVDzz5JmhKit3CAel5COEc2LtxNIpe6gfbZro+Z9c2vMGpP+9mnDwNucG7Xt+8FCtGZ3TCvupdGLOzQJnY/xGctOamuxDObuIVd0lKjOUDUBRwKo0ZzcV1mm80bufYTaCpmxEcNgp+DnWj2ac5euOKbBo2g1ri2mv6T4PIr0mZNqeBxyidUFik/WguhQ+h/LPLc70H/Kzm+hBxnFuRqD+DgkOjyXAFFCAULUtvrqLgeotaVzZ4mYuQDmEXVy/loLP5gBEFTH1ktM9qjvjM9G/BGMN7ijuMlq6msmDgMmo2qZDrUyGSkpqUt9CNp+y4BwcwQmMxBBsHzsU0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(42112799006)(10067099003)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(261026121527099003)(11063799006)(38070700021)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?TlZQN3ZXbWlmdUhCOEN3YlNJY1psV2FPQkVlRWFZaGFtTkhOdFBMMldYdW5x?=
 =?utf-8?B?elpWSEQxNGNvSk9tYTZwS0tXZ0hoR3B2eTlJbGczdHJMMWFaZEFoRTYyOWRr?=
 =?utf-8?B?UTVtVUhwZUZTUXVoOGlqZE0xV3dacEhyLzZjQnpEcUR4ZmRvSW1PSnVxQndR?=
 =?utf-8?B?WFJzY1ZoNS9QSGhxNXhPdHljcDNENnFVdjBCaXJ2aFJnZFdiWEdYeWl0OG9h?=
 =?utf-8?B?TThqRUtZTHlJdGdPcHJ2RExRV2EzNEFJYlFuWHdZWFdmdlJIZFFCRlc3VDha?=
 =?utf-8?B?UWVlbWxnRFYzUmNsMnc0Ym5PY0NZcEVRaXpDeG42MUxWZHROZHd3NmhOZW1h?=
 =?utf-8?B?WHZQR2pJMzVFMDFwZUsvbjVOQVQyam9xK09HMUgvanRvQ2hldUJUTEtUTVc5?=
 =?utf-8?B?V0hOMU5xOUNEbGlqWmNNeDk3eFRsUGZlR0g3ZFhqbTRpZjF6c3h4NHNTL3gw?=
 =?utf-8?B?MEJLQjZGNHlRMEF1azJjdk41OWU5MDhTeWpqejNYUUhRcmpWRXdqLzdYaGo5?=
 =?utf-8?B?WEJXT1ZOaUVlRjVjME04ek5IQmMrQTljOTRLMC9GaHhZb2dDbkkwek1QbW1q?=
 =?utf-8?B?UWsxdFI0MGlSaWFUc0Z0cU5NdnNlbDl2azU4VTVjY0ljZGhuQ08vOHp4NUN4?=
 =?utf-8?B?Wmx2TlpiTCtURTdaT0JYb0tWRkFMUFREQVR3NWc2UE5tcWJJRk50cnY3WlhM?=
 =?utf-8?B?UDZCcWFnSVU2ZDd2ZEYrdEh2S1p0TlRIT1JFcGFDeTkvd092aWEza2hiSDRn?=
 =?utf-8?B?S3A3UHIwTjc2T01hUmRQR1ZVaERpZ0wyQW5NQ0Rkb3dFTkl5NHlueDRHVmUx?=
 =?utf-8?B?Y2NoSHlDc2V6dEVOazk2Z1dGOGtkdDRkblRneG9BUDlJdHZBMlNBYUlCM3g5?=
 =?utf-8?B?Rk15SkdKb3RiMDlvT2oyVFVwSW5ydHlpMldjTmM3K01JazNHc2gzSGhsc09S?=
 =?utf-8?B?enVtR3RRQWFHcVJ6RkdOQ2VEWGRFbjNNS1Qyb0V1WjBGV1pXbzgrM2hjUGRD?=
 =?utf-8?B?aWFIclNBMUw2SUM3anFkeU5tZ215bDRZUjQ5OXl0Ym5DMFRlRldPSDRSbmU0?=
 =?utf-8?B?RU8yeW5wYTFHMmhMb3NsdklldC8wVDNOcVNFN28xUWpyUjFPMTBPVm5QT1BN?=
 =?utf-8?B?bXZIbTM0amNMdy92c1c2UXJzREpsMloxNDlnYWMwVkVNaEhiWVlYY2FiRDBD?=
 =?utf-8?B?Qit2Z0E1SVlEeGpuVmFJdTVZdFFIOFMrOVI3Ulc1clpQOHY0YUFMcDBwUWox?=
 =?utf-8?B?L0RUQzc0a3pmK014RFEzYlF3ZlBSMExnbDBoTUlabC9UY1NOUm9ieVRLRkNv?=
 =?utf-8?B?SWFzUzZMZUtaQXpXbHZYV2pET2VqMUNFaWNGa1RNTUJSQ1VUKzg2WmFDT3FP?=
 =?utf-8?B?djE3K3huMzRUNnI1WHp0Q1VHVHdjak5Tc3hJOGpxWTM1NHZxU0RUeXk5Z3FY?=
 =?utf-8?B?QjhBdWgxMFl2TTZpK1BGc2xuOVd5bkNrRlMrNy83LzdZZ1BtREUrK3EzVE1U?=
 =?utf-8?B?bm94VG42ZkVYeVovcE9RT3YxaTN6M0cwR3N5cjFoNy9TV20wTFBxNUZsaWdw?=
 =?utf-8?B?Q3lkSDZ1ejZaSDd4VWhvN0VYSTJKQzhUazljd3RhcDhKTS9QVVpYaXdIZ3lS?=
 =?utf-8?B?T0JscVFaUlNoY3hsMTBWdFEyYmxieE1wdThOVFZ5TzJWRkVCa3ZBcS80YXRO?=
 =?utf-8?B?QStaTkVZVlJES0pOa3QwMXJYTjVLYnlYNjRVNGt6UGlkWEwzU2pjbVF3dWh3?=
 =?utf-8?B?Rk1JaEM4YVk3K2NCNWVLaEVBNzFpcStrZHArSTdRMVBXTzBQdUZ0MDRoZndR?=
 =?utf-8?B?SWcrOExjd1N3TENOc1l5V1h1a2tsbmUzdFpvOHBSSWZBOFZ3WDZydCttalZW?=
 =?utf-8?B?TW9pMlk0MnNhS3k2WHgrc00rWDdCZWluNHBLM3FuT243VXFlMStFNDdlNEVQ?=
 =?utf-8?B?T1FrTEJFbmtxQ3JGS1JoV3MzZWEzb2dFRXJtNGhjbHVtNzhVQjNHUzhMWTBI?=
 =?utf-8?B?a0tMbEN3cFBnNTlUSlFaUVU1U0FMMWxzZm5Scng4cFJ4dXppTVQzTytGYzJF?=
 =?utf-8?B?UWgxL1cySlZIZ1hPWXZvMHZQM3ROMjRIcll2OHAyL2ZneGhYbzdJODQ1eUt0?=
 =?utf-8?B?ZVh3aTRJSGF4d3NRNnJVcnY2VkVTdkROeVA0NFNMemJ5eFdUMjgvR1c4cm1M?=
 =?utf-8?B?d3Jsck45OFJ3cllad3QvOW9ucjJ1VVk4NjI0Q2dwdEMwa2grOGpMMDkvcnlt?=
 =?utf-8?B?NFNDdlRCby9uY0M3Z0s0RHlibC8yWU5Wd1lUVkI1anY2NGs1cjArS1E1MFNJ?=
 =?utf-8?B?UUV5OC9aWGhoanZhSzhoMmZFU3N5RlhaQUwwem1IcGQxSHBIZnpGL1JYUm9z?=
 =?utf-8?Q?zYEra7XJOMu1cUUU=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM9PR03MB7526.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c6542192-5fa9-429b-1338-08df5a1d9413
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 20:05:10.4687
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: g6+9SlICeNyJLFZ6AwS4bbgjOzJ6Mk9rvLbcASAqtrdIC6veyNTG+ZRp7se3x33UX/gAnSeW2iaLnCrRa4mZUql9TWfMr5tgnTTIR41lsfE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI3PR03MB383131
X-purgate-ID: tlsNG-33051d/1797278721-6D2D84E9-F36D78E2/0/0
X-purgate-type: clean
X-purgate-size: 4434
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIHNoYWRvdyB0cmFjZSByZWNvcmRzIGNhbGwgdGhpc19jcHUoKSBhbmQgZ2ZuX3goKSBmcm9t
DQppbml0aWFsaXplciBsaXN0cy4gTWlzcmEgQzoyMDEyIHJ1bGUgMTMuMSBmb3JiaWRzIHBlcnNp
c3RlbnQNCnNpZGUgZWZmZWN0cyB0aGVyZS4gQ29tcHV0ZSB0aGUgdmFsdWVzIGZpcnN0IGFuZCBz
dG9yZSB0aGVtDQppbiB0aGUgcmVjb3Jkcy4NCg0KTm8gZnVuY3Rpb25hbCBjaGFuZ2UuDQoNClNp
Z25lZC1vZmYtYnk6IERteXRybyBQcm9rb3BjaHVrIDxkbXl0cm9fcHJva29wY2h1azFAZXBhbS5j
b20+DQotLS0NCiB4ZW4vYXJjaC94ODYvbW0vc2hhZG93L211bHRpLmMgfCAyMCArKysrKysrKysr
KysrKy0tLS0tLQ0KIDEgZmlsZSBjaGFuZ2VkLCAxNCBpbnNlcnRpb25zKCspLCA2IGRlbGV0aW9u
cygtKQ0KDQpkaWZmIC0tZ2l0IGEveGVuL2FyY2gveDg2L21tL3NoYWRvdy9tdWx0aS5jIGIveGVu
L2FyY2gveDg2L21tL3NoYWRvdy9tdWx0aS5jDQppbmRleCBjNWYwYjA5NDgxLi5iOWY3MDk2OWRi
IDEwMDY0NA0KLS0tIGEveGVuL2FyY2gveDg2L21tL3NoYWRvdy9tdWx0aS5jDQorKysgYi94ZW4v
YXJjaC94ODYvbW0vc2hhZG93L211bHRpLmMNCkBAIC0xOTg2LDYgKzE5ODYsNyBAQCBzdGF0aWMg
dm9pZCBzaF90cmFjZV9nbDFlX3ZhKHVpbnQzMl90IGV2ZW50LCBndWVzdF9sMWVfdCBnbDFlLCBn
dWVzdF92YV90IHZhKQ0KIHsNCiAgICAgaWYgKCB0Yl9pbml0X2RvbmUgKQ0KICAgICB7DQorICAg
ICAgICB1aW50MzJfdCBmbGFncyA9IHRoaXNfY3B1KHRyYWNlX3NoYWRvd19wYXRoX2ZsYWdzKTsN
CiAgICAgICAgIHN0cnVjdCBfX3BhY2tlZCB7DQogICAgICAgICAgICAgLyoNCiAgICAgICAgICAg
ICAgKiBGb3IgR1VFU1RfUEFHSU5HX0xFVkVMUz0zIChQQUUgcGFnaW5nKSwgZ3Vlc3RfbDFlIGlz
IDY0IHdoaWxlDQpAQCAtMTk5Nyw3ICsxOTk4LDcgQEAgc3RhdGljIHZvaWQgc2hfdHJhY2VfZ2wx
ZV92YSh1aW50MzJfdCBldmVudCwgZ3Vlc3RfbDFlX3QgZ2wxZSwgZ3Vlc3RfdmFfdCB2YSkNCiAg
ICAgICAgIH0gZCA9IHsNCiAgICAgICAgICAgICAuZ2wxZSAgPSBnbDFlLA0KICAgICAgICAgICAg
IC52YSAgICA9IHZhLA0KLSAgICAgICAgICAgIC5mbGFncyA9IHRoaXNfY3B1KHRyYWNlX3NoYWRv
d19wYXRoX2ZsYWdzKSwNCisgICAgICAgICAgICAuZmxhZ3MgPSBmbGFncywNCiAgICAgICAgIH07
DQogDQogICAgICAgICBzaF90cmFjZShldmVudCwgc2l6ZW9mKGQpLCAmZCk7DQpAQCAtMjAxMCw2
ICsyMDExLDggQEAgc3RhdGljIHZvaWQgX19tYXliZV91bnVzZWQgc2hfdHJhY2VfZ2ZuX3ZhKHVp
bnQzMl90IGV2ZW50LCBnZm5fdCBnZm4sDQogew0KICAgICBpZiAoIHRiX2luaXRfZG9uZSApDQog
ICAgIHsNCisgICAgICAgIHVuc2lnbmVkIGxvbmcgZ2ZuXyA9IGdmbl94KGdmbik7DQorICAgICAg
ICB1aW50MzJfdCBmbGFncyA9IHRoaXNfY3B1KHRyYWNlX3NoYWRvd19wYXRoX2ZsYWdzKTsNCiAg
ICAgICAgIHN0cnVjdCBfX3BhY2tlZCB7DQogICAgICAgICAgICAgLyoNCiAgICAgICAgICAgICAg
KiBGb3IgR1VFU1RfUEFHSU5HX0xFVkVMUz0zIChQQUUgcGFnaW5nKSwgZ2ZuIGlzIDY0IHdoaWxl
DQpAQCAtMjAyMyw5ICsyMDI2LDkgQEAgc3RhdGljIHZvaWQgX19tYXliZV91bnVzZWQgc2hfdHJh
Y2VfZ2ZuX3ZhKHVpbnQzMl90IGV2ZW50LCBnZm5fdCBnZm4sDQogICAgICAgICAgICAgZ3Vlc3Rf
dmFfdCB2YTsNCiAgICAgICAgICAgICB1aW50MzJfdCBmbGFnczsNCiAgICAgICAgIH0gZCA9IHsN
Ci0gICAgICAgICAgICAuZ2ZuICAgPSBnZm5feChnZm4pLA0KKyAgICAgICAgICAgIC5nZm4gICA9
IGdmbl8sDQogICAgICAgICAgICAgLnZhICAgID0gdmEsDQotICAgICAgICAgICAgLmZsYWdzID0g
dGhpc19jcHUodHJhY2Vfc2hhZG93X3BhdGhfZmxhZ3MpLA0KKyAgICAgICAgICAgIC5mbGFncyA9
IGZsYWdzLA0KICAgICAgICAgfTsNCiANCiAgICAgICAgIHNoX3RyYWNlKGV2ZW50LCBzaXplb2Yo
ZCksICZkKTsNCkBAIC0yMDcwLDYgKzIwNzMsMTEgQEAgc3RhdGljIGlubGluZSB2b2lkIHNoX3Ry
YWNlX2VtdWxhdGUoZ3Vlc3RfbDFlX3QgZ2wxZSwgdW5zaWduZWQgbG9uZyB2YSkNCiAjaWZkZWYg
Q09ORklHX1RSQUNFQlVGRkVSDQogICAgIGlmICggdGJfaW5pdF9kb25lICkNCiAgICAgew0KKyAg
ICAgICAgZ3Vlc3RfbDFlX3Qgd3JpdGVfdmFsID0gdGhpc19jcHUodHJhY2VfZW11bGF0ZV93cml0
ZV92YWwpOw0KKyAgICAgICAgdWludDMyX3QgZmxhZ3MgPSB0aGlzX2NwdSh0cmFjZV9zaGFkb3df
cGF0aF9mbGFncyk7DQorI2lmIEdVRVNUX1BBR0lOR19MRVZFTFMgPT0gMw0KKyAgICAgICAgaW50
IGVtdWxhdGlvbl9jb3VudCA9IHRoaXNfY3B1KHRyYWNlX2V4dHJhX2VtdWxhdGlvbl9jb3VudCk7
DQorI2VuZGlmDQogICAgICAgICBzdHJ1Y3QgX19wYWNrZWQgew0KICAgICAgICAgICAgIC8qDQog
ICAgICAgICAgICAgICogRm9yIEdVRVNUX1BBR0lOR19MRVZFTFM9MyAoUEFFIHBhZ2luZyksIGd1
ZXN0X2wxZSBpcyA2NCB3aGlsZQ0KQEAgLTIwODMsMTIgKzIwOTEsMTIgQEAgc3RhdGljIGlubGlu
ZSB2b2lkIHNoX3RyYWNlX2VtdWxhdGUoZ3Vlc3RfbDFlX3QgZ2wxZSwgdW5zaWduZWQgbG9uZyB2
YSkNCiAgICAgICAgICAgICB1aW50MzJfdCBmbGFnczoyOSwgZW11bGF0aW9uX2NvdW50OjM7DQog
ICAgICAgICB9IGQgPSB7DQogICAgICAgICAgICAgLmdsMWUgICAgICAgICAgICA9IGdsMWUsDQot
ICAgICAgICAgICAgLndyaXRlX3ZhbCAgICAgICA9IHRoaXNfY3B1KHRyYWNlX2VtdWxhdGVfd3Jp
dGVfdmFsKSwNCisgICAgICAgICAgICAud3JpdGVfdmFsICAgICAgID0gd3JpdGVfdmFsLA0KICAg
ICAgICAgICAgIC52YSAgICAgICAgICAgICAgPSB2YSwNCiAjaWYgR1VFU1RfUEFHSU5HX0xFVkVM
UyA9PSAzDQotICAgICAgICAgICAgLmVtdWxhdGlvbl9jb3VudCA9IHRoaXNfY3B1KHRyYWNlX2V4
dHJhX2VtdWxhdGlvbl9jb3VudCksDQorICAgICAgICAgICAgLmVtdWxhdGlvbl9jb3VudCA9IGVt
dWxhdGlvbl9jb3VudCwNCiAjZW5kaWYNCi0gICAgICAgICAgICAuZmxhZ3MgICAgICAgICAgID0g
dGhpc19jcHUodHJhY2Vfc2hhZG93X3BhdGhfZmxhZ3MpLA0KKyAgICAgICAgICAgIC5mbGFncyAg
ICAgICAgICAgPSBmbGFncywNCiAgICAgICAgIH07DQogDQogICAgICAgICBzaF90cmFjZShUUkNf
U0hBRE9XX0VNVUxBVEUsIHNpemVvZihkKSwgJmQpOw0KLS0gDQoyLjQzLjANCg==

