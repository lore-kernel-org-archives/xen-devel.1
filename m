Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F3E6606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oot6Qz+5
Received: from list by lists.xenproject.org with outflank-mailman.1544910.1720034 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfx29-0003AJ-4b; Tue, 22 Dec 2026 10:23:53 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544910.1720034; Tue, 22 Dec 2026 10:23:53 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfx29-0003AC-1k; Tue, 22 Dec 2026 10:23:53 +0000
Received: by outflank-mailman (input) for mailman id 1544910;
 Tue, 22 Dec 2026 10:23:52 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gabi.qs.mail@gmail.com>) id 1xfx28-0003A6-4H
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 10:23:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfx27-004l2A-HK
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 11:23:51 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b2a4fb7-e002-0a2a0a5209dd-0a2a4503d1d8-4
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 11:23:51 +0100
Received: from [209.85.221.49] (helo=mail-wr1-f49.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b2a4fb6-fae8-0a2a45030019-d155dd31d076-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 11:23:50 +0100
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4efa7b71a17so461891f8f.2
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 02:23:50 -0800 (PST)
Received: from localhost ([139.47.60.222]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1cceeb6sm22173613f8f.49.2026.12.22.02.23.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 02:23:49 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797935030; x=1798539830; darn=lists.xenproject.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L01ZFNKEbbIbco9lLd4U9WIGbWZUQCS4M+/L83XmY4U=;
        b=Oot6Qz+5OGNlI/DsNVrZFmVwlbZ2Mn6hcOX2KNealdELta+rkd0T5TSBptx/yCLtBp
         +/6ijJA86s356ZVCWO26zPfgPXSRGtM0cT/NqFGIy6NoTAZ1EUL0gt0TztmtqDZa8AiC
         81k7DhgIiB50Jt97iDVRdhKSz7ecZqO3TJ7rgQb5ySVLYr/xNZnhvmBrWOch4xmBS1xP
         OnqA1lKiqhv2ID6q/wYNWZF2HTQs/nYASpvxagMKCJNdTZmHVzMM8cn+ZA1icAjUNETg
         W1ek9+WOYbGtztwQD5PGSuzehsZvmX4hmdzaEtz7k3pgm2ftejpOcbwjZQPlD4pmNlaa
         58fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935030; x=1798539830;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L01ZFNKEbbIbco9lLd4U9WIGbWZUQCS4M+/L83XmY4U=;
        b=X4Io+pSuMDMAAiS9O4A7U9JKHZ11n7y1EPuLDR26+mS9rUbyGm0jUFgOXUsd7HWpdI
         4cUwG82Glf+oJj4jqYGaiHr5UDloNHFlZhmaVC7jQKG2dklDswPllZDIFDuDgCZjSxjX
         9ojGmqlUDnHQsMDvAHtrp7sFjnNij58sM/67Ul4hRHbLS4FsC2ocZG3f5qUFC27cJMDN
         5Rf5lSacF758CoyvGzur7qFxoRgmjktuewWawvKyNxBOeBjP3WIAQ7LfTJp+Zni8eQKT
         haYQQIbgf5MrSLIQBiRGaqIwi/hY8IwmiKJ2WonwMUnk5aE2jXFn9dia/z//7T/tpcyH
         GJSA==
X-Forwarded-Encrypted: i=1; AL+hErG2PltOvWy9x9FN7O7ZHlHOzAOqh+3EjjsQj9NqyJrtubptHJl0YXy5LfzhTkGHJuOA9E+DWzUXWJc=@lists.xenproject.org
X-Gm-Message-State: AB4q+uG0AC4BEbnfl/otY6QSnHozaQ087mIsUL61z4o7eRtLcDMS90mD
	0e3dKRHr9AIFLq+dXH9TBNtvwy3iLJ4y7lSNBdhSpmG1dSxKbMSL9q7m
X-Gm-Gg: AZFdTZd8+UoCy/crkmI/76hn1Ev8EY4ac/S+M7uM/gdi/d1yzZAYq2TTtQGuGeqokxa
	CeJe1leyp88VxDxgqA6XWtLeLp0v+RyH9siUkR5Zv1X+hD9PlXA6nFQhdsae18aMQO3HB77O+k6
	9BZy8qGkHqJ1oHFmrYKdQSI8+g8/CLIi6PLQdjs9m7zDFbsej6vxV2TcqeoEfraig7SyW5rbuMH
	GZVZ4ANXc7NpZaNMHjUC4004HrFjRwFVR93wWOp0T5eUVdzr0lBu7x5NV9jrAq4g83khzFvHV50
	kStRntsO5s7PGBq76fA6kh+YJ3qd+pNSQejnCY9hzwggxtNH//IWYkcb4I/jJ1aLRpOLfIXqKfd
	cWe9ZF6xI5vn6Uiwjbtvt5tuwp/Td8FYIFZPbiUH2K47Fs7Uo99jEyBzLiXGgNWYGmYWvDUPXlG
	3IYsMmztvOa95UXJCjqreMpjcnJGBSUEHs6jdE8FifWLz4pK85GFEBjpzexeoDrAM1pQRHOKFfq
	VUs6rtubrKokg03HQ37XQg7qb3WQ6PZ0oB2yXgfsWTBwXnRKha//HiChIm4AoPuJO+f6NtW4be6
	SJGKENnPWD307Yn0WrthtwGKjQx7OrTIDKgX1nqcXc4zwy01Dw==
X-Received: by 2002:adf:e012:0:10b0:4ef:7165:3d52 with SMTP id ffacd0b85a97d-4effb7a703emr1928788f8f.2.1797935029869;
        Tue, 22 Dec 2026 02:23:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 11:23:48 +0100
Message-Id: <DNR6RXMI6QSG.NDBV0XNB81W@gmail.com>
Subject: Re: [PATCH 0/2] xen/arm: vgic: fix NULL dereference on init failure
From: =?utf-8?q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>
To: "Mykola Kvach" <Mykola_Kvach@epam.com>, "xen-devel@lists.xenproject.org"
 <xen-devel@lists.xenproject.org>
Cc: "Stefano Stabellini" <sstabellini@kernel.org>, "Julien Grall"
 <julien@xen.org>, "Bertrand Marquis" <bertrand.marquis@arm.com>,
 "michal.orzel | Guest" <michal.orzel@amd.com>, "Volodymyr Babchuk"
 <Volodymyr_Babchuk@epam.com>
X-Mailer: aerc 0.22.1
References: <20261221235247.136638-1-mykola_kvach@epam.com>
In-Reply-To: <20261221235247.136638-1-mykola_kvach@epam.com>
X-purgate-ID: tlsNG-33051d/1797935030-77AC44E9-07B67C03/0/0
X-purgate-type: clean
X-purgate-size: 980
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mykola,

On Tue Dec 22, 2026 at 12:53 AM CET, Mykola Kvach wrote:
> Both vGIC implementations can dereference a NULL pointer during domain
> cleanup if memory allocation fails in domain_vgic_init().
>
> Because xzalloc_array() needs contiguous pages, allocating the SPI
> arrays can fail on a fragmented host even when free memory is still
> available. Fix both cleanup paths so domain creation returns -ENOMEM
> instead of crashing Xen.
>
> Patches are independent and can be applied separately.
>
> Mykola Kvach (2):
>   xen/arm: vgic: check pending_irqs before releasing SPIs
>   xen/arm: vgic: set nr_spis after allocating dist->spis
>
>  xen/arch/arm/vgic.c           | 4 ++++
>  xen/arch/arm/vgic/vgic-init.c | 3 ++-
>  2 files changed, 6 insertions(+), 1 deletion(-)
>
>
> base-commit: 28bd01fa26a37e9ecf51449b078dc04dcbc37eac

Thanks for the fixes!

Reviewed-by: Gabriel Quint=C3=A1ns Souto <gabi.qs.mail@gmail.com>

Best regards,
Gabriel

