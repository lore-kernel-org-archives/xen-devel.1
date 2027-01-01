Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC2A606A31F
	for <xen-devel@archiver.kernel.org>; Fri,  1 Jan 2027 17:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=invisiblethingslab.com header.i=@invisiblethingslab.com header.a=rsa-sha256 header.s=fm1 header.b=jIZzYdaG;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XSsyyXgw
Received: from list by lists.xenproject.org with outflank-mailman.1554447.1725109 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjgiN-0008I1-JX; Fri, 01 Jan 2027 17:46:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1554447.1725109; Fri, 01 Jan 2027 17:46:55 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjgiN-0008Hq-GW; Fri, 01 Jan 2027 17:46:55 +0000
Received: by outflank-mailman (input) for mailman id 1554447;
 Fri, 01 Jan 2027 17:46:54 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <val@invisiblethingslab.com>) id 1xjgiM-0008G9-1u
 for xen-devel@lists.xenproject.org; Fri, 01 Jan 2027 17:46:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjgiL-000fkP-EV
 for xen-devel@lists.xenproject.org; Fri, 01 Jan 2027 18:46:53 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <val@invisiblethingslab.com>)
 id 6b37e600-e002-0a2a0a5209dd-0a2a4509921a-46
 for <xen-devel@lists.xenproject.org>; Fri, 01 Jan 2027 18:46:53 +0100
Received: from [103.168.172.150] (helo=fout-a7-smtp.messagingengine.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <val@invisiblethingslab.com>)
 id 6b37e68c-be1a-0a2a45090019-67a8ac96b07d-3
 for <xen-devel@lists.xenproject.org>; Fri, 01 Jan 2027 18:46:53 +0100
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
 by mailfout.phl.internal (Postfix) with ESMTP id 51673EC067C
 for <xen-devel@lists.xenproject.org>; Fri,  1 Jan 2027 12:46:52 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-02.internal (MEProxy); Fri, 01 Jan 2027 12:46:52 -0500
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 1 Jan 2027 12:46:49 -0500 (EST)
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
	:to; s=fm1; t=1798825612; x=1798912012; bh=A/2mooYLIcsZvKsFbg4ab
	PzSU2P9LkgzPmz2yM9M2zs=; b=jIZzYdaGS27pFoiiUQ/qXq+roDVmdNm7chFk4
	xJbFlbUYmzZQQj3a2i2bcPv8TpTDrwRJFvmNJiJhMLUXNZyUBDWUVP65sccckIPJ
	J4LHtqlAiLgCLcyZdwKzVe+41lPN/kYgP+DQaE2qtNY4sf7KvDH0yMABCiHAiE2Y
	yxwcDH0s2UZhYQ/GQf6nPKQnCzW1UsbdsblqZfr7QRPNw/J5LTIoimBB1gJiWYww
	jQTID1AwLb+tzZ0cEWLWCEDjZ3bd/UrtgUeeJgygY9AqLAzOy1cFlHO6E5Hae4Rf
	lgMkT1D22FVIasW2oRyBM3YPb+pyTT2xZIhp+65e2uWPXlqaw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798825612; x=1798912012; bh=A
	/2mooYLIcsZvKsFbg4abPzSU2P9LkgzPmz2yM9M2zs=; b=XSsyyXgwS7ro/5Gbp
	B5Etsb1O2rBZVUQsxOBNmuUCsjBD+NX5Iag/jvEwALwQ3riIZuuVshArMatKvA+2
	UZ9sHYqdDAqhcbdSrYQojVqK90U1GAUu1W47auoJ/StQfL1DPDvOXbO68mk/xFcX
	v8Xw/2gPr4eqIaThi6hyUkcAdj5RjKxCiKiPx3+jXgOOZDqZeT1vqfN57h7Ba6HN
	OJEu7JVcCv/ryz2Tn3IcC/Mq//9+HBxk7AUVYM3z0nyC0WlFRKvbzxhrKMhKbvV2
	zRubCvNqqb4m4RsmhfI+IX9/vjeWGZ29FQbZ0EWfmqAOkSwZfXwIFKGeemf57ZZ1
	IYCNw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=invisiblethingslab.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798825612; d=invisiblethingslab.com;
	mf=PHZhbEBpbnZpc2libGV0aGluZ3NsYWIuY29tPg==;
	rt=PHhlbi1kZXZlbEBsaXN0cy54ZW5wcm9qZWN0Lm9yZz4=;
	s=fm1:rsa-sha256:ITShwttnOiFvTM1jw0k4Dc0YX9HnVFuonHQDiMCgqR8WIuI
	QYx5BAIiFFmLAuI7/izlqj8VfZkLO8QXdxuSmGD4ZcLRG74FPGyV4RE5n4Rt21bq
	+wtTxaAxQN98dqhXhAqzC3zhNLl9QnZLi3rFDWJmVmvTAtw7g67Hd0M7mLTm6OaW
	G41kT94hmeMjQS1gGm3oDtM2FbWc6S0TfdBrSFBDJbTVKZ/j6ZP4w0QPjWjpL0Rx
	/pd3k1lBOHmzQSvOS2rBSYwJ0oMblB9JCsZDBSXcsVpi/UF7amKrAP0aZfVGleD8
	2IadjDxtMFkn6Cp8yeVVkO3yLEfGcN3j8pOZZyQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:cqxekX7tcUxSL0fLZkUoIkp6h5LjLQHm5HQV32rKj9A=:a9zFcz2zMB3PaxdQGmDnKK/88S4VOFH0uuHIXuYeFmA=;
