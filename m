Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 169F8606A322
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 23:38:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cki9JAZH
Received: from list by lists.xenproject.org with outflank-mailman.1511204.1703626 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYttq-0006fC-L9; Wed, 02 Dec 2026 23:38:10 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511204.1703626; Wed, 02 Dec 2026 23:38:10 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYttq-0006f5-IZ; Wed, 02 Dec 2026 23:38:10 +0000
Received: by outflank-mailman (input) for mailman id 1511204;
 Wed, 02 Dec 2026 23:38:09 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xYttp-0006ez-BJ
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 23:38:09 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYttn-0022gy-8g
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 00:38:07 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10abd1-bab6-0a2a0a5309dd-0a2a4509b892-16
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 00:38:07 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10abde-be1a-0a2a45090019-ac6904feae10-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 00:38:07 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 520C7618AE;
 Wed,  2 Dec 2026 23:38:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 803031F00896;
 Wed,  2 Dec 2026 23:38:03 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Date:From:To:cc:Subject:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796254685;
	bh=V/2clzPFLDtSdLH2d/UQ84KUrQ1yOLFyBz0CySlCrXQ=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=cki9JAZHg7CASlfPVIKMDNW5zEjdonyxgCAAB0OufXxXhOhkiuiP+bCHuk5cVAWyR
	 vdyvWa5ahAtM8l//kfEvgqLmA7YJu283b61mo9WuXvnRtUiuJZa6QzUfq9mT/0JulE
	 oU3d2eIk3WwXeNBtKjl6zdpYNmZO/fm02KQ3qjpn1Y34V4ps+XqYhLXcSFGN5B/abP
	 wSB0ESI5wCW9LP91+ZL4Pm+kdtUIsGr81COCU9ByzNpHPjmLIc+KzVZyFpgAmP2WO8
	 ujLaa5P3cGfkJHyTsQ9BHo4YbrR5+VsygWyLir4/LzZYwIZpvF1IXXv+jEn+yN0EXx
	 cqz/2hOUO1Jgg==
Date: Wed, 2 Dec 2026 15:38:02 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Bin Meng <bmeng.cn@gmail.com>
cc: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>, 
    qemu-devel@nongnu.org, Stefano Stabellini <sstabellini@kernel.org>, 
    Anthony PERARD <anthony@xenproject.org>, 
    "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
    "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
    Richard Henderson <richard.henderson@linaro.org>, 
    xen-devel@lists.xenproject.org
Subject: Re: [PATCH] hw/i386/xen/xen_platform: Convert to Resettable
 interface
In-Reply-To: <CAEUhbmW5W9nuPC0U0XK5ZRhPjAO6df9-B9k=F6TY9LG3D2UuzQ@mail.gmail.com>
Message-ID: <5d5f6b7e-d92b-a553-b558-26ab55b7ef92@kernel.org>
References: <20261129-xen-platform-resettable-v1-1-6648ec2f0660@gmail.com> <CAEUhbmW5W9nuPC0U0XK5ZRhPjAO6df9-B9k=F6TY9LG3D2UuzQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-566651992-1796254684=:1012590"
X-purgate-ID: tlsNG-bad1c0/1796254687-3B8D1034-8388BD45/0/0
X-purgate-type: clean
X-purgate-size: 971
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-566651992-1796254684=:1012590
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Tue, 1 Dec 2026, Bin Meng wrote:
> On Sun, Nov 29, 2026 at 4:40 PM Oscar Alejandro Sánchez Lucero
> <aleszlucero@gmail.com> wrote:
> >
> > Replace the deprecated device_class_set_legacy_reset() with the three-phase ResettableClass interface by setting phases.hold directly, as TYPE_PCI_DEVICE does not implement a parent reset method.
> >
> > Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> > ---
> >  hw/i386/xen/xen_platform.c | 7 ++++---
> >  1 file changed, 4 insertions(+), 3 deletions(-)
> >
> 
> Reviewed-by: Bin Meng <bin.meng@processmission.com>

Acked-by: Stefano Stabellini <sstabellini@kernel.org>
--8323329-566651992-1796254684=:1012590--

