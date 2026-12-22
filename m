Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF8AF606A33E
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:15:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ChE+ds/2
Received: from list by lists.xenproject.org with outflank-mailman.1544831.1719952 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfv1S-0006fC-DR; Tue, 22 Dec 2026 08:15:02 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544831.1719952; Tue, 22 Dec 2026 08:15:02 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfv1S-0006f5-Ap; Tue, 22 Dec 2026 08:15:02 +0000
Received: by outflank-mailman (input) for mailman id 1544831;
 Tue, 22 Dec 2026 08:13:07 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <2024302183046@whu.edu.cn>) id 1xfuzZ-0006ax-8D
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 08:13:07 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfuzY-005kjw-3X
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 09:13:04 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <2024302183046@whu.edu.cn>)
 id 6b2a3104-8faa-0a2a0a5109dd-0a2a4508bd0e-36
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 09:13:02 +0100
Received: from [206.189.79.184] (helo=zg8tmja2lje4os43os4xodqa.icoremail.net)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTP (eXpurgate 4.57.1)
 (envelope-from <2024302183046@whu.edu.cn>)
 id 6b2a310c-f659-0a2a45080019-cebd4fb8c1d1-1
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 09:13:01 +0100
Received: from whu.edu.cn (unknown [10.1.14.8])
 by app2 (Coremail) with UTF8SMTP id Bw4BCgDXzBcJMSprQoOMAA--.31642S2;
 Tue, 22 Dec 2026 16:12:57 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
 by mtasvr (Coremail) with SMTP id _____wBXXl4HMSprprUdAQ--.2293S2;
 Tue, 22 Dec 2026 16:12:57 +0800 (CST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=dkim header.d=whu.edu.cn header.i="@whu.edu.cn" header.h="Received:Received:From:To:Cc:Subject:Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=fBvJ1GQV3pNKRTAIG9lx7V5xU6q/DVPei1k7KW29Nlo=;
	b=ChE+ds/2zxETTxqLa0yQDRbp32W4IbnduUSncaH/AAJxnj+LaDkP05NGoYw+Xl
	pBWCMOqyjxY4UA3XZCTelOZ+tTkg19B0NIGpTNcRE+lXxpS7EvhymAT9Esl/E8sV
	CNdgeBG3kRIYUgzta1unMrKIigJc1hjks6w9NhZ+YJbEc=
From: Keqin Zhang <2024302183046@whu.edu.cn>
To:
 Juergen Gross <jgross@suse.com>, Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
 xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org
Subject: [BUG] xen/pvcalls: deadlock in backend_disconnect() holding
 socket_lock across destroy_workqueue()
Date: Tue, 22 Dec 2026 16:12:56 +0800
Message-ID: <179792717634.243262.9598188321358830915@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID:Bw4BCgDXzBcJMSprQoOMAA--.31642S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxXrykAFyrAr1UCFy8GFy7trb_yoWrKw4DpF
	y3Gr43tr4kArn3Zr9rAa1xWryUZw47Kw13Gw1UGF9ayrsFkr4Yq3yjya1FyrWUKF9rAF4U
	Jw4xKry7CFnFk3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkab7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw2
	0F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I2
	7wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r4xMcvjeVCFs4IE7xkEbV
	WUJVW8JwACjcxG0xvEwIxGrwCY02Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8E
	rcxFaVAv8VW8CwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI
	8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41l
	IxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIx
	AIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4UJVWxJr1lIxAIcVC2
	z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x07jdqXLUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgYJCGspRzUlQQAAsR
X-purgate-ID: tlsNG-c1860d/1797927182-CDD4887B-9700B58E/0/0
X-purgate-type: clean
X-purgate-size: 4619
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

During source inspection of Linux v7.4-rc4 (7cd8495c0f16), I noticed a
deadlock in the Xen pvcalls backend driver when backend_disconnect()
tears down passive socket mappings while holding fedata->socket_lock.

I am sending this as a bug report rather than a patch because simply
dropping fedata->socket_lock around teardown while fedata->irq is still
bound opens concurrent request-ring races, whereas moving
unbind_from_irqhandler() earlier conflicts with work items still calling
notify_remote_via_irq(fedata->irq).

1. Deadlock between backend_disconnect() and __pvcalls_back_accept()
--------------------------------------------------------------------
In drivers/xen/pvcalls-back.c:1003, backend_disconnect() acquires
fedata->socket_lock via down(&fedata->socket_lock) at line 1014 and
iterates fedata->socketpass_mappings (lines 1020-1032), calling
pvcalls_back_release_passive() (line 1030) while still holding
fedata->socket_lock:

  backend_disconnect() (drivers/xen/pvcalls-back.c:1014, holds fedata->socket_lock)
  -> pvcalls_back_release_passive() (pvcalls-back.c:467)
  -> destroy_workqueue(mappass->wq) (pvcalls-back.c:478)

Meanwhile, pvcalls_back_accept() (pvcalls-back.c:754) queues
mappass->register_work (__pvcalls_back_accept) onto mappass->wq.
__pvcalls_back_accept() (pvcalls-back.c:522) calls
pvcalls_new_active_socket() (line 567), which attempts to acquire
fedata->socket_lock:

  __pvcalls_back_accept() (drivers/xen/pvcalls-back.c:567)
  -> pvcalls_new_active_socket() (pvcalls-back.c:316)
  -> down(&fedata->socket_lock) (pvcalls-back.c:372)

If __pvcalls_back_accept() is pending or running on mappass->wq when
backend_disconnect() calls pvcalls_back_release_passive(),
destroy_workqueue(mappass->wq) waits for __pvcalls_back_accept() while
__pvcalls_back_accept() blocks on fedata->socket_lock held by
backend_disconnect().

Note also that backend_disconnect() currently drains
fedata->socket_mappings (lines 1015-1018) before
fedata->socketpass_mappings (lines 1020-1032), so any active
sock_mapping created by __pvcalls_back_accept() during passive
teardown would be added to fedata->socket_mappings after active sockets
were already drained.

2. Why a simple lock-drop in backend_disconnect() is unsafe
-----------------------------------------------------------
In backend_disconnect(), unbind_from_irqhandler(fedata->irq, dev) is
called at line 1035, after the socket teardown loops and up(&fedata->socket_lock)
at line 1033.

1) Dropping fedata->socket_lock while fedata->irq is still active:
   Releasing fedata->socket_lock around pvcalls_back_release_passive() /
   pvcalls_back_release_active() allows the threaded IRQ handler
   pvcalls_back_event() (pvcalls-back.c:896) -> pvcalls_back_work()
   (pvcalls-back.c:868) to run concurrently and call pvcalls_back_bind()
   (line 667), pvcalls_back_connect() -> pvcalls_new_active_socket()
   (line 372), pvcalls_back_accept() (line 734), or pvcalls_back_poll()
   (line 782).  New entries can be inserted into socketpass_mappings or
   socket_mappings after backend_disconnect() finishes draining them and
   before kfree(fedata) (line 1039), causing leaked sockets/workqueues
   and use-after-free of fedata.

