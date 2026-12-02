Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB84606A32A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:49:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Mjx+QM7h;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Mjx+QM7h
Received: from list by lists.xenproject.org with outflank-mailman.1510582.1703289 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYkhV-0004jv-B8; Wed, 02 Dec 2026 13:48:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510582.1703289; Wed, 02 Dec 2026 13:48:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYkhV-0004jo-8C; Wed, 02 Dec 2026 13:48:49 +0000
Received: by outflank-mailman (input) for mailman id 1510582;
 Wed, 02 Dec 2026 13:48:47 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xYkhT-0004ic-HF
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 13:48:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYkhS-000cfU-FP
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 14:48:46 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b1021a8-e002-0a2a0a5209dd-0a2a4503a7c0-46
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 14:48:46 +0100
Received: from [195.135.223.130] (helo=smtp-out1.suse.de)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b1021be-fae8-0a2a45030019-c387df82859e-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 14:48:46 +0100
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 063F1223CC;
 Wed,  2 Dec 2026 13:48:46 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9CD5D1378A;
 Wed,  2 Dec 2026 13:48:45 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id 1FbAHr0hEGvMOQAAD6G6ig
 (envelope-from <jgross@suse.com>); Wed, 02 Dec 2026 13:48:45 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=susede1 header.d=suse.com header.i="@suse.com" header.h="From:Date:Message-ID:To:Cc:MIME-Version:Content-Type:In-Reply-To:References:Autocrypt"; dkim=pass header.s=susede1 header.d=suse.com header.i="@suse.com" header.h="From:Date:Message-ID:To:Cc:MIME-Version:Content-Type:In-Reply-To:References:Autocrypt"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796219326; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=z+MetPMnQRRq/lpCkF0g27BtxVVmT+1mYMxpwoGZ3VM=;
	b=Mjx+QM7hFbxbJkZ2HctCEiYgalId1xyBb9dxlp11RU+ghx6jopV4CMm1TqxQrAGdiWnND+
	SYE1CshN+Dovt7rRgMWBbyKVsR8YdE3X/oJKHUandeXPxmAIJTvGMkMqB7WJxXkP2OOSzC
	Nk/f0xZkKBbJXk/iAb3CcAeu2JNT4NM=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796219326; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=z+MetPMnQRRq/lpCkF0g27BtxVVmT+1mYMxpwoGZ3VM=;
	b=Mjx+QM7hFbxbJkZ2HctCEiYgalId1xyBb9dxlp11RU+ghx6jopV4CMm1TqxQrAGdiWnND+
	SYE1CshN+Dovt7rRgMWBbyKVsR8YdE3X/oJKHUandeXPxmAIJTvGMkMqB7WJxXkP2OOSzC
	Nk/f0xZkKBbJXk/iAb3CcAeu2JNT4NM=
Message-ID: <3680ab49-f6ad-434d-b04b-ea9ca84a0347@suse.com>
Date: Wed, 2 Dec 2026 14:48:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] xen/domain: fix domain_pause() and domain_unpause()
To: Jan Beulich <jbeulich@suse.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <20261202102220.164146-1-jgross@suse.com>
 <0975a182-3073-400e-84a0-f60f17296965@suse.com>
