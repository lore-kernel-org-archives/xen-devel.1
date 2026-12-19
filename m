Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE73606A32F
	for <xen-devel@archiver.kernel.org>; Sat, 19 Dec 2026 08:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y2Nc+Svn
Received: from list by lists.xenproject.org with outflank-mailman.1541682.1718627 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xepkn-0005Ts-7t; Sat, 19 Dec 2026 08:25:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1541682.1718627; Sat, 19 Dec 2026 08:25:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xepkn-0005Tj-3F; Sat, 19 Dec 2026 08:25:21 +0000
Received: by outflank-mailman (input) for mailman id 1541682;
 Sat, 19 Dec 2026 08:25:20 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xepkm-0005Tc-61
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 08:25:20 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xepkl-00F15u-J0
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 09:25:19 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b263f33-8faa-0a2a0a5109dd-0a2a450984de-20
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 09:25:19 +0100
Received: from [209.85.167.41] (helo=mail-lf1-f41.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b263f6f-be1a-0a2a45090019-d155a729b543-3
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 09:25:19 +0100
Received: by mail-lf1-f41.google.com with SMTP id
 2adb3069b0e04-5c39bb7c053so1899782e87.1
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 00:25:19 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797668719; cv=none;
        d=google.com; s=arc-20260327;
        b=mpV4gQzR/9f5Mk25voRcsUFE5OnP7gKlTpenxq9GkE9JwrycT1U1mY+uJHOK1SuR7f
         4Y5CZYRKyjHx1QpDcj4QJx8RsCQ0oiwTlqkzIEgcdC8efu9xfS2Bq39VTOmoj8cRkpbW
         y/1X00TxRjl7ll3rtzva6QNzexFRK9zJ9ENRW6VafXlSWpD92A7oGlfElSmHWOxD0oWW
         NEYMuzxuwFWZ8N0NyoWi7rRGeK2fMjhIiwI5weFeFfcDJ0/RuNFATj21fHvg/EypgRDy
         xQ05ZOHMGVKsTNfHWwKk6x3Rcur6yKHxkbR/wNRteeC2VARd2fwzvXF8rXIeEY9iSjtN
         o2Yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=263KXvFpTWUNPtoigHA251HX95C2CIvTSqR3mm8xUXg=;
        fh=yV0ddN+aTe1/Begz/d/BZ1UQbrVInTvup4Y+rJTZ3uA=;
        b=YvAuTBwbSYtpmiL5Ms6dx/1ByR1c6vjUQ7QVA11tLD/taHMVgapXUh1OFzPFTferrW
         cbOlb8rFjk9xmXtoO1GOxnmETt3FwGSG6KEKWhyU8r0fdxuWULvGqWm38rq87fK2/NtJ
         FjHsWoz+DCvXL+56wVqqYaym7Ym0wwNY4ndPjQerzHccHZeLrng/Lp8rWlg2fOyzDrpg
         OBGe8SmhZURzfuJ6hAmZt6O2sKFy61ME97mhecWotmYLooDSwrcZsLdKb7UQJojOyROp
         WQrZKhIuETcBmk840EgdRsFfYsSN9iEH2A/38/FAcX4aniR5PhYRSn6RMsRXzr+qliSl
         xuAw==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797668719; x=1798273519; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=263KXvFpTWUNPtoigHA251HX95C2CIvTSqR3mm8xUXg=;
        b=y2Nc+Svn9lYDMOgH5jmao2KrBuscwk/8gwiclmg6edCDTid/i2T6kk61rEmEYGqt9M
         9x41q2l5OTmkbfsLhn90dWzi+lbmvT9xhPDBohYjaD49tj5tgP8wDXEvT4g72t1rv7y0
         PG3dfyFdhHdf2PpFhGW3nKP/XryeyjKAnUHhRO3gQPwldK3MAHyMkl15Pigq1LVhakhM
         L6PnWbeyKLRrIzjho1i2MXRXDr77R+9nHP1QMgDS7DI7ZJ5DRX7H6j8oK2YQpfA0xOBW
         z5HrICLY9LaYra3h+dZdrSrLWd5NmWs/6BMq8qmQJZYr+HXgquCoM8RPEn87lllHSeSW
         iqsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797668719; x=1798273519;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=263KXvFpTWUNPtoigHA251HX95C2CIvTSqR3mm8xUXg=;
        b=R3d3NWhxPDgkd2X/KFxZvT+iIgMqeJtXnfwW9jmd0wkBdIHNyChz9yNRFrRPoajcMY
         H0qzpC0qH7n1zF3SC0wZpTIGbc8mj8EqxldqhYWE6JYjqk8PlxpB0UGpLnTsjOKvQvoW
         W+vUbuwgW1Ys3oeR/Q87Npr3z42cpARbEG6Dg4iGXYuCYxahz69o7yHlONYKM92ctFhb
         z+p8VZmOHxKMu0j6anpaqCXZV+lz/y11JNQj2Uc+epnder/Hs9qrimBJ4Dbr/om7nJjB
         fgNAXCDdfVx2VJKCd/KRuMriFWwM6qXNPoe6C4MOO9ZH9UPoKk3aJh38tascAudA9Jco
         AEdw==
X-Forwarded-Encrypted: i=1; AL+hErH4CiI4zNZewWisIG/LhYjWWayAEVrZwl7uqTOXZpyO9p2ddXYc/+6iFvIvV/k/gct+RoMfSCl+INI=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGldeQ3GagEhjENAigcvuBTz5L+RaucsbSXLT7wq+mAqtN781QU
	CHXP9VwcylqFASyBFocPFeHTGBfD7tJtfCovT0f0AsiRcmio15Qua/3jnnH3LebWm7bdpdIwV49
	JZtYWXTkPdYhFuFtEhW0emXC7ZTX7Sww=
X-Gm-Gg: AZFdTZcsBWZI9IeUDlNfyxhGJuj8UXn9GJFx6I3MbYFl4/suqwSPBqzurh1K8sYtzBS
	up1wuKlJCRH/MxKoOKFU3r3TsX+5M8qHYu8o31DTc7gi/QNZE1os2JB6EOb0itMFHYLmPINQrno
	Jn8JoxuMXZT+phG3RPnJEjs584WaeIeM3RXr3tyPpKp02dF2B+RYDOs8SSPmGPsV6p7RYKfSZp4
	up5KeAdcS6dckpiGuLieWB17biOE53sB/IcDmdpVGOAoPoPl0ws/l8TQixyvaLyjQCHZAeEuFWC
	Mrf3JAhCv0U6G2VLzAnwC+gSsShjQMIuoIz93wtMifSM0KOLAypd8R9z+C+8p6ZCeiJDke8Sy1i
	wf9k4hIqppSMtSGlS5/fWiwSQ1SmfrC8f+bQCPm/kMjOii3KU0XgNDfDdgA4+CnG6uEFbOeh9Ct
	P1xwg8NiUOyE0N/0Dxhog=
X-Received: by 2002:a05:6512:63c6:10b0:5c3:282d:4ee7 with SMTP id
 2adb3069b0e04-5c580a223f3mr151116e87.25.1797668718640; Sat, 19 Dec 2026
 00:25:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120130933.102952-1-mykola_kvach@epam.com> <87v74uavyv.fsf@epam.com>
In-Reply-To: <87v74uavyv.fsf@epam.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Sat, 19 Dec 2026 10:25:07 +0200
X-Gm-Features: Aa3M54pfGicW6U24i_LGm-fT9AN88ztKmcJWRZre5lHyT9FjvN_TxXjD9ZA-QwU
Message-ID: <CAGeoDV_CTiZ8JfsBtDNonHQU75=aU2Bd36wc1HGk-5KNyFgXOQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2] xen/arm: select GIC interrupt priorities at boot
To: Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Cc: Mykola Kvach <Mykola_Kvach@epam.com>, 
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, Andrew Cooper <andrew.cooper3@citrix.com>, 
	Anthony PERARD <anthony.perard@vates.tech>, "michal.orzel | Guest" <michal.orzel@amd.com>, 
	Jan Beulich <jbeulich@suse.com>, Julien Grall <julien@xen.org>, 
	=?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
	Stefano Stabellini <sstabellini@kernel.org>, Bertrand Marquis <bertrand.marquis@arm.com>, 
	"ayan.kumar.halder | Guest" <ayan.kumar.halder@amd.com>, 
	Oleksandr Tyshchenko <Oleksandr_Tyshchenko@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-bad1c0/1797668719-BC2F4034-9AD79F46/0/0
