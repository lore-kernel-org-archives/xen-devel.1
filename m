Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58BD360A2608
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=EMpBq7YT
Received: from list by lists.xenproject.org with outflank-mailman.1511086.1703562 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYrVD-0005yR-5z; Wed, 02 Dec 2026 21:04:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511086.1703562; Wed, 02 Dec 2026 21:04:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYrVD-0005yK-2S; Wed, 02 Dec 2026 21:04:35 +0000
Received: by outflank-mailman (input) for mailman id 1511086;
 Wed, 02 Dec 2026 21:04:34 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <paul@paul-moore.com>) id 1xYrVB-0005x9-Ph
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 21:04:34 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYrVA-001kQy-J0
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 22:04:32 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <paul@paul-moore.com>)
 id 6b1087ce-bab6-0a2a0a5309dd-0a2a450ad8ce-44
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 22:04:32 +0100
Received: from [209.85.210.177] (helo=mail-pf1-f177.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <paul@paul-moore.com>)
 id 6b1087de-f2d2-0a2a450a0019-d155d2b1ad1d-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 22:04:32 +0100
Received: by mail-pf1-f177.google.com with SMTP id
 d2e1a72fcca58-8b9c51097e2so5559412b3a.1
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 13:04:31 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=paul-moore.com header.i="@paul-moore.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1796245470; cv=none;
        d=google.com; s=arc-20260327;
        b=nH5BG1tfemOuoxmmC7e0PMMVZkKSDRPqiodE6a9iuYcRC+Vn+q8qFPH58pWEsElmw0
         qW7bNtte43kIuOu2LxMGEE7lYUhrmnizqbFRqOZ12jbMtxAFZ5DKXQ1WFcgVoT8L/sB0
         y2k7UIhUtRle2JN+mQA+oUM9BxuEO1lMyerlnXlHcanQ3B3SAj1ADtvzmnqRGzaArQmr
         iHX1+1gRX909mxjsUE5ejtlpW7EVELal27mYZ4J6OpNQdMf+lefyS37MNAb7WfDUDx7y
         eHosYXDm3EJzlnyQ7JUxT7hgzhD8rPigDWbLMWm2Z6bLukiL22XdZOhzUzXu0GRzr6Ri
         fpZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
        fh=bjrTNhyqaYw9sbjNUFKppAXsqaBR4+Zp8EX9LcZTmpw=;
        b=qUlpK2KkI/ODS46i1iwKrjrXyFIYyqv7hjN5TlzF4fCApUxZsCjAvBCb/qe/FvPXlW
         LtVYJCRzWTT58WbxKAyQnirarISIpYwk8BKPonzrLbKEFIBv78Y6taBsXLjzYNVm8Ccw
         sVhAhKdCqF5Pb+BPZ5rTGfJ8mOJITKsDNF0yuSlrWSbnN2dxvWdSWzAVYV3N9nlcFnYO
         HQIjzQwYvdwuOf5vUkrkLFBid3YxRp+mZkY+X9Duh34yNtlKLnDN8IRWdI3KLt1wqaMI
         LoEM7Ubk+bALLFSFt/QAkdWr80juVz3/Z/1yoLfSn8TdAQvX7oRtG6uPJ+8hG/DM6dcM
         qNJQ==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796245470; x=1796850270; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
        b=EMpBq7YTYHT73JHeTc16VTToeKbG/RISmLZzFOiyzv1Q93+KXjPiAyOjCIwCarqNQU
         3CHsgWFN748ePELw3oUJHJtuI4Ic+cpKeplyfKNZW8WtBBWb6aAo63BOYz8C7oei0EOZ
         dJVj/WoroClo6HSkpSGnyd0Y05aVFjjUpn4699WL/vV2VwiRYTqyaIOvYdcqGZumy6c0
         SGVDqtzIw4YCVoN35JJvTQ4xfvLCQ4izpF0y8BEMPSHaZJK8bPsyjGKNvKio5kMST1WH
         Cn/USuaOnNSCd94iMT90EmozN081+1rXgC8wbzUwAe0H5T8D8BMzNT5j4jeJz13r2+EL
         ORXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245470; x=1796850270;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
        b=TLdWztAKep9ZJa2jns++6bTpmongatxLb05pbu5O1WUceIxZaWW8QemNK06DXSnARX
         2qfPckpbvPxQ0ZCbS48422DMpYOIPJJ3koiL94mCCMb3K5/7nsHtbo1BYo3sxyHi6VME
         nT7om9c28pyCixtZV4YYBLYDkKvIfVOVrMYaJJLmVICm6DKBGn0I00K+tJuvfN2lvzul
         d/HQgDuO8Bf7oxr/Ll5AUdrh1VZdVS1koMdEA37BYdlKxCpsDdYvyuD7vlsCLfzZ+FKi
         XJ5FerwMaxcRQk7urJD7N62PvBwFA0BIBoYPKrSBAIgm6ZGb0DmhoJ8/uGeWwZ9lkSBT
         tWkw==
