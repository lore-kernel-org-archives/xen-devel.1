Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85655606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=slqC60wG
Received: from list by lists.xenproject.org with outflank-mailman.1546376.1721336 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgJ7L-0007sR-7V; Wed, 23 Dec 2026 09:58:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546376.1721336; Wed, 23 Dec 2026 09:58:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgJ7L-0007sK-4j; Wed, 23 Dec 2026 09:58:43 +0000
Received: by outflank-mailman (input) for mailman id 1546376;
 Wed, 23 Dec 2026 09:58:42 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xgJ7K-0007sE-Qz
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 09:58:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgJ7J-005qsk-Ej
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 10:58:41 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b2b9b49-bab6-0a2a0a5309dd-0a2a4506e1d2-26
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 10:58:41 +0100
Received: from [209.85.167.43] (helo=mail-lf1-f43.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b2b9b50-195a-0a2a45060019-d155a72bad21-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 10:58:41 +0100
Received: by mail-lf1-f43.google.com with SMTP id
 2adb3069b0e04-5c3a2476ee5so1028143e87.1
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:58:41 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1798019920; cv=none;
        d=google.com; s=arc-20260327;
        b=YEujXI+whuD7eQXDcLYdMoeRwfSeOrMvPaPJDXEpNsQFdknniOJhWiGvywr8oT42sb
         o/DDK8rTnWGARcgQPJBH1Sa6YQCMP0P6flXg37F9Nxp5pZ62fvZ6nVZmo0QyMmdT9+lQ
         GWRSKFaLKFEY57L+kXj7bL51HhWUR1903F8cXw6rb7ZA24JE8sdqfvEjzwWS6mb0H/V/
         Nto3sgaVwrK8IcFhQBh4BgiKlTkKXZtP3s+vzR6PgmL9Ksg+M7ywRE045D/Ka8PVS129
         fUoafZM8l7iC5FUtvi/AD7VtPbsFgYJ5CiIe1z8s0vMTCye9GSJNz/jQ9Yog3Wuuq4/H
         9LDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aXuV5waTBJVUFOkZS6TgcRrfqw+1svqg3olyRkz6IyI=;
        fh=QpcPF4zJ3Ybsa3xhMB2kf4Zm3eBpuyVjGToOlKz+6EY=;
        b=MkjxZpOTszEeL0J3KXL3s/eTF4lL1P51wSZ02T2QX64qPxL/061wzBExaLMwg+R1wU
         NW0kbq7zgdzd4Wi1soWU/5PASXzYg4i+PlRCyegJC2Q6a+hzRlmuLkamyHSg10oE40Vv
         B0NLXyrBzaHFonrH/VgaUIiDy0R2IU4zBqyEnGltfp4uL14MUKE5MSxAyRS1Qp5099El
         ZvjOj/FvI6ueZVvEp9tZ2GM3xnhxs6chfamLYf3FU2RhRhasNLJCpPboHnIZIAsIuT7m
         sIDHuAKE/dXfeDV3glB/vbzNZjCEmGQdtPzaQpgPcrWnOwvWOCJes5Envyab5Ocfy2JP
         r1qw==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798019920; x=1798624720; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aXuV5waTBJVUFOkZS6TgcRrfqw+1svqg3olyRkz6IyI=;
        b=slqC60wGVO/iW8U8kE7ED5+oscuYl2/PUTg/tz8ezkqDLCQ66wqPnqNKXXou3v6XeZ
         MVG7xtjpYZ4ffbL0HMzd9DVdXsqLQO/ghvhtEZkp1s0Mvo2yCeOlTONRFHjGFruZY8B9
         jURYzo09R61TuLpp4v23QYItdN72ZVMvwli/cHnMljTxDVYIYfetd5/WvHV8FpogMCD3
         YssKKOE9JvYW59pZbMmW8b5YUdW/aRotp6obsA3aliHATblSOJwNhi9BNEtMkmpdkmjB
         Xh9Nw/L0HoShEzSoY3OK82PI4vY9hP+bO7KFcV40NUlPF+JRtWg9OSewUtA03nERc5SF
         V6gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798019920; x=1798624720;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aXuV5waTBJVUFOkZS6TgcRrfqw+1svqg3olyRkz6IyI=;
        b=cU53HpJmlu6b0CD6g/Hv3Z6KXd+d6WCa5hhzTfRKThCvqWO+G4J+bW0UpL2hDD642F
         Sln5PBfMpUo2ufcBb6so9V4ricqrC+A3l8tWNpOsnuQYjL/Jpk9w+4lzjBluc3YIhRez
         mHpnRdGhFHKjlFmlpjNKnkzAy+ZhYUjshOW8B2LYjsBsP4fDyf7XiU5GDJOMl7q1jRtK
         Rt2dH2h0q/tn1MaqBQT0MsSoDd9V2+gPQ7vEaQL8pQjCqzobdXO7k8nHlT7duRs6hxeP
         ep4I6lrtGMXx4bTqVunbyv1PT8Uq0aXaiQEfVE2D6BpeS3cWfAsW27Dv8SROReEajeeN
         VdiA==
X-Forwarded-Encrypted: i=1; AL+hErFv6zrJFkQK/x0dw6Gwwop9N6D0qgC/s8uT0iU79JlowNc8ZKttKMfv8UOJF4H8ie4m+vwJEycTQ8Q=@lists.xenproject.org
X-Gm-Message-State: AB4q+uHRx+CdYDHmlnWkQhJDt/7qv2v+VR4En4ycmkvWE+kLsysW1HQg
	jA4+B1tRYOiuSXcwVXRZQLSEEtqOenOGg6spxf8SX9V7i6o98oCQkgfIdqdApxLgzpxC0SS57Du
	WSprUp/TFtzsRubmhA0IiZtUKssOu+tAazVt3RVo=
X-Gm-Gg: AZFdTZc7NJy2Mu/iaPNYYr9QChsDJkaVjNAMBSwo6cf0ov10eH3rfU7QDCnQgU4t/Ym
	XI4vkWb5SROoK8zPRIumc1d3Looi3G4jPCnpR+Yhs+7e8HS8kOj8sIe/NQxPkIRnTttFLMV/jG6
	86upUYCNSd632hAy/4UHWyBoM0iERn4Q+sPvIs32gNwsDd/G8YTtcDtp24a1tY2Ww9v22FqgYjq
	3r5+hZuX+CvPgIc8fw410AMrmosSH9aulb1xzQKGN9CsjptlbCZHgsdunGCH4BIFw9DENTnmNqz
	ORkzHA7H3Uqj5ZOYo0OoaPTBVb5SXKnjiD2++2etgprf2JDKjBVgK6290WZggKqORMmNdODEQVG
	OcxD90OC9s92FganHDvhmgMo7uIYcWrTbYlA5aJykdcpffOse0meoSe9Ym+iBBMp3TbjIXl3OBt
	VrVardcx65YBkSHDezHaw=
X-Received: by 2002:ac2:5696:0:b0:5c3:98d3:242c with SMTP id
 2adb3069b0e04-5c5a33d280fmr1772190e87.0.1798019920309; Wed, 23 Dec 2026
 01:58:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261223093626.455459-1-mykola_kvach@epam.com> <b9b0e899-c580-4bca-8a39-17e1d1c7388f@aol.com>
In-Reply-To: <b9b0e899-c580-4bca-8a39-17e1d1c7388f@aol.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Wed, 23 Dec 2026 11:58:29 +0200
X-Gm-Features: Aa3M54qzd-MF34y7AKK_i2DHJZ4Ez2Mm4o89smK-mEgcRUgdfOei0fJHhBfkdEE
Message-ID: <CAGeoDV8k2VMZEO=zWHeZW7Ae0g5PEiTmVYwTbR5HNnDsvvMkXg@mail.gmail.com>
Subject: Re: [PATCH] xen/arm: Run self-tests only at boot
To: Jan Beulich <jbeulich@aol.com>
Cc: Mykola Kvach <Mykola_Kvach@epam.com>, Stefano Stabellini <sstabellini@kernel.org>, 
	Julien Grall <julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, 
	"michal.orzel | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
	"ayan.kumar.halder | Guest" <ayan.kumar.halder@amd.com>, 
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-16d1c6/1798019921-FDE0E77B-DAFB075A/0/0
X-purgate-type: clean
X-purgate-size: 1277
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jan,

Thank you for the review.

On Wed, Dec 23, 2026 at 11:48=E2=80=AFAM Jan Beulich <jbeulich@aol.com> wro=
te:
>
> On 23.12.2026 10:36, Mykola Kvach wrote:
> > Xen calls start_secondary() at boot and when CPU hotplug brings a CPU
> > back online. Xen also takes secondary CPUs offline during suspend and
> > calls start_secondary() again to bring them back on resume.
> >
> > With CONFIG_BOOT_SELFTEST=3Dy, start_secondary() always calls
> > do_init_boottests(). Xen frees the test table in .init.data and the
> > test code in .init.text after boot.
>
> If this is to remain like this, i.e. if ...
>
> > --- a/xen/arch/arm/smpboot.c
> > +++ b/xen/arch/arm/smpboot.c
> > @@ -477,7 +477,9 @@ void asmlinkage noreturn start_secondary(void)
> >
> >      printk(XENLOG_DEBUG "CPU %u booted.\n", smp_processor_id());
> >
> > -    do_init_boottests();
> > +    /* Xen frees the self-tests and their table after boot. */
> > +    if ( system_state < SYS_STATE_active )
> > +        do_init_boottests();
> ... this is the change to make, why would do_init_boottests() not also
> move to .init.text?

Yes, that makes sense. I'll mark it as __init in v2 unless we decide
to run these tests on CPU hotplug or resume as well.

Best regards,
Mykola

