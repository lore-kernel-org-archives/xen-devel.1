Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F77D606A325
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 21:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=He3MKaFX
Received: from list by lists.xenproject.org with outflank-mailman.1522878.1709873 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbm9r-0001a5-Pj; Thu, 10 Dec 2026 21:58:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522878.1709873; Thu, 10 Dec 2026 21:58:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbm9r-0001Zy-MW; Thu, 10 Dec 2026 21:58:35 +0000
Received: by outflank-mailman (input) for mailman id 1522878;
 Thu, 10 Dec 2026 21:58:34 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ccaione@baylibre.com>) id 1xbm9p-0001Zs-Qq
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 21:58:34 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbm9o-004aq3-W1
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 22:58:33 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b1b2026-8faa-0a2a0a5109dd-0a2a45049af8-48
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 22:58:32 +0100
Received: from [209.85.128.50] (helo=mail-wm1-f50.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b1b2088-b57f-0a2a45040019-d1558032c5fd-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 22:58:32 +0100
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bb5b8ef642so3074355e9.1
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 13:58:32 -0800 (PST)
Received: from macbook.tail959722.ts.net
 (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e342817050sm1106434f8f.44.2026.12.10.13.58.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 13:58:31 -0800 (PST)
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
        d=baylibre.com; s=google; t=1796939912; x=1797544712; darn=lists.xenproject.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h7wAVidw1mpnhTHAn8Qul8nO28yFXrui1MaGkiKhefM=;
        b=He3MKaFXoJ/qej0iwWpEgjaZQMWIvP4MS6/fUb4+F/J6I+2kr9c7zevIZ3/ja7Zg8J
         tZyR2RCJ4VCp0c4mmnsqTiACzp/Fkfbwptwhd8RiwfGeWP5sqi1GtQnNSjU4hoAUH6Dj
         mKV5N5ww1o6WGdrpHdjWxolUoRWmFm9xihgwZC3p/j7v9lb+jyNpnQzWyhGOqcqkLMjz
         FU1RNKnPseJrAV63DOHc1BZkKdcQXI6HMxWY4ZYr25uIWYZ0/WlCGAbndot+cudalnjp
         DP1pdwpUZGjs/BI01p80sTkYBCl3KZES/EOonmDR5LrNpHLaqlSB8dIPIJzq5j237/ZO
         e10A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939912; x=1797544712;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h7wAVidw1mpnhTHAn8Qul8nO28yFXrui1MaGkiKhefM=;
        b=jzGz6Jo4HR/a0jFSXqFmj9/3N3mIiq5Nv1o05bvr+drlyYv8erQQL9joEzW0NEZEKZ
         TocuV9x02SYXOWUF2gSXAVKATeO6bCosKltG3TG06vC51LoSnW/J1JdKIBTiHMfc+iGs
         E6bwAVwJmfXc9MN6Mdxz+/99QwmVP1yPqyQaf97FE2G6yFXmOt8f81DR5kaQEzzsp/cs
         217YiCng9pHH79pR9WxkBRP1PuLm0+fjAedaeHsLjjnNkVgIRurRTEXGdiEuzMXhAkv+
         vKaIyh7mPKoCxgNMyqkdIdwZYALo84M+H+Ca93aSeeAEkeuN5AI8AvasVtlciV+S3VKO
         yZvg==
X-Gm-Message-State: APuU4Z+KTZDVbboBz8AjNbCxUbDmFcPBzD+tyJ7qkEHjjqWk7AUJMaep
	cx9xBzFWIemuHM3n0peMeO3rQCUvKIA5GQX/zXCDfvZK25xbJ73vN/7GP8WVAQW27xY=
X-Gm-Gg: AZFdTZd303kijTLEBp37rIfCeTntJ1qLJ8zQdQ+sLgUQVdkOR0Ov5j8+hvBOnhGjO8G
	BGHZf2QybLj9aqM59cGgarokIKGcKprj8acQb2RsHDTnbo2vKDkxmNW4o26kikA5r5vbl3ZM/Lj
	2Unpi5UjtKi+sunjITLRqIbuWzELyge6bgQMJrBEIeqNbeWwLn/mhUSaOGsKryFx3yy0o1kklrV
	XvpuuE3crHZxMbNUoWGIMjeoKth3mVifkbNEtUb6Jyt7hOKD5/tWQgPKyhN1k3PG9HLSuUDVc2e
	yLDQkoU7wGWStfkm/CRNu6n+alIHw1UinHEkLiOOa3cMhDAPdAdEYKNljPZmDOhKqKtOs0YYQ7s
	Qd3X8GcB6yQBfNssS+dlGsxEc2ZhQVHQB9uE8dkA7slxtD8LclFwbY8DCcmPPzjDNF0zxnmKFZk
	AOmyGRXgqSwqE3Y8OfMInIpK6r3k51ktKYHwFE3Xj70y68E6cI0ZHv47ogJrxgIlFdN2ig92wKQ
	WGKOWRqxCg7w7+UGQ4MtRgCC+j2sGt5eYAQebmQflpce0YoF1A+hLkf3KaFaTb8z8kygZn5Oz/b
	bFaKLVwL2W7dgQ/UEKlmBphpRfyJQR9DnM+D84TjkPQL2F6CLCBzIyWR1y9RL7vSnUCQEFFAKJy
	5Yt9dSRsQ0zfnCE3zh0R4oJllCBNFdejYI0th
X-Received: by 2002:a05:600c:3b1f:b0:4a7:8fe8:130c with SMTP id 5b1f17b1804b1-4bc27a3f11emr11712925e9.28.1796939911753;
        Thu, 10 Dec 2026 13:58:31 -0800 (PST)
Date: Thu, 10 Dec 2026 22:58:26 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: xen-devel@lists.xenproject.org, 
	Alistair Francis <alistair.francis@wdc.com>, Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
	Connor Davis <connojdavis@gmail.com>, Andrew Cooper <andrew.cooper3@citrix.com>, 
	Anthony PERARD <anthony.perard@vates.tech>, Michal Orzel <michal.orzel@amd.com>, 
	Jan Beulich <jbeulich@suse.com>, Julien Grall <julien@xen.org>, 
	Roger Pau =?utf-8?B?TW9ubsOp?= <roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH 1/2] xen/riscv: ignore Smstateen if hstateen0 isn't
 accessible
Message-ID: <axsdKjo7R3NdLI0m@macbook.tail959722.ts.net>
References: <20261210-riscv-guest-stateen-v1-0-dba5e7374985@baylibre.com>
 <20261210-riscv-guest-stateen-v1-1-dba5e7374985@baylibre.com>
 <1cb2036b-ff0b-4acc-aaed-24e2a10bc0cd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1cb2036b-ff0b-4acc-aaed-24e2a10bc0cd@gmail.com>
X-purgate-ID: tlsNG-ebf023/1796939912-C10DDB50-8FB42E8E/0/0
X-purgate-type: clean
X-purgate-size: 3687
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 13:54:18 +0100, Oleksii Kurochko wrote:
> 
> 
> On 12/10/26 10:56 AM, Carlo Caione wrote:
> > "riscv,isa" describes the hardware, not what M-mode has delegated. If
> > firmware leaves bit 63 of mstateen0 clear, any access to hstateen0 from
> > HS-mode raises an illegal instruction exception, and Xen crashes during
> > boot in init_csr_masks(), the first place to touch the register.
> > 
> > Fixes: 8149f72c0cbf ("xen/riscv: detect and store supported hypervisor CSR bits at boot")
> > Signed-off-by: Carlo Caione <ccaione@baylibre.com>
> > ---
> >   xen/arch/riscv/cpufeature.c | 10 ++++++++++
> >   1 file changed, 10 insertions(+)
> > 
> > diff --git a/xen/arch/riscv/cpufeature.c b/xen/arch/riscv/cpufeature.c
> > index b1c614867c..e7791e108d 100644
> > --- a/xen/arch/riscv/cpufeature.c
> > +++ b/xen/arch/riscv/cpufeature.c
> > @@ -716,6 +716,16 @@ void __init riscv_fill_hwcap(void)
> >           __set_bit(RISCV_ISA_EXT_sstc, riscv_isa);
> >       }
> > +    /* hstateen0 is accessible only if M-mode has set bit 63 of mstateen0 */
> 
> Nit: perhaps name it mstateen0.SE0, as the spec does.

