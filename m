Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49D58606A31D
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:44:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=KhDwl5rQ;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=KhDwl5rQ
Received: from list by lists.xenproject.org with outflank-mailman.1517572.1706381 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaZxL-0007E1-PE; Mon, 07 Dec 2026 14:44:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517572.1706381; Mon, 07 Dec 2026 14:44:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaZxL-0007Du-Mc; Mon, 07 Dec 2026 14:44:43 +0000
Received: by outflank-mailman (input) for mailman id 1517572;
 Mon, 07 Dec 2026 14:44:42 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xaZxK-0007Do-6l
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 14:44:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaZxJ-008FrR-Ja
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 15:44:41 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b16c658-8faa-0a2a0a5109dd-0a2a450ab576-4
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 15:44:41 +0100
Received: from [195.135.223.130] (helo=smtp-out1.suse.de)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b16c659-f2d2-0a2a450a0019-c387df82c20c-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 15:44:41 +0100
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 144B633684;
 Mon,  7 Dec 2026 14:44:41 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id ABB28137AC;
 Mon,  7 Dec 2026 14:44:40 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id 3pYUH1jGFmsreQAAD6G6ig
 (envelope-from <jgross@suse.com>); Mon, 07 Dec 2026 14:44:40 +0000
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
	t=1796654681; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=pkX/RLvtC3EISFTNmp3s5WEB9gZ+ZPbAu5rh7Dwd8QM=;
	b=KhDwl5rQgmcL3m8AUN+JPf7i/UW1O0mCz+YxAWVMBuHixEC4y9R4YASPeOcfVwB5Af4xdA
	RKwtqu+PmTXBFJ+vE49bo+z79LtKt/S1/bV/5qx0lVQ6/5bbBN1KPAav2g/v4AUb8ePx1p
	cWv3bfn3vQVisgxZEFKdXW7E3RWxEVw=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796654681; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=pkX/RLvtC3EISFTNmp3s5WEB9gZ+ZPbAu5rh7Dwd8QM=;
	b=KhDwl5rQgmcL3m8AUN+JPf7i/UW1O0mCz+YxAWVMBuHixEC4y9R4YASPeOcfVwB5Af4xdA
	RKwtqu+PmTXBFJ+vE49bo+z79LtKt/S1/bV/5qx0lVQ6/5bbBN1KPAav2g/v4AUb8ePx1p
	cWv3bfn3vQVisgxZEFKdXW7E3RWxEVw=
Message-ID: <1e6b7d6e-7fc1-4f85-9296-31802f264f68@suse.com>
Date: Mon, 7 Dec 2026 15:44:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/events: Mark rebound IPI ports pending on resume
To: Julian Vetter <julian.vetter@vates.tech>, xen-devel@lists.xenproject.org
Cc: Stefano Stabellini <sstabellini@kernel.org>,
 Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
 "Borislav Petkov (AMD)" <bp@alien8.de>,
 "Ahmed S. Darwish" <darwi@linutronix.de>,
 Olivier Lambert <olivier.lambert@vates.tech>
