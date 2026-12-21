Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B4A606A335
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R5NmADKt
Received: from list by lists.xenproject.org with outflank-mailman.1543729.1719006 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfZ8u-0007w8-2b; Mon, 21 Dec 2026 08:53:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543729.1719006; Mon, 21 Dec 2026 08:53:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfZ8t-0007w1-Uc; Mon, 21 Dec 2026 08:53:15 +0000
Received: by outflank-mailman (input) for mailman id 1543729;
 Mon, 21 Dec 2026 08:53:14 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xfZ8s-0007vv-GU
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 08:53:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfZ8q-00846A-Ba
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 09:53:12 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b28e8f4-e002-0a2a0a5209dd-0a2a4508d6dc-18
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 09:53:12 +0100
Received: from [209.85.167.44] (helo=mail-lf1-f44.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b28e8f7-f659-0a2a45080019-d155a72cacfd-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 09:53:11 +0100
Received: by mail-lf1-f44.google.com with SMTP id
 2adb3069b0e04-5c3a13bd8d7so2686097e87.0
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 00:53:11 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797843191; cv=none;
        d=google.com; s=arc-20260327;
        b=N3JTX7/dDQmQ4xcbHU1m/oDXNBDEI1lrcfhdiHVuHstmkNMSEgIoDiv4WsVYsNxqcH
         A05tA45GWTyy3AE/MwxWrlVKcVr6eSI73fjoz2y2Of4LfXlG6QqXDHmoVIaXIo6On49/
         RxaLp2itaaFhmD8U8bwiqnNWZNBJgwKhVLo10DfiJy2DlWsgAMz4GwkExbR0cIqc+eCe
         uEp8UrxUrg9lVtiYIwkvb0L5knfhgm0L3U0yGKgvObFVK0+CPfY7fQsJ3+UR0OSmojOI
         23E/U+RcnR0CjfljiMEs/StSTPiKNKJvgCyJEgDk8RdkEht2dPhPmHIzX6kLGmHlRVSY
         cHgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mLBl6U62r5s0pndRioOQVLQiwoRo3ujiC1y97JZFsL8=;
        fh=R2Am4JFlkX3doTx5Nf+2thBImhNcTHniKYiyQQwo32I=;
        b=L/9Kg/4Xh5NKGGLoKXYXVJw3EAU1barkbPbMoiQkGfv+T8F0C8crff3sXzm7NN7ign
         KzH+VxnPKhV3W6DKRiM7Zi596cuEzS/zWe/r5mJbmR6ML6igxkPs8LkdFD6UKw/2FET6
         xFCGPTup6icpMWAxQ4YIkavxPQIMp7mp8e1nyeR59BZBSRVSs53pLLUVEcTVr/bF7YN1
         MaaFdmzSGWurdpsn2qH3MtXIAAmKwNYeVRetft8OfmuITyAky05UZQywZcdxNczkIaYX
         L9B9dwB/viDOPKWeCcZeRbsL8N7IEUI36+MWI0xlH5b7cIcZCiuYFH8DmGxn/YTi11CH
         HWmg==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797843191; x=1798447991; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mLBl6U62r5s0pndRioOQVLQiwoRo3ujiC1y97JZFsL8=;
        b=R5NmADKtrkcu5jW86PJZo77H3aDQ/FQwsRTROmXel6FbQkx8Qbsvw9quv7zdU75JrC
         o7Bd/uiW4rLT1lekThMz25MoLT+IKPKkW+UWxHGhbR+bwSPXI7lB/GPl6j8lat3p0fCD
         Pwcm2pJYhZyo9XZ9k8CpLuk1eLukgWkEYyppXh/aylgrEtUsSqU4sE3QJPRXEsBbwdIl
         BXQgZCT9tz8v8/3eDeLjO+CrhTnfpnnns1OpLJp8U/HkHKpJ6/yVVybGQBh/UDo+Hg1v
         SiBdnHV7NpnnWP80PQJVd/AE+UepuKuezl+572t4ZNHaBsiaAlKHJS90tIScYhNgLwXH
         YUzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843191; x=1798447991;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mLBl6U62r5s0pndRioOQVLQiwoRo3ujiC1y97JZFsL8=;
        b=jpLq2NoslmUo0CW8Ceg6KSKR65S9V7tNckxbSwKK556k0eLXX1HSBNsheOEqSJvk1C
         nhlRDkjwPpWf9sBXDQjBVPKs4IiU4gc2wvPxT8tt7l4uDMSnN10u7gUs5qMNQqzmDpXC
         XYeFaKWUIp4kqj0JW7JKYmSQfTmUH+6X1OsJqUy1e+PwGQr+s+wMMoHpdIAj8Cztvcv9
         IcxVnUpQ1EPMzplDuf2WzPTle1MyQcVOImYfn1cp8295dC1fJdJFYKAywbubnNjv2rTI
         cKPPgfZAiAAvFAJZUTDmZwqF9OqAPHskf/sZS7g1NOfksofdDVPpIWORH7EgjrgvLw7U
         y9JQ==
X-Forwarded-Encrypted: i=1; AL+hErHPWdURMJyd4z5wOa/zDr/qhVzkDzHJsbreOcUkO1UbhAz097fITCY0z7XZG++InqoP7V9JMFCl46M=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFIAqENvKCG7FcyZ5AZWRKyY88TJ4o6Q/V190EQx9RUbawgaHy0
	rPlv5Uw+ixwSAzfZm2vjaqaIH2YslQdfmZCcD5JEisYntPkCE7RKWJ9r2fcT8fyTD0wg4nr5ADe
	az7SczadBWtHJ7xheUwDSmq/FHBaPPLk=
X-Gm-Gg: AZFdTZcMCWHLSg4oV2FBHlyzLGEYTefDuZlNKsF9+hFMaEodcaYknklR4lD1jHW8NB1
	BX1HpJ1oSESe7w5lxkTT1BKWgFGsSm1HZQ0r6QRM5YXTeM/1ekFQ2khs0MCStK0vU8FrUKegYNt
	gmjAGtUKYtDcMmIIgCeJzwEn/5B/Z4aBMi82QB8cxMZZUP7srY241E/tFwrUQRh95BOyiEX2yCA
	K/klPy8vhhJKKOm9pQTy0pI7mdiTZJxNCvV0w9iyuMQofoiw7xy77SsYwpejnEbIkoxgISHC3Vu
	bzUjTK8y+yjARFscLNsBOblbR0HFe9HZhQ5l4Xt1VrQS4eWHk7xctjt+0uCwLDMBFkQAXqiKDTE
	wO8pOfxDjwOUW1ThAqpFyo4QhS5mvI1hEpVEWzMj+fH8rYV0Cna6Hxi0MK5axmORWzhw10utR34
	IhptjxPkBMO27Ho7dWguk=
X-Received: by 2002:a05:6512:3e29:b0:5bf:d000:bca3 with SMTP id
 2adb3069b0e04-5c580a535a9mr1356082e87.49.1797843191025; Mon, 21 Dec 2026
 00:53:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210191952.382937-1-mykola_kvach@epam.com>
 <532e0f2e-b3d6-4525-b08f-bb8e144c9f95@xen.org> <CAGeoDV-h0d5jLmb=ARyQJyrUn70m=kOjqfhiYV=6mfDoM-169Q@mail.gmail.com>
 <1d7677bd-7261-4090-bf55-02f4b054d936@xen.org>
In-Reply-To: <1d7677bd-7261-4090-bf55-02f4b054d936@xen.org>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Mon, 21 Dec 2026 10:52:59 +0200
X-Gm-Features: Aa3M54rSb1PHfT8asDJR5J2Q5hv2-4cX2UNiAcrubGZBJ9v8NOA85dw14tA-bWM
Message-ID: <CAGeoDV_-8LCV2m96Rb5v7xo-d+bFxKv++yRsXJ09CqBtnim=Yw@mail.gmail.com>
Subject: Re: [PATCH] xen/arm: vITS: process queued commands when enabling the ITS
To: Julien Grall <julien@xen.org>
Cc: Mykola Kvach <Mykola_Kvach@epam.com>, 
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
	Stefano Stabellini <sstabellini@kernel.org>, Bertrand Marquis <bertrand.marquis@arm.com>, 
	"michal.orzel | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-c1860d/1797843191-D554C87B-944A4572/0/0
X-purgate-type: clean
X-purgate-size: 1236
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julien,

On Tue, Dec 15, 2026 at 6:22=E2=80=AFAM Julien Grall <julien@xen.org> wrote=
:
>
> We could even get rid of the call from a write to CWRITER as the one in
> CREADR should be enough.

Thanks for copying me on the vSMMU discussion [1].

I see your point about the difference in how Linux and Xen can
reschedule a vCPU.

With a valid mapping and an enabled LPI, a guest can submit an INT
command, update GITS_CWRITER, and wait for the interrupt without
reading GITS_CREADR. If we only processed commands on GITS_CREADR
reads, Xen would never execute that INT.

So I'd keep the GITS_CWRITER path and also process pending commands
when GITS_CTLR.Enabled changes from 0 to 1. This covers commands
queued while the ITS was disabled, even if the guest does not write
GITS_CWRITER again or read GITS_CREADR. It also keeps GITS_CREADR
reads lockless.

The existing GITS_CWRITER path already processes the entire command
queue synchronously, so the preemption concern applies to both paths.

Would you be OK with taking v1 as posted and addressing preemption
for both paths in a separate change?

[1] https://lists.xenproject.org/archives/html/xen-devel/2026-12/msg01512.h=
tml

Best regards,
Mykola

