Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C00E6606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:06:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KoYewvAD
Received: from list by lists.xenproject.org with outflank-mailman.1545030.1720150 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfydi-0006NW-Dd; Tue, 22 Dec 2026 12:06:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545030.1720150; Tue, 22 Dec 2026 12:06:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfydi-0006NP-Ar; Tue, 22 Dec 2026 12:06:46 +0000
Received: by outflank-mailman (input) for mailman id 1545030;
 Tue, 22 Dec 2026 12:06:45 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gabi.qs.mail@gmail.com>) id 1xfydh-0006NJ-LU
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 12:06:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfydg-008v4e-KT
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 13:06:44 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b2a67c3-8faa-0a2a0a5109dd-0a2a4504a70a-36
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 13:06:44 +0100
Received: from [209.85.128.46] (helo=mail-wm1-f46.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b2a67d4-b57f-0a2a45040019-d155802ea44c-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 13:06:44 +0100
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso6710985e9.0
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 04:06:44 -0800 (PST)
Received: from localhost ([139.47.60.222]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcec99e9asm43258795e9.10.2026.12.22.04.06.43
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 04:06:43 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797941204; x=1798546004; darn=lists.xenproject.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hXc7PJ8efcSX9sQmbQl+zsVD7UAfw5L5r+mgbIe43OM=;
        b=KoYewvADfZhEG42WpEH3XjdlNrO0IznnULbuwXXZlOat+9ou9UqYLv6jse4kna44Pv
         zKuj0bhRvbXW7JyQjsHUPXRv7hEhYFx1rnrZoMTgV3ITS/gO1w4GDQ08aqM9YyxyXqnf
         CI53i56sifgSlDqyPXuTYtbNAoEntYqXZ56gNxZmOWRFeUSQX1+4OJX6NiX9HINnKqU6
         lsbt0UqPt3nitjAWoRgwxnnhZwrbmZ42LMR+VUTDZ1hFlXMjhwFj7wcgC5BFaCZsc8YG
         D+ANqrXd0FRSnqh1xoawMSY68avcaqK9bWTUUe/18MJlo5IJqbTI9n0M34DeD+FylRQE
         PkHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941204; x=1798546004;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hXc7PJ8efcSX9sQmbQl+zsVD7UAfw5L5r+mgbIe43OM=;
        b=VRDymfCrX1HWBlAKzyPYf3xnb5HvvG4XNwCGsNaQ1cLO5qokBTBZkA8uiwOw55jkGH
         jBGBdEUtwi6KikIt5d8n+I0fuc/rNhKVKACygXIkShHGBgFFsXhfDInn0ehwXwnUkPtM
         ik2qmiPjXYnZmIy7ugxzsCln4Z59IMPrfVJB4TN3rs5sM+8x1CqFfLAyW2jfpsA2WbL7
         J28uDoTgNMyuNzV/CjjNir6xDCOh2J52iRoMgOz/3DKuiM4653ndCaHdqkg11n1FIZD2
         vtkDtqvrhyWVjUp3DT31/7YhKVMf4bBK8K9hd4r+CCOWgwNuSzwXIib3OpTBVoeZLNNF
         JV7Q==
X-Forwarded-Encrypted: i=1; AL+hErG4io7EZicvWVDHMZEr4Lt8d/C+K2oF4wj1qe0OPaM8rjijHRWhgnC2Iiw+z1ypy/J0vhZ5ROOec9Y=@lists.xenproject.org
X-Gm-Message-State: AB4q+uHrrp3iqcUMm3PJjm+OAH8qrSHIFWeTMheTFV46YM90qt5JkgeV
	N8UA5uy9g+cDoIi4xsCJTD8EVL86ZvqvohJttVmdAziUR3dotecMKHhd
X-Gm-Gg: AZFdTZca5+89mAEJlC+yPFH+551zgIJ3akBzNGobyOr67aNkKIgb8MBPuiCG7JOU/j8
	IzU1cKnwp2VsC/plJRd26sw7gJ1ZL6WVC9u3s2IPJntfkMxmmETBYyJrGLuCcJsgk8832IdZugO
	Z+icOK1oKRFsf8HZ3agOG2PUeudztIVXqcNjYIKcZuEXFVOanpJPZV316t1pP8nyTfJ4A0bYQDM
	tuQWjS7GHpi3OB87vDOeiUmjKD8jeJNP77kv+ZWDJNwYTADU7CfvLeeBAuy6RUaWgAX4kQP4vLM
	bljHcfQHuXSJxxKdHLU61Hi6ZynC+ZnwdvXxLQF56cis6zsiV+/hZH+27P73DRTGikWV5rlPvt/
	LGDPhKBgpaOKUY3qpSEMQftl/XSmLUPuFTaBMCubb/Gb3qgQOiZvtjSNoAmuIE25zh+8GMW/lZg
	lb41m07hx9qjzu+/DG7I6X++nTlZftyqYvlqFx2MNU4eWfrKIoJDQQKo18PGHQTIXEeAYp68gkn
	k3UtINz5dzZeJExMHfCGD1ic4Z5FMkPGIIyFA89C49zdyNKua1gjS7ITXzBbxZq4erHzBx3n+0R
	2SuWJsCG93LUcTl1bmdG1sjKt+7hGbpBh1tiafNojqtDAn/jijOuoztbhMSrJlTmaBsVzJo=
X-Received: by 2002:a05:600c:34c3:b0:4bd:bf05:dc7e with SMTP id 5b1f17b1804b1-4bdcf85b852mr32567725e9.2.1797941203895;
        Tue, 22 Dec 2026 04:06:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 13:06:42 +0100
Message-Id: <DNR8YPYBHRKJ.2HBC9X78UWZX9@gmail.com>
To: "Saajid Basheer" <Saajid.Basheer@electrifex.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: "Stefano Stabellini" <sstabellini@kernel.org>, "Julien Grall"
 <julien@xen.org>, "Bertrand Marquis" <bertrand.marquis@arm.com>, "Michal
 Orzel" <michal.orzel@amd.com>, "Volodymyr Babchuk"
 <Volodymyr_Babchuk@epam.com>, "Anas Nadukandiyil"
 <Anas.Nadukandiyil@electrifex.com>
Subject: Re: [PATCH] xen/arm: resume relinquish_memory() where it stopped
From: =?utf-8?q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>
X-Mailer: aerc 0.22.1
References: <MA0PR01MB842091ED0ED2A719D2503F47FE58A@MA0PR01MB8420.INDPRD01.PROD.OUTLOOK.COM>
In-Reply-To: <MA0PR01MB842091ED0ED2A719D2503F47FE58A@MA0PR01MB8420.INDPRD01.PROD.OUTLOOK.COM>
X-purgate-ID: tlsNG-ebf023/1797941204-52AC8B50-6AFD6A23/0/0
X-purgate-type: clean
X-purgate-size: 1054
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Saajid,

On Tue Dec 22, 2026 at 10:17 AM CET, Saajid Basheer wrote:
[...]
> x86 avoids this by moving each processed page to d->arch.relmem_list,
> so a continuation resumes where the previous run stopped, and by
> letting arch_free_heap_page() remove a page from either list with
> page_list_del2(). Do the same on Arm. This also makes it safe to take
[...]

Thanks for the patch, the change looks good to me.

The patch arrived as HTML and the plain text part is mangled, with
missing +/-, asterisks and blank lines, so it can't be applied. Please
resend it as plain text.

That said, from what I could read, on Arm page_list_del() and
page_list_del2() both end up in list_del(), as Arm uses the generic
page lists. The default arch_free_heap_page() is therefore enough, so
I'd drop the override in asm/mm.h, together with its mention in the
commit message.

Nit: I'd also drop "Same as x86." from the comment above
relinquish_memory(). The first sentence already explains why the
pages are moved.

Best regards,
Gabriel