X-purgate-type: clean
X-purgate-size: 3357
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Volodymyr,

Thanks for the review.

On Wed, Dec 16, 2026 at 2:52=E2=80=AFAM Volodymyr Babchuk
<Volodymyr_Babchuk@epam.com> wrote:
>
> Hi,
>
> Mykola Kvach <Mykola_Kvach@epam.com> writes:
>
> > Add boot parameters for ordinary IRQs, dynamic SGIs and Xen IPIs so
> > platforms can give an FF-A notification SGI higher priority than device
> > IRQs. Keep the defaults of 0xa0 for IRQs and dynamic SGIs and 0x90 for
> > IPIs.
> >
> > An IRQ handler can wait for an IPI in on_selected_cpus(), so internal
> > IPIs must be able to preempt ordinary IRQs. Warn when a dynamic SGI is
> > registered at IPI priority or higher.
> >
> > Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> > ---
> > Changes in v2:
> > - Keep dynamic SGIs at 0xa0 by default. v1 used 0x90.
> > - Add boot parameters for all three classes, as Bertrand suggested.
> > - Warn once for a dynamic SGI at IPI priority or higher.
>
> I agree with Mykyta that you need to sanitize input configuration
> better. This includes checks to ensure that gic-pri-irq !=3D 0 and checks
> that ensure you are not setting priority higher than GIC_PRI_HIGHEST.

