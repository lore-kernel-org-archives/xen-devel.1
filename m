Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 671FD606A335
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:18:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=pzel/La7
Received: from list by lists.xenproject.org with outflank-mailman.1521885.1709407 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbgqI-000586-DO; Thu, 10 Dec 2026 16:18:02 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521885.1709407; Thu, 10 Dec 2026 16:18:02 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbgqI-00057R-7V; Thu, 10 Dec 2026 16:18:02 +0000
Received: by outflank-mailman (input) for mailman id 1521885;
 Thu, 10 Dec 2026 16:18:01 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Oleksii_Moisieiev@epam.com>) id 1xbgqG-0004tf-UI
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 16:18:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbgqG-0024zG-Al
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 17:18:00 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Oleksii_Moisieiev@epam.com>)
 id 6b1ad0b1-8faa-0a2a0a5109dd-0a2a4503ea8e-30
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 17:18:00 +0100
Received: from [40.107.130.81]
 (helo=MRWPR03CU001.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Oleksii_Moisieiev@epam.com>)
 id 6b1ad0b7-fae8-0a2a45030019-286b8251fd08-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 17:18:00 +0100
Received: from GVXPR03MB11113.eurprd03.prod.outlook.com
 (2603:10a6:150:2a9::22) by VI1PR0301MB6654.eurprd03.prod.outlook.com with
 HTTP via P2P; Thu, 10 Dec 2026 16:17:57 +0000
