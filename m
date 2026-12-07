Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA78606A31D
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xenproject.org header.i=@xenproject.org header.a=rsa-sha256 header.s=20200302mail header.b=GVugyF7n
Received: from list by lists.xenproject.org with outflank-mailman.1517430.1706288 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaXe6-0000zN-Ma; Mon, 07 Dec 2026 12:16:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517430.1706288; Mon, 07 Dec 2026 12:16:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaXe6-0000zG-Ju; Mon, 07 Dec 2026 12:16:42 +0000
Received: by outflank-mailman (input) for mailman id 1517430;
 Mon, 07 Dec 2026 12:16:40 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gwd@xenproject.org>) id 1xaXe4-0000z0-KI
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 12:16:40 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xaXe4-0000000Ggr3-2DGx
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 12:16:40 +0000
Received: from mail-lf1-f47.google.com ([209.85.167.47])
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xaXe4-00000003Slp-1s9C
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 12:16:40 +0000
Received: by mail-lf1-f47.google.com with SMTP id
 2adb3069b0e04-5be3cff0f6cso2462953e87.0
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 04:16:40 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=xenproject.org; s=20200302mail; h=Content-Transfer-Encoding:Content-Type:Cc
	:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version;
	bh=DElMtGaPhODvCuYB5i5u3ZRT8SC93jfaQwGjMdOzMsI=; b=GVugyF7nEYgmjymTcoYaM4hJqM
	fWMkuzbZPxbZFjU4UK7+IayIYaDpHgx6/j7IwWl0tGLK/jbcjq5U8ao0jsWFihrT/0rd+7x+V6noV
	RzBqkDwJFlwTkClO9e1Z4OmYi5xQtCdBS9N1j03uDTnj4yP1pBQTDD/Lyg+5z4pNr6Ng=;
X-Gm-Message-State: AB4q+uFrdOh8bPy97UdQvgbnHQWz+PKHUJ+KwxVPOl8nEWPs3c7TzOfP
	73631cmEPoRULv43ru7q3eO1Ybv2WLajhoZce8NctBGcquXGxGWD6s5SE6+Ki9H9M24ZK6tPT9L
	TVIHHcTBDiKMRzykj+6V/7LGo9MAUMO4=
X-Received: by 2002:a05:6512:110d:b0:5c1:4cb1:f5b with SMTP id
 2adb3069b0e04-5c385f568c5mr2375264e87.1.1796645799297; Mon, 07 Dec 2026
 04:16:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-asi-hvm-v8-0-ccdab7ae3032@xenproject.org>
 <20261201-asi-hvm-v8-15-ccdab7ae3032@xenproject.org> <5cadfa6c-f1b4-414f-a63d-abdf5a2b693b@citrix.com>
In-Reply-To: <5cadfa6c-f1b4-414f-a63d-abdf5a2b693b@citrix.com>
From: George Dunlap <gwd@xenproject.org>
Date: Mon, 7 Dec 2026 12:16:27 +0000
X-Gmail-Original-Message-ID: <CAFLBxZampVzT6qGy7eVp6biVEM69ih4EU2hRbhO=5Gg_bCDDhw@mail.gmail.com>
X-Gm-Features: Aa3M54ryef2-CziRm5DPzOTkbhSyvBk59C_9cbft3jGN7p7JpBh9GdBHxO3Grrk
Message-ID: <CAFLBxZampVzT6qGy7eVp6biVEM69ih4EU2hRbhO=5Gg_bCDDhw@mail.gmail.com>
Subject: Re: [PATCH v8 15/65] x86/mpx: Map/unmap xsave area in read_bndcfgu()
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: xen-devel@lists.xenproject.org, 
	Alejandro Vallejo <alejandro.vallejo@cloud.com>, Jan Beulich <jbeulich@suse.com>, 
	=?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
	Teddy Astie <teddy.astie@vates.tech>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 9:59=E2=80=AFPM Andrew Cooper <andrew.cooper3@citrix=
.com> wrote:
>
> On 02/12/2026 11:17 am, George Dunlap wrote:
> > From: Alejandro Vallejo <alejandro.vallejo@cloud.com>
> >
> > The BNDCSR read executes XSAVE into the local idle vCPU's save area as
> > scratch space and pulls BNDCFGU out of the result.  Fetch that buffer
> > through the VCPU_MAP_XSAVE_AREA() seam rather than a raw dereference,
> > so the function is indifferent to where vCPU save areas live.  This
> > was the last raw access to another vCPU's save-area pointer outside
> > the seam.
> >
> > No functional change.
> >
> > Signed-off-by: Alejandro Vallejo <alejandro.vallejo@cloud.com>
> > Assisted-by: Claude Code:claude-fable-5
> > Signed-off-by: George Dunlap <gwd@xenproject.org>
>
> As discussed, I've merged 219ace1a6002 "x86: Fully remove MPX support",
> so this patch can be dropped.

Great, thanks.
 -George