2) Moving unbind_from_irqhandler(fedata->irq, dev) before teardown:
   Simply unbinding fedata->irq before draining passive sockets is also
   unsafe because __pvcalls_back_accept() (pvcalls-back.c:584-591) and
   pvcalls_pass_sk_data_ready() (pvcalls-back.c:612-624) write to
   fedata->ring and call notify_remote_via_irq(fedata->irq) before
   mappass->sock is released and mappass->wq is destroyed.

3. Possible fix directions
--------------------------
1) Quiesce incoming frontend requests first (e.g. disable_irq(fedata->irq)
   or mark fedata as disconnecting under socket_lock so pvcalls_back_event()
   stops dispatching new commands), then tear down passive sockets
   (releasing socket_lock around pvcalls_back_release_passive()) before
   active sockets (releasing socket_lock around
   pvcalls_back_release_active()), and finally call
   unbind_from_irqhandler(fedata->irq, dev) before unmapping the ring and
   freeing fedata.
2) Ensure pvcalls_back_accept() / pvcalls_back_poll() / pvcalls_back_listen()
   also do not race with sockpass_mapping lookup-then-unlock against
   pvcalls_back_release() while the event IRQ is active.

I have not reproduced this on hardware; it was found by code inspection
against v7.4-rc4.  Maintainer guidance on the preferred teardown order
would be appreciated.

Thanks.