X-ME-Sender: <xms:jOY3a1sN1SCgegEGRw4nb8KDJekDhgsRMJy-S2SWf490MQQYJp0a6Q>
    <xme:jOY3a7K9RKyplQcMs82I574izdHDNCmAbsmaZvUnAXG5zMDdDPt8CZAToHVl_dI-n
    jz-IOw2iY7J-HVEvSgmWIFGE_XkUIiebpLqenPFMZMWLllckg>
X-ME-Received: <xmr:jOY3a8qTuNGlUsi7eQ-qpj21CJiYkNXKp5D1WYygk56sLJV0V8MhfTa3JCkf9JZiNyBp1NsQH0KF-Zzzf_B-3AAAeYFsLQ>
X-ME-Proxy-Cause: dmFkZTGD24/jYJ3DGBRGSJTwaMbk+uoSjabn+F/OZxaTFQtIqvu/UOxLC2mKFJwRSR1WB7
    kJ83bTBsKJ1u1xjtWzehKrQ/DKxZoHxG9ccBXqSWM6B9/BJ+6brylDUO7xIY6ASCQ7PLrw
    9zib6egeUNf43xMlUo8IQGYHpAZlEJi4XfUWNp9Iqnr3te+H6zZakOWoWOtuYgaE+riNbM
    SqYW3Wl8dwDEAAVx7dEQwW5Y6/16YVsWBIDThP9aoJ3XpmRXXCUljZduLx2gBcuQrKvxhl
    l0BrdcQQjZDvpMKR155I/r5/m3hzYp7BBu+sLiXuWOdrjj+Qciiy0o69d1mQTzGZtWuiAa
    N5638A9WhdgJ4ahbHKK2w/ORWJEGQtYo9Uuy0wxIy/9gJwz6AOHSzk3wqOCkvbIgsiAGW4
    IjSw6dyAwr2ndktdKjHfAop1emAbWJadM3LRMfJS26VbaRee/BrmC4xiVAEoIu1542DTw7
    WLYjosZRlIUkVTanDzwvCFmI4O8m7M0nTxIMuKVXYAkABZ8EOHm6ZNZoPpAWws/SeNgdtF
    0OrYaukDDazACsVmCcmtU2jNJQgW95rMHfU4oCGiJMt1cS8jcvoEIYPCrRdbkicIgUmTql
    HHN4z/zcfhvsvRQVg4e0gSXCEQOlKTHRpZcA4miJGF1FqLBxbhP6N1gUkHlw
