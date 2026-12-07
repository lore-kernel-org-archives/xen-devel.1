Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B2B606A69A
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=PkavK4iX;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=PkavK4iX
Received: from list by lists.xenproject.org with outflank-mailman.1517599.1706399 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaaaO-0004rW-UR; Mon, 07 Dec 2026 15:25:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517599.1706399; Mon, 07 Dec 2026 15:25:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaaaO-0004rP-Ri; Mon, 07 Dec 2026 15:25:04 +0000
Received: by outflank-mailman (input) for mailman id 1517599;
 Mon, 07 Dec 2026 15:25:04 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xaaaN-0004rJ-VL
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 15:25:04 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaaaM-002oYs-0C
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 16:25:02 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b16cfca-e002-0a2a0a5209dd-0a2a4503e80c-16
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 16:25:01 +0100
Received: from [195.135.223.131] (helo=smtp-out2.suse.de)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b16cfcd-fae8-0a2a45030019-c387df83dbb4-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 16:25:01 +0100
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 535411FE6E;
 Mon,  7 Dec 2026 15:25:01 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E2A22137AC;
 Mon,  7 Dec 2026 15:25:00 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id K3LbLMzPFmtjIwAAD6G6ig
 (envelope-from <jgross@suse.com>); Mon, 07 Dec 2026 15:25:00 +0000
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
	t=1796657101; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=H9wdzC11KcnKqh/IhDrpEGlBqR48vPzd6s89d+PwMT4=;
	b=PkavK4iXJoec1V9l12tG1242OmValVpAvqojOAISTx6D28uup2sH5BMAZGhq40n2mIVWKC
	dg6dTgp60ZNGhS6RLzwoxLSnXGDhw50LCc+jocq0FOUXjRrhCCBGGcll7Xb3ytUt6Fq6fK
	vVY2hAHd+GSHwlOqmGyVNuC6+LOgAYQ=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796657101; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=H9wdzC11KcnKqh/IhDrpEGlBqR48vPzd6s89d+PwMT4=;
	b=PkavK4iXJoec1V9l12tG1242OmValVpAvqojOAISTx6D28uup2sH5BMAZGhq40n2mIVWKC
	dg6dTgp60ZNGhS6RLzwoxLSnXGDhw50LCc+jocq0FOUXjRrhCCBGGcll7Xb3ytUt6Fq6fK
	vVY2hAHd+GSHwlOqmGyVNuC6+LOgAYQ=
Message-ID: <38304b89-5511-4a4c-a035-5cbc78d8cd6a@suse.com>
Date: Mon, 7 Dec 2026 16:24:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next] xen-netback: size the queue name for multi-digit
 ids
To: Aibing Chen <chenaibing@cmss.chinamobile.com>,
 Wei Liu <wei.liu@kernel.org>, Paul Durrant <paul@xen.org>
Cc: xen-devel@lists.xenproject.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261202044203.292-1-chenaibing@cmss.chinamobile.com>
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
In-Reply-To: <20261202044203.292-1-chenaibing@cmss.chinamobile.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------cwSzW1c5ndAmflWq0T0XuE6R"
X-Spamd-Result: default: False [-9.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	NEURAL_SPAM_LONG(3.49)[0.998];
	BAYES_HAM(-3.00)[100.00%];
	SIGNED_PGP(-2.00)[];
	MIME_BASE64_TEXT_BOGUS(1.00)[];
	MIME_GOOD(-0.20)[multipart/signed,multipart/mixed,text/plain];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_BASE64_TEXT(0.10)[];
	XM_UA_NO_VERSION(0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+,1:+,2:+,3:~];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCPT_COUNT_FIVE(0.00)[6];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[intel.com:email,imap1.dmz-prg2.suse.org:helo,suse.com:email];
	URIBL_BLOCKED(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo,intel.com:email,chinamobile.com:email];
	HAS_ATTACHMENT(0.00)[]
X-Spam-Score: -9.80
X-Spam-Level: 
X-purgate-ID: tlsNG-33051d/1796657101-6F0C94E9-C4ECDC45/35/110847
X-purgate-type: clean
X-purgate-size: 5519
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------cwSzW1c5ndAmflWq0T0XuE6R
Content-Type: multipart/mixed; boundary="------------2LNUmh8yB5Bq0y0p5R0yQV5I";
 protected-headers="v1"; hp="clear"
Message-ID: <38304b89-5511-4a4c-a035-5cbc78d8cd6a@suse.com>
Date: Mon, 7 Dec 2026 16:24:59 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next] xen-netback: size the queue name for multi-digit
 ids
To: Aibing Chen <chenaibing@cmss.chinamobile.com>,
 Wei Liu <wei.liu@kernel.org>, Paul Durrant <paul@xen.org>
Cc: xen-devel@lists.xenproject.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261202044203.292-1-chenaibing@cmss.chinamobile.com>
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
In-Reply-To: <20261202044203.292-1-chenaibing@cmss.chinamobile.com>

