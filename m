Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD92A606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 22:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SzBcbGhk
Received: from list by lists.xenproject.org with outflank-mailman.1522888.1709881 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbmCg-0003B7-8K; Thu, 10 Dec 2026 22:01:30 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522888.1709881; Thu, 10 Dec 2026 22:01:30 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbmCg-0003B0-5n; Thu, 10 Dec 2026 22:01:30 +0000
Received: by outflank-mailman (input) for mailman id 1522888;
 Thu, 10 Dec 2026 22:01:28 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ccaione@baylibre.com>) id 1xbmCe-0003Au-OF
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 22:01:28 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbmCe-001XSC-5H
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 23:01:28 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b1b2115-bab6-0a2a0a5309dd-0a2a4504b882-24
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 23:01:27 +0100
Received: from [209.85.221.49] (helo=mail-wr1-f49.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b1b2137-b57f-0a2a45040019-d155dd31e825-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 23:01:27 +0100
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so131642f8f.2
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 14:01:27 -0800 (PST)
Received: from macbook.tail959722.ts.net
 (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e34243cae4sm1273047f8f.36.2026.12.10.14.01.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:01:26 -0800 (PST)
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
        d=baylibre.com; s=google; t=1796940087; x=1797544887; darn=lists.xenproject.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZrohA1+rtPLS48Lnhv+FHoUnGO3ifK2rihTmcICvSec=;
        b=SzBcbGhkabSxgAYllU4ESP93ukF7Rp3/aJQxGYkmo9XGEpG8PUj5ZMkZWXs4yJs0qJ
         FAp964aBu8v78PTzncji+ladOEzw5m5CzJbesRtcWX6Yi8PdBoHCePIlJFTjcv6V4OjT
         2obnK8dn8vu/DZNO4h5nM85VtYJvXjK+1MbExKie0qO7hmfDZVE1iwkWqy7KbvOVVLXu
         0P2Jekibyxebqa+e6EGwjTZXlhXdjJN02HZKOKsTWXEqEXeJfXutUWbp5utGbCF3PEEj
         efurEQ+yGA5Moz4aGXVEruFEOn4jRif0GHQG+MymWnX+4qFnRf7bT6jiXysSdJ9Np1N6
         gQtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796940087; x=1797544887;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZrohA1+rtPLS48Lnhv+FHoUnGO3ifK2rihTmcICvSec=;
        b=01OPESfNA+FKvRhTEuwWuHy4DfLzcptJ6CQrzFG1cRdMPjvYDgMVMCXY/6GonLUZQa
         QgNPS4+IIO7Nc0lHtP+khFGssK9TB8QkVPyPONOjSMgPCQIsXoCmxR/XgsBx96d+ePro
         gmAWWZzwGFeUiHtJ7AQRdBzhMmjTGnzRIMt2w9olNOV1ffN73hJkbwR4Mi6YGRf/otls
         6syIMVLVmQioTqlfNp0k2LasdurK3aupgfKEgTxx/cP9pmMCAzw8GlMsFyyPPI3TTknV
         7kj5rinnQ4VZc4uHHx3IYZyPVlAplIRB5OyuRLpX1NYD6XHlmJMicV4y7ZlkrEft9p+w
         MQ5g==
X-Gm-Message-State: AB4q+uGq7srckgCiy7aKWEZdQrctWdJfV5zm9qcy05Yq6CoTHUNspSaZ
	ikZIZ189TMtFRAc86WsKIhC/i1VEuOrPvw7fqWiQPysrNUzvxNYxm1zE1b27gFGYBzY=
X-Gm-Gg: AZFdTZc1uGnHRGO44lpxYrL16FqmWedx96VcSJKzXwW8S7sGFm9jrxUVmt1FmRTEZOi
	pqjBOZwlVqBCpXwfBoFG3qXalUdb8HuJl6pyFT0MNQFIhYDhPMAwBqn1jlhMhobcBCcs8PvaZSF
	39lZ48PuZxSKZ3SJW7ktm0lEi0cWuqikq2Gdvv2OWuKMYwUX2NndQ/ITeNhWBwGca9OswpPNaRY
	hCwH8mSMqq5yO7ChQ8ccF1CwlVvLO9VNKkxB2g+rMnbjZUp5r9VSpx+hNzcg9aR16IPn34VTHBk
	lWIB9ki40XZJvSPK5hpkF2yVS0F0TZSJ2KLbTxZihLr0cO7aiDbo6jJUjF7KYXzMVwoz94JD4/y
	8BbAXWGilNHhK1/T57ot+QPRiQy2MEf4XbmkFtnik9mxVXCON6eGDWZmaqb1CSUjDNaICKnSlOY
	ePncftcBj4pmmSZ+8zsJuL55dyPPZTzgmBk1ieBjnTahZgTSLAMsOuGMPZCN5557Dnd/lIsJ/t5
	A95BpapIX7RG5v2FFnxbEZYQ5AWLTziBFcLT/l9NIvF2DYsbzisnbW4kWvsJrTob5/x+2kqW8PS
	LY+i7I9OG6qW8G0G+5e2d6FW/iUGCa8Wjg+0GQC+RI0vC+io8ZS7RSZ+SqsgaZXzHhIDemyU44m
	LE/iz6htzSoeL7vJ/CDz4m6tLmd5WkCb4gWVK
X-Received: by 2002:a05:6000:45d3:b0:48e:7e1f:8cee with SMTP id ffacd0b85a97d-4e33cca0edcmr548120f8f.12.1796940087415;
        Thu, 10 Dec 2026 14:01:27 -0800 (PST)
Date: Thu, 10 Dec 2026 23:01:25 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: xen-devel@lists.xenproject.org, 
	Alistair Francis <alistair.francis@wdc.com>, Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
	Connor Davis <connojdavis@gmail.com>, Andrew Cooper <andrew.cooper3@citrix.com>, 
	Anthony PERARD <anthony.perard@vates.tech>, Michal Orzel <michal.orzel@amd.com>, 
	Jan Beulich <jbeulich@suse.com>, Julien Grall <julien@xen.org>, 
	Roger Pau =?utf-8?B?TW9ubsOp?= <roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH 2/2] xen/riscv: let guests access the sstateen CSRs
Message-ID: <axsgiXMxzsG0bwWU@macbook.tail959722.ts.net>
References: <20261210-riscv-guest-stateen-v1-0-dba5e7374985@baylibre.com>
 <20261210-riscv-guest-stateen-v1-2-dba5e7374985@baylibre.com>
 <0f5314e8-8c19-47ed-a5e4-646e587b6329@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0f5314e8-8c19-47ed-a5e4-646e587b6329@gmail.com>
X-purgate-ID: tlsNG-ebf023/1796940087-53AC0B50-6A9D1C92/0/0
X-purgate-type: clean
X-purgate-size: 1415
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 15:39:51 +0100, Oleksii Kurochko wrote:
> 
> 
> On 12/10/26 10:56 AM, Carlo Caione wrote:
> > Guests are told about Smstateen in "riscv,isa" whenever the host has it,
> > yet bit 63 of the hstateen CSRs, which controls VS-mode access to the
> > matching sstateen CSR, is never set. Any guest access to sstateen0-3
> > hence raises a virtual instruction exception, delivered to the guest as
> > an illegal instruction one: the guest can't use the only CSRs the
> > extension provides it with.
> 
> Before doing a deep review, is there a concrete use case for allowing guests
> to access sstateen* registers?

Well, not anymore I guess :) The patch was only meant to close the gap
between what the guest is told and what it can access.
 
> sstateen0 primarily gates U/VU-mode access to user-level state like Zfinx
> (FCSR, bit 1) and Zcmt (JVT, bit 2). Since Z*inx and Zcmt support in guests
> is quite niche (and I haven't seen production boards or DTSes requiring this
> for guests), it might be premature to add guest support for sstateen*. All
> other bits looks like it will be a very rare case when guest will need such
> access.
> 
> Wouldn't it be cleaner to hide smstateen/ssstateen from the guest ISA array
> (riscv_isa_ext[]) until a real use case arises?

Agreed. In V2 I will mark smstateen as NONE and drops this patch.

Thanks,

--
Carlo Caione

