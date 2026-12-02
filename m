Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47866606A322
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 23:21:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=okza3f2+
Received: from list by lists.xenproject.org with outflank-mailman.1511190.1703610 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYtd4-0003mm-84; Wed, 02 Dec 2026 23:20:50 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511190.1703610; Wed, 02 Dec 2026 23:20:50 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYtd4-0003md-2W; Wed, 02 Dec 2026 23:20:50 +0000
Received: by outflank-mailman (input) for mailman id 1511190;
 Wed, 02 Dec 2026 23:20:48 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xYtd2-0003lm-9M
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 23:20:48 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYtd1-0020ix-5U
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 00:20:47 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10a7c8-2eae-0a2a0a5409dd-0a2a4509a48c-6
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 00:20:47 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10a7cd-be1a-0a2a45090019-aceafc1faa1e-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 00:20:46 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A1B2D43D89;
 Wed,  2 Dec 2026 23:20:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66DD91F00893;
 Wed,  2 Dec 2026 23:20:43 +0000 (UTC)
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
	s=k20260515; t=1796253644;
	bh=5xFL8dY3MOiqa8lKM3WyZF3xPoXIqBz8V6vhYogffy8=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=okza3f2+g21hhQeSOKGJJ4N1trCbpB/78ELYLD3kjJnLUTY2Wr5JMli8XTdfCpkho
	 MFe31jT5CR2UtonqfAf1STzoBUZOQcWhoj2K3uITIdtNmC/wSRM/BDa3BdzA9H9Myq
	 /puCSKFiq6BkPYDALk5LIwRbtLaLt7AZjM/bAnepKxKcGQmzk1Qst+ByjnLoixMqy6
	 5tZCDEZ2JzHq4iInf5RJ0gqok6VlkiOPVU0gb2BZ6k7JRPUNO4AcOUwunXC8gJI5GR
	 xM8Z7oh23C9lpOkxxzUFGWxQ4pnWOKUdZFJwFJ/Z3jhBkly41+AsFnnKxHeqJhIvWG
	 45c3QX8MBZjxg==
Date: Wed, 2 Dec 2026 15:20:42 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: =?UTF-8?Q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>
cc: "Grall, Julien" <julien@xen.org>, "Orzel, Michal" <michal.orzel@amd.com>, 
    mykyta_poturai@epam.com, xen-devel@lists.xenproject.org, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: xen/arm: picking up the new vGIC GICv3 series
In-Reply-To: <DNA86AX6IXWO.332VCMHD6YS3@gmail.com>
Message-ID: <2aa14722-984d-380a-4138-94e62b63c7d8@kernel.org>
References: <CAJ9nuZQAohsJ==XNHQFMFUOHxg7Hv-m35M2e-idEiU0asvcMtQ@mail.gmail.com> <32610359-fd46-4aab-ae48-69297ada5b05@amd.com> <63197857-b1a1-48c7-b5f5-70fb68a35168@xen.org> <DNA86AX6IXWO.332VCMHD6YS3@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-102752669-1796253644=:1012590"
X-purgate-ID: tlsNG-bad1c0/1796253647-3A0C5034-42A95147/0/0
X-purgate-type: clean
X-purgate-size: 2813
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-102752669-1796253644=:1012590
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Wed, 2 Dec 2026, Gabriel Quintáns Souto wrote:
> On Wed Dec 2, 2026 at 11:00 AM CET, Julien Grall wrote:
> > Hi all,
> >
> > On 02/12/2026 07:18, Orzel, Michal wrote:
> >> 
> >> 
> >> On 02-Dec-26 00:52, Gabriel Quintáns Souto wrote:
> >>> Hi all,
> >>>
> >>> The new vGIC only supports GICv2 for now. Mykyta sent a series in 2023
> >>> adding GICv3 support to it [1]. I rebased it on the current staging,
> >>> and with NEW_VGIC and GICv3 it builds and boots dom0 on QEMU.
> >  >>>> Mykyta, are you still working on it? If not, would you mind if I pick
> >>> it up?
> >>>
> >>> If it makes sense to continue it now, I'd split it into smaller series
> >>> and address the v1 comments. Longer term, I'd like to keep working on
> >>> the new vGIC until it can replace the current one.
> >> It's great that you want to help. One thing to pay attention to was that if I
> >> remember correctly we were concerned about the performance of the new vs old
> >> vGIC. Unfortunately I lost the maintainers conversation (Julien, Stefano,
> >> Bertrand?) but I remember doing the IRQ latency measurements on old vs new vGIC
> >> (both v2 and v3) and the latency was much higher in the latter case.
> >
> > Indeed there are some latency problem with the new vGIC. The new vGIC ws 
> > started because the current one is not spec compliant (see below) and it 
> > was difficult to update it.
> >
> > Regarding the issues in the current vGIC, IIRC this were:
> >     * Properly handling level interrupts
> >     * Support I{S,C}PENDR and I{S,C)ACTIVER
> >
> > In the ideal world we want a vGIC that is compliant and have good latency.
> >
> > As a side question, Gabriel/Mykyta, what's your long term aim with the 
> > new vGIC? What are you trying to get out of it?
> >
> > Best regards,
> 
> In my case, there isn't a product or a specific use case behind it,
> I'm doing it on my own since I'm interested in the new vGIC.
> 
> My aim would be for the new vGIC to support GICv3 and eventually
> replace the current one.
> 
> Regarding the latency problems, would it make more sense to look into
> them first, before the GICv3 part?

Hi Gabriel, yes, that could make sense. You can use any ARM board to
measure interrupt latency with both the old and the new vGIC, and you
should see the difference. If you do not have an ARM board available,
you could use the Xilinx boards in GitLab CI: trigger your own pipeline
with a job that measures the latency.
--8323329-102752669-1796253644=:1012590--

