Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36F3A606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 20:44:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=qcyZ5sdi
Received: from list by lists.xenproject.org with outflank-mailman.1524877.1710970 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc7To-0006P5-Bu; Fri, 11 Dec 2026 20:44:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1524877.1710970; Fri, 11 Dec 2026 20:44:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc7To-0006Oy-9L; Fri, 11 Dec 2026 20:44:36 +0000
Received: by outflank-mailman (input) for mailman id 1524877;
 Fri, 11 Dec 2026 20:44:34 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xc7Tl-0006OF-Mc
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 20:44:34 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc7Tk-00HII7-Tx
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 21:44:33 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1c609c-2eae-0a2a0a5409dd-0a2a450aea0c-24
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 21:44:32 +0100
Received: from [79.135.106.103] (helo=mail-106103.protonmail.ch)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1c60b0-f2d2-0a2a450a0019-4f876a67f8d5-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 21:44:32 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=protonmail2 header.d=proton.me header.i="@proton.me" header.h="Date:To:From:Cc:Subject:Message-ID:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797021871; x=1797281071;
	bh=W2/UzfKjukm5vyDJNw7QiEefryUZf0AA9OptUWUjrn4=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=qcyZ5sdisYbVvMatGwj4QLnuegkz5qnHV3z5moVsYRdTzVxVtNJXi62OjhtH5LJmy
	 ds6Wkmwj5mALyQf+JQ1CCjcioZ+2CsmXenGVbpuk+v9OTLLNkLt/CxTLDsi6QG7TcQ
	 7rcbCUzxBQu4YIG+EMqTV8EuD8WT8/oRj+z1jwhvwsJsKpLeEkyk1UIqno8JZ8yQ8t
	 EbLJlJCQPRimXq6LyeODouljDz+P6LmiS/r5vCMNk02i40aDmbXc+GufJXfheBHrbn
	 qyPkW/ubtb3egkoCFCoSkXrMmctpfPXNiKJWvUWdfbZYvFWbvC4MARdEWXkwhDrS2+
	 e0Ou/sKx/YZaA==
Date: Fri, 11 Dec 2026 20:44:27 +0000
To: Juergen Gross <jgross@suse.com>, Stefano Stabellini <sstabellini@kernel.org>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, "Borislav Petkov (AMD)" <bp@alien8.de>, Andrew Cooper <andrew.cooper3@citrix.com>, "Ahmed S. Darwish" <darwi@linutronix.de>, Marco Crivellari <marco.crivellari@suse.com>, Rahul Singh <rahul.singh@arm.com>, Viresh Kumar <viresh.kumar@linaro.org>, xen-devel@lists.xenproject.org
Subject: [RFC PATCH 0/2] xen/evtchn: harden BIND_STATIC and add IOCTL_EVTCHN_STATUS
Message-ID: <179702185684.2145175.6463388890604751600@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: af07faf2b9a371f64615ec0ebbcd8eda3311d7dc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-4011c0/1797021872-58FC6CFC-19EDB959/0/0
X-purgate-type: clean
X-purgate-size: 2065
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These two patches allow guest virtual machines to lock /dev/xen/privcmd
to root (and drop xen_privcmd.unrestricted) while keeping unprivileged
userspace vchan daemons working over /dev/xen/evtchn:

1. Patch 1 restricts IOCTL_EVTCHN_BIND_STATIC to CAP_SYS_ADMIN on an
   unrestricted file descriptor, stops bind_evtchn_to_irq_chip() from
   handing back non-EVTCHN or non-refcounted kernel IRQs (which caused a
   failed shared request_irq() to tear down live kernel event channels
   such as xenbus), and preserves positive refcounts in
   evtchn_make_refcounted() when two file descriptors share a static
   event channel.
2. Patch 2 adds IOCTL_EVTCHN_STATUS on /dev/xen/evtchn so a process can
   query EVTCHNOP_status for a port bound to its own file descriptor and
   check peer domain existence (port =3D=3D ~0U) without /dev/xen/privcmd.

Downstream background: https://github.com/QubesOS/qubes-issues/issues/9717

Tested by compiling drivers/xen/evtchn.o and
drivers/xen/events/events_base.o with W=3D1 -Werror on mainline
(b3b75d4f18c4, x86_64) before and after each patch, by building and
booting a Linux 6.18.66 guest kernel on Xen 4.19.6 (Qubes OS 4.3.2) with
vchan/qrexec running without /dev/xen/privcmd access, and with userspace
ASan/UBSan unit tests. Not booted on a mainline 7.4-rc kernel.

I cannot add a Signed-off-by line: I contribute anonymously, and the
kernel requires a known identity. If these changes look useful, please
take them over under your own name.

The patches, commit messages, cover letter and tests were prepared with
an AI coding assistant.

faycalbaklouti (2):
  xen/evtchn: restrict IOCTL_EVTCHN_BIND_STATIC and fix static refcount
  xen/evtchn: add IOCTL_EVTCHN_STATUS ioctl

 drivers/xen/events/events_base.c | 33 ++++++++++++++----
 drivers/xen/evtchn.c             | 57 ++++++++++++++++++++++++++++++++
 include/uapi/xen/evtchn.h        | 13 ++++++++
 3 files changed, 96 insertions(+), 7 deletions(-)


base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
--=20
2.43.0