Content-Language: en-US
From: Juergen Gross <jgross@suse.com>
Autocrypt: addr=jgross@suse.com; keydata=
 xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOB
 ycWxw3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJve
 dYm8Of8Zd621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJ
 NwQpd369y9bfIhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvx
 XP3FAp2pkW0xqG7/377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEB
 AAHNH0p1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT7CwHkEEwECACMFAlOMcK8CGwMH
 CwkIBwMCAQYVCAIJCgsEFgIDAQIeAQIXgAAKCRCw3p3WKL8TL8eZB/9G0juS/kDY9LhEXseh
 mE9U+iA1VsLhgDqVbsOtZ/S14LRFHczNd/Lqkn7souCSoyWsBs3/wO+OjPvxf7m+Ef+sMtr0
 G5lCWEWa9wa0IXx5HRPW/ScL+e4AVUbL7rurYMfwCzco+7TfjhMEOkC+va5gzi1KrErgNRHH
 kg3PhlnRY0Udyqx++UYkAsN4TQuEhNN32MvN0Np3WlBJOgKcuXpIElmMM5f1BBzJSKBkW0Jc
 Wy3h2Wy912vHKpPV/Xv7ZwVJ27v7KcuZcErtptDevAljxJtE7aJG6WiBzm+v9EswyWxwMCIO
 RoVBYuiocc51872tRGywc03xaQydB+9R7BHPzsBNBFOMcBYBCADLMfoA44MwGOB9YT1V4KCy
 vAfd7E0BTfaAurbG+Olacciz3yd09QOmejFZC6AnoykydyvTFLAWYcSCdISMr88COmmCbJzn
 sHAogjexXiif6ANUUlHpjxlHCCcELmZUzomNDnEOTxZFeWMTFF9Rf2k2F0Tl4E5kmsNGgtSa
 aMO0rNZoOEiD/7UfPP3dfh8JCQ1VtUUsQtT1sxos8Eb/HmriJhnaTZ7Hp3jtgTVkV0ybpgFg
 w6WMaRkrBh17mV0z2ajjmabB7SJxcouSkR0hcpNl4oM74d2/VqoW4BxxxOD1FcNCObCELfIS
 auZx+XT6s+CE7Qi/c44ibBMR7hyjdzWbABEBAAHCwF8EGAECAAkFAlOMcBYCGwwACgkQsN6d
 1ii/Ey9D+Af/WFr3q+bg/8v5tCknCtn92d5lyYTBNt7xgWzDZX8G6/pngzKyWfedArllp0Pn
 fgIXtMNV+3t8Li1Tg843EXkP7+2+CQ98MB8XvvPLYAfW8nNDV85TyVgWlldNcgdv7nn1Sq8g
 HwB2BHdIAkYce3hEoDQXt/mKlgEGsLpzJcnLKimtPXQQy9TxUaLBe9PInPd+Ohix0XOlY+Uk
 QFEx50Ki3rSDl2Zt2tnkNYKUCvTJq7jvOlaPd6d/W0tZqpyy7KVay+K4aMobDsodB3dvEAs6
 ScCnh03dDAFgIq5nsB11j3KPKdVoPlfucX2c7kGNH+LUMbzqV6beIENfNexkOfxHfw==
In-Reply-To: <0975a182-3073-400e-84a0-f60f17296965@suse.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------He32V0UnpGuh13t00d0OS7OX"
X-Spam-Level: 
X-Spamd-Result: default: False [-9.79 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	NEURAL_SPAM_LONG(3.50)[0.999];
	BAYES_HAM(-3.00)[100.00%];
	SIGNED_PGP(-2.00)[];
	MIME_BASE64_TEXT_BOGUS(1.00)[];
	MIME_GOOD(-0.20)[multipart/signed,multipart/mixed,text/plain];
	NEURAL_HAM_SHORT(-0.20)[-0.999];
	MIME_BASE64_TEXT(0.10)[];
	XM_UA_NO_VERSION(0.01)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+,1:+,2:+,3:~];
	ARC_NA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[8];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo];
	HAS_ATTACHMENT(0.00)[]
X-Spam-Score: -9.79
X-purgate-ID: tlsNG-33051d/1796219326-75C804E9-8B4872A6/35/110847
X-purgate-type: clean
X-purgate-size: 6606
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------He32V0UnpGuh13t00d0OS7OX
Content-Type: multipart/mixed; boundary="------------X7P8AVsYVFyFM80zSrt6ubN4";
 protected-headers="v1"; hp="clear"
Message-ID: <3680ab49-f6ad-434d-b04b-ea9ca84a0347@suse.com>
Date: Wed, 2 Dec 2026 14:48:45 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] xen/domain: fix domain_pause() and domain_unpause()
To: Jan Beulich <jbeulich@suse.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <20261202102220.164146-1-jgross@suse.com>
 <0975a182-3073-400e-84a0-f60f17296965@suse.com>
