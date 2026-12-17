Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB980606A32D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:35:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=n2ehU0pv
Received: from list by lists.xenproject.org with outflank-mailman.1537466.1717017 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeCZu-0005lA-AH; Thu, 17 Dec 2026 14:35:30 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537466.1717017; Thu, 17 Dec 2026 14:35:30 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeCZu-0005l3-7G; Thu, 17 Dec 2026 14:35:30 +0000
Received: by outflank-mailman (input) for mailman id 1537466;
 Thu, 17 Dec 2026 14:35:29 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xeCZs-0005kx-HX
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 14:35:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeCZr-005Poi-Ug
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 15:35:27 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b23f323-2eae-0a2a0a5409dd-0a2a450ab4b0-42
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 15:35:27 +0100
Received: from [79.135.106.97] (helo=mail-10697.protonmail.ch)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b23f32f-f2d2-0a2a450a0019-4f876a61ba8b-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 15:35:27 +0100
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
	s=protonmail2; t=1797518126; x=1797777326;
	bh=Z0vQnsUMoSL6DnoZxYneglL/ppoIVLCEplpEDOG8IrQ=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=n2ehU0pvdfXp0cwgtnnhXpaUR9m0s1580kyn2o1C2lx7bThyfG8ZxBpB7I3bpmCks
	 3DHzQwkfR9CCkWl41ITpiqeD0xYzXzqWtvjf/BZXfBvKAZtuRSLsM9aOHZPP8YXZFW
	 eqRWxJQrFMiTWgEYyq7WMKMn3S9AYod44lYpDs/APWjcWB7RQSsVRTlRH0J/vIy1rj
	 X3PmLwkbbmh8bTZ6+7ohYBcKrca/ZLgJEzooyJiDfnD8tcT1Kn8A1cZUOP2TW31jtt
	 lOfr/Qu35KTYjg7vo/PjxPvZ7UbG4g+G6q1IjhKmvk/ycGuVNOdF7rOFPH12PsJt/D
	 CHX9vu67pLILg==
Date: Thu, 17 Dec 2026 14:35:24 +0000
To: xen-devel@lists.xenproject.org
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Juergen Gross <jgross@suse.com>, Stefano Stabellini <sstabellini@kernel.org>, Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>
Subject: xen/grant-table: deferred_count can drop to -1 and trigger the WARN_ON in gnttab_handle_deferred()
Message-ID: <179751812061.2046108.13718259402211938105@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: cfeb4cbb9d30655f14336cf738be3ed10561f632
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-4011c0/1797518127-58DC7CFC-1FC3E19D/0/0
X-purgate-type: clean
X-purgate-size: 3384
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Guests that panic on warnings can crash on a false WARN_ON() in
gnttab_handle_deferred(). security-misc sets kernel.warn_limit=3D1 in
Whonix and Kicksecure, and Whonix guests on Qubes OS crash in
normal use when qrexec connections close [1]. Reports cover
6.18.31, 6.18.40 and 7.3.9, and the code is the same in mainline.

Whonix guest trace (6.18.40):

    Kernel panic - not syncing: kernel: system warned too often (kernel.war=
n_limit is 1)
    CPU: 0 UID: 0 PID: 3598744 Comm: qrexec-client-v Not tainted 6.18.40-1.=
qubes.fc41.x86_64 #1 PREEMPT(full)
    RIP: 0010:gnttab_handle_deferred+0x2f0/0x320
    RAX: ffffffffffffffff RBX: 0000000000000246 RCX: 0000003704e8c000
     call_timer_fn+0x2a/0x120
     __run_timers+0x1ef/0x280
     sysvec_xen_hvm_callback+0x71/0x90
     </IRQ>
    RIP: 0010:_raw_spin_unlock_irqrestore+0x1d/0x40
     gnttab_add_deferred+0xfc/0x250
     __del_gref+0x9c/0x100 [xen_gntalloc]
     gntalloc_vma_close+0x6b/0xa0 [xen_gntalloc]
     __x64_sys_munmap+0x1b/0x30

The ud2 follows a test of deferred_count loaded into RAX, so the counter
was -1. The timer interrupted spin_unlock_irqrestore() in
gnttab_add_deferred().

gnttab_add_deferred() adds the entry to deferred_list under
gnttab_list_lock, but increments deferred_count only after dropping the
lock. gnttab_handle_deferred() can run then on another CPU,
or on the same CPU when spin_unlock_irqrestore() lets a pending timer
interrupt in and the timer softirq runs on interrupt exit, as in the
trace above. If the other domain has already unmapped the grant, the
handler frees the new entry and decrements deferred_count before the
caller increments it. When that empties the list, the handler finds the
counter at -1 and the WARN_ON() fires. The counter came in with
c04e9894846c ("xen: speed up grant-table reclaim").

Increment deferred_count in the same critical section that adds the
entry, for example right after list_add_tail(), so the handler can't
see an uncounted entry. I'm describing the fix in words because I can't
give a Signed-off-by from a real person, and Stefano asked here on 15
Dec for bug reports with a reproducer. Anyone may write the patch.

The race is rare in normal use. I ran a loop that kills a process while
its gntalloc-shared vchan pages are still mapped by the other domain.
An unmodified 7.3.9 guest ran it for 45 minutes without a warning.
Whonix users see it after hours or days. To widen the window, I added a
test-only udelay(20000) right after the spin_unlock_irqrestore() in
gnttab_add_deferred().

On two guests, 10 minutes each, the loop then gave 21 warnings without
the fix and none with the increment moved under the lock (48,246
deferred grants). With kernel.warn_limit=3D1, the unfixed guest panicked
with the reported message after 19 seconds. The fixed one ran the full
10 minutes. Scripts, full logs and build details for the test
kernels: https://github.com/faycalbaklouti/qubes-os-security-lab/blob/bcc7b=
4564f018ac9d596589d78fcb86ad3fe9743/proofs/QubesOS__qubes-linux-kernel__gnt=
tab-deferred-count/README.md

[1] https://forum.qubes-os.org/t/disp-vm-random-shutdown/42310

Written with AI assistance (Claude Opus 5.5 found the race, ran the tests a=
nd wrote this report, GPT 6.3 Astra reviewed the analysis, the fix and the =
text, and nothing was checked by hand).


