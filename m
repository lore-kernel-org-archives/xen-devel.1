Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF22606A690
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:32:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=GPRykAAq;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=GPRykAAq
Received: from list by lists.xenproject.org with outflank-mailman.1517623.1706428 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaahO-0007P7-85; Mon, 07 Dec 2026 15:32:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517623.1706428; Mon, 07 Dec 2026 15:32:18 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaahO-0007Oz-1e; Mon, 07 Dec 2026 15:32:18 +0000
Received: by outflank-mailman (input) for mailman id 1517623;
 Mon, 07 Dec 2026 15:32:16 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xaahM-0007Ol-Kz
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 15:32:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaahM-009Pze-1j
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 16:32:16 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b16d179-8faa-0a2a0a5109dd-0a2a450bb71e-18
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 16:32:15 +0100
Received: from [195.135.223.130] (helo=smtp-out1.suse.de)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b16d17f-b7e8-0a2a450b0019-c387df828792-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 16:32:15 +0100
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 460952210E;
 Mon,  7 Dec 2026 15:32:15 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E0BF8137AC;
 Mon,  7 Dec 2026 15:32:14 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id miTXLH7RFmtUKgAAD6G6ig
 (envelope-from <jgross@suse.com>); Mon, 07 Dec 2026 15:32:14 +0000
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
	t=1796657535; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=J+klfDP780+FP6JYSck5olqv0ikLD55tqgbXjJncvOE=;
	b=GPRykAAqFBckUewtmzola/tgwvoEmS8b/7zJSDc56qoo+BuEWpe+zks/otrdpGUaeQubjE
	o18UTXRt7LZ8JoLZsNUpcqtXU1sHaEd7iCr110T2fQ77ohnhgHRaERVvi9T7rDzw4UZ8m9
	Hwbi98dDD9/r8rgAXHfA4AOXOd+YOb4=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=GPRykAAq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796657535; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=J+klfDP780+FP6JYSck5olqv0ikLD55tqgbXjJncvOE=;
	b=GPRykAAqFBckUewtmzola/tgwvoEmS8b/7zJSDc56qoo+BuEWpe+zks/otrdpGUaeQubjE
	o18UTXRt7LZ8JoLZsNUpcqtXU1sHaEd7iCr110T2fQ77ohnhgHRaERVvi9T7rDzw4UZ8m9
	Hwbi98dDD9/r8rgAXHfA4AOXOd+YOb4=
Message-ID: <acb6c49d-a22f-45f7-b475-52104c80a92d@suse.com>
Date: Mon, 7 Dec 2026 16:32:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen-pciback: Hold the device lock when initializing
 seized devices late
