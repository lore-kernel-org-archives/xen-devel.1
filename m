Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40AC7606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 03:54:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=eRFKHczf
Received: from list by lists.xenproject.org with outflank-mailman.1509257.1701911 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYbPT-0002JE-79; Wed, 02 Dec 2026 03:53:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509257.1701911; Wed, 02 Dec 2026 03:53:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYbPT-0002Iy-1a; Wed, 02 Dec 2026 03:53:35 +0000
Received: by outflank-mailman (input) for mailman id 1509257;
 Wed, 02 Dec 2026 03:53:33 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <paul@paul-moore.com>) id 1xYbPR-0002Is-Fh
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 03:53:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYbPQ-0074B7-6W
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 04:53:32 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <paul@paul-moore.com>)
 id 6b0f9616-bab6-0a2a0a5309dd-0a2a4503a5fc-18
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 04:53:32 +0100
Received: from [209.85.215.179] (helo=mail-pg1-f179.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <paul@paul-moore.com>)
 id 6b0f963a-fae8-0a2a45030019-d155d7b3b012-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 04:53:31 +0100
Received: by mail-pg1-f179.google.com with SMTP id
 41be03b00d2f7-cddac941ed1so5653676a12.2
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 19:53:31 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=paul-moore.com header.i="@paul-moore.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1796183610; cv=none;
        d=google.com; s=arc-20260327;
        b=agjNWysh7S9dqIkK7eT6+OqE+1RsXxc0TlSuanTTe92UDZYCYd2vrGTYKYxYdMTjvy
         OgDJoufjIxa07O+atFpt2SsbNCCNPDZv/rGiMW+LTX+7D06VZRshDPTuhWz2CkwVQ93e
         Q/7x6knZ2gBF8CivKCi7g9AM+3Zo9X8Xv2v2Agu7vGNsN+ZmM4cHhdpc4MMljBlmFcfL
         eXqIrJhHII7DZUGjsPr/EXGSrgWWr98DT/Z6hlBivp9+0o8+g6JHolScp55Z56o26GSy
         M29Ik0FE4ZG3ZBstY77u2BGke5PIx7iCA3UHfvL9fj/9X5wsB+2INZbjmsXili5oYJMT
         ZUDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        fh=p7TG9mbl7dAjbUNalfb8b6n1c+Hfb1ln1xRvpKIc8GY=;
        b=C9zQ2wn3TUqlANTGHCsSEIhpxPBJfsn1DK1btoe3IlzIbddI9DSw5acgwFUK8ie0NO
         cVAgsLj5bBHRGvnJjAbaKfM4cpQ7XEcnViB/K22CJvdsRRTuxAloDX8sUPzKgmRcwmEF
         vyFOcLJJy0vXfxTZ5b6nCIOBPLNq5Vrq7M9MBbt8TFN6Fk3LMMAOqvLDSV6/TY/wAYhL
         objq4u9PApxJVNeAumIiWk/Ay8+jQat8bS5q47GFFb2D685iQwffIXFwHXkWJvhBjlU4
         6wquo72yCyX/mGToFxsM9CpoHbtAs+YAzj0Mq3pL1mhxr9nNmLCyYMvstKfPcklGH4tI
         z3hg==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796183610; x=1796788410; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        b=eRFKHczf2wk+HSx26t5o2dY5sQ3FK4ZhCmJQpxTNVK3rQZR40nSCbEVtPH48ul9AgK
         miBU629juTnMAE3/k1OEnPdD95+9M6jrAMdVI3wt/QKsATY5KWE+uvo5QDz2+p9OrUoN
         suxPJgroM6Pe+2VlHXE9UzOzqn9oI2BQq29y9yuEiE1gPUB4OVA3Z8HTjhDx0OFy/WKJ
         10h1eSL+22RDdl81Uaj82mS0hsg7X6ZnLDZAOrRhGZbAcDK8DMqzLd5XB+BYL8UL9QI1
         RZ2bA3RQY1yTyx/MKaVzYcTGENK9i4fGhbNiO/QL41+2ZZOFnkyaKRqTDEYyQ9qOFOOT
         2PzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183610; x=1796788410;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        b=km2GBujxAkJEn2rA1/pgEOCaoo3iift3SuXCPpHtcvWNFhp12A8++xo5Fj3LqbKoPY
         Vb6caJK3PwQKDRZFdsYHmPHgwkE+XYSCP9535YC25E2a3yjnPq47mSbtGqfRo7KMm614
         bSVbTAexBOuU4sUQbU9qGOpMm4WzPqXBB5xkGkE4XWZpiYQRPPXpdUvsZRwYxB/8402l
         R/2RvzK4/y7EFJ393SmCe6A5g2XokE2gyvvurpskcaBJgMBWAv9QI5FZNMJVCGMPCiRg
         JxCvMRBBGXvTZjNtgjcGtXpQzPua+CsY4JZpX9Sd6kpbKNXV7KTn956M45aXrGZeHQ8D
         Qq5g==