--------------2LNUmh8yB5Bq0y0p5R0yQV5I
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMDIuMTIuMjYgMDU6NDIsIEFpYmluZyBDaGVuIHdyb3RlOg0KPiB4ZW52aWZfY29ubmVj
dCgpIG5hbWVzIGVhY2ggcXVldWUgd2l0aA0KPiANCj4gCXNucHJpbnRmKHF1ZXVlLT5uYW1l
LCBzaXplb2YocXVldWUtPm5hbWUpLCAiJXMtcSV1IiwNCj4gCQkgYmUtPnZpZi0+ZGV2LT5u
YW1lLCBxdWV1ZS0+aWQpOw0KPiANCj4gUVVFVUVfTkFNRV9TSVpFIGlzIElGTkFNU0laICsg
NSwgd2hpY2ggaGFzIHJvb20gZm9yIGEgdGhyZWUgZGlnaXQgcXVldWUNCj4gaWQuICBUaGUg
aW50ZXJmYWNlIG5hbWUgY2FuIGJlIDE1IGNoYXJhY3RlcnMgYW5kICV1IGNhbiBwcmludCB0
ZW4NCj4gZGlnaXRzLCBzbyB0aGUgZm9ybWF0IGNhbiBwcm9kdWNlIDI4IGJ5dGVzIGluY2x1
ZGluZyB0aGUgdGVybWluYXRvciBpbnRvDQo+IGEgMjEgYnl0ZSBidWZmZXIuICBnY2Mgbm90
aWNlcyB0aGlzIGluIGEgVz0xIGJ1aWxkLCBhbmQgQ09ORklHX1dFUlJPUg0KPiB0dXJucyBp
dCBpbnRvIGEgYnVpbGQgZmFpbHVyZToNCj4gDQo+ICAgIGRyaXZlcnMvbmV0L3hlbi1uZXRi
YWNrL3hlbmJ1cy5jOjc4Mzo2NTogZXJyb3I6ICcldScgZGlyZWN0aXZlIG91dHB1dA0KPiAg
ICAgIG1heSBiZSB0cnVuY2F0ZWQgd3JpdGluZyBiZXR3ZWVuIDEgYW5kIDEwIGJ5dGVzIGlu
dG8gYSByZWdpb24gb2YNCj4gICAgICBzaXplIGJldHdlZW4gNCBhbmQgMTkgWy1XZXJyb3I9
Zm9ybWF0LXRydW5jYXRpb249XQ0KPiANCj4gVGhlIGlkIGlzIGJvdW5kZWQgYnkgdGhlIG11
bHRpLXF1ZXVlLW51bS1xdWV1ZXMgdmFsdWUgdGhhdCB0aGUgZ3Vlc3QNCj4gcmVxdWVzdHMs
IHdoaWNoIHhlbi1uZXRiYWNrIHZhbGlkYXRlcyBhZ2FpbnN0IHRoZSBtYXhfcXVldWVzIG1v
ZHVsZQ0KPiBwYXJhbWV0ZXIsIGJ1dCBnY2MgYW5hbHlzZXMgdGhlIGZ1bGwgcmFuZ2Ugb2Yg
JXUuDQo+IA0KPiBTaXplIHRoZSBidWZmZXIgZm9yIHdoYXQgdGhlIGZvcm1hdCBhbGxvd3M6
IElGTkFNU0laICsgMTIgY292ZXJzIHRoZSAxNQ0KPiBjaGFyYWN0ZXIgaW50ZXJmYWNlIG5h
bWUsICItcSIsIHRlbiBkaWdpdHMgYW5kIHRoZSB0ZXJtaW5hdG9yLCBhbmQNCj4gSVJRX05B
TUVfU0laRSwgd2hpY2ggZGVyaXZlcyBmcm9tIGl0LCBzdGlsbCBmaXRzIHRoZSAiLXR4IiBh
bmQgIi1yeCINCj4gc3VmZml4ZXMuDQo+IA0KPiBObyBmdW5jdGlvbmFsIGNoYW5nZSBmb3Ig
dGhlIGRlZmF1bHQgY29uZmlndXJhdGlvbi4NCj4gDQo+IFJlcG9ydGVkLWJ5OiBrZXJuZWwg
dGVzdCByb2JvdCA8bGtwQGludGVsLmNvbT4NCj4gQ2xvc2VzOiBodHRwczovL2xvcmUua2Vy
bmVsLm9yZy9yLzIwMjYwNjExMTEwNy5rOG5mMk9DbC1sa3BAaW50ZWwuY29tLw0KPiBTaWdu
ZWQtb2ZmLWJ5OiBBaWJpbmcgQ2hlbiA8Y2hlbmFpYmluZ0BjbXNzLmNoaW5hbW9iaWxlLmNv
bT4NClJldmlld2VkLWJ5OiBKdWVyZ2VuIEdyb3NzIDxqZ3Jvc3NAc3VzZS5jb20+DQoNCg0K
SnVlcmdlbg0K

--------------2LNUmh8yB5Bq0y0p5R0yQV5I--

--------------cwSzW1c5ndAmflWq0T0XuE6R
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmsWz8wFAwAAAAAACgkQsN6d1ii/Ey/E
lQgAnhY9rcAyAtEzpxh2gd1ohHpYKmzqLRjLwZA2C1mSDp1zIffyeO9JtO8gPBxjqlcuNGtwVBRy
8BCmJCqP8xsp26E6IsxBgVjeLRXe+hPvf8YJYUGE0yVp9oukcTnPnCCt2uvcQsf3jryDlI/M7g6g
xm4dtjcLEP+5UkB/PnYa9y4gT84NEQEtdEP8jDslq4TYqWgumAHCuA+m6sP+OsG0/lEeNU7x3JYi
HhH/pb38oVeNdvyGdY/1k/Du6VxrNaVFXDngF0Muav3KeCIDbr1zqDEYiQBAoh98Ivv49u9Y/19s
dtRNi5c3Atm4YqwzskCN24nanqxf08rfqsbSNyH73g==
=RA+J
-----END PGP SIGNATURE-----

--------------cwSzW1c5ndAmflWq0T0XuE6R--

