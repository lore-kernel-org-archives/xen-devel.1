Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECBCE606A329
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 07:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=kHXUGrpS;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=kHXUGrpS
Received: from list by lists.xenproject.org with outflank-mailman.1529520.1712321 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd03v-0002cP-2B; Mon, 14 Dec 2026 07:01:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529520.1712321; Mon, 14 Dec 2026 07:01:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd03u-0002cI-Vb; Mon, 14 Dec 2026 07:01:30 +0000
Received: by outflank-mailman (input) for mailman id 1529520;
 Mon, 14 Dec 2026 07:01:29 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xd03t-0002cC-9G
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 07:01:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd03s-001MtW-IE
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 08:01:28 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b1f9443-8faa-0a2a0a5109dd-0a2a4506c19e-30
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 08:01:27 +0100
Received: from [195.135.223.130] (helo=smtp-out1.suse.de)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b1f9447-195a-0a2a45060019-c387df82e58e-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 08:01:27 +0100
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 2BDEA2230C;
 Mon, 14 Dec 2026 07:01:27 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id D162713353;
 Mon, 14 Dec 2026 07:01:26 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id RazRKUaUH2uxQAAAD6G6ig
 (envelope-from <jgross@suse.com>); Mon, 14 Dec 2026 07:01:26 +0000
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
	t=1797231687; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=yEGoBjf1gQuOfglfVzn1+rlOK3fY3uNQ71tQWEdta38=;
	b=kHXUGrpSSy3hXYAs5OIzGWypHSTS/P1Vv0kzsN6TWlnG7idX/wGQ48TtSP2z19UUAQZWnB
	U72aI5ghCzpBTmf/6i5tBT58+WFyXP/5xiImVLgpaBRga+Hyn+lr6hEWaZA3cLt32jxLmR
	EEpfwokfGwWayE5QJRFWQ0m+IVU7TzU=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=kHXUGrpS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797231687; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=yEGoBjf1gQuOfglfVzn1+rlOK3fY3uNQ71tQWEdta38=;
	b=kHXUGrpSSy3hXYAs5OIzGWypHSTS/P1Vv0kzsN6TWlnG7idX/wGQ48TtSP2z19UUAQZWnB
	U72aI5ghCzpBTmf/6i5tBT58+WFyXP/5xiImVLgpaBRga+Hyn+lr6hEWaZA3cLt32jxLmR
	EEpfwokfGwWayE5QJRFWQ0m+IVU7TzU=
Message-ID: <2f1b65b0-fca5-4665-87ae-c097047c2678@suse.com>
Date: Mon, 14 Dec 2026 08:01:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] tools/9pfsd: fix crash on stat of the share root
To: =?UTF-8?Q?Bala_Andegue_Fran=C3=A7ois_Lionnel?=
 <balaandeguefrancoislionnel@gmail.com>, xen-devel@lists.xenproject.org
Cc: Anthony PERARD <anthony.perard@vates.tech>
References: <20261210205404.1656164-1-balaandeguefrancoislionnel@gmail.com>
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
In-Reply-To: <20261210205404.1656164-1-balaandeguefrancoislionnel@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------JSslETtFoxhWHpJjkKriefTL"
X-Spamd-Result: default: False [-12.40 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_SPAM_LONG(2.10)[0.599];
	SIGNED_PGP(-2.00)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	MIME_GOOD(-0.20)[multipart/signed,multipart/mixed,text/plain];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_BASE64_TEXT(0.10)[];
	MX_GOOD(-0.01)[];
	XM_UA_NO_VERSION(0.01)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com,lists.xenproject.org];
	TO_DN_SOME(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	MIME_TRACE(0.00)[0:+,1:+,2:+,3:~];
	ARC_NA(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+];
	RCVD_COUNT_TWO(0.00)[2];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	HAS_ATTACHMENT(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:dkim,suse.com:email]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.40
X-Spam-Level: 
X-Rspamd-Queue-Id: 2BDEA2230C
X-purgate-ID: tlsNG-16d1c6/1797231687-FD60A77B-96451F99/35/110847
X-purgate-type: clean
X-purgate-size: 5014
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------JSslETtFoxhWHpJjkKriefTL
Content-Type: multipart/mixed; boundary="------------JLd7Z5nD7qEw0Yyq1YkuYpk3";
 protected-headers="v1"; hp="clear"
Message-ID: <2f1b65b0-fca5-4665-87ae-c097047c2678@suse.com>
Date: Mon, 14 Dec 2026 08:01:26 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] tools/9pfsd: fix crash on stat of the share root
To: =?UTF-8?Q?Bala_Andegue_Fran=C3=A7ois_Lionnel?=
 <balaandeguefrancoislionnel@gmail.com>, xen-devel@lists.xenproject.org
Cc: Anthony PERARD <anthony.perard@vates.tech>
References: <20261210205404.1656164-1-balaandeguefrancoislionnel@gmail.com>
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
In-Reply-To: <20261210205404.1656164-1-balaandeguefrancoislionnel@gmail.com>

