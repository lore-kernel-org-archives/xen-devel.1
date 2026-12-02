Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D42F2606A322
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=LKhQqiT1
Received: from list by lists.xenproject.org with outflank-mailman.1511113.1703579 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYsBF-0004gP-IH; Wed, 02 Dec 2026 21:48:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511113.1703579; Wed, 02 Dec 2026 21:48:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYsBF-0004gI-Fb; Wed, 02 Dec 2026 21:48:01 +0000
Received: by outflank-mailman (input) for mailman id 1511113;
 Wed, 02 Dec 2026 21:48:00 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <mjt@tls.msk.ru>) id 1xYsBC-0004gC-OS
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 21:48:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYsBC-001pvG-5C
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 22:47:58 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <mjt@tls.msk.ru>)
 id 6b1091c9-8faa-0a2a0a5109dd-0a2a4502bd54-36
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 22:47:57 +0100
Received: from [212.248.84.144] (helo=isrv.corpit.ru)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <mjt@tls.msk.ru>)
 id 6b10920c-4900-0a2a45020019-d4f854909633-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 22:47:57 +0100
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 0E7921EC26E;
 Thu, 03 Dec 2026 00:47:56 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id D484D46E686;
 Thu, 03 Dec 2026 00:47:55 +0300 (MSK)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=202602 header.d=tls.msk.ru header.i="@tls.msk.ru" header.h="Date:Subject:To:Cc:References:From:In-Reply-To"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
	t=1796248076; bh=0vMdSrmT7D5DLFrnNtoqHarLqShSFPI4tOOsywOoakI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=LKhQqiT1jqHPq/vz2UcVQ0iCNXNqnjm59muZOZoeSsx982vwRE4hRU3TXQ9O+Fkro
	 gpwUTeloyu5XlCL4QBD3ckOz+hm6O4hAwhV/rMkaPKC8sG4HIKfJCk/OvkxKcihFnH
	 TT/FzE9gO4o7+AlHOQQaVA5BDjEoc98sGVAwCKVVO2t3jJTcdNVm+aZ+42x6Q8KcMx
	 SEC6Mdol3Qc8QvMLW40gbciPGFHAmEP/QjiUVuzXvaMpnEMgtrLieZD28CGNBnozmV
	 Lr3DLLuewHkQYoruA/gqlNwknl0Jv+osIFbcbkhdqXL/R01ICnarleNQUqJxCL8o/T
	 9YCCjeTDqMvxQ==
Message-ID: <dacba9ce-4692-4393-9414-ae8f5f8b204e@tls.msk.ru>
Date: Thu, 3 Dec 2026 00:47:55 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 00/21] xen queue
To: David Woodhouse <dwmw2@infradead.org>, qemu-devel@nongnu.org
Cc: xen-devel@lists.xenproject.org, kvm@vger.kernel.org,
 Paolo Bonzini <pbonzini@redhat.com>, Peter Maydell
 <peter.maydell@linaro.org>, Paul Durrant <paul@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony@xenproject.org>,
 "Edgar E . Iglesias" <edgar.iglesias@gmail.com>,
 "Michael S . Tsirkin" <mst@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Marcelo Tosatti <mtosatti@redhat.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Jason Wang <jasowangio@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Hui Peng <benquike@gmail.com>, Mark Syms <mark.syms@citrix.com>,
 Feifan Qian <bea1e@proton.me>, David Woodhouse <dwmw@amazon.co.uk>,
 QEMU Stable <qemu-stable@nongnu.org>
References: <20261130143619.219423-1-dwmw2@infradead.org>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261130143619.219423-1-dwmw2@infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1796248077-F27956C6-3A96EC32/0/0
X-purgate-type: clean
X-purgate-size: 3881
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 17:35, David Woodhouse wrote:

