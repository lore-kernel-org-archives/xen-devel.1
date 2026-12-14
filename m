Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A38606A327
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 09:58:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=T9icbM4Q
Received: from list by lists.xenproject.org with outflank-mailman.1529739.1712499 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd2og-0007HH-2r; Mon, 14 Dec 2026 09:57:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529739.1712499; Mon, 14 Dec 2026 09:57:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd2of-0007H6-Vz; Mon, 14 Dec 2026 09:57:57 +0000
Received: by outflank-mailman (input) for mailman id 1529739;
 Mon, 14 Dec 2026 09:57:57 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xd2oe-0007Gc-RD
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 09:57:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd2oe-00EgBI-0B
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 10:57:56 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1fbda2-bab6-0a2a0a5309dd-0a2a450485cc-8
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 10:57:55 +0100
Received: from [209.85.221.50] (helo=mail-wr1-f50.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1fbda3-b57f-0a2a45040019-d155dd32d5a1-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 10:57:55 +0100
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-48e47347279so1873094f8f.1
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 01:57:55 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e674706b57sm8971360f8f.30.2026.12.14.01.57.54
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 01:57:55 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=suse.com header.i="@suse.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:Autocrypt:From:Content-Language:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797242275; x=1797847075; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A9L4F2C4ir+pHv5vLiTIZT4YPf9iMMsrdICOzds/sZo=;
        b=T9icbM4QuRNIpSlV9AaVCzQ1W80VjfFn+RVFNZjHR0P6AmudvGRrdxeHuxz843wpwo
         rgpCZC//72Xp274RcTqX5TPr/6TvmzTW3z3gdBLNRF/+hr/BdI2P+us8XMEk0Y0NewWS
         jobbKoVClvme8+f+T+7z18c/D0QnCDLn0ldugKhGRG+Os13zopfiy7wR4eEF/Km42+2h
         1qsk3HshrHVTm9caLxXk9XxTdIM9jDrc82opuYqa+0vnfoaPqt/j0GaFZdStRtq1hEnY
         GzfW/RBaUnckcl0Z+V/gZnRk9iTzGNG1AOpxztzslxpXof9KguqJWDAXT2pi+vvvob1r
         Thzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242275; x=1797847075;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A9L4F2C4ir+pHv5vLiTIZT4YPf9iMMsrdICOzds/sZo=;
        b=kZ3lLHoqnTw9gPAhtS00l53p4R9DyNPYfc3xd2Nboq7h3aifHkAg1/RK1/4yQGYf4l
         ibX98LM6ChZJctWGx64Gm6EJJcHaKaybY4hPZU6qvtjO3J4k1DAzsjaLEuYC4ZSwIu9E
         RdmbYmsdaCB1Fke4qBE1mVJ/UrK+lkGdXBCTov6yVlhaExq6ARsX325Ws+jDppYdTvYl
         gr5RZkP0Yo2iUEFS6MAgNznWN/SUS9bOS3S8wHZBLG5H90Mw3O7O1ZDU6xhD4FUeMQUP
         CM6d6kATG44VY0/GQ0rnmcXbOekrD0F2jnXbBAUheKW7rTsZ74KqCFr++W5W6qb2dcug
         ULdg==
X-Forwarded-Encrypted: i=1; AL+hErGd3rDAhQlR0lI4c6yADd3UiDKs2ynp8ny6mP5gfnEm222U1+hmUH3r5s/5nI5h0JgPKoi8zypfgxw=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGruJ9BWWFmEafX6G4VJx40QX3GOI+w78XCAfu41W2w5BUqWog3
	9VIVyHdWskEy/Z+aW1uc2+vsu6+IFuBLeADS9+N9Skqa/6fCTaMS5menTLtTkL/etQ==
X-Gm-Gg: AZFdTZcQha7Obw0HydvrOl+3KQm6sSj5l+Nu/9CRYjkI+0atwgGou53j0wtktJWH36t
	TCaVoJ/DdCJOulFGp2wnHbsKKOWIzKgDGwuMNWWeVMih0h1CTrFcDnZd3yZszD+TQ0tuMrEdehQ
	SmCiumX8TJmG5sgfGLW1F06QphbNJn9xB9pOCcej+OudL9/2TGvShGDAJBoZwDbb2PNL7Ps0wMj
	MqpOfDUWI/ViPAaLDTWofAiezNMTKFQzU9qCJ0URnC7ijh9AvrbMcn80WQgi46+U3ZBbAdawkgu
	vvlaVjNBiGHecRyoMyHLowulKnc6PQWTFc2wd8qTVe+25DzV9kkheco/awkdtzPGlo3pgl9m9ID
	GP/Hae3QMXozfgrvCPvFszDf/YHjAi8ofxPkzoSoboR/ASfG2AYwRa2kyLvAyTli6O/fktAPfN5
	sjsmoVnheyW1NUJx2XQWaktDEoCpsQDwxEh+mCbDp0SNVbIFb93AiqzEJ6je631LBbQ2a5iBS/3
	dKoEX/b1Zlht4/V5+acvX7E79ua4uOs56WLnSi4BgYhsCMVhLokuFKB6N+YGO10wINY3NTsGYmk
	8MbaGrIFhte0AN1zERnjrMXWw74K9XvcOH/xvArqm+WDmO60937fMsiUS2d9S54EFAVW31lmikA
	yakf5pSPkuol+5Cmd
X-Received: by 2002:a05:6000:40c9:b0:4e1:92b2:b172 with SMTP id ffacd0b85a97d-4e55ad9982bmr8584031f8f.22.1797242275338;
        Mon, 14 Dec 2026 01:57:55 -0800 (PST)
Message-ID: <c822ed52-ed27-4331-9a6f-3371bd00fd97@suse.com>
Date: Mon, 14 Dec 2026 10:57:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/2] VT-d: walk all fault registers and stop RMRR
 scope walks at the end