--------------JLd7Z5nD7qEw0Yyq1YkuYpk3
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMTAuMTIuMjYgMjE6NTQsIEJhbGEgQW5kZWd1ZSBGcmFuw6dvaXMgTGlvbm5lbCB3cm90
ZToNCj4gVGhlIHBhdGggb2YgdGhlIHJvb3QgZmlkIGlzICIuIiwgd2hpY2ggY29udGFpbnMg
bm8gJy8nLiBzdHJyY2hyKCkNCj4gdGhlcmVmb3JlIHJldHVybnMgTlVMTCwgYW5kIE5VTEwg
KyAxIChpLmUuIHRoZSBhZGRyZXNzIDB4MSkgaXMNCj4gcGFzc2VkIHRvIGZpbGxfcDlfc3Rh
dCgpIGFzIHRoZSBmaWxlIG5hbWUuIFJlYWRpbmcgYSBzdHJpbmcgYXQgdGhhdA0KPiBhZGRy
ZXNzIG1ha2VzIHhlbi05cGZzZCBjcmFzaCwgc28gYW55IGd1ZXN0IHRoYXQgcmVxdWVzdHMg
c3RhdCBvbg0KPiB0aGUgcm9vdCBvZiBpdHMgc2hhcmUga2lsbHMgdGhlIGRhZW1vbiBydW5u
aW5nIGluIGRvbTAuDQo+IA0KPiBVc2UgIi8iIGFzIHRoZSBuYW1lIHdoZW4gdGhlIHBhdGgg
Y29udGFpbnMgbm8gJy8nLCBhcyByZXF1aXJlZCBieQ0KPiBzdGF0KDUpOiB0aGUgbmFtZSAi
bXVzdCBiZSAvIGlmIHRoZSBmaWxlIGlzIHRoZSByb290IGRpcmVjdG9yeSBvZg0KPiB0aGUg
c2VydmVyIi4gTm8gb3RoZXIgZmlkIGlzIGFmZmVjdGVkOiBwOV93YWxrKCkgYW5kIHA5X2Ny
ZWF0ZSgpDQo+IGJ1aWxkIGV2ZXJ5IG90aGVyIHBhdGggYnkgYXBwZW5kaW5nICcvJyBhbmQg
YSBuYW1lLCBhbmQgbmFtZV9vaygpDQo+IHJlamVjdHMgZW1wdHkgbmFtZXMsICIuIiBhbmQg
Ii4uIi4NCj4gDQo+IEZpeGVzOiAwMWM1NjlmM2ZjYTUgKCJ0b29scy94ZW4tOXBmc2Q6IGFk
ZCA5cGZzIHN0YXQgcmVxdWVzdCBzdXBwb3J0IikNCj4gQXNzaXN0ZWQtYnk6IENsYXVkZTpj
bGF1ZGUtb3B1cy01LTUNCg0KVGhlICJBc3Npc3RlZC1ieToiIHRhZyBpcyBubyBsb25nZXIg
d2FudGVkLCBzbyBpdCBzaG91bGQgYmUgZHJvcHBlZC4NCg0KPiBTaWduZWQtb2ZmLWJ5OiBC
YWxhIEFuZGVndWUgRnJhbsOnb2lzIExpb25uZWwgPGJhbGFhbmRlZ3VlZnJhbmNvaXNsaW9u
bmVsQGdtYWlsLmNvbT4NCldpdGggYWJvdmUgaGFuZGxlZCAoQW50aG9ueSwgY2FuIHlvdSBk
byBkbyB0aGlzIHdoaWxlIGNvbW1pdHRpbmc/KToNCg0KUmV2aWV3ZWQtYnk6IEp1ZXJnZW4g
R3Jvc3MgPGpncm9zc0BzdXNlLmNvbT4NCg0KDQpKdWVyZ2VuDQo=

--------------JLd7Z5nD7qEw0Yyq1YkuYpk3--

--------------JSslETtFoxhWHpJjkKriefTL
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmsflEYFAwAAAAAACgkQsN6d1ii/Ey+g
lQgAgOF7U03XpZgtPwPFIFBFi34ECQcPLxvqM4Xc1by0K1zECCuA4UZJ6a7UkLstaL72k6/OpTUG
/cd8yo/KAXYNwKis7v3HSAGbDRdmznxv5aWWdJQrBZodQLiXicbqeQGhyxxlhn7l/138/twW6WAy
+/4flS9Rg5wl9dHhKI8H202flaUWtdO2iWLxcc/pmch0b7jNxQj3GtZacL4idKtrkn58Llx2o5WQ
0NQR1WFacSe9mWPbtfkaJtJKMaujkJJ5Y2kWHqIvgPTDxcDYKEAx4e6ypC2i01OucT2DrmCsvThO
lSNlpaMPDo5Me9VfAY+ORIveZCxHGkEOv0hxmvhG4A==
=h3qu
-----END PGP SIGNATURE-----

--------------JSslETtFoxhWHpJjkKriefTL--

