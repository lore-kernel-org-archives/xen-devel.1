Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE8F606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:29:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uaz1xuPh
Received: from list by lists.xenproject.org with outflank-mailman.1529801.1712615 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd3JO-0005Lp-Pc; Mon, 14 Dec 2026 10:29:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529801.1712615; Mon, 14 Dec 2026 10:29:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd3JO-0005Lh-Ly; Mon, 14 Dec 2026 10:29:42 +0000
Received: by outflank-mailman (input) for mailman id 1529801;
 Mon, 14 Dec 2026 10:29:41 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 1xd3JN-0005Lb-1R
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 10:29:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd3JL-006PFL-S2
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 11:29:39 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 6b1fc505-e002-0a2a0a5209dd-0a2a450ac858-30
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 11:29:39 +0100
Received: from [209.85.218.54] (helo=mail-ej1-f54.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 6b1fc513-f2d2-0a2a450a0019-d155da36e84a-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 11:29:39 +0100
Received: by mail-ej1-f54.google.com with SMTP id
 a640c23a62f3a-c559e9bf774so466352566b.2
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 02:29:39 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797244179; cv=none;
        d=google.com; s=arc-20260327;
        b=YKOAQBXtZyLoiE6x/BIyWKKzVUw1GNW1KM/jDbWXt0nl16XgRexwiJEJvOFIbXT2wn
         YRHSd1EtwVLH9ZoZymtq69xgt6KE0Bf1MGUihKyJ2YjPY6iuiyjIbvCqa/F5J8rLdYYE
         TwQVutLYVycy1DiZSFeHJaMF5R5YL07H3n9d8HE4FI5Tyf9uZ6ZofcffQCNme2kKcBD9
         Is7DXxyQ9b9/37VrS696EIUsXhmm23ONmT+LP2b8arF3TkK64Ur/dY7VZl7QX8+HU73m
         IIDy3dn0ajq0LgN5m2TRKxJym5Qm/crQjqV0CkY8lHHHklehmp41VCHlqegrkSwUMvP6
         R4lA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=dyfn4yUxmO7OLQDyQmss1fo+DOp11EEA+9ExUREedS4=;
        fh=Fc9XjCObDeVjDGMnCM1kQhzQdUYTXw4+0umwlDr0oLA=;
        b=FOkto0EtMRlDF2zJcnb96giijRoh33IvuWkbx6fzdIeKQy4YcF3dafqH2mclX1Gxa1
         RisDI6KiA1KCgvaffyfYsBOs3Eg00IdJ5biXnN9/BenWqCE4jfYkc6nKIHitkcBpn1SA
         burrsDwAd9Sgq+CUCiLBLU1y9WxuvXNbks7LahHbzyAivfBLZg8UoMDdsQJE/ehGo1r5
         smzA+ujw5mjUjIZRY1/KJi66OSqwY0Rc1oQkR+zKoVTM6Yg0/DAtV0+8Z6PLRFN85S/F
         TMd+9lkwDW+DdRl8gP7vtbu+GviL3YUyP5/uOm5z8HPlOr1yNz6xpjYTBBG0hQC0+1+3
         sOEg==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244179; x=1797848979; darn=lists.xenproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dyfn4yUxmO7OLQDyQmss1fo+DOp11EEA+9ExUREedS4=;
        b=uaz1xuPhj5ULgPvZZ8GG7EVXqHqdf2lJlmhFygUu/JaAE6yj68Vz+vtlp11LxFk51d
         Xg1IXuEybNhOQ2+GVPeZkMest0W/Xbt6669doPoU3OCc/i1t/D3pfLJINQ/9tKW3uCOU
         7Yg6mUCWUtyfDpYzz62zTTJN+YEc+4VAcDmMdN3xm4LuldxHf4HpEPX8DLPAcGngu+lB
         cf+jw2BdtF6h7oyrEoEG8GevFdnBQPiuTYnCP8cEV2K9y3V3Wq++boBuAIOzGTqHxPyt
         kV2JRtS6PwOspZ4ejxj9+bIS8ouciou8uSlWZk3/i+tLdz+Jqr+KZ8IRx3Qg2Qes2OA2
         g8gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244179; x=1797848979;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dyfn4yUxmO7OLQDyQmss1fo+DOp11EEA+9ExUREedS4=;
        b=F0k/t4lczu8doGGAdeCM5Y80M0tR3/+IMQptFxTgLw+L0Y+v4r6WaL3qrOA/vGw4rp
         9g/SvHoAbEH7nMX6xiDh9sNm/cnZloIAeZREqo6BuoNxx2FiFKDvYiHx2jv8GNnhpMnB
         ClHhX1XMYGaJDB9lJYGWn8T2GSt5md6NEPKc85Pil5ZuOMSbe65+lqX0i2U3jA9HI/Jl
         qMyZyV3aIGkV0VaIxODI7ZTDI5OaEOzp4Htp6GdKneTl3qKITCsNHBgZf9iaCFJaohzl
         Lngc/JZ+vFlYsMVPsSMWYMz3vXMmMeWmhZrHovSDLEdZJvj3I1ZxlUjWlnClkR/JBQXg
         VLeA==
X-Gm-Message-State: AB4q+uETvWl9LsMQYKEF8qsNeVvE1erjggcdHZIWQr9XN8aL849ehqeg
	K5uAp2TV0S+QpO/pD85WCr2p1AoHy1ysQLpVPKqReU72ZNmc9lVLH2k/iu/LGDkWuzBQte2uXqN
	VLiwkyWiYoRmN9eMjJt8hrJrCSHBanR4=
X-Gm-Gg: AZFdTZfEe9MnH1SuxHO6k2eICA5qlxM8vs4AKRObDEG+0t3eTcX4w7MerjujWJo+bPb
	MYAPPdCAXbtk/KuefHvwD3wF9ux8PLHySJuK4QKwB2KCbRX2gZBfH5ChQSIZjNw34eIY//t7lBV
	ewdFaJvvsTIpgQfY4l+w1n5hgUc3WkwP0yccb1kaZpkYEYKN0kgYHfm4r8UaJUuw7TBUjIbKW6J
	84I7762eVhlOUznA3qONldSTAsuYeZvB6a/kBmMHoVjXpvcOzFqOirIq2y/eGRjImiONXS0Sd0k
	QqN84O8kREKklb0p+VJeb1UMImIwDuQxq3QVAvzcJBn56m8Pbm9HXRqEcSovGciLBvxKsoVz+48
	VWhDgLpcNEGzMDBjwd9RLktINqrC7clXMLe/0VO744+6ljbcTa2sHVn95bg==
X-Received: by 2002:a17:907:6096:b0:c55:a1b5:7782 with SMTP id
 a640c23a62f3a-c55f397ddadmr329329166b.19.1797244179011; Mon, 14 Dec 2026
 02:29:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210205404.1656164-1-balaandeguefrancoislionnel@gmail.com> <2f1b65b0-fca5-4665-87ae-c097047c2678@suse.com>
In-Reply-To: <2f1b65b0-fca5-4665-87ae-c097047c2678@suse.com>
From: =?UTF-8?Q?Bala_Andegue_Fran=C3=A7ois_Lionnel?= <balaandeguefrancoislionnel@gmail.com>
Date: Mon, 14 Dec 2026 11:29:27 +0100
X-Gm-Features: Aa3M54qn_vIJEae1iRmiihVxf8CPqr1jnsbbI9Uh0crfRnhAHVHsw30eR4q6zjI
Message-ID: <CABqoPO4YEk2ZATkT9ywWfrqzqWYLaem0X1MmO3OMTo=zToDXQg@mail.gmail.com>
Subject: Re: [PATCH] tools/9pfsd: fix crash on stat of the share root
To: Juergen Gross <jgross@suse.com>
Cc: xen-devel@lists.xenproject.org, Anthony PERARD <anthony.perard@vates.tech>
Content-Type: text/plain; charset="UTF-8"
X-purgate-ID: tlsNG-4011c0/1797244179-530D9CFC-95CA2EFF/0/0
X-purgate-type: clean
X-purgate-size: 234
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 at 08:01, Juergen Gross wrote:
> The "Assisted-by:" tag is no longer wanted, so it should be dropped.

Thanks for the review. I had missed that the tag was dropped on
9 December. I won't add it again.

Bala