Agreed on level 0. Level 0 programs 0xf0. If Xen sees only four
priority bits, for example on a GIC with five bits and two Security
states, 0xf0 is the lowest priority. The GIC always masks the lowest
priority, so these interrupts are never delivered. This affects all
three options, not only gic-pri-irq. With gic-pri-ipi=3D0 Xen would lose
its IPIs, and with gic-pri-sgi=3D0 the dynamic SGIs.

I don't think it is worth probing the hardware to allow level 0 only
on some systems. In v3 all three options will accept levels 1 to 7
(0xe0 to 0x80). parse_gic_pri() will return -EINVAL for 0, so Xen
prints the usual "invalid value" message and keeps the previous value.
The defaults stay 5, 5 and 6.

For the upper bound: v2 already rejects levels above 7, and level 7 is
GIC_PRI_HIGHEST (0x80). However, simple_strtoul() does not detect
overflow, so a very large number can wrap around and pass the check.
In v3 I will compute the maximum level from GIC_PRI_LOWEST,
GIC_PRI_HIGHEST and the step, and reject values that do not fit.

>
> Also I don't think that setup_irq() is the best place for these
> checks. Maybe put it into gic initialisation routine?

Agreed. In gic_init(), before the driver programs any priority, I will
check gic-pri-irq and gic-pri-sgi against gic-pri-ipi. As I wrote to
Mykyta, I plan to print a warning and keep the values. A dynamic SGI at
or above the IPI priority can be intentional, and Bertrand asked to
keep that possible. For ordinary IRQs, would you prefer Xen to fall
back to the defaults instead?

This check only compares the configured levels. Whether an IPI can
really preempt an IRQ handler also depends on the binary point, and the
secure firmware can control that, for example by setting CBPR. I would
leave this out of v3 unless you think it is needed.

Bertrand, in your earlier review you asked for a warning that names
the SGI when it is requested. A check in gic_init() cannot name it,
because the FF-A SGI is not known at that point. It would also warn
when no dynamic SGI is used. Is a boot warning enough for you, or
should I also keep a warning in setup_irq(), printed once per SGI
number?

Best regards,
Mykola

