Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60CC6606A31D
	for <xen-devel@archiver.kernel.org>; Sun, 13 Dec 2026 23:14:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Si08jbD6
Received: from list by lists.xenproject.org with outflank-mailman.1529019.1712116 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcsl1-0005Yd-E5; Sun, 13 Dec 2026 23:13:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529019.1712116; Sun, 13 Dec 2026 23:13:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcsl1-0005YS-9q; Sun, 13 Dec 2026 23:13:31 +0000
Received: by outflank-mailman (input) for mailman id 1529019;
 Sun, 13 Dec 2026 23:13:29 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gabi.qs.mail@gmail.com>) id 1xcskz-0005YI-J0
 for xen-devel@lists.xenproject.org; Sun, 13 Dec 2026 23:13:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcsky-00BEyH-Kg
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 00:13:28 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b1f2620-e002-0a2a0a5209dd-0a2a4505da98-34
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 00:13:28 +0100
Received: from [209.85.128.48] (helo=mail-wm1-f48.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b1f2698-4cb1-0a2a45050019-d1558030bcda-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 00:13:28 +0100
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bc3442ac14so9644225e9.0
 for <xen-devel@lists.xenproject.org>; Sun, 13 Dec 2026 15:13:28 -0800 (PST)
Received: from localhost (cm-93-156-217-168.telecable.es. [93.156.217.168])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64a15289dsm6392692f8f.2.2026.12.13.15.13.26
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 13 Dec 2026 15:13:27 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="In-Reply-To:References:Subject:Cc:To:From:Message-Id:Date:Content-Type:Content-Transfer-Encoding:Mime-Version"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203608; x=1797808408; darn=lists.xenproject.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iFdeB25/eFuKNqXKECss7YehQak5vNP9PMLIVCUYciI=;
        b=Si08jbD6sjMfyMQWTfLAqv/mYFkSlOA8MinirTshqwsclpHVbmYg4LUTy9ae+SnN6N
         0KQLig4UiaYWmdTgrkexgP3V91A6LBm/hgQ+gNkDbu54tHvQ0C4pNIrm/DmVgMfpACbm
         B0769hZOpmNsks9vzbNTdpOL6/uTO5HjBqA5Xllu+u4v6xpSqclEmwaQijOd4Goi1Ie1
         OXPPpErqeyGJoKXooMG/EuTft6UTXGuz/TPmVR26DPpZueZ9J2kdCfxTTZqWe3pGAJNq
         Ri3+ZUYDSuk5GWEFsF/3eWHWPPoc4BGsmcmW+ysCzj94XDMKKPGhnvheq25uDERKfvDG
         OpUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203608; x=1797808408;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iFdeB25/eFuKNqXKECss7YehQak5vNP9PMLIVCUYciI=;
        b=0L3aM5EAxZG0/zqEQakaP/xfwC6bXe+Rq94sF7n6OL+vTD+021kIj1WYcPAzqVfWpn
         nt8MLTp2ScWgnc3kSyYJHSGnhJYxWFxLySFSn3Sef1Y3Lizv43l4SsFEB8yAM6xd2Wry
         YidKQm79mUHDKkzfFqO1XP4IrQmW6x2GqVyW+1UYwkJQ1iUj8ZcCbpxTzKQvkloepca9
         T+j162x+qHZKtNEDpI+o9QRvYucwLC3mLd/EMgQDVqUJxNGfZWdeId/MUlZVoQtypCEE
         Rj34nKAnHRCHDRwNo52sCzKB71VpTxuSFtVipQXhpV+bdIwDZWzzK2qGmXSnBnG6v2Rz
         jb+g==
X-Forwarded-Encrypted: i=1; AL+hErGE+DRQa7MuWuPNAyJeCyFSrEWG6vL92+7Ev/sSe/nPZXmQN4vRdbI2a5E3TdE69vzurPf9h3SCIsw=@lists.xenproject.org
X-Gm-Message-State: APuU4Z9R+6Ix60wwl6MsSZ0dOUgHRcufCqeH8GroUnP77YWo0NzceOnK
	Np4X3PNz8acFQ3+e4bncBUIqzkk9oLGC3/DafbaiOe9LvXIWz7oCLJWQ
X-Gm-Gg: AZFdTZeftXCPhSyAVn1SWwY6VmX6afzUPzI+l9I6xpbfvza8ABWWD2vIgen1nBpEeu6
	r5xnD08dS0ACHw8maEWozSdGFfnX1nLFnjK8/7DC69T+Cq+UCNeYzaM1fnH7X1blYrGpfVUrPl5
	5Jwy/tsfdj0O6oUM1u2QwfMQbuuyLcrQu9V3SnrvjsLXu0Nv4h+PHSZ/jMMoxXDcj60ijKqOBUA
	lA47ZqeiCO+0keuItvp7/n3MJX4BrFPtv74i0uen06Umd1jCdP8W5ljv1Nmk/L3zW9IRQ92ftYR
	82kZr85pkN+Ow0TjgMMJhyRQKEqzIEKRGJi9nBAh2hDLtt68wwm/9VMOTe3YSO6spzGA32JulLm
	rT07XGWtxMRdadNcIhNdHVTvhai2FRNrSmVQy6hxq5OZLj0thgrwJp9wX9qeB6HcKbhjpZRoA7K
	Cd21jjEMozUD+s7AOGkZMNUVvcmrZYYzxRI0ZAYNnaRfwo0a+QbkPDU+CXNrMWcr86T8OrRXG8i
	sab5dy0zD4ZJUH11WfxWAQA14+2Gny5CMxDeP5hiwVFf92v5QYVhWRACJRIsb+TPHpyqhvKMTkj
	vbGDlrJ5lpDlVvfkqG9sBJ0EvJKKWAKn2CZcU2mKLGCVaIIFqP6mNx6BobE0V4r0KH8TlwoYxsF
	n9Dvt8RtXl5g5b8yd3LzqzGA3NMC5ag==
X-Received: by 2002:a05:600c:4ece:b0:4bb:be79:2d with SMTP id 5b1f17b1804b1-4bc34d4ee9dmr100342285e9.12.1797203607938;
        Sun, 13 Dec 2026 15:13:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 00:13:25 +0100
Message-Id: <DNJZIAK5V7AJ.365X8J3Z7ESIO@gmail.com>
From: =?utf-8?q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>
To: "Stefano Stabellini" <sstabellini@kernel.org>,
 =?utf-8?q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>
Cc: "Grall, Julien" <julien@xen.org>, "Orzel, Michal"
 <michal.orzel@amd.com>, <mykyta_poturai@epam.com>,
 <xen-devel@lists.xenproject.org>, "Bertrand Marquis"
 <bertrand.marquis@arm.com>, "Volodymyr Babchuk"
 <Volodymyr_Babchuk@epam.com>
Subject: Re: xen/arm: picking up the new vGIC GICv3 series
X-Mailer: aerc 0.22.1
References: <CAJ9nuZQAohsJ==XNHQFMFUOHxg7Hv-m35M2e-idEiU0asvcMtQ@mail.gmail.com> <32610359-fd46-4aab-ae48-69297ada5b05@amd.com> <63197857-b1a1-48c7-b5f5-70fb68a35168@xen.org> <DNA86AX6IXWO.332VCMHD6YS3@gmail.com> <2aa14722-984d-380a-4138-94e62b63c7d8@kernel.org>
In-Reply-To: <2aa14722-984d-380a-4138-94e62b63c7d8@kernel.org>
X-purgate-ID: tlsNG-c201ff/1797203608-F72B32A1-BC8DB833/0/0
X-purgate-type: clean
X-purgate-size: 2934
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 3, 2026 at 12:20 AM CET, Stefano Stabellini wrote:
> On Wed, 2 Dec 2026, Gabriel Quint=C3=A1ns Souto wrote:
>> Regarding the latency problems, would it make more sense to look into
>> them first, before the GICv3 part?
>
> Hi Gabriel, yes, that could make sense. You can use any ARM board to
> measure interrupt latency with both the old and the new vGIC, and you
> should see the difference. If you do not have an ARM board available,
> you could use the Xilinx boards in GitLab CI: trigger your own pipeline
> with a job that measures the latency.

Hi Stefano,

I measured it on a Raspberry Pi 4 Model B, which uses GICv2. My GICv3
board should arrive around Christmas (if Santa behaves), and I'll send the
same measurements on it then.

I don't have a serial adapter yet. I tried booting with U-Boot first, but
debugging boot failures without a console was painful, so I ended up
letting the Pi firmware load Xen and dom0 directly and accessing dom0 over
SSH. That needs a small local hack in Xen so it takes the kernel the
firmware loads as initrd as the dom0 kernel. The change is only in the
device tree boot module parsing.

I ran Xen with sched=3Dnull and dom0_max_vcpus=3D3, and gave the domU a
single vCPU pinned to the remaining pCPU. I then set up the timerlat
tracer inside the domU:

  mount -t tracefs nodev /sys/kernel/tracing && cd /sys/kernel/tracing
  echo 16384 > buffer_size_kb
  echo 1000 > osnoise/timerlat_period_us

First, I kept the vCPU busy with a loop so that it would never leave its
pCPU:

  while :; do :; done & sleep 2
  echo nop > current_tracer; echo 1 > tracing_on
  echo timerlat > current_tracer; sleep 60; echo 0 > tracing_on
  kill %1

After that, I tested it with the vCPU idle, where Xen blocks it on WFI and
there's an extra context switch (initially it was just in case, I didn't
think it really mattered, but I found something unexpected):

  echo nop > current_tracer; echo 1 > tracing_on
  echo timerlat > current_tracer; sleep 60; echo 0 > tracing_on

I got the numbers from the irq lines in the trace:

  awk '/context +irq/{v=3D$(NF-1);n++;s+=3Dv;if(!m||v<m)m=3Dv;if(v>M)M=3Dv}
       END{print "irq n=3D"n,"min=3D"m,"avg=3D"int(s/n),"max=3D"M,"ns"}' tr=
ace

These were the results (latency in us):

  vGIC   case      min    avg    max
  old    running   11.9   12.9   19.1
  new    running   18.1   19.0   41.2
  old    idle      18.8   26.3   31.5
  new    idle      21.4   29.0   33.9

The new vGIC is slower in both cases, by about 6 us on average with the
vCPU running and 2.7 us with it idle. The running case is pretty much just
the injection path, so I'd say that's where most of the extra latency is.
As for the idle case, it's a bit odd that the difference is so much
smaller, so I'll dig into that too. I'll start first with the injection
path and keep you updated.

Best regards,
Gabriel