To: faycalbaklouti <uugzozefng@proton.me>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Teddy Astie <teddy.astie@vates.tech>, xen-devel@lists.xenproject.org
References: <179711021235.3735659.5086459426218107048@proton.me>
Content-Language: en-US
From: Jan Beulich <jbeulich@suse.com>
Autocrypt: addr=jbeulich@suse.com; keydata=
 xsDiBFk3nEQRBADAEaSw6zC/EJkiwGPXbWtPxl2xCdSoeepS07jW8UgcHNurfHvUzogEq5xk
 hu507c3BarVjyWCJOylMNR98Yd8VqD9UfmX0Hb8/BrA+Hl6/DB/eqGptrf4BSRwcZQM32aZK
 7Pj2XbGWIUrZrd70x1eAP9QE3P79Y2oLrsCgbZJfEwCgvz9JjGmQqQkRiTVzlZVCJYcyGGsD
 /0tbFCzD2h20ahe8rC1gbb3K3qk+LpBtvjBu1RY9drYk0NymiGbJWZgab6t1jM7sk2vuf0Py
 O9Hf9XBmK0uE9IgMaiCpc32XV9oASz6UJebwkX+zF2jG5I1BfnO9g7KlotcA/v5ClMjgo6Gl
 MDY4HxoSRu3i1cqqSDtVlt+AOVBJBACrZcnHAUSuCXBPy0jOlBhxPqRWv6ND4c9PH1xjQ3NP
 nxJuMBS8rnNg22uyfAgmBKNLpLgAGVRMZGaGoJObGf72s6TeIqKJo/LtggAS9qAUiuKVnygo
 3wjfkS9A3DRO+SpU7JqWdsveeIQyeyEJ/8PTowmSQLakF+3fote9ybzd880fSmFuIEJldWxp
 Y2ggPGpiZXVsaWNoQHN1c2UuY29tPsJgBBMRAgAgBQJZN5xEAhsDBgsJCAcDAgQVAggDBBYC
 AwECHgECF4AACgkQoDSui/t3IH4J+wCfQ5jHdEjCRHj23O/5ttg9r9OIruwAn3103WUITZee
 e7Sbg12UgcQ5lv7SzsFNBFk3nEQQCACCuTjCjFOUdi5Nm244F+78kLghRcin/awv+IrTcIWF
 hUpSs1Y91iQQ7KItirz5uwCPlwejSJDQJLIS+QtJHaXDXeV6NI0Uef1hP20+y8qydDiVkv6l
 IreXjTb7DvksRgJNvCkWtYnlS3mYvQ9NzS9PhyALWbXnH6sIJd2O9lKS1Mrfq+y0IXCP10eS
 FFGg+Av3IQeFatkJAyju0PPthyTqxSI4lZYuJVPknzgaeuJv/2NccrPvmeDg6Coe7ZIeQ8Yj
 t0ARxu2xytAkkLCel1Lz1WLmwLstV30g80nkgZf/wr+/BXJW/oIvRlonUkxv+IbBM3dX2OV8
 AmRv1ySWPTP7AAMFB/9PQK/VtlNUJvg8GXj9ootzrteGfVZVVT4XBJkfwBcpC/XcPzldjv+3
 HYudvpdNK3lLujXeA5fLOH+Z/G9WBc5pFVSMocI71I8bT8lIAzreg0WvkWg5V2WZsUMlnDL9
 mpwIGFhlbM3gfDMs7MPMu8YQRFVdUvtSpaAs8OFfGQ0ia3LGZcjA6Ik2+xcqscEJzNH+qh8V
 m5jjp28yZgaqTaRbg3M/+MTbMpicpZuqF4rnB0AQD12/3BNWDR6bmh+EkYSMcEIpQmBM51qM
 EKYTQGybRCjpnKHGOxG0rfFY1085mBDZCH5Kx0cl0HVJuQKC+dV2ZY5AqjcKwAxpE75MLFkr
 wkkEGBECAAkFAlk3nEQCGwwACgkQoDSui/t3IH7nnwCfcJWUDUFKdCsBH/E5d+0ZnMQi+G0A
 nAuWpQkjM1ASeQwSHEeAWPgskBQL
In-Reply-To: <179711021235.3735659.5086459426218107048@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ebf023/1797242275-518D1B50-F0CDBD89/0/0
X-purgate-type: clean
X-purgate-size: 1350
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12.12.2026 22:16, faycalbaklouti wrote:
> Two small, independent VT-d fixes.

Taking this to raise a more general question: You have sent quite a few
patches, all as RFC. Yet all of them that I looked at so far don't
really make clear what comments you're looking for: There are no specific
questions afaics.

> Patch 1 makes clear_fault_bits() clear all fault recording registers.
> Today it stops after the first one, so on an IOMMU with several of
> them, F bits left in the others (and with them PPF) stay set after the
> IOMMU is enabled or resumed.
> 
> Patch 2 stops for_each_rmrr_device() from reading one element past the
> end of the RMRR device scope array at the end of every walk. The value
> is never used, so this is a correctness fix only.

This patch didn't make it to my inbox, nor to the list archives [1].
(Maybe it is being held in moderation.)

> I don't know of a security impact for either.
> 
> There is no Signed-off-by: I contribute under a pseudonym, so I can't
> certify the DCO. If the changes look right, please take them over
> under your own name. The patches and this analysis were prepared with
> an AI coding assistant.

We're going to need to figure out whether / how we can take such
contributions.

Jan

[1] https://lists.xen.org/archives/html/xen-devel/2026-12/threads.html

