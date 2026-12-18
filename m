Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E767A606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=L41HNCPO
Received: from list by lists.xenproject.org with outflank-mailman.1539793.1717878 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeUpN-0007um-PP; Fri, 18 Dec 2026 10:04:41 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1539793.1717878; Fri, 18 Dec 2026 10:04:41 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeUpN-0007uf-MT; Fri, 18 Dec 2026 10:04:41 +0000
Received: by outflank-mailman (input) for mailman id 1539793;
 Fri, 18 Dec 2026 10:04:40 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ccaione@baylibre.com>) id 1xeUpM-0007uZ-H0
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 10:04:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeUpL-00C5g1-Ts
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 11:04:39 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b250533-8faa-0a2a0a5109dd-0a2a45058cfe-20
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 11:04:39 +0100
Received: from [209.85.128.50] (helo=mail-wm1-f50.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b250537-4cb1-0a2a45050019-d1558032c48c-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 11:04:39 +0100
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bd92ae9808so13796155e9.0
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 02:04:39 -0800 (PST)
Received: from macbook.tail959722.ts.net ([151.50.202.57])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda363559csm33144935e9.0.2026.12.18.02.04.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 02:04:38 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=baylibre.com header.i="@baylibre.com" header.h="In-Reply-To:Content-Transfer-Encoding:Content-Disposition:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797588279; x=1798193079; darn=lists.xenproject.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tnfKbSeCtbec0mazCU+zYYUaDlGZ3lGvIboDFSbLodU=;
        b=L41HNCPOGJER+bmLQDTHmQi7Wp21LzOvKPn/DaBzCxQbkQuMFzZh0BmKGYIqdjAU7T
         YAvp2DgeCh5dBU/tCHKXeuIg3GSffDtikf+e3Vqorolpp6ZqZcUgIQlip+/FnQa/sipu
         aZJUsQaY3RCc+ZEmVktH7DkwKAKc3tuLT1QYrf1iU4ZKlkvALC0YfeTTQ3pNIkTsOMuC
         GC3WmELwjo9JR11DY6S8qW9QAEBoAt/5ghI/og9WqdeYtQ6Lt2nLYTyXSBnyy/OabdEX
         sKjhX2LMB30zSRl3ghmwfUwHC43vlRnyloxUPNDkBsemAPiYlZrBuxGsu1FXB+WXU1Ia
         ZezA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588279; x=1798193079;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tnfKbSeCtbec0mazCU+zYYUaDlGZ3lGvIboDFSbLodU=;
        b=MczTNPUmPjTVzInSGsX8f+MHWGcrBYzbMkcuLxUj2K5jF97Ig5pCXKWqBOgpoPE0Zt
         kPRChfqQ4rpm49Y0EZQ5SVAvmATgIxRBHYvMyDU7EDvAr/5yV3pkEeCYksVSL++/I5Dc
         zAIuCpl/OJpx4fsocIEMfLC2DoK+7uwM6FvqevkgcUQBV5nR3atbtsPKystFICdfItCz
         LlqayNztnPaM3VMbtWIvLjPPME7xXEzJlv+0U9wcl8FuFl9zyfN+o1zfXVDcCGjqCaG1
         th37jqBTN8EEur5r8BtXlKyY3Pl9PQMWtKT/8t8dEnqYYMPW/9a3twNZLRI7b5YY++t8
         /OdQ==
X-Gm-Message-State: AB4q+uE/qbhesEe2TqV6va8G6mIShDKiC3VUAxB82yDLRyX1fVPUkFQZ
	Hc6fP9iAqGLNoiSGpSokzG6sKo8I41igL/ZLhbI0YuJYBaB/+auQSLZbDL2q18nrADI=
X-Gm-Gg: AZFdTZe8TbWgup2TlCUkBAJs2Y71fKMIzXCJYsxYp6kowZamruQK3zUIpTAbpz/afVA
	MDRwP+KWggWPR2nKwCzrMpgtyVy3BX7upwDHoGvwIehQM8XXKNLuI7bn5Wuv3KMD6XodfON28Iw
	Vecs1MDfqiteurFBNgF8vvgpgNdz3DQKd7vgFFBtRuF3J3u94XlXWPdH3qkIBiiXfTLy3iwNV75
	dUES+zwXgB6MBydcLnf/oal30CVIN1t14hkXxjkg64huxn20Kk7AqC62WWNM/cYYhN/yUjljtZw
	rLM2rG/PgZ1Cyv7Gvexg7FnEgdiE4X8clUp3OLotoJmYTVWEUOy4SLl/2+5xJ9lQaYIOCEd/uGB
	O3P5l+E1tBWPod8Wzt8Q+HJ01PdD8bhgUPGR/yKP45MtV9cbs1fa7SUgnIomsEP3++dhG4ALTnu
	SeyYVBHdStJK37v6QSteJdwhBjY2i4NjyEapjuYJgNGZL/9bn07Jxh6k51wugm4xfnxRNXjVsjS
	xeNqZVyRuoIaenEkWxTMqByP4D0gD3U6eLMU00MW11H8yMRS0Jsz8WXXm68p9RU80QJCot48LMn
	Xsid3JvInvvgpBvfaVMV/EIairGO4IelGkO/2PUQvbIwvl407xPNCCxPbXTVzVhDJkJCnE7uzeM
	bTYBgSiVXJ8Q57490J8xJRhxEXeh1
X-Received: by 2002:a05:600c:4e50:b0:4a2:59:f568 with SMTP id 5b1f17b1804b1-4bd9e0fdc4bmr91849205e9.14.1797588278847;
        Fri, 18 Dec 2026 02:04:38 -0800 (PST)
Date: Fri, 18 Dec 2026 11:04:32 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: xen-devel@lists.xenproject.org, 
	Alistair Francis <alistair.francis@wdc.com>, Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
	Connor Davis <connojdavis@gmail.com>, Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
	Anthony PERARD <anthony.perard@vates.tech>, Michal Orzel <michal.orzel@amd.com>, 
	Jan Beulich <jan@xenproject.org>, Julien Grall <julien@xen.org>, 
	Roger Pau =?utf-8?B?TW9ubsOp?= <roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH] xen/riscv: don't crash on a dom0= command line option
