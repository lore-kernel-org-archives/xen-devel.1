Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6CB7606A334
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 17:59:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=gvkuJe3G
Received: from list by lists.xenproject.org with outflank-mailman.1514809.1705618 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZXYy-000577-9u; Fri, 04 Dec 2026 17:59:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1514809.1705618; Fri, 04 Dec 2026 17:59:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZXYy-000570-6F; Fri, 04 Dec 2026 17:59:16 +0000
Received: by outflank-mailman (input) for mailman id 1514809;
 Fri, 04 Dec 2026 17:59:14 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <kevin.lampis@citrix.com>) id 1xZXYv-00056e-RQ
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 17:59:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZXYv-008mEZ-0R
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 18:59:13 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <kevin.lampis@citrix.com>)
 id 6b12ff45-bab6-0a2a0a5309dd-0a2a4509ac28-44
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 18:59:12 +0100
Received: from [40.93.201.33]
 (helo=CY3PR05CU001.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <kevin.lampis@citrix.com>)
 id 6b12ff6f-be1a-0a2a45090019-285dc921a1fa-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 18:59:12 +0100
Received: from BY1PR03MB7996.namprd03.prod.outlook.com (2603:10b6:a03:5b2::8)
 by CH9PR03MB896432.namprd03.prod.outlook.com (2603:10b6:610:311::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 17:59:08 +0000
Received: from BY1PR03MB7996.namprd03.prod.outlook.com
 ([fe80::5068:e1b5:b478:8d07]) by BY1PR03MB7996.namprd03.prod.outlook.com
 ([fe80::5068:e1b5:b478:8d07%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 17:59:08 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=citrix.com header.i="@citrix.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:x-ms-exchange-senderadcheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v6X7yEWbNW1NQlKPwEQeneAQ95F+6hVdL8ipnBT8TMWlohUBszwKgUln/Jr5R5rdD9qDHA2l7NTxc1agl+wfnwz9v6MDR6H2BWwO/z2S4K7hvL+mlrpfuIScf8RNfTj1p+ytd3THqmfXIis/GavFBs/fpVPXXtXernpKPKoT+APzZxIq2Aqdo1vcz7wocFBIJ1hB9XKASuVlTAYSpkiO8Jx0KDW4aYiFCGiNW1xhMT3TtEim56foANDR50sPolsfuZ1P5rEFHv4H1qTGwF2zfPCwPbR9DmxiopRGTyUCvvHpROgpy9VkW9PfG1ZJdBR8Rm4giiaWO74WTOC0JJhVdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uer6qYIRiEoiq8IdcCjrzCzMW7dSBRyUnd1rHGjO/pU=;
 b=OEi0CwWQuWZY8UkJNh/xaBKRse/vxMwixWriN1Cvc3jYYpY8deD9lRplo9wHNxxk7Oo5/sokvzW39P2Eic21NnRJPM8DyipN2/OhvsAUEHiAEIVGT97LMRYHaOthcBUNvA36slLjlC/c1+VB5W2JTJIQqJ4XJTDUGXxdfnRu/+TpISIArZcUKaV6jtNsyGm/kS7GZp4rWlDKkOOzqW7j7PK7fMnqolC2VQZj1lmeCsrlDAP1H8uPc90Tw+AZJPUV/uetlT9mChobckCroYqbAaG2VXIrJgGIhWE88M4KBozswjfyDe0ZvOLggNyonUO+oayeDiVdkdi10oC4cvY3JA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uer6qYIRiEoiq8IdcCjrzCzMW7dSBRyUnd1rHGjO/pU=;
 b=gvkuJe3G5AgUDKVZIn6wECXgsBKj78moI201SSu7JFoLB4eIdj0Kcm8nKnvoQs+h/cLJcp53gUqw7xvTrbyg6BLi2x2XvsYdvZ2iPkPzT8uGW/Oyv/QsjYLN3CUS1KI5//IvzmMztc0JzP7WM7C0o0TvbCpRLRbRj48qU0B/6bQ=
From: Kevin Lampis <kevin.lampis@citrix.com>
To: Jan Beulich <jbeulich@suse.com>
CC: Andrew Cooper <andrew.cooper3@citrix.com>, "roger@xenproject.org"
	<roger@xenproject.org>, "teddy.astie@vates.tech" <teddy.astie@vates.tech>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Subject: Re: [PATCH v7 2/2] x86: extend do_mmu_update() to support returning
 the old PTE value
Thread-Topic: [PATCH v7 2/2] x86: extend do_mmu_update() to support returning
 the old PTE value
Thread-Index: AQHdgoqQVotg82e/lkG/kvPuWHBlFLdK9B8AgAIKio8=
Date: Fri, 4 Dec 2026 17:59:08 +0000
Message-ID:
 <BY1PR03MB7996CABA5BA4A49D24E662A5F34A2@BY1PR03MB7996.namprd03.prod.outlook.com>
References: <20261202182536.2452477-1-kevin.lampis@citrix.com>
 <20261202182536.2452477-3-kevin.lampis@citrix.com>
 <6ee7386d-6e2a-43d2-8d49-dfc9e0de32fa@suse.com>
In-Reply-To: <6ee7386d-6e2a-43d2-8d49-dfc9e0de32fa@suse.com>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BY1PR03MB7996:EE_|CH9PR03MB896432:EE_
x-ms-office365-filtering-correlation-id: 78263c35-98a1-4e6b-98a9-08df52304b2c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|38070700021|10067099003|56012099006|261028144727099003|261022105027099003|261021135927099003|261026140227099003|4143699003|11063799006;
x-microsoft-antispam-message-info:
 J0STpsVBFqtleRP39TP1Kl0375VBxEWV/DCt/7Gr3wl8+zfuKKU9+T1NZarhY0E2H9X6+TLjle7LbjrmxbpGR1K/T4hrQnD1HjTz5Oyzvb0YLqVWEtCP99Qt3O2WaBgP9INlAp0xf2JoMZCMjBJA64pM+1LmKBlRVBGAaMpzgxTYbpeGmgWsATgoac4qODKQxlZOeB39PBNgPFSj9kvTcoi/B8A4rR5BEo8msO6hm59oRBKuRaxHkhycOmymKTca8JkPVWC636eUAIMciUBYxsFzDFb91Qu9sGIllByMxQTCuQjN1ECIQwlJbBIF57sJbJyiIjrpoIU0OqmpMeJF2Xq/HqtBbOLRj560n1IU2hJWEvzbveTZZdRppTI2j2ac1scBtX1HqM/lwUZp8ZcgiSyfp+07c0nhKrwyLpHlUYg0TYkhQLh7yvRQwoAJlrHQgGtFoHEETGexpN5EBU93F6uk3yqzY8k3SUxtWyhS9HXaGeUtU2s7EkxjbZ+gb8+o1X7dGbmk2HOomnFCC4NK+hkhTMVSU+vMx6WzVxSZmTDwL+c98QFZ7dFhmWBnsOEVLYRh0In7kPSkv9FuoogTvpUBFhMs/tBFGUm012up3/H4YrjM0wtkZ80u2xyWW6ReZXdpZx1wLyzNp6HgJwmyMrc4B5PsFCAFXOhJKAbotyPMs9xOZyM+JZH1TYu5Z7J/X/PEFBv1RD1u+mBqlcBTJXHaNJkvqDjdjKECXmUDzvk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BY1PR03MB7996.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261021135927099003)(261026140227099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?OmTbutZI8d6Z4J+gWtTdNtdE9FsnWJDIosWVolDHpxlElJa90DJtpWSiDR?=
 =?iso-8859-1?Q?nhiDrq8z/PhxvA5Yd8GH/hDZQkaCH2KajtgdC6RgWIgUQ3Gxt1FYDkDw77?=
 =?iso-8859-1?Q?xijtxIbvPG70zNGxnBc5tkRjonti8E0mG3cLg0RtQa3WYPavzXxKO2QkhS?=
 =?iso-8859-1?Q?bC7GhVIuQiJdU9IuQb348dNG3oWVSuuTDU1Cl1lQtKGNz1wvGfQjQZK6m2?=
 =?iso-8859-1?Q?jyZDeTzkjI27CgBSoBN+t404F298h7QF2L6Uf7t3Zh5s1iEdcFb8cMdHSw?=
 =?iso-8859-1?Q?BQZfKFCdANvsfzJq3B2w1wTv/RgdmzgZjhzZsjDmkUrsFjFhapjA9puWOV?=
 =?iso-8859-1?Q?N0cCLhmB2DZa5YeXsKjKpfkSDlLLGvDaH8ZrhiFM7bUq+EuVn8zRayvTob?=
 =?iso-8859-1?Q?o4RFNZhBP6REoVgQ8kLzxQfvnPDLipfn5Mj3v5FJ2EduukkLD/c1LZdvqh?=
 =?iso-8859-1?Q?ofbL+xeZ5/OoXzuGNBMRPY3CYYM6X1z1h3AgOao8GbHF91dthFQkQuRqGt?=
 =?iso-8859-1?Q?HZq2ie/59un+p0x9O8V2nKLEkCVAAp77Pb+LNAquJ3ETQPUaEKTk7FwAKH?=
 =?iso-8859-1?Q?Ncj74k6lmd61euBZjGK0QrAAsYQjGpqXbYPKQ1D0ZNlmlcE+jUzqeBweuK?=
 =?iso-8859-1?Q?kF2jxfVQ+T9mE54zjf/+w7uTy5wUOaDYkVIZwBNlFdZZ6BbPFIKRfMaVnt?=
 =?iso-8859-1?Q?MV5cYgAsznaJty3muJ5LmMz4lIKEwTQDrTHrvJKKJCnYVTPJHQiNSl9A6J?=
 =?iso-8859-1?Q?dDWZclWyisojwJfYDkun1IJ0Dw1YN5HbQ+M3uA4rqOiiSYaA06tnIPXY0h?=
 =?iso-8859-1?Q?2FeCWYWlFxc0XeG5QO6WdRXCIHdf+OctvfMKVN5U7IY7edFYLaABBShK5P?=
 =?iso-8859-1?Q?QE+gV3kh4QE52fuVy+g1NnxoH7ioTucQeOb3T/UFtJE6QOsfPXQ0+ctWid?=
 =?iso-8859-1?Q?Nz0K9rBRzRsOV44vVMffl36lwMFQ9FmLE+6PHyHXQBEZjGDXkYE7VY7dXV?=
 =?iso-8859-1?Q?sVWhJucYUVlIzaYoV2jw6LdCrtqXUC4vqvVuSpjvL2+t3ELkOIaX+Lgwin?=
 =?iso-8859-1?Q?TAVlXpoI7TrlQ+eTRFk+M9AUj5wzvaPfLXSxoAy2nDJATjlKDGuWp+5lNw?=
 =?iso-8859-1?Q?/JkyzTxmVcSGui4Okk6qI6ohcQacMgIBsnMfUj1sLdYKiId0UjqoseXbQK?=
 =?iso-8859-1?Q?jEq2/aZa2jQLzwoFYRAcDUz78ForXYiR/FN8+AoCbntlnnD+rpbk4K3EBL?=
 =?iso-8859-1?Q?hqWiYuf53HgNFxobGuRNddE9pGrwye3vAj9LwsgztE89tKDt2XFHLDxLJv?=
 =?iso-8859-1?Q?+18YMkwwLU7Tfvq3OPaYI3iK+86tHA3GCBDBgkyTGqgQeWkcKd4BtWAnWT?=
 =?iso-8859-1?Q?fZ6wMIryxdS90jpOR435pUNB+4nPulmsENW8Ks73jEkJufdeCrsZrM+9+Q?=
 =?iso-8859-1?Q?SYYZFO8Rj0xYOH0h+S/SNNFGBdt04dyuOZU37A58gMkB/02gKOsficHQfR?=
 =?iso-8859-1?Q?GuShnfvjKmsi6fJrcfbe2sFmX7o8oc8i7LhXLImkKdHhVbJq15yrHJT4oA?=
 =?iso-8859-1?Q?4X4HG4OlPh8Cq0WuXikPMw10F2yHuuoGkV+SUz7YD5iTFrAj++Du0Nbp0v?=
 =?iso-8859-1?Q?H2taIoaoOq6gStCoySlEYcVodrGnIcr2ePVmLoz3dqQCwrqXVRcPjTLmIu?=
 =?iso-8859-1?Q?UgetmsoRDCeA1G1LN+DutJYKeC99M84Vit6Mf8GnOzVN61Jh1tNpREi1h9?=
 =?iso-8859-1?Q?26zKuf0y/q/d6hmgv9yGl16+Vv2xLcm/9VLONvPKly0myqr6Zp30gULEy6?=
 =?iso-8859-1?Q?vU85rUyj7g=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BY1PR03MB7996.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 78263c35-98a1-4e6b-98a9-08df52304b2c
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 17:59:08.2944
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4PBEkekcn68/F1GwTdk8QlJoM3OVheb+27aCssSd65Ph79WZKbtBH+THpw9r+UFNutaCXrCOQ74iiczLicYRTQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR03MB896432
X-purgate-ID: tlsNG-bad1c0/1796407152-3BAD0034-F23267E0/0/0
X-purgate-type: clean
X-purgate-size: 436
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>... keep the newlines, yes, but you placed the figure braces wrongly.=0A=
>We want the blank lines to _separate_ the case blocks. With the=0A=
>adjustment:=0A=
>Reviewed-by: Jan Beulich <jbeulich@suse.com>=0A=
>Yet as said on patch 1 - a little more care would be nice. =0A=
=0A=
Sorry I thought the purpose was to avoid churn, I forgot that the braces ar=
e new.=0A=
Please fix on commit if there are no new patches thanks.=