X-Forwarded-Encrypted: i=1; AL+hErHO7SoSw2GjloOqVmunpCzIhAuW1ZQSYRHypL/czl2v+hRKuMVaf+c62RUEfNRbcVGy/TlXGIJBFwU=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+XwSMQ2rv6qSTXTiGzQVJv4I7sOreA0VsUfc/CYdOe97zKDacU
	kaMDUZ7qL4dFg1TGOTpQeZEtUPlcjtD0EXRjumzRb+rO34GHo2obCxjTGcTcpc+eAES9haKU4qv
	nMPLOO2JUIys09vUEoIHn6+pEwF+KaWgSilk+nl51
X-Gm-Gg: AZFdTZcH8UUNv5uQQxsDyuhwF08tehYolhpewI1zg/4GJ2jyDy9RR5hQShosABDhSx8
	gxE0mfTr+V2kdUM9RS0y2Pg5tFmPwtEa5KyiuwgAAF7NcAWej++p9/IdJovvZqBTKfLl+TSxGvt
	gf5jQVjhjOWHFw44AkxPIGScTj7y4E2VLczDDxCHvY5fMiM5I2KfFnogZhF/fhOgtv3lPvBpokk
	F93lnrBYOw8kjNVbW5B9XIO4BBSLtwA5b8E7VanGoX9kLw1tkGh+c8H4eNXGu3JG+EhgmjydDVJ
	cZHrXZT04GQVC3Go+EVc3L4zMfGTpCRaxau/pDQMoY7Bzm1/ShGFAECHpv1PRPfUJwUNgsukbdw
	gojF5lpFOLv8Zcccj7HaHd1AQnbw1kHpiNWCzAY24Rhtp3oVlHCei/8GLsMb98s9Tipc/
X-Received: by 2002:a05:6a20:7350:b0:3e2:86b6:9bed with SMTP id
 adf61e73a8af0-4014d75e099mr48330500637.57.1796245470203; Wed, 02 Dec 2026
 13:04:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org>
 <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
 <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
 <axAEv-44Uw5tOsBE@gremlin> <20261202084730.7045b3b9b45fa43a89a9d3ca@linux-foundation.org>
In-Reply-To: <20261202084730.7045b3b9b45fa43a89a9d3ca@linux-foundation.org>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 2 Dec 2026 16:04:18 -0500
X-Gm-Features: Aa3M54o_59D150nMQnrEuYWTzuS8nrfe8JVzNZZqJrjeM4I5-JrZ3Is85RYs30c
Message-ID: <CAHC9VhQGnnoik9ZvD4mVcuvwCXg0pz-FCzP46Ado6bwoO3-i6g@mail.gmail.com>
Subject: Re: [PATCH v2 06/13] selinuxfs: convert mmap hooks to mmap_prepare
To: Andrew Morton <akpm@linux-foundation.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Juergen Gross <jgross@suse.com>, 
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
X-purgate-ID: tlsNG-4011c0/1796245472-58DC7CFC-0888E212/0/0
X-purgate-type: clean
X-purgate-size: 2464
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 11:47=E2=80=AFAM Andrew Morton <akpm@linux-foundatio=
n.org> wrote:
> On Wed, 2 Dec 2026 11:45:40 +0000 "Lorenzo Stoakes (ARM)" <ljs@kernel.org=
> wrote:
> > On Tue, Dec 01, 2026 at 10:53:18PM -0500, Paul Moore wrote:
> > > On Tue, Nov 24, 2026 at 9:04=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@ke=
rnel.org> wrote:
> > > >
> > > > Move from the deprecated mmap hook to the new mmap_prepare hook for=
 the
> > > > policy and status files.
> > > >
> > > > The policy file only sets VMA flags and operations. The status file=
 remaps
> > > > a single page, so use the PFN remap mmap action to do so.
> > > >
> > > > Acked-by: Paul Moore <paul@paul-moore.com>
> > > > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > > > ---
> > > >  security/selinux/selinuxfs.c | 24 +++++++++++-------------
> > > >  1 file changed, 11 insertions(+), 13 deletions(-)
> > >
> > > Similar to the vma_flags_t patch, I didn't see this get picked up so =
I
> > > just merged it into the selinux/dev branch.  If you are merging this
> > > via another route let me know so I can drop it.
> >
> > Andrew's taken it, but I guess similar to vma_flags_t stuff he can drop=
 it so
> > you can keep this in your tree?
> >
> > Andrew?
>
> Yep, I've dropped "selinux: convert VMA flag tests to use vma_flags_t"
> and "selinuxfs: convert mmap hooks to mmap_prepare" "because it was
> merged into selinux/dev".
>
> - assumes that the patches weren't dependent on other things in that
>   series
>
> - assumes that Paul doesn't lose the patch ;) Not a very trusting
>   soul, sorry.
>
> Traditionally when this happens I hang on to the mm.git copy until brooni=
e
> says "duplicate!", just to make sure it's safe.  I'll come up with a
> less disruptive way of doing this check-it-didnt-get-lost thing.

I'm sure Andrew sent an email when he merged the patches into his
tree, but I didn't see any comments in the patchwork series saying
they had been picked up so I merged them last night while trying to
make a dent in the review backlog.  My apologies for the confusion.

Regardless, both are now in the selinux/dev branch and will be sent up
to Linus during the next merge window.  Please note the small tweak to
the selinuxfs/mmap patch's subject line.

7826de2fcd50 selinux: convert selinuxfs mmap hooks to mmap_prepare
cae5ac463902 selinux: convert VMA flag tests to use vma_flags_t

--=20
paul-moore.com

