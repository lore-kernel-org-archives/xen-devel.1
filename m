Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DCD9606A32F
	for <xen-devel@archiver.kernel.org>; Sat, 19 Dec 2026 23:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e6unqJTO
Received: from list by lists.xenproject.org with outflank-mailman.1542469.1718717 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xf3WX-0007GS-QT; Sat, 19 Dec 2026 23:07:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1542469.1718717; Sat, 19 Dec 2026 23:07:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xf3WX-0007GL-NB; Sat, 19 Dec 2026 23:07:33 +0000
Received: by outflank-mailman (input) for mailman id 1542469;
 Sat, 19 Dec 2026 23:07:32 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gabi.qs.mail@gmail.com>) id 1xf3WW-0007GB-4T
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 23:07:32 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xf3WV-00Djjn-BG
 for xen-devel@lists.xenproject.org; Sun, 20 Dec 2026 00:07:31 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b270e2d-bab6-0a2a0a5309dd-0a2a450291c4-4
 for <xen-devel@lists.xenproject.org>; Sun, 20 Dec 2026 00:07:31 +0100
Received: from [209.85.128.52] (helo=mail-wm1-f52.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b270e33-4900-0a2a45020019-d1558034c45e-3
 for <xen-devel@lists.xenproject.org>; Sun, 20 Dec 2026 00:07:31 +0100
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bd92ae9808so23872535e9.0
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 15:07:31 -0800 (PST)
Received: from localhost ([139.47.60.222]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee0f45fa5sm6458825f8f.12.2026.12.19.15.07.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 19 Dec 2026 15:07:30 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="In-Reply-To:References:From:Subject:Cc:To:Message-Id:Date:Content-Type:Content-Transfer-Encoding:Mime-Version"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797721651; x=1798326451; darn=lists.xenproject.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Jok4h4/hi0VQGWr5wP7c7IBf+klC27iv7Q8hmypcCjw=;
        b=e6unqJTOp5Gt/Tg3O0FYUFfqwp1auyzIjHGD+wmetpf2+Vl+pYYG9pn/xEXFhaI8CR
         KwvYXTRIc3O/qw8Bes1d0C7fe6qQ2qAMO1TYNW3JBwyVZVxpbKlRQ6ijhZYoLrnZWlnL
         eeTQ6U2FxssTTphylj1gDkpEtPILE5RsCITpWs9lBzvRFzT2DiHgICszkP9BcKR+pFGR
         0HGAvxfFL0sCX6v/rZhwpszB56frYBXiTicoEknEZUjnl8Elpi5IDAzTGDRRNtQSyFsg
         c1U/ssDza+14x5leTzU0rl7lvhhhQkBHbO5U51JqN6B2M1fNlF2+Qjb9xH3fwrZSJMXj
         7Ssg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797721651; x=1798326451;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jok4h4/hi0VQGWr5wP7c7IBf+klC27iv7Q8hmypcCjw=;
        b=KSuaMxk1WebSjzwLCzbWJea9Mgx7YS5iGYAhN4hFyF4WttyuMtu7F6uNVt6QRdd5H1
         BSr3od7Ugj9xMObpMG9u8Qr+iuy1vIKcq2jIgXQT4xnx5hHsNclNJVLPzmc9z6J23YTu
         KKsVMLd7A7S1974XC3C8mpMvgXZzwGSul2G8jvJHw1/BpIagfhKkcpdCSN0eUUku+5xZ
         V/M7I2pPx/iys7JR3qY8U9fjkG+JW3XK8UAh/CKFLYy3XsiZCBibmHW1bfE4JBYl3QH1
         3deD4E6QfwbjuEopBP6vgzY87bX8kXO3jkGHKf3JZIbOAP5RttS+cNovyOrr/gzWynyI
         Bs2g==
X-Forwarded-Encrypted: i=1; AL+hErFBaPkIboSIEQeyPI9Z8wQ6mxoVLiORDdVuQ6kaes++UaRg7wM0pyu7G8neqZFqO2XyTERYZSvl+qk=@lists.xenproject.org
X-Gm-Message-State: AB4q+uHmsMwKHXLLU8X5pO3ST37zYR5jqvK1jHnZlCue+ufbrkesrlcg
	Kj2voz5NwEOntc3lD8/EMZ4q4Z+A4XZ+h8rjbCpKEjtvI5fJgYVcBbWH
X-Gm-Gg: AZFdTZcO1UqpSFY8/rmRTsiw3H1L2XcoBaDvScu490d+ZuTL/+xllUqtAH8nRA6dtYB
	PFlWPCAvu9G6K69pqbAQXPCfupAU/ip5LUZeBLyrcYjzMOcrhzyENOEPZqH5JkoByjNcCKOO5r7
	pHm6QBX8NJzC4BjakBEtN/6r57/5evumm8ETuiNbau2yaOdItHP230NewwACRHVqLt0MxihuGCb
	Zfj1lAZVlgBq9fgVVJy5PGDe6mYw/IhUb5WzhW19LFL8hUTKoQOvWrBiS+6HEo5dw1NtroScQMk
	S1n7re8U9L6U14eeYpK1nCoBz5L32BfMl/tcl31VfVCWimE5vWlCEEK1gKbydPur0XAeox4lJHv
	nTSyO6a8ctjax4p8Rzk26qjJzTH6clsY5k8/IH35MY4mK8UItC4DckhV54KB/kfNhrM7nzdmTPk
	VBOdYQCIwKjY8qZnUpSrmJwEut4++kHlCom3DJYdj6P9kHO3MMrKeRaALxXAfcDxphfZPeXreJo
	muLGmK9RSWfJIBkPsMemuFXOIuL8Utp7mwSLj6/1TvvAnDmusr4PoMPwqr9bqd7r4tGQMF4+wiO
	hYjNcBSiMhwdL0FVWEnlmUy7K/ivcozQA9kmR5cSAP6KxtJAwg==
X-Received: by 2002:a05:600c:8a18:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bdb27346aamr35801305e9.1.1797721650651;
        Sat, 19 Dec 2026 15:07:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 20 Dec 2026 00:07:28 +0100
Message-Id: <DNP350AUKAHU.9LDAPM6YRNRR@gmail.com>
To: "Julien Grall" <julien@xen.org>, =?utf-8?q?Gabriel_Quint=C3=A1ns_Souto?=
 <gabi.qs.mail@gmail.com>, <xen-devel@lists.xenproject.org>
Cc: "Luca Fancellu" <luca.fancellu@arm.com>, "Stefano Stabellini"
 <sstabellini@kernel.org>, "Bertrand Marquis" <bertrand.marquis@arm.com>,
 "Michal Orzel" <michal.orzel@amd.com>, "Volodymyr Babchuk"
 <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v3 2/2] xen/arm: p2m: split level 1 foreign superpages
 for preemption
From: =?utf-8?q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>
X-Mailer: aerc 0.22.1
References: <20261219141625.29763-1-gabi.qs.mail@gmail.com>
 <20261219141625.29763-3-gabi.qs.mail@gmail.com>
 <38a5c85c-acbb-4ad6-997b-ebff3db091ff@xen.org>
In-Reply-To: <38a5c85c-acbb-4ad6-997b-ebff3db091ff@xen.org>
X-purgate-ID: tlsNG-720697/1797721651-32B976C6-67426436/0/0
X-purgate-type: clean
X-purgate-size: 3906
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat Dec 19, 2026 at 10:08 PM CET, Julien Grall wrote:
> Hi Gabriel,
>
> On 19/12/2026 14:16, Gabriel Quint=C3=A1ns Souto wrote:
>> Static shared memory can create 1GB foreign mappings, as
>> p2m_set_entry() picks the mapping size based only on alignment.
>> p2m_put_page() doesn't have a put for level 1, so the references of
>> such a mapping are never dropped, the pages are never freed and
>> destroying the owner never completes.
>>=20
>> Putting the references of a 1GB block at once would take too long
>> without being able to preempt, since relinquish_p2m_mapping() can only
>> be preempted between entries. By changing the order to 2MB,
>> __p2m_set_entry() can split the superpage and therefore put 2MB
>> blocks, allowing the preemption check in relinquish_p2m_mapping() to
>> work properly. For that, the check also needs ">=3D" instead of ">".
>
> I saw Stefano point about keeping the TODO in p2m_put_page(). But I have=
=20
> to admit, I don't understand why we don't need to handle the case where=
=20
> the mapping are dropped at runtime. Wouldn't this result to the same=20
> issue you describe in this commit message?
>

It would, but it's a different path from the one fixed here. I agreed
to keep the TODO because I was planning to work on the other paths in
follow-up series, so that it could eventually be removed.

> I think we should refuse removing
>
>>=20
>> The split needs a page from the P2M pool, which may be exhausted when
>> the domain is destroyed. Reserve that page when the 1GB foreign mapping
>> is created, and give it back to the pool right before the split.
>
> I am also still not convinced that 1GiB static shared memory is useful.
> But if there is a desire from the other maintainers to keep it, then I=20
> am not keen with this approach.
>

I gave my opinion on this a few weeks ago, but I understand your point.
I'm realising it's more complex to fix than it seemed at first, and it
needs a lot of rework, so in principle I'd go for dropping the 1GB
foreign mappings, as you originally suggested, unless someone sees a
reason to keep them.

> AFAIK, you are able to destroy a dom0less domain but you can't reboot it=
=20
> (xl doesn't allow you to create static mappings). Are you planning to=20
> handle reboot? Even if we were going to support reboot, I am not sure=20
> how many people would use it. So to me , it feels like a waste of memory.
>
> Have you considered a version where you don't need to allocate memory?
> For instance, if we don't plan to handle runtime removal, we could store=
=20
> the information about the 1GiB region we want to drop reference=20
> relinquish (right next to lowest_mapped_gfn) and how far we went through =
it.
>

I considered it, but this was the simplest option I saw at first. Also,
the reserved page comes from the domain's own P2M pool, it's not
additional memory.

>> The hardware domain has no P2M pool, its P2M pages come from the heap,
>> so it doesn't reserve the page.
>
> Regardless what I wrote above, I think the key point is the hardware=20
> domain never reboot today. So you don't need to reserve extra memory.=20
> Otherwise, you would have a similar problem as relinquish could fail.
>
> [...]
>
>>               /*
>>                * For valid mapping, the start will always be aligned as
>>                * entry will be removed whilst relinquishing.
>>                */
>>               rc =3D __p2m_set_entry(p2m, start, order, INVALID_MFN,
>>                                    p2m_invalid, p2m_access_rwx);
>> +
>
> Spurious change?
>
>>               if ( unlikely(rc) )
>>               {
>>                   printk(XENLOG_G_ERR "Unable to remove mapping gfn=3D%#=
"PRI_gfn" order=3D%u from the p2m of domain %d\n", gfn_x(start), order, d->=
domain_id);
>
> Cheers,

Best regards,
Gabriel