X-Forwarded-Encrypted: i=1; AL+hErHoprquFUqWCRQIEJsCkiKqMe/AW4zyJKv7dDRUnnyMVsi24v/foNY3qw6yRwOOck8H1RoQQlaq3vo=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8vBC2be7ETM929Dm4xuuw1UQXSSkO4mdp/RjWCC2z0k9BlhkA4
	HAgpTnlhVVtwnf3bY0ryCs9DGgA/J1BFntwD2D/jJyVdqv9MGjdmBu5xhMabMw+LYLTQWeuIq6R
	bRdP/fRDto7RbH/qym67JYp9CLNmSFrZvrkbGIMVM
X-Gm-Gg: AZFdTZcS8YNuS1ntZvSjcMypXJg+eRHYpdc2QsSwPju2dPMb+A4dLK4oTYi7R6goaWg
	5s9izMmrpd4LQOYw6PvDKJEvt0AHS7EUnw5iOA83d2N4fh/MDKvjjY50VHhgDSaD2BWAR8gMM65
	38x6dwBrR6EFlOcl0W46G1y2EN2X3/JRNNa79+u7IUSm/JtmjKqlfBmJPvG3Fx79l4aHvCHNK7l
	iTg05STsahigq4L5jJLrQNo0zJTL2HeAm/ZvFjw037Wy/Em/hnKAi54BUl4LSoaXibEMXCHbpVc
	hsR+f6OrKlx7nGV9E+lXjPjFTfOELVemNm+IJe0MUZCMXO+LZYvHAOvZqEwSAg5KqzaC9oXoXx1
	rz5Q5mziENt+YZIAFZ2c1Azy2mHxhdPAU0pJWVerRQreaBVQ2jnHVG8PqMdy0iGMi7Hni
X-Received: by 2002:a17:90b:1644:b0:3b0:ae41:2711 with SMTP id
 98e67ed59e1d1-3b41c911824mr38227005a91.24.1796183609731; Tue, 01 Dec 2026
 19:53:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org> <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
In-Reply-To: <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 22:53:18 -0500
X-Gm-Features: Aa3M54qXNLa11mW5-PL34ooS1lFeTy3AYUCTJ0H2BEELNWwT3VEgSOopmIOJVkY
Message-ID: <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
Subject: Re: [PATCH v2 06/13] selinuxfs: convert mmap hooks to mmap_prepare
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Juergen Gross <jgross@suse.com>, 
	Stefano Stabellini <sstabellini@kernel.org>, 
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Haiyang Zhang <haiyangz@microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jarkko Sakkinen <jarkko@kernel.org>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Jan Kara <jack@suse.com>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Jens Wiklander <jenswi@kernel.org>, 
	Sumit Garg <sumit.garg@kernel.org>, Scott Branden <scott.branden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Arnd Bergmann <arnd@arndb.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Richard Cochran <richardcochran@gmail.com>, 
	David Woodhouse <dwmw2@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, xen-devel@lists.xenproject.org, 
	linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	kvm@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-sgx@vger.kernel.org, 
	selinux@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-arm-msm@vger.kernel.org, 
	op-tee@lists.trustedfirmware.org, netdev@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-33051d/1796183612-760FE4E9-684EAC46/0/0
X-purgate-type: clean
X-purgate-size: 789
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 9:04=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> Move from the deprecated mmap hook to the new mmap_prepare hook for the
> policy and status files.
>
> The policy file only sets VMA flags and operations. The status file remap=
s
> a single page, so use the PFN remap mmap action to do so.
>
> Acked-by: Paul Moore <paul@paul-moore.com>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  security/selinux/selinuxfs.c | 24 +++++++++++-------------
>  1 file changed, 11 insertions(+), 13 deletions(-)

Similar to the vma_flags_t patch, I didn't see this get picked up so I
just merged it into the selinux/dev branch.  If you are merging this
via another route let me know so I can drop it.

--=20
paul-moore.com