Content-Language: en-US
From: Juergen Gross <jgross@suse.com>
Autocrypt: addr=jgross@suse.com; keydata=
 xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOB
 ycWxw3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJve
 dYm8Of8Zd621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJ
 NwQpd369y9bfIhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvx
 XP3FAp2pkW0xqG7/377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEB
 AAHNH0p1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT7CwHkEEwECACMFAlOMcK8CGwMH
 CwkIBwMCAQYVCAIJCgsEFgIDAQIeAQIXgAAKCRCw3p3WKL8TL8eZB/9G0juS/kDY9LhEXseh
 mE9U+iA1VsLhgDqVbsOtZ/S14LRFHczNd/Lqkn7souCSoyWsBs3/wO+OjPvxf7m+Ef+sMtr0
 G5lCWEWa9wa0IXx5HRPW/ScL+e4AVUbL7rurYMfwCzco+7TfjhMEOkC+va5gzi1KrErgNRHH
 kg3PhlnRY0Udyqx++UYkAsN4TQuEhNN32MvN0Np3WlBJOgKcuXpIElmMM5f1BBzJSKBkW0Jc
 Wy3h2Wy912vHKpPV/Xv7ZwVJ27v7KcuZcErtptDevAljxJtE7aJG6WiBzm+v9EswyWxwMCIO
 RoVBYuiocc51872tRGywc03xaQydB+9R7BHPzsBNBFOMcBYBCADLMfoA44MwGOB9YT1V4KCy
 vAfd7E0BTfaAurbG+Olacciz3yd09QOmejFZC6AnoykydyvTFLAWYcSCdISMr88COmmCbJzn
 sHAogjexXiif6ANUUlHpjxlHCCcELmZUzomNDnEOTxZFeWMTFF9Rf2k2F0Tl4E5kmsNGgtSa
 aMO0rNZoOEiD/7UfPP3dfh8JCQ1VtUUsQtT1sxos8Eb/HmriJhnaTZ7Hp3jtgTVkV0ybpgFg
 w6WMaRkrBh17mV0z2ajjmabB7SJxcouSkR0hcpNl4oM74d2/VqoW4BxxxOD1FcNCObCELfIS
 auZx+XT6s+CE7Qi/c44ibBMR7hyjdzWbABEBAAHCwF8EGAECAAkFAlOMcBYCGwwACgkQsN6d
 1ii/Ey9D+Af/WFr3q+bg/8v5tCknCtn92d5lyYTBNt7xgWzDZX8G6/pngzKyWfedArllp0Pn
 fgIXtMNV+3t8Li1Tg843EXkP7+2+CQ98MB8XvvPLYAfW8nNDV85TyVgWlldNcgdv7nn1Sq8g
 HwB2BHdIAkYce3hEoDQXt/mKlgEGsLpzJcnLKimtPXQQy9TxUaLBe9PInPd+Ohix0XOlY+Uk
 QFEx50Ki3rSDl2Zt2tnkNYKUCvTJq7jvOlaPd6d/W0tZqpyy7KVay+K4aMobDsodB3dvEAs6
 ScCnh03dDAFgIq5nsB11j3KPKdVoPlfucX2c7kGNH+LUMbzqV6beIENfNexkOfxHfw==
In-Reply-To: <0975a182-3073-400e-84a0-f60f17296965@suse.com>