References: <1796116015.8631fc262581453bbf619ec5b2062170.1a230db67580004629@vates.tech>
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
In-Reply-To: <1796116015.8631fc262581453bbf619ec5b2062170.1a230db67580004629@vates.tech>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------KyfFh37MatES3gGkyyXKPwJo"
X-Spamd-Result: default: False [-9.79 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	NEURAL_SPAM_LONG(3.50)[0.999];
	BAYES_HAM(-3.00)[100.00%];
	SIGNED_PGP(-2.00)[];
	MIME_BASE64_TEXT_BOGUS(1.00)[];
	MIME_GOOD(-0.20)[multipart/signed,multipart/mixed,text/plain];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_BASE64_TEXT(0.10)[];
	XM_UA_NO_VERSION(0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	MIME_TRACE(0.00)[0:+,1:+,2:+,3:~];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	HAS_ATTACHMENT(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[7];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -9.79
X-Spam-Level: 
X-purgate-ID: tlsNG-4011c0/1796654681-583CCCFC-F062B095/35/110847
X-purgate-type: clean
X-purgate-size: 5951
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------KyfFh37MatES3gGkyyXKPwJo
Content-Type: multipart/mixed; boundary="------------QHGgdifUBpGzWb80sXdurgQ2";
 protected-headers="v1"; hp="clear"
Message-ID: <1e6b7d6e-7fc1-4f85-9296-31802f264f68@suse.com>
Date: Mon, 7 Dec 2026 15:44:40 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/events: Mark rebound IPI ports pending on resume
To: Julian Vetter <julian.vetter@vates.tech>, xen-devel@lists.xenproject.org
Cc: Stefano Stabellini <sstabellini@kernel.org>,
 Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
 "Borislav Petkov (AMD)" <bp@alien8.de>,
 "Ahmed S. Darwish" <darwi@linutronix.de>,
 Olivier Lambert <olivier.lambert@vates.tech>
References: <1796116015.8631fc262581453bbf619ec5b2062170.1a230db67580004629@vates.tech>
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
In-Reply-To: <1796116015.8631fc262581453bbf619ec5b2062170.1a230db67580004629@vates.tech>

--------------QHGgdifUBpGzWb80sXdurgQ2
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMDEuMTIuMjYgMTA6MDYsIEp1bGlhbiBWZXR0ZXIgd3JvdGU6DQo+IEFmdGVyIGEgbGl2
ZSBtaWdyYXRpb24gb3Igc2F2ZS9yZXN0b3JlIG9mIGEgTGludXggSFZNIGd1ZXN0IG9uIFhl
biwgdGhlDQo+IGd1ZXN0IG1pZ2h0IGhhbmcgYW5kIHRoZSBkb19zdXNwZW5kKCkgbmV2ZXIg
Y29tcGxldGVzLiBUaGVuLCBvbmUgb2YgdHdvDQo+IHBhdHRlcm5zIHNob3dzIHVwOiBlaXRo
ZXIgb25lIHZDUFUgc3BpbnMgaW4gY3NkX2xvY2tfd2FpdCgpIGNhbGxlZCBmcm9tDQo+IHhl
bl9hcmNoX3Jlc3VtZSgpIC0+IG9uX2VhY2hfY3B1KCksIG9yIGFsbCB2Q1BVcyBhcmUgaWRs
ZSB3aXRoIHRhc2tzDQo+IHN0dWNrIGluIFRBU0tfV0FLSU5HLg0KPiANCj4gV2hlbiBhIFZN
IHJlc3VtZXMgKGFmdGVyIEhZUEVSVklTT1Jfc3VzcGVuZCgpIHJldHVybnMgaW4gdGhlIG5l
dw0KPiBkb21haW4pLCBJUEkgZXZlbnQgY2hhbm5lbHMgYXJlIG5vdCB5ZXQgcmVib3VuZCB0
byB0aGUgbmV3IGRvbWFpbi4gSVBJcw0KPiBzZW50IGluIHRoYXQgd2luZG93IGdvIHRvIGEg
cG9ydCBvZiB0aGUgb2xkIGRvbWFpbiBhbmQgYXJlIGxvc3QuIEJ1dCBpbg0KPiB0aGlzIHdp
bmRvdywgZS5nLiwgZ250dGFiX3Jlc3VtZSgpIGNhbGxzIHByaW50ayB3aGljaCBtaWdodCBj
YXVzZSBhDQo+IGNvbnNvbGUgZmx1c2gsIHdoaWNoIGluIHR1cm4gd2FrZXMgdXAgYSB3b3Jr
ZXIgb24gYW5vdGhlciBDUFUuIElmIHRoYXQNCj4gQ1BVIGRvZXMgbm90IHNoYXJlIHRoZSBM
TEMgd2l0aCB0aGUgc2VuZGVyLCB0dHd1X3F1ZXVlX3dha2VsaXN0KCkgcXVldWVzDQo+IHRo
ZSB3YWtldXAgb24gaXRzIGNhbGxfc2luZ2xlX3F1ZXVlIGFuZCBzZW5kcyBhbiBJUEksIHdo
aWNoIGlzIHRoZW4gYWxzbw0KPiBsb3N0Lg0KPiANCj4gQW4gSVBJIGlzIG9ubHkgc2VudCB3
aGVuIHRoZSBjYWxsX3NpbmdsZV9xdWV1ZSBvZiB0aGUgdGFyZ2V0IGdvZXMgZnJvbQ0KPiBl
bXB0eSB0byBub24tZW1wdHkuIFNvLCBvbmNlIHRoZSBJUEkgZm9yIHRoZSBmaXJzdCBlbnRy
eSBpcyBsb3N0LCBhbGwNCj4gbGF0ZXIgZW50cmllcywgaW5jbHVkaW5nIHdha2V1cHMgYW5k
IHRoZSBjcm9zcy1jYWxscyBmcm9tDQo+IHhlbl9hcmNoX3Jlc3VtZSgpLCBhcmUgcXVldWVk
IHdpdGhvdXQgYW4gSVBJLiBPbiBhIG5hdGl2ZSBzdXNwZW5kIHRoaXMNCj4gZG9lcyBub3Qg
aGFwcGVuLCBiZWNhdXNlIHRoZSBvdGhlciBDUFVzIGFyZSBvZmZsaW5lIGFuZCB0aGVpciBx
dWV1ZXMgYXJlDQo+IGZsdXNoZWQgd2hlbiB0aGV5IGdvIGRvd24uIE9uIFhlbiBhbGwgQ1BV
cyBzdGF5IG9ubGluZS4NCj4gDQo+IEZpeCB0aGlzIGlzc3VlIGJ5IG1hcmtpbmcgZWFjaCBy
ZWJvdW5kIElQSSBwb3J0IHBlbmRpbmcgaW4NCj4gcmVzdG9yZV9jcHVfaXBpcygpLiBPbmNl
IHRoZSBwb3J0IGlzIHVubWFza2VkLCBldmVyeSBDUFUgdGFrZXMgb25lIElQSQ0KPiBhbmQg
cnVucyB3aGF0ZXZlciB3YXMgcXVldWVkIGZvciBpdC4NCj4gDQo+IFJlcG9ydGVkLWJ5OiBP
bGl2aWVyIExhbWJlcnQgPG9saXZpZXIubGFtYmVydEB2YXRlcy50ZWNoPg0KPiBTaWduZWQt
b2ZmLWJ5OiBKdWxpYW4gVmV0dGVyIDxqdWxpYW4udmV0dGVyQHZhdGVzLnRlY2g+DQpSZXZp
ZXdlZC1ieTogSnVlcmdlbiBHcm9zcyA8amdyb3NzQHN1c2UuY29tPg0KDQoNCkp1ZXJnZW4N
Cg==

--------------QHGgdifUBpGzWb80sXdurgQ2--

--------------KyfFh37MatES3gGkyyXKPwJo
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmsWxlgFAwAAAAAACgkQsN6d1ii/Ey8h
Sgf9Hg89etqGgcoBL4bE2FOHsJiH1ZJmiMa2bDpJPEUUvfLqmeN2R4FJiG6iAIuh6VbrHoabBPrY
VmoCgkjO0EgMiHR7AShcPeUo03oaVAPCARamtsPNo0FNvKeuzAqJCruS6AaQS3Vb56vSeJyrUE4D
oTxMHFXDZcUINpeFGgh/D/REZN/b48lT60OkXt117YAKfGNksnXnhvrbA9atT/xbgQV7jIRLQhS5
TT6NBfb9n3qvQ+vIDDOTHnNIz3MDiAw768KhhcWdI65OX8wWfDIJ4Cytm404PEAhCnRP2y0S+u/e
WWUy0rFl9wEyTbPVnITijklO1p8E+oxqZ/MT23vu6Q==
=ckSI
-----END PGP SIGNATURE-----

--------------KyfFh37MatES3gGkyyXKPwJo--

