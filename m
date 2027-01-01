Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C685D606A31F
	for <xen-devel@archiver.kernel.org>; Fri,  1 Jan 2027 17:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=invisiblethingslab.com header.i=@invisiblethingslab.com header.a=rsa-sha256 header.s=fm1 header.b=rbhk20Am;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BmH/ehdv
Received: from list by lists.xenproject.org with outflank-mailman.1554448.1725121 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjgiP-00004t-T5; Fri, 01 Jan 2027 17:46:57 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1554448.1725121; Fri, 01 Jan 2027 17:46:57 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjgiP-0008WR-Nw; Fri, 01 Jan 2027 17:46:57 +0000
Received: by outflank-mailman (input) for mailman id 1554448;
 Fri, 01 Jan 2027 17:46:57 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <val@invisiblethingslab.com>) id 1xjgiP-0008V1-7L
 for xen-devel@lists.xenproject.org; Fri, 01 Jan 2027 17:46:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjgiO-0003uW-KS
 for xen-devel@lists.xenproject.org; Fri, 01 Jan 2027 18:46:56 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <val@invisiblethingslab.com>)
 id 6b37e64b-8faa-0a2a0a5109dd-0a2a450b881e-32
 for <xen-devel@lists.xenproject.org>; Fri, 01 Jan 2027 18:46:56 +0100