Agreed
 
> > +    if ( riscv_isa_extension_available(NULL, RISCV_ISA_EXT_smstateen) &&
> > +         !csr_read_safe(CSR_HSTATEEN0, &tmp) )
> > +    {
> > +        printk(XENLOG_WARNING
> > +               "Smstateen: hstateen0 isn't accessible; ignoring the extension\n");
> 
> Nit: this is 82 columns. As the string can't be split, how about "Smstateen:
> hstateen0 inaccessible; ignoring the extension\n"?

Ok

> > +
> > +        __clear_bit(RISCV_ISA_EXT_smstateen, riscv_isa);
> > +    }
> > +
> 
> Can we really carry on, though? mstateen0.SE0 only gates access to
> hstateen0/sstateen0 themselves: the other hstateen0 bits keep applying to
> VS/VU, just with a value Xen can neither see nor set (most likely zero,
> M-mode being responsible for initialising it). Guests would then take
> virtual instruction exceptions on senvcfg and the AIA CSRs, despite ssaia
> being in their "riscv,isa", without Xen being any the wiser.
> 
> And if the firmware is unaware of Smstateen altogether (mstateen0 == 0, the
> likeliest way to end up with SE0 clear), mstateen0.ENVCFG is clear as well,
> so even with this patch init_csr_masks() still faults, just on henvcfg
> instead.

Alright you're indeed right on both counts. The problem was that I
only tested with an OpenSBI that had the SE0 line removed and the other
mstateen0 bits still set and with a guest that touched neither senvcfg
nor the AIA CSRs, this is why I missed that guests are left with an
hstateen0 Xen can't program.

Anyway V2 will panic() with your message instead.

> Wouldn't it be better to panic() with a message pointing at the firmware
> instead? riscv_fill_hwcap() runs before both init_csr_masks() and the
> IMSIC setup, so that would catch either case. What about:
> 
> if ( riscv_isa_extension_available(NULL, RISCV_ISA_EXT_smstateen) &&
>      !csr_read_safe(CSR_HSTATEEN0, &tmp) )
>     panic("Smstateen: hstateen0 is not accessible from HS-mode\n"
>           "Firmware (M-mode) left mstateen0.SE0 (bit 63) clear\n"
>           "Please update OpenSBI / M-mode firmware\n");
> 
> ?
> 
> Also, shouldn't Smstateen be NONE in riscv_isa_ext[] as well, just like
> Smaia? Not so much because it's M-level, but because Xen neither sets
> hstateen0.SE0 nor context-switches sstateen0, so a guest acting on
> "smstateen" and touching sstateen0 would take a virtual instruction
> exception. It could be exposed again once that's wired up.

Yes, it makes sense, I'll fix this.

Cheers,

--
Carlo Caione