X-ME-Proxy: <xmx:jOY3a2VcXChISainComcQqcEU1Z2R9eknzYkp5oA_JBiuKvG4TpiDg>
    <xmx:jOY3a51i6bQmacTErNFtnFnriCkuqdPxOdnzU1ahZ1Bq2OrPmc314A>
    <xmx:jOY3a1RSNPXAGvym9q-TM7-qS3eW3rmizqoflR9gyBRIUkX-mIf8GQ>
    <xmx:jOY3a9QNGUYRNVX6O0yhjqjNk9EX3_WoFU7rFVQpmYrBJw01DS1aeg>
    <xmx:jOY3a7HJruiPfzVH_dyJHNwHt_FFnz8TfTMWr4W11pJ9_31Gn2Hvu1fc>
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
Subject: [PATCH 2/5] xen/grant-table: fix tail run corruption
Date: Fri,  1 Jan 2027 14:45:49 -0300
Message-ID: <20270101174635.42972-3-val@invisiblethingslab.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101174635.42972-1-val@invisiblethingslab.com>
References: <20270101174635.42972-1-val@invisiblethingslab.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-bad1c0/1798825613-BC8C9034-87849081/0/0
X-purgate-type: clean
X-purgate-size: 5399
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When importing udmabufs into virtio-gpu in a Xen guest to share them
with the host, a NULL pointer dereference would sometimes happen in:

  (inlined: get_free_entries_seq)
  gnttab_alloc_grant_reference_seq+0x2e0/0x350
  xen_grant_dma_map_phys+0xbc/0x1d0
  xen_grant_dma_map_sg+0x7d/0x130
  dma_map_sgtable+0x1d/0x30
  dma_buf_map_attachment+0x7e/0x240
  virtgpu_dma_buf_import_sgt+0x4b/0x130 [virtio_gpu]

The issue was that when get_free_entries_seq's fast path consumed the
tail run exactly to the end, last_free would point at a ref that's now
been allocated (while *tail_ptr correctly became LIST_END). As a result,
the next fast-path get_free_entries_seq call would get an overcount from
get_seq_entry_count and index past gnttab_size.

Track the owner of the slot tail_ptr points to (the predecessor) in a
separate variable, and use it in the fast path to recover last_free.

Fixes: 02a9e681a3f7 ("xen/grants: support allocating consecutive grants")
Cc: stable@vger.kernel.org
Signed-off-by: Val Packett <val@invisiblethingslab.com>
---
 drivers/xen/grant-table.c | 35 +++++++++++++++++++++++++++++------
 1 file changed, 29 insertions(+), 6 deletions(-)

diff --git a/drivers/xen/grant-table.c b/drivers/xen/grant-table.c
index ea950a46ea0d..fc35a852572d 100644
--- a/drivers/xen/grant-table.c
+++ b/drivers/xen/grant-table.c
@@ -89,6 +89,11 @@ static unsigned int nr_grant_frames;
  * of consecutive free grants ending with gnttab_last_free. This pointer is
  * updated in a rather defensive way, in order to avoid performance hits in
  * hot paths.
+ * gnttab_tail_pred is the grant ref owning the slot gnttab_free_tail_ptr
+ * points to, or GNTTAB_LIST_END if it points at gnttab_free_head (or is
+ * NULL). It is needed to retreat gnttab_last_free when the consecutive
+ * tail run is consumed in full; the slot owner cannot be recovered from
+ * the pointer without scanning gnttab_list.
  * All those variables are protected by gnttab_list_lock.
  */
 static int gnttab_free_count;
@@ -96,6 +101,7 @@ static unsigned int gnttab_size;
 static grant_ref_t gnttab_free_head = GNTTAB_LIST_END;
 static grant_ref_t gnttab_last_free = GNTTAB_LIST_END;
 static grant_ref_t *gnttab_free_tail_ptr;
+static grant_ref_t gnttab_tail_pred = GNTTAB_LIST_END;
 static unsigned long *gnttab_free_bitmap;
 static DEFINE_SPINLOCK(gnttab_list_lock);
 