Received: from [103.168.172.158] (helo=fhigh-a7-smtp.messagingengine.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <val@invisiblethingslab.com>)
 id 6b37e68f-c87a-0a2a450b0019-67a8ac9eed79-3
 for <xen-devel@lists.xenproject.org>; Fri, 01 Jan 2027 18:46:56 +0100
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
 by mailfhigh.phl.internal (Postfix) with ESMTP id 81CAF14001E9
 for <xen-devel@lists.xenproject.org>; Fri,  1 Jan 2027 12:46:55 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-02.internal (MEProxy); Fri, 01 Jan 2027 12:46:55 -0500
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 1 Jan 2027 12:46:52 -0500 (EST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=fm1 header.d=invisiblethingslab.com header.i="@invisiblethingslab.com" header.h="Cc:Content-Transfer-Encoding:Date:From:In-Reply-To:Message-ID:MIME-Version:References:Subject:To"; dkim=pass header.s=fm1 header.d=messagingengine.com header.i="@messagingengine.com" header.h="Cc:Content-Transfer-Encoding:Date:Feedback-ID:From:In-Reply-To:Message-ID:MIME-Version:References:Subject:To:X-ME-Proxy:X-ME-Sender"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	invisiblethingslab.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to; s=fm1; t=1798825615; x=1798912015; bh=7sBdL+S2JXmGbpUTDW1tB
	p15+RNx5EhqITcxN6mSStQ=; b=rbhk20Amzx4NM3VXuuyeP3JXRiuXHh6IoXk7W
	G6NhMgK2agP8dTv8Hrr2IvKEanjTq9ExWES2rDv1k8DchCj5RqBiPsyJFdO0ivjd
	s82PaSKIommFsPLMYG/w58roJxijiIiLF8nDyyKdOU8+s+KrMt5IASX7V/Bjm8cs
	/LwvcjL0j69VUYhGL9rhbVCAds85DrlpNyFYfy+nVDH5IGE2TAKg2BXv89UgrRRA
	l9WixpRk2C+v+7NESoOEW8Do9rtCZTFyuxkrF5GEPppAdSJiPV4aiPYm429DS6TL
	ljoUeXgb3uDcI1sSjQtsUJ31smXAiFGHHDW5OyK6brCORzPhw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798825615; x=1798912015; bh=7
	sBdL+S2JXmGbpUTDW1tBp15+RNx5EhqITcxN6mSStQ=; b=BmH/ehdvgDuQ7xmmk
	MfBtV8Xul08t/PVEUQ7wT/3/j5VBIXNwp+PS3Oy81mdv+Kp3Y3YeFDhbVDa2NYF4
	JVtKgM5r/JtiPQ//x+CH9oohP/Ev7s7rCq/gVdcPpuUSpb3I2AXrSPsBQolbeZmQ
	6OL07juAEAPci2o+RS20BER+JtWeHq/rIcBwUZUhgrATy+DfopEIZ+280PMX31CP
	2aYv9GGQvMHLCTJfgF/XLwuJNbKv9O7kyaRIGfy00jQ1Q6ToJF2QYDF/cOKcD1/H
	74de/9l9kTuvL9xawWgzqWxfxPmw2wUpnyLNlRnpFeWvEv9oezDbcrnFCTZ2RIAF
	sB9zg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=invisiblethingslab.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798825615; d=invisiblethingslab.com;
	mf=PHZhbEBpbnZpc2libGV0aGluZ3NsYWIuY29tPg==;
	rt=PHhlbi1kZXZlbEBsaXN0cy54ZW5wcm9qZWN0Lm9yZz4=;
	s=fm1:rsa-sha256:jaK53KXEc95s7cvoyJDRFttdLiyZYwytYr6oJZExBM876vZ
	bA0LAgbCITArz+YIryWvDpbmqd9b7rQ1mXWBjtTZQXJ96Dni9oGNmBW7rn93gnNg
	AXznhwKRfPjakybw7XIdbxA/VCBoUPuTWUnAzagqZLV695bQs+CDHL4YyUAXI+RY
	91HwolWu6tTSXz4ThheyVS9L5WAMMR8bGZ2TKk9e5Qq6ETTVzhVTZmaEupMh4E5E
	0XycY7BZY74Nm83yjwvzbcwx/+eLcM1YrQE93f18AzKFn+73zSrvXsdM64Gi7077
	REw9e0D6KNPkNHV8h1hS37wVZV8eAS/fSomZ5mA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:UJ4OgSQeH90EXZmnKqP1nJ6m/WW+Db1CQyXBkKlOVaw=:ll1qmWIQwoJyv86++n9BBqb6cgUXIanPFdVju91ppt8=;
X-ME-Sender: <xms:j-Y3aydY4wrBMxZnmximDdpwLF1-QrSrrdMh7ASX7XQVxhnWGkFEfg>
    <xme:j-Y3a5t14XNvdWHLYJxxwEoKr1pIzxfuO7muezM5rTpv_mwQPiipWgxXGMza1Eye1
    zq8Tsq4F4uYBzhebluMVZWQXgi16Y9IVySPwfafi6_vWmYznA>
X-ME-Received: <xmr:j-Y3a2JIUlmX2e69tWU64n_PS4ASK90XRRS_vt0MXIpOLOjNm-FIV8nPiUaqBfyT9lv6_ECT89QasrENT1uctVFBWA4JtA>
X-ME-Proxy-Cause: dmFkZTGD24/jYJ3DGBRGSJTwaMbk+uoSjabn+F/OZxaTFQtIqvu/UOxLC2mKFJwRSR1WB7
    kJ83bTBsKJ1u1xjtWzehKrQ/DKxZoHxG9ccBXqSWM6B9/BJ+6brylDUO7xIY6ASCQ7PLrw
    9zib6egeUNf43xMlUo8IQGYHpAZlEJi4XfUWNp9Iqnr3te+H6zZakOWoWOtuYgaE+riNbM
    SqYW3Wl8dwDEAAVx7dEQwW5Y6/16YVsWBIDThP9aoJ3XpmRXXCUljZduLx2gBcuQrKvxhl
    l0BrdcQQjZDvpMKR155I/r5/m3hzYp7BBu+sLiXuWOdrjj+Qciiy0o69d1mQTzGZtWuibt
    jJvANxSYnVybHI6qz4VgJX+5FHf8kIyMy2l+jLHuKPbgnmwvHCcEITboUiWHFC7yAaawc0
    J1PA2g/btE5wrvmNV5XJjVtKep2X+ias7+RE3oIEIO78tsNfJpNA5yFt9kn4dfpkeK4DsI
    Keyi/7y7lLN1LypzpVhVpisyl8Ph1Qd/FOS4UNngdMPQOd3bmaJZz76nTGnCQkHLP7WGGY
    CjN9vCP7dpqQcKR4BDXnxfolmX2vr+FuQqxKbBVPlnZD9kgS9tToMKmEbYnYgYvfqHp+B+
    mTHA/a5omtYicvIeL+jpYinWLiXvRmuQMqcTqAQGi8a0j7nzJxHy7pJXoLZw
X-ME-Proxy: <xmx:j-Y3a1Yr4HJa6wGO7jJ1LZ2eY-BF7VYCuXJNYphTXskQciVLHPBjLg>
    <xmx:j-Y3axn_KQgKxjlJn8ZMWQmMaPLEDzKbeiQgTu1YI1Sk2yuvknA5ug>
    <xmx:j-Y3a7WbiC08GduYZ32JnidM0o4i0x4lfsxI_peNdvjVgCETJjKwGw>
    <xmx:j-Y3azIpCT5k_8LfWogH2YKAKwoxU7o5i3c03OB1fYd-fIcRsWi7og>
    <xmx:j-Y3a4Gc1KicxH6LXmHPgTT3_roNm0lKYTavfkTKT6dnS-u3N3DW2h6k>
Feedback-ID: i001e48d0:Fastmail
From: Val Packett <val@invisiblethingslab.com>
To: 
Cc: Val Packett <val@invisiblethingslab.com>,
	=?UTF-8?q?Marek=20Marczykowski-G=C3=B3recki?= <marmarek@invisiblethingslab.com>,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	Boris Ostrovsky <boris.ostrovsky@oracle.com>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Oleksandr Andrushchenko <oleksandr_andrushchenko@epam.com>,
	Jiqian Chen <Jiqian.Chen@amd.com>,
	Huang Rui <ray.huang@amd.com>,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 3/5] xen/privcmd: prevent ioeventfd ioreq race with userspace frontend
