Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD7F606A333
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 09:07:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=trNnC/m3
Received: from list by lists.xenproject.org with outflank-mailman.1508337.1701246 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYJpF-0002iT-5g; Tue, 01 Dec 2026 09:07:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508337.1701246; Tue, 01 Dec 2026 09:07:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYJpF-0002iM-2a; Tue, 01 Dec 2026 09:07:01 +0000
Received: by outflank-mailman (input) for mailman id 1508337;
 Tue, 01 Dec 2026 09:07:00 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a230db67580004629@swg.vates.tech>)
 id 1xYJpE-0002iG-5z
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 09:07:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYJpD-005bnD-Hs
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 10:06:59 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a230db67580004629@swg.vates.tech>)
 id 6b0e8e25-2eae-0a2a0a5409dd-0a2a450bb484-42
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 10:06:59 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a230db67580004629@swg.vates.tech>)
 id 6b0e8e33-b7e8-0a2a450b0019-b9ff1c23b547-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 10:06:59 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a230db67580004629.005 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 01 Dec 2026 09:06:54 +0000
Received: from julian.home (82-67-211-29.subs.proxad.net [82.67.211.29])
 (Authenticated sender: julian.vetter@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id ECB8581FD0;
 Tue,  1 Dec 2026 10:06:53 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=bSW4+NGG9SmcGAJ/fS/mTNqylbxkymdMJqk9YsDP/WA=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:feedback-id;
 b=trNnC/m3+nPRACQOIz/lIkIavh0fZ7I7mxnMZEzijN5Yix+h8p52ahpaRZ9Si6eLk3Sl5N/2S
 kygeYl5vVSahEvVIT6HVavysNhjYuReTdnvmL2ti8TSZgbLOUvbsCeKx4Hl67Bw2F6s3w9aPumZ
 63oqrwc6aInc9iJh5Lp+K7NvtYaQk5G32fDGfWdCOEFa+rKZyeRTtnzLONT9wd2BHRFtG3ix3nO
 T9xxbgBbOrs7tBfEp0eC07FE1BRQlNgBnIFaLY9ESFSR6Eta0QwwgYjcoB6GTQOucz81p72KGL8
 imgwl6dNbQmZUdMK49VSHZVCMvXI0BBfJbF4oG668Hig==
X-Zone-Loop: 1fafcb7dc37639d1988d50e118b6e301b25f641dff90
x-campaign-type: default
x-transaction-id: af433a8d-78da-4e94-90ef-43d928e07b66
x-swg-uid: 01-7bdafe92-5985-4745-a46b-8d6542523160
X-Mailer: Sweego
Message-ID:
 <1796116015.8631fc262581453bbf619ec5b2062170.1a230db67580004629@vates.tech>
x-swg-bid: 1796116015.8631fc262581453bbf619ec5b2062170.1a230db67580004629
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Julian Vetter <julian.vetter@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	"Ahmed S. Darwish" <darwi@linutronix.de>,
	Julian Vetter <julian.vetter@vates.tech>,
	Olivier Lambert <olivier.lambert@vates.tech>
Subject: [PATCH] xen/events: Mark rebound IPI ports pending on resume
Date: Tue,  1 Dec 2026 10:06:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796115999; l=2310; i=julian.vetter@vates.tech; s=20261106; h=from:subject; bh=eZqOHTbxTj0G4NisTQQu2bd3kX6V1sHn/+D+bv1/fEE=; b=jdPXjeokh4pT3LKTwAMO8NdJ1nFbcHHhzEgb4/PjxOgA/pWZPK8bBwFcQCrKZesoB4Lz6vo0g YM+U0hH87h/CFtTiGieRzJCPW5ipbWxpfQ5kQ3FEuvTcPi7t7Dsk6SI
X-Developer-Key: i=julian.vetter@vates.tech; a=ed25519; pk=h26+GbvGNHy1SvMDFs2oYYGxbjJNQltX387rWY2QXb0=
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.2ae.55efe03f4f4eae11.1a230db651e.bac593c53637782f=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796116014366
X-purgate-ID: tlsNG-42698a/1796116019-AA4DB9EA-602D4E7C/0/0
X-purgate-type: clean
X-purgate-size: 2727
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.2ae.55efe03f4f4eae11.1a230db651e.bac593c53637782f=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

After a live migration or save/restore of a Linux HVM guest on Xen, the
guest might hang and the do_suspend() never completes=2E Then, one of two
patterns shows up: either one vCPU spins in csd_lock_wait() called from
xen_arch_resume() -> on_each_cpu(), or all vCPUs are idle with tasks
stuck in TASK_WAKING=2E

When a VM resumes (after HYPERVISOR_suspend() returns in the new
domain), IPI event channels are not yet rebound to the new domain=2E IPIs
sent in that window go to a port of the old domain and are lost=2E But in
this window, e=2Eg=2E, gnttab_resume() calls printk which might cause a
console flush, which in turn wakes up a worker on another CPU=2E If that
CPU does not share the LLC with the sender, ttwu_queue_wakelist() queues
the wakeup on its call_single_queue and sends an IPI, which is then also
lost=2E

An IPI is only sent when the call_single_queue of the target goes from
empty to non-empty=2E So, once the IPI for the first entry is lost, all
later entries, including wakeups and the cross-calls from
xen_arch_resume(), are queued without an IPI=2E On a native suspend this
does not happen, because the other CPUs are offline and their queues are
flushed when they go down=2E On Xen all CPUs stay online=2E

Fix this issue by marking each rebound IPI port pending in
restore_cpu_ipis()=2E Once the port is unmasked, every CPU takes one IPI
and runs whatever was queued for it=2E

Reported-by: Olivier Lambert <olivier=2Elambert@vates=2Etech>
Signed-off-by: Julian Vetter <julian=2Evetter@vates=2Etech>
---
 drivers/xen/events/events_base=2Ec | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/xen/events/events_base=2Ec b/drivers/xen/events/event=
s_base=2Ec
index fd16d652c81f=2E=2Ef0431164b28e 100644
--- a/drivers/xen/events/events_base=2Ec
+++ b/drivers/xen/events/events_base=2Ec
@@ -2027,6 +2027,14 @@ static void restore_cpu_ipis(unsigned int cpu)
 		xen_irq_info_ipi_setup(info, cpu, evtchn, ipi);
 		/* The affinity mask is still valid */
 		bind_evtchn_to_cpu(info, cpu, false);
+
+		/*
+		 * Mark the new port pending, so IPIs that arrived in the window
+		 * between HYPERVISOR_suspend() and xen_irq_info_ipi_setup() are
+		 * delivered to the new port=2E
+		 */
+		if (!irqd_irq_disabled(irq_get_irq_data(irq)))
+			set_evtchn(evtchn);
 	}
 }
=20
--=20
2=2E53=2E0



-- 
Julian Vetter | Vates Hypervisor & Kernel Developer

XCP-ng & Xen Orch=
estra - Vates solutions

web: https://vates=2Etech
---=Part.2ae.55efe03f4f4eae11.1a230db651e.bac593c53637782f=---

