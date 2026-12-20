Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8344E606A333
	for <xen-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:33:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k2mMOe+D
Received: from list by lists.xenproject.org with outflank-mailman.1543060.1718735 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfH1t-0004Uz-Ry; Sun, 20 Dec 2026 13:32:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543060.1718735; Sun, 20 Dec 2026 13:32:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfH1t-0004Ur-OP; Sun, 20 Dec 2026 13:32:49 +0000
Received: by outflank-mailman (input) for mailman id 1543060;
 Sun, 20 Dec 2026 13:32:48 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gabi.qs.mail@gmail.com>) id 1xfH1s-0004Ul-DD
 for xen-devel@lists.xenproject.org; Sun, 20 Dec 2026 13:32:48 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfH1r-002Uzc-MC
 for xen-devel@lists.xenproject.org; Sun, 20 Dec 2026 14:32:47 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b27d8c1-8faa-0a2a0a5109dd-0a2a4503e50c-34
 for <xen-devel@lists.xenproject.org>; Sun, 20 Dec 2026 14:32:47 +0100
Received: from [209.85.221.54] (helo=mail-wr1-f54.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b27d8ff-fae8-0a2a45030019-d155dd36b0d8-3
 for <xen-devel@lists.xenproject.org>; Sun, 20 Dec 2026 14:32:47 +0100
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso1664151f8f.2
 for <xen-devel@lists.xenproject.org>; Sun, 20 Dec 2026 05:32:47 -0800 (PST)
Received: from localhost ([139.47.60.222]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1419f78sm10584180f8f.31.2026.12.20.05.32.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 20 Dec 2026 05:32:46 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="In-Reply-To:References:Cc:To:From:Subject:Message-Id:Date:Content-Type:Content-Transfer-Encoding:Mime-Version"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797773567; x=1798378367; darn=lists.xenproject.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LE4Px/m5q20cIrArJPVZnKAIUHkHdsZzWfLWBj8+j28=;
        b=k2mMOe+DjzyCWuLncEXu3VBCIlmUqunxNyxzc/GI6Br7Hx7V+2Cgo1f/lDsxXKPzjF
         58gVUyhpFLrZCGFagWX/dUlkC/cNh04oo0GBTSRZozih+G0YA14qhg3rcTq07t7Mdz92
         cjmXiVNmBT6Iijjh/agfCDop3GY0mFzGre5CBmCMhURG21j7OLNTDIQr0LzLiqr9eMBV
         E/7K37hIprkEtu0/1l+cSRXwSMgc1VMvepxNTiY0K5RVYZOVOF7sdIPbSV1uvVNLpvOu
         jNZS/LZNCqJs/gwUBwAunDZE6/NZGuIN5DjCCxS/OcvBH8czRgjb4PdJpfpejUDYgu8K
         ZSng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773567; x=1798378367;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LE4Px/m5q20cIrArJPVZnKAIUHkHdsZzWfLWBj8+j28=;
        b=uaPBpJdrcZrjZoXM1ZsCnZnWQM4S8jzavhD2ZbHJASCav7PAVhvwZnvjFmV0HNcx6p
         o9fVYDN+Cy2uRD36stbbkI93cafY9vNdk3UWQhABzo0n0GoimYab2n2EiHSpIrzo0t8J
         k9SWzPUO4m12cDrNIm9028rN84y4eN4cq2bc0h87EXjXzSE/r5eLEbt+pWMtVC0y3qln
         9hy7sMIgWO5qdrVNblFf9h7N5sqBLiSaSbS+PVe5zKqy6+jg8KeFwux5Bj3svsYNCRPk
         oQVlEsIqeNZ96pAzXEkgE472F+VCdTjt6Kw1vRqyJoYI9XC/mzBJTEJoPbEQFRwF9utU
         0+5A==
X-Forwarded-Encrypted: i=1; AL+hErFDokUbYwH/qgBAtctm1KkMsD8qSrwo6TElvx9przDI8lmxS+X+2DWTJThqQAiODhw7SxNsUoBUR6g=@lists.xenproject.org
X-Gm-Message-State: AB4q+uF+zKJBu6Qc5vTk5An3y2LseFT8rguKpkPtrRJnS8G970oSZUUs
	Hdtz6UG7RNM04YK0LEaSgih4fDUJlc/hIRjfDV9j1Qdzr8MNAX4fo4ZC
X-Gm-Gg: AZFdTZdNRzDw76zlOBZt6cquemuH4Hcf6Da0p6s01+IaTe4nopmQjXkjlVO0N7Akhf9
	j7mzQbJXbmPnz4SXldKnhIRei/MMRzb4NY37uz1KBaqF/h4vv5edTKzwxxiqF4cjcPifCUxzE1U
	0FBLOiPV69k3+Cs0zCSpS3u7zflJxSHRuiVc2O/9ON3POFuoYse2ihFk7K6xkICVtgivdpqs+tA
	BUGmLy5ghV8H5pOeTimYWDAUGon/pLeNwVAx58hTf/9JnEXbtIv/2k3tcB0kbXsZ4noeakn01sJ
	niImyFi2fOUOQyLiF2teY3e4m8qsNJP0dzQPT7VMNDRCZFsCzsg7w9rZF8i3adgHbJa2zpHQBFn
	WHeimZ3aVrqi9MkGbuh2m53knjER+yDKJnVc0i6YaDxGdZfxd//DXZPnUFnLOhkK57SA9BCdguG
	RdUCTWXTfn3ChTc+T7QbFujoP+JffLok96fMApOP9A34BGxZh4OApnX2MaH3mQJZ570oTCxRDUC
	9ha7y5v0mWrCVbeSdTHYSUGWhns6M0bqDoO/Xwo8Ej5Bj67XBh3z1qz/Kv/Y7HraGpN8AxKdLMX
	eqrdH19BhlqhYL045CLyJHZ3lv8SQp1VBkovmtb4awevGQlPO9flrCo3n+G9DatTsGiBg+5J
X-Received: by 2002:adf:e002:0:20b0:4ed:ebf6:5d38 with SMTP id ffacd0b85a97d-4eedee80378mr5372800f8f.1.1797773566849;
        Sun, 20 Dec 2026 05:32:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 20 Dec 2026 14:32:44 +0100
Message-Id: <DNPLJI45I0MF.35J9Q4LVZVAHE@gmail.com>
Subject: Re: [PATCH v3 2/2] xen/arm: p2m: split level 1 foreign superpages
 for preemption
From: =?utf-8?q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>
To: "Julien Grall" <julien@xen.org>, =?utf-8?q?Gabriel_Quint=C3=A1ns_Souto?=
 <gabi.qs.mail@gmail.com>, <xen-devel@lists.xenproject.org>
Cc: "Luca Fancellu" <luca.fancellu@arm.com>, "Stefano Stabellini"
 <sstabellini@kernel.org>, "Bertrand Marquis" <bertrand.marquis@arm.com>,
 "Michal Orzel" <michal.orzel@amd.com>, "Volodymyr Babchuk"
 <Volodymyr_Babchuk@epam.com>
X-Mailer: aerc 0.22.1
References: <20261219141625.29763-1-gabi.qs.mail@gmail.com>
 <20261219141625.29763-3-gabi.qs.mail@gmail.com>
 <38a5c85c-acbb-4ad6-997b-ebff3db091ff@xen.org>
 <DNP350AUKAHU.9LDAPM6YRNRR@gmail.com>
 <6bc2ace6-81c8-4fae-bb32-350f51c5ab6b@xen.org>
In-Reply-To: <6bc2ace6-81c8-4fae-bb32-350f51c5ab6b@xen.org>
X-purgate-ID: tlsNG-33051d/1797773567-750864E9-E3D1C15D/0/0
X-purgate-type: clean
X-purgate-size: 4087
X-Spam-Status: No, score=-2.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun Dec 20, 2026 at 10:46 AM CET, Julien Grall wrote:
> Hi Gabriel,
>
> On 19/12/2026 23:07, Gabriel Quint=C3=A1ns Souto wrote:
>> On Sat Dec 19, 2026 at 10:08 PM CET, Julien Grall wrote:
>>> Hi Gabriel,
>>>
>>> On 19/12/2026 14:16, Gabriel Quint=C3=A1ns Souto wrote:
>>>> Static shared memory can create 1GB foreign mappings, as
>>>> p2m_set_entry() picks the mapping size based only on alignment.
>>>> p2m_put_page() doesn't have a put for level 1, so the references of
>>>> such a mapping are never dropped, the pages are never freed and
>>>> destroying the owner never completes.
>>>>
>>>> Putting the references of a 1GB block at once would take too long
>>>> without being able to preempt, since relinquish_p2m_mapping() can only
>>>> be preempted between entries. By changing the order to 2MB,
>>>> __p2m_set_entry() can split the superpage and therefore put 2MB
>>>> blocks, allowing the preemption check in relinquish_p2m_mapping() to
>>>> work properly. For that, the check also needs ">=3D" instead of ">".
>>>
>>> I saw Stefano point about keeping the TODO in p2m_put_page(). But I hav=
e
>>> to admit, I don't understand why we don't need to handle the case where
>>> the mapping are dropped at runtime. Wouldn't this result to the same
>>> issue you describe in this commit message?
>>>
>>=20
>> It would, but it's a different path from the one fixed here. I agreed
>> to keep the TODO because I was planning to work on the other paths in
>> follow-up series, so that it could eventually be removed.
>
> I am fine with that. It wasn't overly clear from the cover letter that=20
> this will be left as a follow-up.
>
>>>> The split needs a page from the P2M pool, which may be exhausted when
>>>> the domain is destroyed. Reserve that page when the 1GB foreign mappin=
g
>>>> is created, and give it back to the pool right before the split.
>>>
>>> I am also still not convinced that 1GiB static shared memory is useful.
>>> But if there is a desire from the other maintainers to keep it, then I
>>> am not keen with this approach.
>>>
>>=20
>> I gave my opinion on this a few weeks ago, but I understand your point.
>> I'm realising it's more complex to fix than it seemed at first, and it
>> needs a lot of rework, so in principle I'd go for dropping the 1GB
>> foreign mappings, as you originally suggested, unless someone sees a
>> reason to keep them.
>>=20
>>> AFAIK, you are able to destroy a dom0less domain but you can't reboot i=
t
>>> (xl doesn't allow you to create static mappings). Are you planning to
>>> handle reboot? Even if we were going to support reboot, I am not sure
>>> how many people would use it. So to me , it feels like a waste of memor=
y.
>>>
>>> Have you considered a version where you don't need to allocate memory?
>>> For instance, if we don't plan to handle runtime removal, we could stor=
e
>>> the information about the 1GiB region we want to drop reference
>>> relinquish (right next to lowest_mapped_gfn) and how far we went throug=
h it.
>>>
>
> I will reply out-of-order.
>
>  > > Also,> the reserved page comes from the domain's own P2M pool, it's =
not
>> additional memory.
>
> The P2M pool is usually sized to the need of the domain by the user.=20
> Currently, we don't need those extra pages so one may have configured=20
> with just enough pages. With your proposal, it means the reserved pool=20
> would need to increase.

Good point, I missed that.

>
>  > I considered it, but this was the simplest option I saw at first.
>
> I have prototyped a version with Google Gemini. From a first look it=20
> doesn't look too bad. This is not tested:
>
[...]

Thanks for the prototype. From a brief look, I think the idea is indeed
better than what I proposed. Since neither of us is convinced that 1GB
foreign mappings are worth keeping, I'll drop them in v4, unless someone
has a use case for them. Should that happen, I'll go with your approach.
I won't send it right away, in case anyone wants to comment.

Best regards,
Gabriel