To: Praneeth Balasubramanian <praneethb2002@gmail.com>,
 Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261204185143.1688493-1-praneethb2002@gmail.com>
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
In-Reply-To: <20261204185143.1688493-1-praneethb2002@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------1Ch0LFHE2RZN5YI8k8JBRA08"
X-Rspamd-Queue-Id: 460952210E
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-13.34 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SIGNED_PGP(-2.00)[];
	NEURAL_SPAM_LONG(1.16)[0.330];
	MIME_BASE64_TEXT_BOGUS(1.00)[];
	DWL_DNSWL_LOW(-1.00)[suse.com:dkim];
	MIME_GOOD(-0.20)[multipart/signed,multipart/mixed,text/plain];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_BASE64_TEXT(0.10)[];
	XM_UA_NO_VERSION(0.01)[];
	MX_GOOD(-0.01)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	FREEMAIL_TO(0.00)[gmail.com,kernel.org];
	MIME_TRACE(0.00)[0:+,1:+,2:+,3:~];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	HAS_ATTACHMENT(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_SEVEN(0.00)[7];
	DKIM_TRACE(0.00)[suse.com:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:dkim,suse.com:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -13.34
X-purgate-ID: tlsNG-42698a/1796657535-1B6D29EA-688000F0/35/110847
X-purgate-type: clean
X-purgate-size: 5630
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------1Ch0LFHE2RZN5YI8k8JBRA08
Content-Type: multipart/mixed; boundary="------------CylZtJx4JfiuIyptg7sgoB8u";
 protected-headers="v1"; hp="clear"
Message-ID: <acb6c49d-a22f-45f7-b475-52104c80a92d@suse.com>
Date: Mon, 7 Dec 2026 16:32:14 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen-pciback: Hold the device lock when initializing
 seized devices late
To: Praneeth Balasubramanian <praneethb2002@gmail.com>,
 Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261204185143.1688493-1-praneethb2002@gmail.com>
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
In-Reply-To: <20261204185143.1688493-1-praneethb2002@gmail.com>

--------------CylZtJx4JfiuIyptg7sgoB8u
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMDQuMTIuMjYgMTk6NTEsIFByYW5lZXRoIEJhbGFzdWJyYW1hbmlhbiB3cm90ZToNCj4g
cGNpc3R1Yl9pbml0X2RldmljZSgpIHJlc2V0cyB0aGUgZGV2aWNlIHRocm91Z2gNCj4gcGNp
c3R1Yl9yZXNldF9kZXZpY2Vfc3RhdGUoKSwgd2hpY2ggY2FsbHMgX19wY2lfcmVzZXRfZnVu
Y3Rpb25fbG9ja2VkKCkuDQo+IFRoYXQgZnVuY3Rpb24gcmVxdWlyZXMgdGhlIGRldmljZSBs
b2NrLCBhbmQgc2luY2UgY29tbWl0IGYwNmUwYWQyMjZmZA0KPiAoIlBDSTogVXNlIGRldmlj
ZV9sb2NrX2Fzc2VydCgpIHRvIHZlcmlmeSBkZXZpY2UgbG9jayBpcyBoZWxkIikgaXQNCj4g
YXNzZXJ0cyBpdC4NCj4gDQo+IFdoZW4gdGhlIGRyaXZlciBpcyBwcm9iZWQgZm9yIGEgZGV2
aWNlIGFmdGVyIGluaXRpYWxpemF0aW9uLCBhcyBmb3IgYQ0KPiBkZXZpY2UgYm91bmQgdGhy
b3VnaCBzeXNmcywgcGNpc3R1Yl9zZWl6ZSgpIHJ1bnMgcGNpc3R1Yl9pbml0X2RldmljZSgp
DQo+IGZyb20gLT5wcm9iZSgpLCBzbyB0aGUgZHJpdmVyIGNvcmUgaG9sZHMgdGhlIGxvY2su
IERldmljZXMgdGhhdCBhcmUNCj4gc2VpemVkIHdoaWxlIHRoZSBkcml2ZXIgcmVnaXN0ZXJz
LCBzdWNoIGFzIHRob3NlIGxpc3RlZCBpbg0KPiB4ZW4tcGNpYmFjay5oaWRlPSwgYXJlIGlu
aXRpYWxpemVkIGxhdGVyIGJ5IHBjaXN0dWJfaW5pdF9kZXZpY2VzX2xhdGUoKSwNCj4gd2hp
Y2ggZG9lcyBub3QgdGFrZSB0aGUgbG9jay4gQSBkb20wIGtlcm5lbCB3aXRoIGxvY2tkZXAg
d2FybnMgb25jZSBmb3INCj4gZWFjaCBzdWNoIGRldmljZSBhdCBib290LCBhbmQgdGhlIHJl
c2V0IGlzIG5vdCBzZXJpYWxpemVkIGFnYWluc3Qgb3RoZXINCj4gdXNlcnMgb2YgdGhlIGRl
dmljZSBsb2NrLg0KPiANCj4gVGFrZSB0aGUgZGV2aWNlIGxvY2sgYXJvdW5kIHBjaXN0dWJf
aW5pdF9kZXZpY2UoKSBpbg0KPiBwY2lzdHViX2luaXRfZGV2aWNlc19sYXRlKCksIHNvIGl0
IHJ1bnMgaW4gdGhlIHNhbWUgY29udGV4dCBhcyBvbiB0aGUNCj4gcHJvYmUgcGF0aC4NCj4g
DQo+IFRoZSBtaXNzaW5nIGxvY2sgd2FzIGZvdW5kIGJ5IGEgc3RhdGljIGNoZWNrIHRoYXQg
dHVybnMgdGhlIGxvY2tpbmcgcnVsZQ0KPiBpbiBhIGZ1bmN0aW9uJ3MgY29tbWVudCBpbnRv
IGEgQ2xhbmcgY29udGV4dC1hbmFseXNpcyByZXF1aXJlbWVudCBvbiBpdHMNCj4gY2FsbGVy
cy4gQ29tcGlsZSB0ZXN0ZWQgb25seS4NCj4gDQo+IEZpeGVzOiBjZDlkYjgwZTUyNTcgKCJ4
ZW4vcGNpYmFjazogU3VwcG9ydCBwY2lfcmVzZXRfZnVuY3Rpb24sIGFrYSBGTFIgb3IgRDMg
c3VwcG9ydC4iKQ0KPiBDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZw0KPiBTaWduZWQtb2Zm
LWJ5OiBQcmFuZWV0aCBCYWxhc3VicmFtYW5pYW4gPHByYW5lZXRoYjIwMDJAZ21haWwuY29t
Pg0KQWNrZWQtYnk6IEp1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT4NCg0KDQpKdWVy
Z2VuDQo=

--------------CylZtJx4JfiuIyptg7sgoB8u--

--------------1Ch0LFHE2RZN5YI8k8JBRA08
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmsW0X4FAwAAAAAACgkQsN6d1ii/Ey9y
gwf/Y9YZEmeE7Shz/8VZzvxOg+662iUIRippdrjLVBdzr//YsphEycUUYX6GOdx0b6IUmWvAUpH5
/031CHgNtZa/1iw8CXy3PQKuGKNxrkhQuZCya/jbp0OhYXHKLnuWJGodQNJ99pCZDVOe+L4SqIf/
/+URf47fR7o0WZnJpIl+IeM3Vx0/oBlYHQ7XHUbuiBXC7QCQfIXyxGtlznIiyti4/1EIjCM7DJji
QAX7hDZ6kmqh3i0mSD3y/u0jPjfd64CMlBg+cHg3nMg1U/KBsoNV1cDfBeNwgqPlqaCNDVBVPV7Q
DlDjooeDDxeXzCMvcAw0EXewTODO5l22J2Xj8a1XeA==
=9mNf
-----END PGP SIGNATURE-----

--------------1Ch0LFHE2RZN5YI8k8JBRA08--

