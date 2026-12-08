Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3289E606A32D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=aFmwNWUR
Received: from list by lists.xenproject.org with outflank-mailman.1518561.1707307 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xax2c-0003dE-Va; Tue, 08 Dec 2026 15:23:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518561.1707307; Tue, 08 Dec 2026 15:23:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xax2c-0003d7-Sp; Tue, 08 Dec 2026 15:23:42 +0000
Received: by outflank-mailman (input) for mailman id 1518561;
 Tue, 08 Dec 2026 15:23:41 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xax2b-0003aI-M3
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 15:23:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xax2b-00E6EI-2l
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 16:23:41 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1820f4-e002-0a2a0a5209dd-0a2a4508aa0e-40
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 16:23:40 +0100
Received: from [209.85.128.41] (helo=mail-wm1-f41.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1820fc-f659-0a2a45080019-d1558029b943-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 16:23:40 +0100
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bb6886d30aso44628295e9.3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 07:23:40 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8ac3sm30182335f8f.13.2026.12.08.07.23.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 07:23:39 -0800 (PST)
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
        d=suse.com; s=google; t=1796743420; x=1797348220; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=69mfgmhXAoag0bmavm4UI3t3wkcNwKosyI266e9T0JY=;
        b=aFmwNWUR7RaMulurOGRRzs9+WWn1NY6MnAa4428GFqvLv2T2OhR6d9PtM8NZF063bQ
         LrlG6G+QGc+J2+UPsL3kYGPnQVrnEP98btCK+9lV1UM+T5OLHZpB2ScsDc2QZKUqpjf9
         VPQpczJ7QiMlvAVwNO3h7xEUiC7V4FDwVKmNVZGIph26Mnd7gdLWAu5mVqEEtbj9TasJ
         6+hj8N+p2KXVKQONgZyqMPfSvSgEm8zvlTOr1aWsWvoYsWa2FRJIk2C5rJ2D0k4ENo3q
         9AkHa2PS4S3IHlvNrzLaZ9KS9zENvzSWyVOH3UucjOQkslDZLH69UkMoRyCmBh5B0e5p
         t8oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743420; x=1797348220;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=69mfgmhXAoag0bmavm4UI3t3wkcNwKosyI266e9T0JY=;
        b=Xg98fpNS/6R5BPFDZjJuu61qNonXkV8Vu+FBwwCxp7wuuHARIR0RX4yVTi1uzbS32+
         V4S4ctwuzvXVjp8jKVfpbhBBBny1l9KZubRAjr2Tc/mds9RjYwyMNiR5//Zbo/Fp2zVR
         DnuBgJRpezEoMQ7sERKmfpMKAEFnvOD1WkAhzOy0K4txK8iM6mnsIQR+0IVPsaf/xMmF
         TOlXV/LwVW4C9Xz4NLmLcHoIpUyKgL5L2+HzjDmewLb7DoAjah22SdtzgYGnTwC8R4tq
         m8JF0JOoeVDRsEkqDXyZm1r9AMiwDMo9FfKYzceqTtmhEuX+aUQ+Yqcy4DR1kZgHcVJA
         q5xw==
X-Forwarded-Encrypted: i=1; AL+hErHuCis97dEvy1NhMWIDt5uCJJ1yB7ezEKoH349DlPP+HFJsDAjBTv39VPiAg2PJrLMvRSetLgM07P8=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8qnYpEjH1whb2Hk9xtxyg5xbIihYDUnpjcJN/P+JVBCq6ga5ih
	XEEacntUTuOBUBjLbS7t1RralExZ7kFXdGC+iBOTfOBZjTh1J3Rb45miiCVddXKSJYq6BdzzO7k
	TW1mw4A==
X-Gm-Gg: AZFdTZeXx94pNyjFnYcQfW4Q5lFkHUIhWKV8hQt/RpK67thhiUxvCExBygKy8H1H3eg
	iUZ0RAB5HvMUWEhmgbMta2KvS2ei6dquEL6nl9RKWi99PYaaijNaFMXuiOFLspbJ2gplbnJ8VPD
	jioZ0fz4CoMcsvCQfj+dpEPZvRs+pMWoLTeofPCeekhXc+VaxAHujyg7wdw9GcSrhstWaNgvfzM
	LbDBa0ihXLaPqLyLShbLf5/rVnGrY73/xPePFliSpeysm3v3b16XOUESXM5NKWEFeAQb3U4OlP5
	y2AMNrbWJLdTQf8X682p2Q4qCMWwRcZztZGh8Lact/MhyGFYGB+4qc3qqUWPRn/6C0ylWpolHQa
	h91FrQf0p+2WKJ+tgoPJUXndmf3S/fzTndxzbtiiQmSAzxchN99ZgTC0KocchdBKqhHN/cX3aDy
	tpy9HwSQFxg0dUQ/e/VqTj6f105y4t1FdIkH+O60nk8kOaLs/Pm7+i7awFFPXueT8SXZ+FKTzgO
	T6JA7eIa1VM3qhx8hXkkOeOrfqAWKFAnyXgNhGGN+edQiQCZV/R2wm+8sPB/dcNGF17pckpkkvr
	87fTBRM/Ra6SVMH11+TCIhJgHuDC9bAIs24uy5mCQUSmleFa9REvIxfyepAf+uuouLTy2kRTbwH
	6x231ws7ATmnxLbkL
X-Received: by 2002:a05:600d:82f2:b0:4bb:6a5a:7834 with SMTP id 5b1f17b1804b1-4bbeb8ae149mr289927345e9.20.1796743420315;
        Tue, 08 Dec 2026 07:23:40 -0800 (PST)
Message-ID: <83b69959-45c5-4d1e-b234-d1503ecae152@suse.com>
Date: Tue, 8 Dec 2026 16:23:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] x86/EFI: don't let the EDD disk counter wrap
To: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
Cc: "andrew.cooper3@citrix.com" <andrew.cooper3@citrix.com>,
 "roger@xenproject.org" <roger@xenproject.org>,
 "marmarek@invisiblethingslab.com" <marmarek@invisiblethingslab.com>,
 "dpsmith@apertussolutions.com" <dpsmith@apertussolutions.com>,
 "teddy.astie@vates.tech" <teddy.astie@vates.tech>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <MA0PR01MB92174E07C8BDF0A035AB3AF1FD4A2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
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
In-Reply-To: <MA0PR01MB92174E07C8BDF0A035AB3AF1FD4A2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c1860d/1796743420-D574B87B-0BBE5116/0/0
X-purgate-type: clean
X-purgate-size: 1763
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 04.12.2026 08:49, Anandu Padinhare wrote:
> efi_arch_edd() increments the u8 boot_edd_info_nr once per candidate
> disk, without bound.  Disks past EDD_INFO_MAX are meant to be skipped by
> the "boot_edd_info_nr > EDD_INFO_MAX" checks in the device path
> handling, but with 256 or more disks the counter wraps to zero.  For the
> 256th disk "info" and "params" then point at boot_edd_info[255], about
> 20KiB past the end of the array, while the checks pass, so its details
> are written there.  With xen.efi that is currently the alternatives
> table, and Xen panics with "Unable to apply alternatives".  Later disks
> overwrite the first entries.  "edd=" can't avoid this, as it is ignored
> when booting via EFI.
> 
> Count in a local variable instead, and store the result, capped at
> EDD_INFO_MAX, into boot_edd_info_nr at the end.
> 
> Fixes: 51f03ec421fb ("x86-64/EFI: construct EDD data from device path protocol information")
> Signed-off-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>

Reviewed-by: Jan Beulich <jbeulich@suse.com>
with one small issue taken care of:

> @@ -503,8 +503,7 @@ static void __init efi_arch_edd(void)
>      }
>      if ( handles )
>          efi_bs->FreePool(handles);
> -    if ( boot_edd_info_nr > EDD_INFO_MAX )
> -        boot_edd_info_nr = EDD_INFO_MAX;
> +    boot_edd_info_nr = min_t(unsigned int, nr, EDD_INFO_MAX);
>  }

min_t() is only marginally better than an open-coded cast. An approach I
commonly use in such a situation is

    boot_edd_info_nr = min(nr, EDD_INFO_MAX + 0U);

Alternatively we could change EDD_INFO_MAX to

#define EDD_INFO_MAX _AC(6, U)

The former adjustment I'd be happy to make while committing; for the latter
I'd prefer a v3.

Jan