> KVM/Xen fixes for 11.2
> 
> Round up a bunch of open tickets in time for the 11.2 release. As noted in
> https://lore.kernel.org/all/20261124232247.23169-1-dwmw2@infradead.org/ I
> used AI for almost all of this. I was hoping the policy change would go in
> first, but I'm offering these for inclusion in time for 11.2 anyway.
> 
> Most notably, this fixes:
> 
>   • CVE-2026-61403: xen_xenstore get_req() copies a full header length
>     regardless of how much was already consumed, so a guest feeding the
>     header in two parts overshoots req_offset and the next length
>     calculation underflows: a guest-controlled linear heap overwrite.
>   • CVE-2026-123069: the per-vCPU Xen timers survive ACPI ejection of
>     their vCPU, with the freed CPUState as the callback opaque.
>   • CVE-2026-123070: PHYSDEVOP_eoi and irq_status_query index the PIRQ
>     tables with no bounds check (OOB read).
>   • CVE-2026-123071: the xen-console output trim underflows when the
>     frontend sets a small enough 'limit' — up to ~2 KiB of
>     guest-controlled bytes written *before* the buffer.
>   • CVE-2026-123072: xen-9p-backend re-reads the guest's ring indices
>     after validating the request, so the iovecs can reach up to 1 MiB
>     past the end of the ring mapping (OOB read, disclosable via Twrite).
>   • CVE-2026-123074: grant copy segments weren't validated against the
>     page size. I don't believe this one is guest-reachable in-tree
>     (xen-block already bounds its segments), so this is hardening to
>     match Xen's GNTST_bad_copy_arg.
> 
> ----------------------------------------------------------------
> David Woodhouse (21):
>        hw/xen: Fix partial request header handling in emulated XenStore
>        i386/xen: Don't resample GSI when per-vCPU upcall vector is in use
>        i386/xen: Free Xen vCPU timers when a vCPU is destroyed
>        hw/xen: Publish backend features before setting state to InitWait
>        hw/i386/kvm/xen_gnttab: Fix error handling in xen_be_gnttab_map_refs()
>        hw/xen: Validate grant copy segments against the page size
>        hw/i386/kvm/xen_evtchn: Validate PIRQ numbers in physdev operations
>        hw/i386/kvm/xen_evtchn: Fix off-by-one in do_remove_pci_vector()
>        i386/xen: Don't inject event on invalid port in qmp_xen_event_inject()
>        hw/i386/kvm/xen_evtchn: Reuse existing backend port in find_be_port()
>        hw/i386/kvm/xen: Don't leak gnttab handle on reset
>        hw/i386/kvm/xen_xenstore: Apply offset before truncation in xs_append_strings()
>        hw/char/xen_console: Fix buffer trim when size exceeds twice the limit
>        hw/9pfs/xen-9p-backend: Use validated snapshot for request iovecs
>        hw/9pfs/xen-9p-backend: Validate the request header size field
>        hw/9pfs/xen-9p-backend: Validate frontend-supplied connect parameters
>        hw/9pfs/xen-9p-backend: Close event channel handle on disconnect
>        hw/net/xen_nic: Bound the TX and RX rings' producer index
>        hw/xen: Bound the rep count of PIO and MMIO ioreqs
>        hw/i386/kvm/xen_evtchn: Hold port_lock for whole of bind_pirq_op
>        hw/i386/kvm/xen_evtchn: Allow unmapping an emulated MSI PIRQ
Ok.  From this list of 21 patches, which ones should *not* be picked up for
the active qemu stable series?

I'm not sure about the following:

  i386/xen: Don't resample GSI when per-vCPU upcall vector is in use
  hw/xen: Publish backend features before setting state to InitWait
  hw/i386/kvm/xen_evtchn: Hold port_lock for whole of bind_pirq_op
  hw/i386/kvm/xen_evtchn: Allow unmapping an emulated MSI PIRQ

should anything from these 4 be picked up?

The rest seems to be something which should be in current stable series.

Thanks,

/mjt


