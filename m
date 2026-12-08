Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC21606A32D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 13:09:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Hz6j8Cjv;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Hz6j8Cjv
Received: from list by lists.xenproject.org with outflank-mailman.1518406.1707177 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xauwx-0005Iy-39; Tue, 08 Dec 2026 13:09:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518406.1707177; Tue, 08 Dec 2026 13:09:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xauwx-0005Ir-0C; Tue, 08 Dec 2026 13:09:43 +0000
Received: by outflank-mailman (input) for mailman id 1518406;
 Tue, 08 Dec 2026 13:09:42 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xauwv-0005Ih-VJ
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 13:09:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xauwv-005iVJ-8f
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 14:09:41 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b180185-e002-0a2a0a5209dd-0a2a4508bcfa-30
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 14:09:41 +0100
Received: from [195.135.223.131] (helo=smtp-out2.suse.de)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b180195-f659-0a2a45080019-c387df83c0ca-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 14:09:41 +0100
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id C42B21FAB0;
 Tue,  8 Dec 2026 13:09:40 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7A3691339F;
 Tue,  8 Dec 2026 13:09:40 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id EDUcFJQBGGvuTgAAD6G6ig
 (envelope-from <jgross@suse.com>); Tue, 08 Dec 2026 13:09:40 +0000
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
	t=1796735380; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=pLPe+b2mr/sl+V7zLl9RhZIwMa7bbo6o5uyuPD2GRdc=;
	b=Hz6j8CjvhUQIwFpDglIJXmceqpnrQq7RNBF1l0oy15fDAxyvbwNdWo2YkdcPfg+EOCCgbL
	GPiSxVBNUgJ3SEkLA9Vy5ZORLLE+P2xP//VfAq0npeBlaX/wic2IH7eWPi0mJjJXpgyS2V
	MZ6fdTszyDsmasfWiWJRVk5SC3ZN9yU=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796735380; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=pLPe+b2mr/sl+V7zLl9RhZIwMa7bbo6o5uyuPD2GRdc=;
	b=Hz6j8CjvhUQIwFpDglIJXmceqpnrQq7RNBF1l0oy15fDAxyvbwNdWo2YkdcPfg+EOCCgbL
	GPiSxVBNUgJ3SEkLA9Vy5ZORLLE+P2xP//VfAq0npeBlaX/wic2IH7eWPi0mJjJXpgyS2V
	MZ6fdTszyDsmasfWiWJRVk5SC3ZN9yU=
Message-ID: <144d4deb-28b2-42ae-a812-a3dd001caba4@suse.com>
Date: Tue, 8 Dec 2026 14:09:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/privcmd: unregister xenstore notifier on init failure
To: Yuho Choi <oss.patchbox@gmail.com>,
 Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
 xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org
