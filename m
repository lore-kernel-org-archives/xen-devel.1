Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55099606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:52:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lITpsKcF
Received: from list by lists.xenproject.org with outflank-mailman.1535530.1716260 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdymn-0008K4-3r; Wed, 16 Dec 2026 23:51:53 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1535530.1716260; Wed, 16 Dec 2026 23:51:53 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdymn-0008Jx-0U; Wed, 16 Dec 2026 23:51:53 +0000
Received: by outflank-mailman (input) for mailman id 1535530;
 Wed, 16 Dec 2026 23:51:51 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gabi.qs.mail@gmail.com>) id 1xdyml-0008Jq-Jq
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 23:51:51 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdyml-004Buc-0f
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 00:51:51 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b2323a4-bab6-0a2a0a5309dd-0a2a4508ccdc-40
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 00:51:50 +0100
Received: from [209.85.128.41] (helo=mail-wm1-f41.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b232416-f659-0a2a45080019-d1558029c9b6-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 00:51:50 +0100
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bd46dde6e3so966145e9.3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 15:51:50 -0800 (PST)
Received: from ws-fedora.tail006fee.ts.net (cm-93-156-217-168.telecable.es.
 [93.156.217.168]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfcacd4sm138484785e9.9.2026.12.16.15.51.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:51:49 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797465110; x=1798069910; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q4X4goEC337cmbqMc8GClnjuaiRsFBqu3To/tTY05uQ=;
        b=lITpsKcFMVrubu5ahfF7RkXkBmLBU6KxHFXrp5Fn5Kan+lRRCmTPdMl+YON0c963Uu
         gRR0PR8ZCMHKG5IwAuGNwhyfKMW5HrHCFl+tnPwxLdMxaGpAvX/IsyzanTO1xzzIG/4F
         Aq+BZnPlXRzRJK3LJYsWiAoAjT6g/3Gy44qIAT81f9j38GnlLy9hQS5HUowofWdCTj+1
         ihzA9W/zrU6tYyUyWO4LBQKJN6grcp4zm9FUUnCGdP4n2FUKqrHXBwWA/L0+Ajasay6C
         prJpQCRi0k5rzsr/GTs3Sm/ZZUjubeisyY3Oc5c8TsA+YIjyimOIrIC6MRXNFDGd7XB4
         urEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797465110; x=1798069910;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q4X4goEC337cmbqMc8GClnjuaiRsFBqu3To/tTY05uQ=;
        b=TuyUJGa+DioaV6m6/hU746D01y1A+hef3wRCDGXFxNAMVOTpEL2zerPG9h2LqGY4Pk
         XBi27LyhU6tTNMkbjl6UTQ2LATlK/OYmL5wvCOL0WcydCq1p2jAvwDncCK6AAmxTynbW
         2JKx0YoVhpSR6+VP9Yi+t7EAJl5i7+PvSj5xsWCvgNfUNs99WSWsEZfgB9khDRVPbQ8L
         VCy7NzwuGEllsY52/NlCbv2FL34O8bmXS/NkEGbxJ2ERO3hrOh3aQVkCdTCHp+EmyMMe
         J6Z9Ib0cT8iIaBFyi1fGS9eXKMtqSfSLN4I8bvjCIZwOEy9A50Ou12kpmYOJ6kiv31n2
         9LAQ==
X-Gm-Message-State: AB4q+uFKL4FoTIWZc3TKo1ke0dS9XqG21kLH1dtPmnf9iNh+Qwqe7Dqw
	4xYKQwlco48qK7jqH+SNeZ1Za4dIfhKNf8WNRxPX+5u6GOXGeTj5mjGMM2DTlkJV
X-Gm-Gg: AZFdTZdYpX2RlPzcqxux0Wdx8c9aJFnUSRjDeKOEvvqBW87UfsqV8PcFjTnxizRGyPc
	S0y1etmQ3K7tF6KpuZ4raUetGWf1HBCtVAl+9p9StzFMvSW/BQxV0lU1flJh5EPsK8IdS+kV+ef
	HvA9917Ha1IFyaIfE7ac6DZIBQpBVV/r5jszW0hSb+U0RQ2VO5nI7OvHFW5gqfNweuPBNKcAQfl
	x6CqCiwd/L2MnS2PuXLbZMGNH+9pRTtEgW2spLRn4iFUekmV5wBeqqRDf7K7DM/dOr1XZ4ZZtwq
	dMAlTVifYkH89fBJ0t73hI97iQDnotqUEsHDw54+pWdo5oy7RZYxvxNVvMe1m+ppEXKRk8xDo6M
	OG4hkL72/qJhRF1c+RpT2ogA1tWud9+kf0FPIdg0vC5/aL6xw0R55Udl1rV9z4FoNJg7gtJs2Kw
	gB7m2qtfNVB09QkkjwN2XcPiPY+/stTB4efyXXDYGtnmYdR7rU4S9C8mcFXgFuN6yUqI87vXp70
	63Rg3cYnmwFrAqePTeWwukHyJdPegjwIkYBFZSxYbl+enIFADCXFJDlLh5YYkwyxfU4n+o5b1Ao
	ADEOjknRcVGJQn8EVm6PrV/tmqxn4iaiJNv30/y5zNoU0n4ezJxHnrZXA9hiA77EKOyxfsSZGko
	I9UHmWluOxxJstkDG7yacUtCILnw/L/M=
X-Received: by 2002:a05:600c:4f11:b0:4bc:2f60:29e9 with SMTP id 5b1f17b1804b1-4bd9e0fdda0mr1023845e9.18.1797465110370;
        Wed, 16 Dec 2026 15:51:50 -0800 (PST)
From: =?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: =?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH 0/2] xen/arm: avoid updating the timer lines on every trap
Date: Thu, 17 Dec 2026 00:50:52 +0100
Message-ID: <20261216235054.99881-1-gabi.qs.mail@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1797465110-CDD4887B-6FC37E08/0/0
X-purgate-type: clean
X-purgate-size: 3212
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

Following the latency concerns in the new vGIC GICv3 thread, I
started looking at the work the new vGIC does on every trap.

vtimer_update_irqs() is called on every trap to update the line of
both timer IRQs, even if the trap is unrelated to the timers. This
forces the IRQ lookup, its irq_lock and the injection check twice per
trap, adding overhead to every exit.

This series moves the virtual timer update to vgic_prune_ap_list() and
to when the IRQ is enabled, and the physical timer update to the
CNTP_* write handlers. Therefore, vtimer_update_irqs() isn't needed
anymore and is removed.

I started with this instead of the hardware mapped vtimer rework or
reducing the GICH MMIO accesses, which I plan to look at after this
series, because I prefer to deal first with the small stuff, which is
independent and easier to review. The new vGIC in staging only supports
GICv2, but the code touched here is common, so it also helps GICv3.

For the measurements I used a Raspberry Pi 4 Model B (GICv2). I built
Xen with GCC 16.2.1, CONFIG_NEW_VGIC=y, CONFIG_SCHED_NULL=y and
CONFIG_DEBUG=y. The board boots Xen directly from the Raspberry Pi
firmware, which needs a small local change in the DT boot module
parsing. It doesn't touch any GIC code. Xen runs with:

  dom0_mem=512M dom0_max_vcpus=3 sched=null

dom0 and the domU both run Linux 7.4-rc4. The domU has its own pCPU
and only a busybox initramfs, so nothing else runs while measuring:

  name    = "lat"
  kernel  = "/root/lat/Image"
  ramdisk = "/root/lat/initramfs.cpio.gz"
  extra   = "console=hvc0"
  memory  = 256
  vcpus   = 1
  cpus    = "3"

Inside the domU I loaded a tiny module that does a null hypercall one
million times, reading CNTVCT_EL0 around each call:

  preempt_disable();
  for (u64 i = 0; i < reps; i++) {
      start = read_cntvct();    /* isb; mrs cntvct_el0 */
      version = HYPERVISOR_xen_version(XENVER_version, NULL);
      end = read_cntvct();
      delta = end - start;
      total_ticks += delta;
      if (delta < min_ticks)
          min_ticks = delta;
  }
  preempt_enable();

Interrupts are left enabled on purpose. If they're masked, the virtual
timer fires during the loop and is never handled, so its IRQ stays on
the ap_list and every exit also syncs the LRs.

I loaded the module five times on each build and all runs gave the
same result:

  staging:          average 1916 ns, min 1888 ns
  staging + series: average 1043 ns, min 1018 ns

That's 873 ns less per exit. Both builds have debug=y, though, so I
guess the numbers will be lower on a release build.

Best regards,
Gabriel

Gabriel Quintáns Souto (2):
  xen/arm: new vgic: avoid updating the vtimer line on every trap
  xen/arm: vtimer: avoid updating the phys_timer line on every trap

 xen/arch/arm/include/asm/vtimer.h |  1 -
 xen/arch/arm/traps.c              |  1 -
 xen/arch/arm/vgic/vgic-mmio.c     |  9 ++++
 xen/arch/arm/vgic/vgic.c          | 40 ++++++++++++++++
 xen/arch/arm/vgic/vgic.h          |  1 +
 xen/arch/arm/vtimer.c             | 77 +++++++++++--------------------
 6 files changed, 78 insertions(+), 51 deletions(-)

-- 
2.56.1