Received: from GVXPR03MB11113.eurprd03.prod.outlook.com
 ([fe80::13a1:97f6:9d2b:f8cf]) by GVXPR03MB11113.eurprd03.prod.outlook.com
 ([fe80::13a1:97f6:9d2b:f8cf%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 16:17:57 +0000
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
 b=v9eOlpv+2Nyb7X/p4JybNvOPWxneLyrefdTnyVHFC64Ewfn0vdXiRzqkUSI+rdPyYNz3YTJHgcex7w8So7s9L1ipTGp5mbeiDDqr/TS7nMFSIgp0hgao/oKGEa80e5VxNmbYKItgbU4CU5KMjc+gGicRgZwVI79GW1z9on4bTkyIOg278bvcP84NBr8RH6ekNf7qK2LprD8GEGooMJ1JQR4vTA+0Seemzx6e7QkYY9tZyk45VUD0z7ABYWnhtjw8LtbgeuPmBllPwB8u4ZQPmEgqTOSF15SbzCUwBNcbZDdYt6P2EsXEsWUDAwXF07dkiot29yYisFMzWDog33FkSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Fgg9cHMriHhGOg+Y24vzMOHf2dI+HJEpVRu9jm6g36M=;
 b=YuxE/S/qfknDaPPUeMcKFGDodVIOCh+DpLVY7+gOVCqVfS3qpSt6KB/8JFDRDu0d3jv350KAxxVHMbEmKkNed8TreU+NaIt8yJUetHcjcqwF/RtmJBc45T1vJZeRowCk/eWwDDeMBoUVKwin9Cbxvvp1sTX/7G8K6+eK4ipYJPiuNZG+I2BEl5bvWSI6ffIcR6u6yau1e+XFpoUM+kNFDB2tQJFHb3yXmetec8bG6BsM1xGDrJIsU1sy1sJIh8MOneu3SEsTZ5CwcWqbkNaJ/UnXOq8BzdPufmnO7RmBcVsR3BnIGbVpIYrW2NBw/iLUToHoBjNHQx64AOWUYrK0qg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Fgg9cHMriHhGOg+Y24vzMOHf2dI+HJEpVRu9jm6g36M=;
 b=pzel/La7WXLjwwuLc3pw/2KQY5difJ7lJ3CvyPS8oELosZILa8HSF3W6VDrVECKZPn/72k3UGZ7e2tRGLIM5Je7Epngom6/W9JiFFFx76KT6CX0pwBO9WtQZpi4rRxMjLTdJ7CwKAnQcVeAXqkl5L/Rc/RlGvqesLk4pYnD8j9DZPY10uDbx+BQjTC7NzIH/hSY4GUKPT1i/w5jPfLwuB5Pl5QODu9YgqkQ75M26eB7vSrZK6z72irPBY/VLdjAjjHHGPym9Qf/37rU3Y45UUh6jEqgrG90oxhqroMfEwkMM9aOBHFYQH28oq64vIyOkfMKTPDZMfOfS2zobsdB7fA==
From: Oleksii Moisieiev <Oleksii_Moisieiev@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, Bertrand Marquis <bertrand.marquis@arm.com>,
	George Dunlap <gwd@xenproject.org>, Jan Beulich <jbeulich@suse.com>, Juergen
 Gross <jgross@suse.com>, Julien Grall <julien@xen.org>, "michal.orzel |
 Guest" <michal.orzel@amd.com>, Nick Rosbrook <enr0n@ubuntu.com>, Oleksii
 Moisieiev <Oleksii_Moisieiev@epam.com>, =?iso-8859-1?Q?Roger_Pau_Monn=E9?=
	<roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH v17 3/6] lib/arm: Add I/O memory copy helpers
Thread-Topic: [PATCH v17 3/6] lib/arm: Add I/O memory copy helpers
Thread-Index: AQHdiMIEMN9q4nPr3EaPUTtnBO1/JA==
Date: Thu, 10 Dec 2026 16:17:57 +0000
Message-ID:
 <7b11ad82040116985f170fbe8bf2132263a25a81.1796919361.git.oleksii_moisieiev@epam.com>
References: <cover.1796919361.git.oleksii_moisieiev@epam.com>
In-Reply-To: <cover.1796919361.git.oleksii_moisieiev@epam.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: GVXPR03MB11113:EE_|VI1PR0301MB6654:EE_
x-ms-publictraffictype: Email
client-request-id: 5b239d67-aa57-43b2-ad0b-b820f13cd820
request-id: 1e5cabcb-6783-489b-0c5f-08df56d92703
x-ms-office365-filtering-correlation-id: 1e5cabcb-6783-489b-0c5f-08df56d92703
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|376014|7416014|1800799024|23010399003|18002099003|22082099003|38070700021|260925022911599003|10067099003|260925021311599003|260925021911599003|261022115727099003|261022075727099003|261022113327099003|261021133027099003|261022105027099003|261021135927099003|261009223027099003|261021130227099003|261102123227099003|261021121427099003|261021123027099003|261026121527099003|261026135527099003|261026140227099003|261026130827099003|261028144727099003|11063799006|56012099006|3023799007;
x-microsoft-antispam-message-info:
 vgIClVKoQYVctin9cHL8ub7X86P47/6WT044b6+3X8NBWtw1zkXmmVg63tQM4vcKEC7g5iBRb2QMkXRJHWX6hYxtd11UZJ3sOW7NIL8wJuM2zz775t4ZnfraL0Bdem19bTcclOJKtjqflznS27kSS5hqRhnCqre0uKMB6AfS4Gp9Hd8BtD4xdg7BNIPX26W/Wl9/JM69yI58ia4d8nWylvJ2VQM06HZWMQIDZ+mk5rK35a53IwI1C6M6WhxPSrcLaqLCvZVNZe6MAD0+39agsvV7t7oH1spTx8w5b6AWitJPAppU+Ac447PzE8eLDKXTa8JE5T8mntBAfCahOVwYiAtKtEowgPUCqYo76KJOjb6Wt6Q9kYZReGnyylD9pS01FuSKeVB9hEDd1jVYbDBjvv3cUG6CZrxlYGNq4gg4xXDkrU+JbmNjkpQn4bNy7/E/0E8kT9xp0UYwr0VmWNRd6j094hvVrPymo5Y5S1SPBo/amZfOkUwrEwiMe0w9HHONeBViNG/AZPYxx5ph8UJMx173ZTbdDmY/gDRG0bq9vr+7I47TsPzDHAepUjhercRVfDaL81xBqSbyCKVmgBkYVbSBKGi3WV+O9PWUpOedjRP22p5kKy+I+PYNB9xHivCtzVPR+eGaPnJ+oTA4tFpri6GUeW9+CnH8w4zDC2zTCrq13R4cdz7LUv6uifFHRK/CKH6n58zrKBqoEHL1wsH/QP2t5Q1MiNJ7h6+WFEa3Wkg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(1800799024)(23010399003)(18002099003)(22082099003)(38070700021)(260925022911599003)(10067099003)(260925021311599003)(260925021911599003)(261022115727099003)(261022075727099003)(261022113327099003)(261021133027099003)(261022105027099003)(261021135927099003)(261009223027099003)(261021130227099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026135527099003)(261026140227099003)(261026130827099003)(261028144727099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?FB+BRlOWHdMqI0uYUhbTJMq7cF6iy+a6QlP2cX2RR/xdJ11AQZfT6A1gAI?=
 =?iso-8859-1?Q?j1xvbhe7TMGoMmyxDQz+ajBrwUqHlLaqPc04rMuCmo/kL0WnvToMA4MbuS?=
 =?iso-8859-1?Q?BZD37oGFm3/NWT8JS8eSMyQVlNEutmZoKljY5fvsDszg1gfISSAYx/aH0X?=
 =?iso-8859-1?Q?C8nvcSYba5an0gB6bFY+jHlO3cB2UECaIIbnBE2SMBcrydINGU3Fd5Ckuk?=
 =?iso-8859-1?Q?BOhF34+imA7hO2xO9etAT9Qbt6qZS2j7LWYOGGAudljt3dYK8rKSAnDud6?=
 =?iso-8859-1?Q?n6gqLJL9x2h8RyyRwGdgLRjJrttDanUSbTr0ghOKHP1XqeLYhJgr42u/2h?=
 =?iso-8859-1?Q?rFT2ClA/mwYHJnlqa65hCJNONuTtHMyCMPbaSG0G4H65Jx6E2pUFCWto0S?=
 =?iso-8859-1?Q?T0s7FBhkvbUfREbuZ3JcCKAhmdJBttZYL6HNg4KBqjdJ+qHQblUOJxXlV+?=
 =?iso-8859-1?Q?Gbq84HPYw8FTK3c2tPJMjR1Qp8MKnuU1bhmkPQJSkNkwIfHutgkIC4WipI?=
 =?iso-8859-1?Q?FKWJTQz7d/2MAyC/eha4iYdGpJL4Ul7pN5x4X27+ziUatDECuHQgDe/wIl?=
 =?iso-8859-1?Q?5bP2aeeKCO2U6Vo1jn97xFwL1xeM4rsey7uxsecBQCc4yIvazI8R/24DTh?=
 =?iso-8859-1?Q?NBYRDtRrjgd+HF18CScC3sjZRtBQgOQO2Gy/mH4KZwKdqxtzOQCviPaO1Y?=
 =?iso-8859-1?Q?DmX001p0MEGJom6+g1v6DUV5dRrZUEe9GM1yUETBzmfV7R1bmzkFylNXz3?=
 =?iso-8859-1?Q?LeCaCrqw6q3LUB6Ed9SGUoYHpXjfjiU3vjCMDat3bhZBpQEjYUfezc72eO?=
 =?iso-8859-1?Q?krvAySiAhIW9rqZceYhBd0AVlcJ3e7/QfRqQNweGnsS0oCrYFt3Pf/nfm5?=
 =?iso-8859-1?Q?lR+Yc841KRDq6izaWeVxGUUeZrQw/p/uLgSkYeDZHyNuxLnp3m6mMzUd10?=
 =?iso-8859-1?Q?+raxeazHXZfj8YU6O8r/b7k8TO9hGiu8/v0VnwSdkJ5zV/v19p/PxLzb0Y?=
 =?iso-8859-1?Q?7vypBj/U/9lw0ln+h4GhXOvHsiWAluKNIm8nTNasSYVaV/sNALPJrPX2e2?=
 =?iso-8859-1?Q?qxXzudj4AwBlz+FRkkc3KFvvQXGeRzVmLRnthwuBoFI9PD7seylRarcZeX?=
 =?iso-8859-1?Q?Vntf9g+r99zAZSBxJbSo6BheTHC23/JHuZ472d8GJg/nN34vTNfavYhTQf?=
 =?iso-8859-1?Q?Vf+qWu958b0Y9QoPYkofksF/A+eKB0esoIL+tnlvp8SNAyGa/RP5YVfF95?=
 =?iso-8859-1?Q?nFpg5zhh+cGCUdQf6KelovzFCF/PW/tzpi0Yh8bGLB1n5EVTQJSe7MvMYo?=
 =?iso-8859-1?Q?Pp0hjX0HvEYarey/3mPQx8ZVgVeydqiaQ2my1GhWa8Utr0RAgkyh7NIkOo?=
 =?iso-8859-1?Q?aNgK0WZuIGw8Hsw10xV+akvWoc/wj5ojnIquNDid6+70jkWRXkiESlIeRZ?=
 =?iso-8859-1?Q?sQ3kSxOvYaFg/s31GLnSjhz3zfS4rb+nuqXe9BvhGXuhxf+6irNr0Ay4T6?=
 =?iso-8859-1?Q?KUXlylrB5u+037r9uxz+9Ek0Bm9mDS3w/mNBoTT9BF3kQ9KQLcCiX/yAGT?=
 =?iso-8859-1?Q?LbwcCoyoCP/iVGiisOejRomuL8f8AR1BCM91agC1GosYSOHrs0tHaIY6US?=
 =?iso-8859-1?Q?maaK6gJP2wvsdQbvS/W+SyxJK77APnt6phkVDfuCENSCgpwo1vaZ/Mlfuk?=
 =?iso-8859-1?Q?Ag8pplTqdJMaKKkt16TvedDnZh1hNvSOJh5XWnYhtHwPaf4gVZjVXet9C4?=
 =?iso-8859-1?Q?0P+UevNkcP9/FZ0YavKwLEdrWF0+2Ko3MN5WVR7S9EEDs8N3YuUrBzAwyk?=
 =?iso-8859-1?Q?H5vdVgZEQ4fSI7cUnw2yt8+U9+VBTus=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: GVXPR03MB11113.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e5cabcb-6783-489b-0c5f-08df56d92703
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 16:17:57.1755
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: aKfn4bmEixW7B9kXDBuofq+47Hk0V8ggb59qT/q+87FjFNjg31cx6uq3jyRBpx68KAm81rNnHV0M4fgqLbWevfj5Ifs3IhyEKA86djNKfSU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR0301MB6654
X-purgate-ID: tlsNG-33051d/1796919480-76AF94E9-E33E66E0/0/0
X-purgate-type: clean
X-purgate-size: 10172
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Introduce memcpy_fromio() and memcpy_toio() helpers to copy between
regular memory and a memory-like I/O region on Arm. The generic
prototypes live in io.h so other architectures can provide their own
implementations.

The helpers copy a byte sequence: byte accesses are used until the I/O
pointer is 32-bit aligned and for the trailing count % 4 bytes, the
aligned bulk uses 32-bit accesses. Only the I/O pointer is aligned, the
regular memory side is accessed through get_unaligned_le32() /
put_unaligned_le32(), so the access widths issued on the I/O side do not
depend on the alignment of the memory buffer. These _le32 helpers pair
with readl()/writel(), which are little endian accessors, hence the byte
sequence is preserved on either CPU endianness.

The constraints on the I/O region are documented next to the
declarations in xen/io.h, the arch-specific access pattern next to the
implementation.

Signed-off-by: Oleksii Moisieiev <oleksii_moisieiev@epam.com>
Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
---

(no changes since v13)

Changes in v13:
- memcpy_{from,to}io(): align only the I/O pointer and access the
  regular memory side through get_unaligned_le32()/put_unaligned_le32().
- document the contract of the helpers in xen/io.h
- reword the Arm implementation notes to state the concrete access
  pattern
- drop the incorrect claim about avoiding endianness conversion from the
  commit message; note instead that the _le32 helpers pair with
  readl()/writel() so the byte sequence is preserved on either endianness

Changes in v12:
- Add missed R-B
- correct the Emacs footer of both files, which asked for 8 column
tab indentation while the code is in 4 column Xen style

Changes in v10:
- removed extra include in memcpy-{to/from}io.c files

Changes in v9:
- reword commit description to refer to memcpy_fromio and memcpy_toio
- ordering obj-y in Makefile
- rename ALL_LIBS to ARCH_LIBS
- drop io.h and move definitions to the common header, fix comments to
be arch neutral
- update comments for memcpy_{from/to}io implementation

Changes in v8:
- switched to ordered accessors to address the ordering and barrier
concerns.
- updated the documentation to match the implementation and explicitly
state the supported access sizes and granularity.
- rename memcpy_* implementation files to memcpu-* to follow naming
convension
- fix indentation to match Xen style
- fix intendation to match Xen style
- move memcpy-{from/to}io to more convenient library place

Changes in v7:
- x86 guidance: removed the speculative note; header now just says
  each arch supplies its own implementation or macro.
- name spacing: dropped the double-underscore; the helpers are now
  memcpy_fromio / memcpy_toio. The header also explicitly allows an
  arch to define these as macros before including it.
- updated io.c to keep 32-bit transfers safe on arm32
- moved to __raw_read*/__raw_write* accessors to avoid endianness conversio=
n.
- split the helpers into separate compilation units

Changes in v6:
- sorted objs in Makefile alhabetically
- added newline at the end of Makefile
- used uint{N}_t intead of u{N}
- add comment about why 32 bit IO operations were used
- updated cast opertaions to avoid dropping constness which is wrong
- move function definitions to generic place so the could be reused by
other arch
- add SPDX tag to io.c

Changes in v5:
- move memcpy_toio/fromio to the generic place

 xen/arch/arm/Makefile            |  1 +
 xen/arch/arm/arch.mk             |  1 +
 xen/arch/arm/lib/Makefile        |  2 ++
 xen/arch/arm/lib/memcpy-fromio.c | 56 ++++++++++++++++++++++++++++++++
 xen/arch/arm/lib/memcpy-toio.c   | 56 ++++++++++++++++++++++++++++++++
 xen/include/xen/io.h             | 25 ++++++++++++++
 6 files changed, 141 insertions(+)
 create mode 100644 xen/arch/arm/lib/Makefile
 create mode 100644 xen/arch/arm/lib/memcpy-fromio.c
 create mode 100644 xen/arch/arm/lib/memcpy-toio.c

diff --git a/xen/arch/arm/Makefile b/xen/arch/arm/Makefile
index cdcec8cd03..ba61f9e5fd 100644
--- a/xen/arch/arm/Makefile
+++ b/xen/arch/arm/Makefile
@@ -8,6 +8,7 @@ ifneq ($(CONFIG_NO_PLAT),y)
 obj-y +=3D platforms/
 endif
 obj-y +=3D firmware/
+obj-y +=3D lib/
 obj-$(CONFIG_TEE) +=3D tee/
 obj-$(CONFIG_HAS_VPCI) +=3D vpci.o
=20
diff --git a/xen/arch/arm/arch.mk b/xen/arch/arm/arch.mk
index dea8dbd18a..009bb22c45 100644
--- a/xen/arch/arm/arch.mk
+++ b/xen/arch/arm/arch.mk
@@ -2,6 +2,7 @@
 # arm-specific definitions
=20
 ARCH_LIBS-y +=3D arch/arm/$(ARCH)/lib/lib.a
+ARCH_LIBS-y +=3D arch/arm/lib/lib.a
=20
 $(call cc-options-add,CFLAGS,CC,$(EMBEDDED_EXTRA_CFLAGS))
 $(call cc-option-add,CFLAGS,CC,-Wnested-externs)
diff --git a/xen/arch/arm/lib/Makefile b/xen/arch/arm/lib/Makefile
new file mode 100644
index 0000000000..07a0d9186c
--- /dev/null
+++ b/xen/arch/arm/lib/Makefile
@@ -0,0 +1,2 @@
+lib-y +=3D memcpy-fromio.o
+lib-y +=3D memcpy-toio.o
diff --git a/xen/arch/arm/lib/memcpy-fromio.c b/xen/arch/arm/lib/memcpy-fro=
mio.c
new file mode 100644
index 0000000000..98339a5cfa
--- /dev/null
+++ b/xen/arch/arm/lib/memcpy-fromio.c
@@ -0,0 +1,56 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+
+#include <xen/io.h>
+#include <xen/unaligned.h>
+
+/*
+ * Arm implementation notes:
+ * - Byte accesses are issued until the I/O pointer is 32-bit aligned and
+ *   for the trailing count % 4 bytes; the aligned bulk uses 32-bit
+ *   accesses. No wider accesses are issued.
+ * - The access widths on the I/O side depend only on the alignment of the
+ *   I/O pointer and on count. The regular memory side is accessed through
+ *   put_unaligned_le32(), so its alignment has no influence on them.
+ * - put_unaligned_le32() pairs with readl(), which is a little endian
+ *   accessor, so the byte sequence is preserved on either CPU endianness.
+ * - The I/O region must be mapped with device attributes; ordering is
+ *   provided by the accessors themselves, no extra barriers are added.
+ */
+
+void memcpy_fromio(void *to, const volatile void __iomem *from,
+                   size_t count)
+{
+    while ( count && !IS_ALIGNED((unsigned long)from, 4) )
+    {
+        *(uint8_t *)to =3D readb(from);
+        from++;
+        to++;
+        count--;
+    }
+
+    while ( count >=3D 4 )
+    {
+        put_unaligned_le32(readl(from), to);
+        from +=3D 4;
+        to +=3D 4;
+        count -=3D 4;
+    }
+
+    while ( count )
+    {
+        *(uint8_t *)to =3D readb(from);
+        from++;
+        to++;
+        count--;
+    }
+}
+
+/*
+ * Local variables:
+ * mode: C
+ * c-file-style: "BSD"
+ * c-basic-offset: 4
+ * tab-width: 4
+ * indent-tabs-mode: nil
+ * End:
+ */
diff --git a/xen/arch/arm/lib/memcpy-toio.c b/xen/arch/arm/lib/memcpy-toio.=
c
new file mode 100644
index 0000000000..c0be79586d
--- /dev/null
+++ b/xen/arch/arm/lib/memcpy-toio.c
@@ -0,0 +1,56 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+
+#include <xen/io.h>
+#include <xen/unaligned.h>
+
+/*
+ * Arm implementation notes:
+ * - Byte accesses are issued until the I/O pointer is 32-bit aligned and
+ *   for the trailing count % 4 bytes; the aligned bulk uses 32-bit
+ *   accesses. No wider accesses are issued.
+ * - The access widths on the I/O side depend only on the alignment of the
+ *   I/O pointer and on count. The regular memory side is accessed through
+ *   get_unaligned_le32(), so its alignment has no influence on them.
+ * - get_unaligned_le32() pairs with writel(), which is a little endian
+ *   accessor, so the byte sequence is preserved on either CPU endianness.
+ * - The I/O region must be mapped with device attributes; ordering is
+ *   provided by the accessors themselves, no extra barriers are added.
+ */
+
+void memcpy_toio(volatile void __iomem *to, const void *from,
+                 size_t count)
+{
+    while ( count && !IS_ALIGNED((unsigned long)to, 4) )
+    {
+        writeb(*(const uint8_t *)from, to);
+        from++;
+        to++;
+        count--;
+    }
+
+    while ( count >=3D 4 )
+    {
+        writel(get_unaligned_le32(from), to);
+        from +=3D 4;
+        to +=3D 4;
+        count -=3D 4;
+    }
+
+    while ( count )
+    {
+        writeb(*(const uint8_t *)from, to);
+        from++;
+        to++;
+        count--;
+    }
+}
+
+/*
+ * Local variables:
+ * mode: C
+ * c-file-style: "BSD"
+ * c-basic-offset: 4
+ * tab-width: 4
+ * indent-tabs-mode: nil
+ * End:
+ */
diff --git a/xen/include/xen/io.h b/xen/include/xen/io.h
index 164a20c5d7..0b60be27c1 100644
--- a/xen/include/xen/io.h
+++ b/xen/include/xen/io.h
@@ -67,4 +67,29 @@ static inline bool write_mmio(volatile void __iomem *mem=
, unsigned long data,
     return true;
 }
=20
+/*
+ * Copy a sequence of bytes between regular memory and a memory-like I/O
+ * region, e.g. shared memory placed in RAM or SRAM mapped with device
+ * attributes.
+ *
+ * The I/O region must behave like byte-addressable storage: it has to
+ * accept 8-bit accesses at any byte address and naturally aligned 32-bit
+ * accesses, with plain byte-storage semantics in both cases (no side
+ * effects, no dependency on the access width). An implementation may use
+ * any of these widths, but never wider ones. The helpers are therefore
+ * not suitable for device registers with access-width requirements.
+ *
+ * Neither pointer needs to be aligned. The access widths issued on the
+ * I/O side depend only on the alignment of the I/O pointer and on count,
+ * never on the alignment of the regular memory pointer.
+ *
+ * Implementations are architecture-specific and may impose further
+ * constraints; see the respective arch/<arch>/lib/memcpy-{from,to}io.c
+ * for the exact access pattern.
+ */
+void memcpy_fromio(void *to, const volatile void __iomem *from,
+                   size_t count);
+void memcpy_toio(volatile void __iomem *to, const void *from,
+                 size_t count);
+
 #endif /* XEN_IO_H */
--=20
2.43.0