References: <20261129004146.923611-2-oss.patchbox@gmail.com>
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
In-Reply-To: <20261129004146.923611-2-oss.patchbox@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------0D6tEppiJNnlLQTFb1ZMbblX"
X-Spam-Level: 
X-Spamd-Result: default: False [-8.33 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	NEURAL_SPAM_LONG(3.46)[0.990];
	BAYES_HAM(-3.00)[99.99%];
	SIGNED_PGP(-2.00)[];
	SUSPICIOUS_RECIPS(1.50)[];
	MIME_BASE64_TEXT_BOGUS(1.00)[];
	MIME_GOOD(-0.20)[multipart/signed,multipart/mixed,text/plain];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_BASE64_TEXT(0.10)[];
	XM_UA_NO_VERSION(0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+,1:+,2:+,3:~];
	FREEMAIL_TO(0.00)[gmail.com,kernel.org];
	ARC_NA(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	HAS_ATTACHMENT(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -8.33
X-purgate-ID: tlsNG-c1860d/1796735381-DFCD387B-261517FA/35/110847
X-purgate-type: clean
X-purgate-size: 4732
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------0D6tEppiJNnlLQTFb1ZMbblX
Content-Type: multipart/mixed; boundary="------------wZ0YLbGHipX9SpAuHdv4GioN";
 protected-headers="v1"; hp="clear"
Message-ID: <144d4deb-28b2-42ae-a812-a3dd001caba4@suse.com>
Date: Tue, 8 Dec 2026 14:09:39 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/privcmd: unregister xenstore notifier on init failure
To: Yuho Choi <oss.patchbox@gmail.com>,
 Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
 xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org
References: <20261129004146.923611-2-oss.patchbox@gmail.com>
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
In-Reply-To: <20261129004146.923611-2-oss.patchbox@gmail.com>

--------------wZ0YLbGHipX9SpAuHdv4GioN
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMjkuMTEuMjYgMDE6NDEsIFl1aG8gQ2hvaSB3cm90ZToNCj4gSW4gYW4gdW5wcml2aWxl
Z2VkIGRvbVUsIHByaXZjbWRfaW5pdCgpIGNhbGxzIHJlc3RyaWN0X2RyaXZlcigpLCB3aGlj
aA0KPiByZWdpc3RlcnMgeGVuc3RvcmVfbm90aWZpZXIgd2hlbiBYZW5zdG9yZSBpcyBub3Qg
cmVhZHkgeWV0LiBJZiBvbmUgb2YNCj4gdGhlIGRldmljZSByZWdpc3RyYXRpb25zIGFmdGVy
IGl0IGZhaWxzLCBwcml2Y21kX2luaXQoKSByZXR1cm5zIHdpdGhvdXQNCj4gdW5yZWdpc3Rl
cmluZyB0aGUgbm90aWZpZXIuIFdpdGggWEVOX1BSSVZDTUQ9bSwgdGhlIG1vZHVsZSBpcyB0
aGVuDQo+IGZyZWVkIHdoaWxlIGl0cyBub3RpZmllciBibG9jayBpcyBzdGlsbCBvbiB0aGUg
eGVuc3RvcmUgY2hhaW46IHRoZSBuZXh0DQo+IHJlZ2lzdGVyX3hlbnN0b3JlX25vdGlmaWVy
KCkgd2Fsa3MgaW50byBmcmVlZCBtb2R1bGUgbWVtb3J5LCBhbmQNCj4gaW5pdF9yZXN0cmlj
dCgpIHdvdWxkIGJlIGNhbGxlZCBmcm9tIGl0IG9uY2UgWGVuc3RvcmUgYmVjb21lcyByZWFk
eS4NCj4gDQo+IFVucmVnaXN0ZXIgdGhlIG5vdGlmaWVyIG9uIHRoZSBlcnJvciBwYXRoLCBh
cyBwcml2Y21kX2V4aXQoKSBkb2VzIHNpbmNlDQo+IGNvbW1pdCBjZDdlMWZlZjVhMWMgKCJ4
ZW4vcHJpdmNtZDogdW5yZWdpc3RlciB4ZW5zdG9yZSBub3RpZmllciBvbg0KPiBtb2R1bGUg
ZXhpdCIpLg0KPiANCj4gRml4ZXM6IDQ1M2I4ZmI2OGYzNiAoInhlbi9wcml2Y21kOiByZXN0
cmljdCB1c2FnZSBpbiB1bnByaXZpbGVnZWQgZG9tVSIpDQo+IFNpZ25lZC1vZmYtYnk6IFl1
aG8gQ2hvaSA8b3NzLnBhdGNoYm94QGdtYWlsLmNvbT4NClJldmlld2VkLWJ5OiBKdWVyZ2Vu
IEdyb3NzIDxqZ3Jvc3NAc3VzZS5jb20+DQoNCg0KSnVlcmdlbg0K

--------------wZ0YLbGHipX9SpAuHdv4GioN--

--------------0D6tEppiJNnlLQTFb1ZMbblX
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmsYAZMFAwAAAAAACgkQsN6d1ii/Ey+r
hggAlnTVfDSd5z8c0tT8JAfn75nZXP9b+VAdWlnxs5Yr0uFOa4kCR4Bf2VoZDw2xTCgFPqeC5gwP
8CMhcyQwuLEV1mdGKMVBs/NsfQwUk3hylYmoSEreP+9LEUHHjg+WT7ipXTksj52SkALJQ4JHW8Zb
/Xpvv1wo+XBIGYdMqkJVEfwmJGTfFhC1b+N4AOQTEzUNRzjvgLB9yrNaGbgGv1slXCO89bZT+r8Q
860IRhmrIFey35zyS5kdPvzEQ6tqLUMC17Km0l8EcItCH8dHMQ3BZcVOwtdjcYWs+NQg7qIdzSO2
PGi8RDjgv3vhikbodQ3yeUl1CtAYfmTAbCG5deX9Tg==
=X3t/
-----END PGP SIGNATURE-----

--------------0D6tEppiJNnlLQTFb1ZMbblX--