--------------X7P8AVsYVFyFM80zSrt6ubN4
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMDIuMTIuMjYgMTQ6MzgsIEphbiBCZXVsaWNoIHdyb3RlOg0KPiBPbiAwMi4xMi4yMDI2
IDExOjIyLCBKdWVyZ2VuIEdyb3NzIHdyb3RlOg0KPj4gQ2FsbHMgb2YgZG9tYWluX3BhdXNl
KCkgY2FuIGJlIG5lc3RlZC4gU28gdGhlcmUgc2hvdWxkIGJlIG5vIGFjdGlvbg0KPj4gb3Ro
ZXIgdGhhbiBoYW5kbGluZyB0aGUgcGF1c2VkIGNvdW50ZXIgaWYgYSBuZXN0ZWQgY2FsbCBp
cyBkZXRlY3RlZC4NCj4+DQo+PiBFc3BlY2lhbGx5IGNhbGxpbmcgYXJjaF9kb21haW5fdW5w
YXVzZSgpIHVuY29uZGl0aW9uYWxseSBpbg0KPj4gZG9tYWluX3VucGF1c2UoKSBpcyB3cm9u
ZywgYnV0IHRoZSBhY3Rpb25zIGluIGRvbWFpbl9wYXVzZSgpIGNhbiBiZQ0KPj4gc2tpcHBl
ZCwgdG9vLCBpZiB0aGUgZG9tYWluIHdhcyBwYXVzZWQgYWxyZWFkeS4NCj4gDQo+IFRoZSBk
ZXNjcmlwdGlvbiBmZWVscyBzb21ld2hhdCBzdGFsZSB3aXRoIHRoZSB2MiBjaGFuZ2UuIEFz
IGRvZXMgdGhlDQo+IHRpdGxlIC0gZG9tYWluX3BhdXNlKCkgaXMgb25seSBiZWluZyBpbXBy
b3ZlZCwgYnV0IG5vdCByZWFsbHkgZml4ZWQgaW4NCj4gYW55IHdheS4NCj4gDQo+PiBGaXhl
czogZjZhMDc2NDNlMWNjICgieDg2L3ZpcmlkaWFuOiBmcmVlemUgdGltZSByZWZlcmVuY2Ug
Y291bnRlciB3aGVuIGRvbWFpbiBpcyBwYXVzZWQiKQ0KPiANCj4gQXMgdG8gdGhlIHBhcnRp
Y3VsYXIgaXNzdWUgdGhlcmU6IElzbid0IHRoZXJlIHRoZW4gYWxzbyBhIHJhY2UgYmV0d2Vl
bg0KPiBkb21haW5fcGF1c2UoKSBhbmQgZG9tYWluX3VucGF1c2UoKT8gVmlyaWRpYW4ncyB0
aGF3IG1heSBydW4gd2hpbGUgaXRzDQo+IGZyZWV6ZSBoYXNuJ3QgZmluaXNoZWQgKHBvc3Np
Ymx5IG5vdCBldmVuIHN0YXJ0ZWQpIHlldC4NCj4gDQo+PiAtLS0gYS94ZW4vY29tbW9uL2Rv
bWFpbi5jDQo+PiArKysgYi94ZW4vY29tbW9uL2RvbWFpbi5jDQo+PiBAQCAtMTYyNSwxNSAr
MTYyNSwxNiBAQCBzdGF0aWMgdm9pZCBfZG9tYWluX3BhdXNlKHN0cnVjdCBkb21haW4gKmQs
IGJvb2wgc3luYykNCj4+ICAgew0KPj4gICAgICAgc3RydWN0IHZjcHUgKnY7DQo+PiAgIA0K
Pj4gLSAgICBhdG9taWNfaW5jKCZkLT5wYXVzZV9jb3VudCk7DQo+PiAtDQo+PiAtICAgIGZv
cl9lYWNoX3ZjcHUgKCBkLCB2ICkNCj4+IC0gICAgICAgIHZjcHVfc2xlZXBfbm9zeW5jKHYp
Ow0KPj4gKyAgICBpZiAoIGF0b21pY19pbmNfYW5kX3Rlc3QoJmQtPnBhdXNlX2NvdW50KSAp
DQo+IA0KPiBEb2Vzbid0IHRoaXMgbmVlZCB0byBiZSAiaWYgKCBhdG9taWNfaW5jX3JldHVy
bigmZC0+cGF1c2VfY291bnQpID09IDEgKSI/DQo+IFJpZ2h0IG5vdyB5b3UncmUgY2hlY2tp
bmcgd2hldGhlciAtPnBhdXNlX2NvdW50IGlzIHplcm8gX2FmdGVyXyB0aGUNCj4gaW5jcmVt
ZW50LCBqdXN0IGxpa2UgLi4uDQo+IA0KPj4gQEAgLTE2NTIsMTEgKzE2NTMsMTMgQEAgdm9p
ZCBkb21haW5fdW5wYXVzZShzdHJ1Y3QgZG9tYWluICpkKQ0KPj4gICB7DQo+PiAgICAgICBz
dHJ1Y3QgdmNwdSAqdjsNCj4+ICAgDQo+PiAtICAgIGFyY2hfZG9tYWluX3VucGF1c2UoZCk7
DQo+PiAtDQo+PiAgICAgICBpZiAoIGF0b21pY19kZWNfYW5kX3Rlc3QoJmQtPnBhdXNlX2Nv
dW50KSApDQo+IA0KPiAuLi4gaXQncyBhbiAiYWZ0ZXIgZGVjcmVtZW50IiBjaGVjayBoZXJl
Lg0KPiANCj4gQXMgdG8gdGhlIGNvbW1lbnQgeW91IGFkZCBhaGVhZCBvZiB0aGUgYXJjaF9k
b21haW5fcGF1c2UoKSBjYWxsOiBJdA0KPiBkb2Vzbid0IG5lZWQgdG8gYmUgdHdvIG5vc3lu
YyBjYWxscy4gVHdvIHN5bmMgY2FsbHMgY2FuIGVxdWFsbHkgcmFjZSwgYXMNCj4gaW4gb25l
IG9mIHRoZSB0d28gY2FsbGVycyByZWdhaW5pbmcgY29udHJvbCBiZWZvcmUgdGhlIGFyY2gg
ZnVuY3Rpb24gaGFzDQo+IGZpbmlzaGVkIHJ1bm5pbmcuDQpBbGwgb2YgdGhhdCBzdWdnZXN0
cyB0aGF0IGFuIGF0b21pYyBjb3VudGVyIGlzbid0IHRoZSBjb3JyZWN0IHNvbHV0aW9uIGhl
cmUsDQphIGxvY2sgd291bGQgcHJvYmFibHkgYmUgYmV0dGVyLiBBcyBkb21haW5fcGF1c2Ug
aXNuJ3QgYSBjcml0aWNhbCBwYXRoLCB0aGUNCnBvdGVudGlhbCBwZXJmb3JtYW5jZSBpbXBh
Y3Qgc2hvdWxkIGJlIG5lZ2xlY3RhYmxlLg0KDQoNCkp1ZXJnZW4NCg==

--------------X7P8AVsYVFyFM80zSrt6ubN4--

--------------He32V0UnpGuh13t00d0OS7OX
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmsQIb0FAwAAAAAACgkQsN6d1ii/Ey/x
WAf/WfAdd/MasrtfvyKY8dO5+tjzWyCDWhtpaUWaf51V/UMgNVRqEt/a/OFeYw6CHb4+51ZhSuLI
NBAggfZB19Metq4QOmJ2EgC0oi+JFwjO/V6t9CbjewBQu6ZWawKxWWc912JyAXoNFrQljHUI/CIB
lD0aOZsu6mffViSZmVtgdV6qeeLMPKw/Yxx/wrndaNqnEji+STLJYUYhWhtnw7fgKql3ES1b6rUh
p9tTD7GvK36vMVHq8joMHkhP0gyHefeahAYU1PbNNsoGUao82Q4xpZlp8hHdfPtttLWNd28okHzi
6U3vGfPshXioey0agQv8F5uBo2FiQcxM1QuFfbeR/Q==
=krC1
-----END PGP SIGNATURE-----

--------------He32V0UnpGuh13t00d0OS7OX--

