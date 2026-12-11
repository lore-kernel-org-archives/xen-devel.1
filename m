Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E457E606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CtbBL3Mu
Received: from list by lists.xenproject.org with outflank-mailman.1523501.1710245 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbwgY-0001Ij-Kx; Fri, 11 Dec 2026 09:13:02 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523501.1710245; Fri, 11 Dec 2026 09:13:02 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbwgY-0001Ic-IH; Fri, 11 Dec 2026 09:13:02 +0000
Received: by outflank-mailman (input) for mailman id 1523501;
 Fri, 11 Dec 2026 09:13:00 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ccaione@baylibre.com>) id 1xbwgW-0001IW-Ti
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 09:13:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbwgV-00Fb4z-WA
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 10:13:00 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b1bbe8f-e002-0a2a0a5209dd-0a2a450cadb8-44
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 10:12:59 +0100
Received: from [209.85.221.47] (helo=mail-wr1-f47.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b1bbe9b-f479-0a2a450c0019-d155dd2fe585-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 10:12:59 +0100
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4c84abcb7bdso371136f8f.1
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 01:12:59 -0800 (PST)
Received: from macbook.tail959722.ts.net
 (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e34253313bsm3795117f8f.40.2026.12.11.01.12.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 01:12:58 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=baylibre.com header.i="@baylibre.com" header.h="In-Reply-To:Content-Disposition:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796980379; x=1797585179; darn=lists.xenproject.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dN9l9nYYK0/N/+6YIkmTD3SHwFH2YYhZ0BUhDdht75U=;
        b=CtbBL3Mu6kEGl9rDNfat+j/0eEQVEl7jC35TbN10MDsA/GfBi/54DUeEfhx5eEc6n0
         c9H/HCikGThcwXw7VsriAeX+InUDcUmayg9ucOY2CrZcZN1eVrRDj9Kx8Sfm6RDo5IC4
         zTI67jcQqE+WonYVljWEGw3pHcNsIisbdTZ43dswVB5AwjZg9qFl/AKB0hZC/wrvkZ6h
         W0qjqphnVDiGilRLpEBs1Gy4k6yPnG84yJoQTuni+gpx2Ht2IalWl4AP0++XnXX9F+I4
         5pBoNxPGN2w4IRxaAj7jgyE+9ZnAtQo1uVKK2ZcfaSgRr5tdBTQZYijDd8TVXYArrqif
         dxpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980379; x=1797585179;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dN9l9nYYK0/N/+6YIkmTD3SHwFH2YYhZ0BUhDdht75U=;
        b=qupZachGmM+ipSTGlQTlQ3afwew2Ry3ye5ndUl0Igvdluhn0Vy01Bm05evf9p+qhxF
         LjWCqz/PhiHfjKCneMRalR+4IUNi5WqdtYixvG/Jx9nkdTA7RUEum2iYtxbT+yZbipW8
         FmvmqmKNqN8FW4co1jiDe3v28PWHXhOkjpZ330vb8C7h3ZwfhD+PmWhopotPG8o1EhAV
         IBcqJE9CkLTtl7/BF1boIfwqzi6pK6iRB6y9eMNN7S3sHmVfxSIY0W1Ua9G+UZaQJgQw
         M1HtrXUfCaFnjZ5yc57BXpeCFIGspF6uxhbcGiVIPYMdL4PaMe25iFuhHLDRzijvMhdc
         USCw==
X-Gm-Message-State: AB4q+uEKxpzM7GFB2H1A291iiDoEhJ5wO9WEh+ylm0s/tAc2HhBWtHsf
	VBAkh0xzx9hoQiAfR3M7A1BcaQRTlwpKq3Gg8bDr/uiNYN4wQFBO3qSfH0F028yQZ77DlTsMtod
	1qxrZfmI=
X-Gm-Gg: AZFdTZeZthpdvIQHL7SGXJTxM/xpDazBQtBLH0WaAxy4XMHNZqf5yQnX5DcSt7afG6W
	fgb5jBxDS8CyoI15O0/R1dtxWgoEP6AgEJ9YiG5Rx2A+ueiDlmn46nvT76VISX0AiH2Kc5IOwUx
	6zeMplltoQ7gJIXbYlMESBQV/hwv2jXgnr0lTPtsnjhPNXvryjhMqCX3v6+ygnW+zrpzf+qhu8C
	fEhy7NSOJNKUJQD6yD2pKKBsOFfmfFXaNq1SHchTyWrsrY5o7lUEgcw65Q+9bst8DNA72dgUDF7
	T/+Q18oytUW3c/J5qRoiCbC2bAuCipIMxAxswg1SCP2giCWNNkUpwDneD81e5Bw5XsEoQQX/B/T
	U8SUNK+A02AVGwP7lE+XCAjKYENueQepxzZCv2lyVeBEbxapkqsFtraXgbtCVCph6xjw+UN9k94
	7buUrfSUlBjSSyr9x9D1l+O6uq+WVXtrKwTdhiWHsVWvKgdegCglebWl38IcN/lbAI4WQ8pTYJj
	+tPtMHoEJWuvMwIqbMNQBneK5i1xtCXfUWOFoKG9q+HzhHWH7qVnvrmzqQULyt0Wo4CEqlyUVIq
	jgeOmIgTkGg+lKJ0yMOD6+1KDPjLabqrOcbizb8R2lIchbh1PgMgo5qXIGZOBYuwRK2MJjE3GJ/
	7noDaPkidOPC1WTug6v8d8m57R0gMcs6KJwLr
X-Received: by 2002:a05:6000:3109:b0:4e3:f3d6:8e9b with SMTP id ffacd0b85a97d-4e3f3d68eb5mr856841f8f.37.1796980379139;
        Fri, 11 Dec 2026 01:12:59 -0800 (PST)
Date: Fri, 11 Dec 2026 10:12:53 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: xen-devel@lists.xenproject.org
Cc: Alistair Francis <alistair.francis@wdc.com>, 
	Baptiste Le Duc <baptiste.le-duc@vates.tech>, Connor Davis <connojdavis@gmail.com>, 
	Oleksii Kurochko <oleksii.kurochko@gmail.com>, Andrew Cooper <andrew.cooper3@citrix.com>, 
	Anthony PERARD <anthony.perard@vates.tech>, Michal Orzel <michal.orzel@amd.com>, 
	Jan Beulich <jbeulich@suse.com>, Julien Grall <julien@xen.org>, 
	Roger Pau =?utf-8?B?TW9ubsOp?= <roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH RESEND v2 0/2] xen/riscv: fix Smstateen handling for Xen
 and guests
Message-ID: <axu9t1Sg9c6l7pxS@macbook.tail959722.ts.net>
References: <20261211-riscv-guest-stateen-v2-0-c2250708e112@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211-riscv-guest-stateen-v2-0-c2250708e112@baylibre.com>
X-purgate-ID: tlsNG-d25034/1796980379-014C7A5B-C63D656B/0/0
X-purgate-type: clean
X-purgate-size: 484
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 09:06:50 +0100, Carlo Caione wrote:
> Two problems with Smstateen, both visible on QEMU virt with
> -cpu rv64,smstateen=on:

[...]

I resent this to check if the SPAM filtering issue was solved, but it
is not. I apologize for the noise, so once again only this cover reached
the ML and the actual patches were taken hostages again by the filter.

I'm actively working to have this fixed ASAP and the patches released.

Thanks,

--
Carlo Caione

