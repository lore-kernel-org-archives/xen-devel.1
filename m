Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B951606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 04:53:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w7ykWCul
Received: from list by lists.xenproject.org with outflank-mailman.1529377.1712250 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcy42-0007F8-PO; Mon, 14 Dec 2026 04:53:30 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529377.1712250; Mon, 14 Dec 2026 04:53:30 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcy42-0007Ez-Ly; Mon, 14 Dec 2026 04:53:30 +0000
Received: by outflank-mailman (input) for mailman id 1529377;
 Mon, 14 Dec 2026 04:53:29 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xcy41-0007Eq-6w
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 04:53:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcy40-00BAuV-97
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 05:53:28 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b1f7626-e002-0a2a0a5209dd-0a2a4509a61a-28
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 05:53:28 +0100
Received: from [209.85.167.53] (helo=mail-lf1-f53.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b1f7647-be1a-0a2a45090019-d155a735b132-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 05:53:28 +0100
Received: by mail-lf1-f53.google.com with SMTP id
 2adb3069b0e04-5c3a79f3793so2199042e87.3
 for <xen-devel@lists.xenproject.org>; Sun, 13 Dec 2026 20:53:28 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797224007; cv=none;
        d=google.com; s=arc-20260327;
        b=m7aEHfKCOy43GUjGuc6WxFIHxGKa1P2B3a62V/iwG57VTbDMSzpaOYIi1qJ9VCEFZX
         5yz7Z87GRosOj/vaSAgmknrmnmb/PlOeGV8UAgyLdSFB7/uPhlByXlvW/k1jZEEu/Wws
         4Itg0XwmmOhuQV5nsSft3yjrsNrL8rtGWQXi+glXpcMG3vJTF7gHgxlHAt75EqsI1t0U
         rallFLbfvWSNj1uXkuPy9qMQT11jPu0jw0XJtoCdZP8JcFVz2PbwrSehClNlzXNQ5gCK
         j0V4ORfWN+o9qh0/Ddmf+qv7YsVQDlA0vJf7zm4P2rrPOM4iFyjvJPMwlt3NUR+pqtU4
         BguA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GBdzVfBMrucqhorteuNroF89LB4CXF4QFYg/Xu5P6kw=;
        fh=2FHUq6NLrfX1jBGLOz+WlHVgjNBOIy9sUl12Ea4Mky8=;
        b=kaAS0p0Hb0Q9hKW/WvRRCSkDKgD8euxEjot6uUNWf+0caWne7p4oJiL5DEWMLfFnPI
         +Glu6SaRJBHFCebn5qay6CCEU8rb3JvUgj3/YRhfGE/rRdflE2/snIfmS2DfH7TVoAwY
         vt51+B1H5vd/HV29lLddbjOplGBIbfW3b7c2xcm4cUAVdurhMb6lWaR6vMZWuzI+YxB3
         0/uycHsHiRoYAdGqVDyGzUncld0iZ0uF86KkaUG8VgPhKcC8er64FLaspTaoxy2kWMsv
         ZSMxFypQr6JRkH0zDj+8YM4wZ8LuFbu/bpZc5RGdaO3oXtSMNsy97l8Yd734A0oqbmMR
         DI6g==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797224007; x=1797828807; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GBdzVfBMrucqhorteuNroF89LB4CXF4QFYg/Xu5P6kw=;
        b=w7ykWCulIY/6L6lB4NJzzMm8myEgokNCPzRLU6hM0DQLAqT7Maw/bl4jnQV6YqsYqU
         1M0IxA5bmHBPEL6RZNkSq3/jGekKWyktm32LM4Dnm0QBqERNvLUMOUv2LmmDDk2qGjwX
         hen39pFXi37aLgzzj0lN/He6N5HezJGhc+CdO06VPMkHgTDhiNVtB3K+CW1U+QMHb0zV
         aHqRbCPk2e/NH9ASPfwUrUS0gysx3IfrhpW+lEEpMTKMD1ZL3K8vo3q469j4FvvQ+fHI
         Z50zPA3sSEmdJgfcyrUOilU5rSHbH1Ak5US/+KWU6/uu0iyOd3GI31n/ARRaJu2Sp7oF
         BD3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797224007; x=1797828807;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GBdzVfBMrucqhorteuNroF89LB4CXF4QFYg/Xu5P6kw=;
        b=akZEkJlbPDVZrZwaCWqopDvYdoiThDJG4wgjqP1IPoDUIlADap/8TEgeSNytICytSf
         Pn8WqxqxYZAEecM/Jm75U9QkUssYKA1FdVkvlzTfKVoLMnSypk9LuAd81mbv9B/fqxiz
         Em97+bz+ZH8Z8IIG7GWE4ea08z3Qe0RUm8A4YKbzI/SvneaSbhsAG63ZCS9wV52z9ALP
         d8yy8SxG0J1pcz8lCLIXHOQyXVEAKFRpz+PrDN9yvKRS24PsVvUcxATiRrvfJ0ZfFk87
         rcgfz7vQWjD0tucKXSRiCO60Ek4etjIZ3ZxLZkVk4bRdAZDGISvB3SBJm2cFcd9s1CeP
         bGdA==
X-Gm-Message-State: AB4q+uF+RfJ3legheV3N59b8T6u5biwfF6Se0hi9RTZ/8nqoqDqFYpaa
	kOkdfCG02AgpnNT6b5R5LfsUSFxBD1EVs5/e1gAnm71jcURUlmfRiRQnlag3ZRdODGaqbdzveoW
	S2o8dZRQOV8grllkHtgQlFdvLCC7bowM=
X-Gm-Gg: AZFdTZfb18QWbRhxtB5EXONJVSr3hR1sGhvgIWigIRldVXPaIxlDXEOVOwF38NvFlU5
	kvKrj0sKD32dDhQmL292u/ypGtCYzGWE/ykTBIVgB88+WKM0dKecYzimiSiEFz58vr9cWAkoeUz
	9AvJXUBTFaHJHHxIOE9WCz+h/+lNfLTneO5W5l3lu6S9jgkhmViPam9VvjHPhPQ5cRP0oxHsdH+
	0jm7L4e7MWGJakfAUyAz7AEbe8fJ3TxDmb7oEZi8nkSiLSkCDSHu/Mofn9GwvQzpCzCPpbDwBme
	A00p++S6XQaBO3+bRpmmEFys5ovBsR7i1nPYBI7OKMwq++0Tr4cHy9YxoeiQ9RCqFmyOAuKCNxW
	hWwJHLXfmNUQyNUh8ZYb8Xxc905f4lR0Pn8tvTKg=
X-Received: by 2002:a05:6512:6c4:b0:5c3:a9a7:e00 with SMTP id
 2adb3069b0e04-5c516081015mr1206198e87.22.1797224007382; Sun, 13 Dec 2026
 20:53:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1793726692.git.milan_djokic@epam.com> <a6d7f93fc74bed5c2b0a6057b88542660fd30128.1793726692.git.milan_djokic@epam.com>
In-Reply-To: <a6d7f93fc74bed5c2b0a6057b88542660fd30128.1793726692.git.milan_djokic@epam.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Mon, 14 Dec 2026 06:53:00 +0200
X-Gm-Features: Aa3M54q2SoRqJzotqKW-Tf_rbcGMRMeDgLbK7HmrqD2NAYoy08JmiJBFgqoJxn4
Message-ID: <CAGeoDV9O1PaHKFn94EK_mfm5RfMydQW08LMN2spO5xSoiuaZ4A@mail.gmail.com>
Subject: Re: [PATCH v5 05/22] xen/arm: vsmmuv3: Add dummy support for virtual
 SMMUv3 for guests
To: Milan Djokic <milan_djokic@epam.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, Rahul Singh <rahul.singh@arm.com>, 
	Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
	Bertrand Marquis <bertrand.marquis@arm.com>, Michal Orzel <michal.orzel@amd.com>, 
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, Jan Beulich <jbeulich@suse.com>, 
	=?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-bad1c0/1797224008-3AAD8034-361BAF6F/0/0
X-purgate-type: clean
X-purgate-size: 1069
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 3, 2026 at 7:47=E2=80=AFPM Milan Djokic <milan_djokic@epam.com>=
 wrote:
>
> From: Rahul Singh <rahul.singh@arm.com>
>
> domain_viommu_init() will be called during domain creation and will add
> the dummy trap handler for virtual IOMMUs for guests.
>
> A host IOMMU list will be created when host IOMMU devices are probed
> and this list will be used to create the IOMMU device tree node for
> dom0. For dom0, 1-1 mapping will be established between vIOMMU in dom0
> and physical IOMMU.
>
> For domUs, the 1-N mapping will be established between domU and physical
> IOMMUs. A new area has been reserved in the arm guest physical map at
> which the emulated vIOMMU node is created in the device tree.
>
> Also set the vIOMMU type to vSMMUv3 to enable vIOMMU framework to call
> vSMMUv3 domain creation/destroy functions.
>
> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
> Signed-off-by: Milan Djokic <milan_djokic@epam.com>

With Stefano's fixes applied:

Acked-by: Mykola Kvach <mykola_kvach@epam.com>

Best regards,
Mykola