@@ -196,8 +202,10 @@ static int get_free_entries(unsigned count)
 	gnttab_free_count -= count;
 	while (count--) {
 		bitmap_clear(gnttab_free_bitmap, head, 1);
-		if (gnttab_free_tail_ptr == __gnttab_entry(head))
+		if (gnttab_free_tail_ptr == __gnttab_entry(head)) {
 			gnttab_free_tail_ptr = &gnttab_free_head;
+			gnttab_tail_pred = GNTTAB_LIST_END;
+		}
 		if (count)
 			head = gnttab_entry(head);
 	}
@@ -207,6 +215,7 @@ static int get_free_entries(unsigned count)
 	if (!gnttab_free_count) {
 		gnttab_last_free = GNTTAB_LIST_END;
 		gnttab_free_tail_ptr = NULL;
+		gnttab_tail_pred = GNTTAB_LIST_END;
 	}
 
 	spin_unlock_irqrestore(&gnttab_list_lock, flags);
@@ -231,6 +240,7 @@ static int get_free_seq(unsigned int count)
 	grant_ref_t *last;
 
 	gnttab_free_tail_ptr = &gnttab_free_head;
+	gnttab_tail_pred = GNTTAB_LIST_END;
 	last = &gnttab_free_head;
 
 	for (from = find_first_bit(gnttab_free_bitmap, gnttab_size);
@@ -258,13 +268,17 @@ static int get_free_seq(unsigned int count)
 			gnttab_last_free = from;
 			from++;
 		}
-		if (to < gnttab_size)
+		if (to < gnttab_size) {
 			gnttab_free_tail_ptr = __gnttab_entry(to - 1);
+			gnttab_tail_pred = to - 1;
+		}
 	}
 
 	*last = GNTTAB_LIST_END;
-	if (gnttab_last_free != gnttab_size - 1)
+	if (gnttab_last_free != gnttab_size - 1) {
 		gnttab_free_tail_ptr = NULL;
+		gnttab_tail_pred = GNTTAB_LIST_END;
+	}
 
 	return ret;
 }
@@ -296,9 +310,13 @@ static int get_free_entries_seq(unsigned int count)
 
 	ret = *gnttab_free_tail_ptr;
 	*gnttab_free_tail_ptr = gnttab_entry(ret + count - 1);
+	if (count == gnttab_last_free - ret + 1)
+		gnttab_last_free = gnttab_tail_pred;
 	gnttab_free_count -= count;
-	if (!gnttab_free_count)
+	if (!gnttab_free_count) {
 		gnttab_free_tail_ptr = NULL;
+		gnttab_tail_pred = GNTTAB_LIST_END;
+	}
 	bitmap_clear(gnttab_free_bitmap, ret, count);
 
  out:
@@ -342,8 +360,10 @@ static void put_free_entry_locked(grant_ref_t ref)
 	gnttab_free_head = ref;
 	if (!gnttab_free_count)
 		gnttab_last_free = ref;
-	if (gnttab_free_tail_ptr == &gnttab_free_head)
+	if (gnttab_free_tail_ptr == &gnttab_free_head) {
 		gnttab_free_tail_ptr = __gnttab_entry(ref);
+		gnttab_tail_pred = ref;
+	}
 	gnttab_free_count++;
 	bitmap_set(gnttab_free_bitmap, ref, 1);
 }
@@ -369,6 +389,7 @@ static void gnttab_set_free(unsigned int start, unsigned int n)
 	if (!gnttab_free_count) {
 		gnttab_free_head = start;
 		gnttab_free_tail_ptr = &gnttab_free_head;
+		gnttab_tail_pred = GNTTAB_LIST_END;
 	} else {
 		gnttab_entry(gnttab_last_free) = start;
 	}
@@ -776,8 +797,10 @@ static int grow_gnttab_list(unsigned int more_frames)
 
 	gnttab_set_free(gnttab_size, extra_entries);
 
-	if (!gnttab_free_tail_ptr)
+	if (!gnttab_free_tail_ptr) {
 		gnttab_free_tail_ptr = __gnttab_entry(last_free);
+		gnttab_tail_pred = last_free;
+	}
 
 	nr_grant_frames = new_nr_grant_frames;
 	gnttab_size += extra_entries;
-- 
2.56.1


