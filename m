Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C7F1606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:44:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g+dTcL5S
Received: from list by lists.xenproject.org with outflank-mailman.1544923.1720053 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfxLa-0006rc-Tv; Tue, 22 Dec 2026 10:43:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544923.1720053; Tue, 22 Dec 2026 10:43:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfxLa-0006rV-Pr; Tue, 22 Dec 2026 10:43:58 +0000
Received: by outflank-mailman (input) for mailman id 1544923;
 Tue, 22 Dec 2026 10:43:57 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gabi.qs.mail@gmail.com>) id 1xfxLZ-0006rP-O4
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 10:43:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfxLZ-002XFj-4d
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 11:43:57 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b2a5461-bab6-0a2a0a5309dd-0a2a450ab294-22
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 11:43:57 +0100
Received: from [209.85.128.42] (helo=mail-wm1-f42.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b2a546c-f2d2-0a2a450a0019-d155802ae931-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 11:43:56 +0100
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bdd1aca78bso2769815e9.3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 02:43:56 -0800 (PST)
Received: from localhost ([139.47.60.222]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb101d0a1sm274623135e9.5.2026.12.22.02.43.54
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 02:43:55 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="In-Reply-To:References:Cc:To:From:Subject:Message-Id:Date:Content-Type:Content-Transfer-Encoding:Mime-Version"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797936236; x=1798541036; darn=lists.xenproject.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2G/52da5ng8nIpnNGkRrjDxINq2X92p36yLnQg7NS/8=;
        b=g+dTcL5S63cJAI5a9fV527oTB67Bk0RNtPOekY3wrq0cxuDKXj2m2d/iIn1zD26zjR
         VBrriHoILF+iTcnzmlklaEvxjJFa7E+PXJ0lcum994L88E5+mPqPqdNyfeUKjw1PYPgA
         1YAX9MAiMeJRNEQYmqdtOjl3JR/jRMmx950Qx2yUop+0AyhnSBMRcknPZEcwBX//BckQ
         HHTjVIlJ5HlyolFVACL7/MVsGs4u/Ti+os0t/b0osEU529FvdQUFnDpo53WxHIR2x+YR
         62+tYA4Yop8LoT67lHouUT4UxoVxNL2fIhEOZ+T0pZE2326OgnQxRfvOEFqptcRFD3YN
         aCIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797936236; x=1798541036;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2G/52da5ng8nIpnNGkRrjDxINq2X92p36yLnQg7NS/8=;
        b=Wr4UMGVnwabo244UVBiozb0jSE3x7mKkqfOm5QS/khA3PwVAUxUrgpcL9OyXrEaiK3
         bHDlp3wSIn9Ty1uXzitLZSnZTNhtUTmDHpC+qV5JdWwVubL+xHQtWkrglavg903maQrE
         Y/4vU146Niwft6fTYnKO49/MCInQ8T9qusNyjPAMkcZdEi+atEpcP74k5HuUQfDD3BNu
         ywj2+oJbmzpVC2OU/h/bsGNxRYdjng5xzQqdWh2tc69kHfISWW7r1CHtc2gGmLviJyCP
         pcllwBwCJCy7SckbkwfaS+zl7T1iQQQZT1tskltGSuLmyi0ZFEVuhojwegAVD7LHWu85
         mHNw==
X-Forwarded-Encrypted: i=1; AL+hErHzRfu2zLw+9iJyyNsliCl7/gqSert3ssVKta+tMWmUuaLZ2JHIsPnh7BUZd+5Zfv88NGEmjsUlIJI=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFiPITIiWEiLqllvPBUF0VCKb96S6fq1w/QjdUWtJQVmAG6msDC
	8wayiErE+poD2nuQO28UhUvnr2lVTAmPuXA3pIn35NwL88sjnTX/ZA+w
X-Gm-Gg: AZFdTZeATLqG+fC93karkQtNKXWCxTeqjMSgucBsScBNYA1i7aNWHT4z6jXVneUiSql
	AfHGutnAKyV6ZSALTzBocBuehDpbeb+pqHJC1AuYKfa+BgyLCqfgoIVm2XK1bz7YFvD3wn6ZTTR
	yb9vTmVkat/QukhPtYgYxmsYYmnvupCJJGoN8Ap7iMmskUIjGbUm4vExc1miT/foiQq7+oqmPCj
	K6b4nVIwPG1jiICCTRpapUuirRMGgxfkq5LLJnAD6d6/SforClIIOtprfr5zMTYAcvyU/hsMCuk
	g9uDG7reKTVpCU/1YQIXB56EtJJlXWRsYiY/j0bfqZBQZKA5asepHZqxG7ahKM8rkuRZfpfnj8b
	Hgrw7JHpRUZfrAwvVqEFSazuFpDrzoFWRZN5u4jllwn+++4zmKkkVsrNUgy+nd5ztZSOSWM0XFQ
	NWo59SM+eBKl7e4pM79HYpxh2m8b8HO2rP422NuIDHlk4+SVciMXl6YG6ajEALKTfvCt9dQ3136
	BNW6fNB/SVGTXVFiW7imAhsk57ATIt6X68pq1SWniX3eif+dJCxLqB70fZOICwLJoPZeHV29ivf
	j68Xsm2mx7NDDrhtK9HdtgLJiQeG3E2fvWs0Hmk8Bt/xUbJ3mjI=
X-Received: by 2002:a05:600c:3b99:b0:4bc:2433:520c with SMTP id 5b1f17b1804b1-4bdcf8dc7f9mr22869955e9.25.1797936235831;
        Tue, 22 Dec 2026 02:43:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 11:43:54 +0100
Message-Id: <DNR77BNTITWV.2F1SLAJ8DQ1E9@gmail.com>
Subject: Re: [PATCH 0/3] xen/arm: fix IRQ affinity locking deadlocks and
 races
From: =?utf-8?q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>
To: "Mykola Kvach" <Mykola_Kvach@epam.com>, "xen-devel@lists.xenproject.org"
 <xen-devel@lists.xenproject.org>
Cc: "Stefano Stabellini" <sstabellini@kernel.org>, "Julien Grall"
 <julien@xen.org>, "Bertrand Marquis" <bertrand.marquis@arm.com>,
 "michal.orzel | Guest" <michal.orzel@amd.com>, "Volodymyr Babchuk"
 <Volodymyr_Babchuk@epam.com>
X-Mailer: aerc 0.22.1
References: <20261221124603.131497-1-mykola_kvach@epam.com>
In-Reply-To: <20261221124603.131497-1-mykola_kvach@epam.com>
X-purgate-ID: tlsNG-4011c0/1797936236-53ED2CFC-3B975BAE/0/0
X-purgate-type: clean
X-purgate-size: 396
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mykola,

On Mon Dec 21, 2026 at 1:46 PM CET, Mykola Kvach wrote:
> Commit 99e102b06d8c ("arm/irq: Keep track of irq affinities") made
> irq_set_affinity() require desc->lock, and added desc->lock around
> irq_set_affinity() calls in both classic and new vGIC.
[...]

For the whole series:

Reviewed-by: Gabriel Quint=C3=A1ns Souto <gabi.qs.mail@gmail.com>

Best regards,
Gabriel