Message-ID: <ayUEuGfR6HR-RMSB@macbook.tail959722.ts.net>
References: <20261216-riscv-dom0-param-v1-1-9fa0f74c86d4@baylibre.com>
 <2123f413-76ef-4229-8680-700d8f77a58f@citrix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <2123f413-76ef-4229-8680-700d8f77a58f@citrix.com>
X-purgate-ID: tlsNG-c201ff/1797588279-F68B62A1-762EB88A/0/0
X-purgate-type: clean
X-purgate-size: 1072
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 11:12:06 +0100, Andrew Cooper wrote:
> On 16/12/2026 10:49 am, Carlo Caione wrote:
> > parse_arch_dom0_param() is still a BUG_ON("unimplemented") stub, so Xen
> > crashes while parsing the command line as soon as it has a "dom0="
> > option.
> >

[...]
 
> Eww, this is horrible.  PPC has the same BUG_ON().

Ah, thanks! :P

> But really, the bug here is having a common implementation of "dom0="
> which forces architectures to implement this helper even if there's
> nothing to do.
> 
> Furthermore, parse_arch_dom0_param() is named wrongly because it looks
> like it ought to get the whole string, but is only passed the
> comma-separated list.  I would have objected to f2095a51ac53 if I'd
> reviewed it.
> 
> I'm incredibly tempted to revert it.  I don't see any way to make this
> scheme work in a pleasant or adequate way...

If you want I can send a patch giving x86 and Arm their own dom0= parser
and dropping parse_arch_dom0_param() and the PPC/RISC-V stubs.

Your call really.

Cheers,

--
Carlo Caione