Date: Fri,  1 Jan 2027 14:45:50 -0300
Message-ID: <20270101174635.42972-4-val@invisiblethingslab.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101174635.42972-1-val@invisiblethingslab.com>
References: <20270101174635.42972-1-val@invisiblethingslab.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-42698a/1798825616-F4D7864D-0513BE89/0/0
X-purgate-type: clean
X-purgate-size: 1607
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ioeventfd_interrupt operates on an ioreq region shared with the userspace
process responsible for the virtio layer (vhost frontend), handling only
a specific request (VIRTIO_MMIO_QUEUE_NOTIFY) with a kernel fast path.

The handler code was racy, as the userspace could've taken the request
for itself (on another core) by the time the kernel reached the locked
section. If both userspace and kernel start handling the same request,
the state becomes inconsistent, resulting in double or missed events
being sent to the guest. Fix by rechecking the ioreq state under the
spinlock.

Fixes: f0d7db7b3324 ("xen: privcmd: Add support for ioeventfd")
Cc: stable@vger.kernel.org
Signed-off-by: Val Packett <val@invisiblethingslab.com>
---
 drivers/xen/privcmd.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/xen/privcmd.c b/drivers/xen/privcmd.c
index ee4ea01692bb..af78d04c980a 100644
--- a/drivers/xen/privcmd.c
+++ b/drivers/xen/privcmd.c
@@ -1197,7 +1197,9 @@ static irqreturn_t ioeventfd_interrupt(int irq, void *dev_id)
 
 	spin_lock(&kioreq->lock);
 	list_for_each_entry(kioeventfd, &kioreq->ioeventfds, list) {
-		if (ioreq->addr == kioeventfd->addr + VIRTIO_MMIO_QUEUE_NOTIFY &&
+		/* Check state again under lock to avoid racing userspace */
+		if (ioreq->state == STATE_IOREQ_READY &&
+		    ioreq->addr == kioeventfd->addr + VIRTIO_MMIO_QUEUE_NOTIFY &&
 		    ioreq->size == kioeventfd->addr_len &&
 		    (ioreq->data & QUEUE_NOTIFY_VQ_MASK) == kioeventfd->vq) {
 			/* Finish reading the request before claiming it. */
-- 
2.56.1


