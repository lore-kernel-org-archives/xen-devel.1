Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C49606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fwlh/d4u
Received: from list by lists.xenproject.org with outflank-mailman.1548238.1722455 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglRw-0003Es-FV; Thu, 24 Dec 2026 16:13:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548238.1722455; Thu, 24 Dec 2026 16:13:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglRw-0003Dq-6i; Thu, 24 Dec 2026 16:13:52 +0000
Received: by outflank-mailman (input) for mailman id 1548238;
 Thu, 24 Dec 2026 16:13:50 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglRu-0002ik-8o
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:13:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglRt-00EDuG-Lw
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:13:49 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44b8-8faa-0a2a0a5109dd-0a2a4502872e-6
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:49 +0100
Received: from [209.85.218.45] (helo=mail-ej1-f45.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44bd-4900-0a2a45020019-d155da2dd9f1-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:49 +0100
Received: by mail-ej1-f45.google.com with SMTP id
 a640c23a62f3a-c59da68672dso455866866b.3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:13:49 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.13.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:13:48 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798128829; x=1798733629; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QgKXPTOuxsAeWXnjec1e7CzU4moK2upe0abDXk7P78I=;
        b=Fwlh/d4uip7Knrdg3AYE6AXwRWeeAEvmY8NmUexm6YqV9Hka+ktiBT54U3NlU99oT+
         ShXCN7pROTrRWa0BALaSxLoDbrUygHI5y+PzI83ONnRrumqL0f7HnsEkrOoJdydGgurz
         9004DECSFFTKnYhEa+YLsy8Oyzy4GJcL+JPb/hRqRXKyElvnMVWDZVqkRpK6HRx9ZLo3
         DbpGFyltPNVHAQQ8trE10/XhYiF+zC0WwTf49wqWNi/VsOWW8HVPUhjmNkQwTFpPjelC
         3mNY6HjtclhIFCZ3iS8xSkKun4NcGLinDo9EbGqrKH4NBTRqcICy6XAMerP5rkU8E6JL
         fIeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128829; x=1798733629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QgKXPTOuxsAeWXnjec1e7CzU4moK2upe0abDXk7P78I=;
        b=eHhNISQoBok36SxCj2GxGsoEwmFo2B2fzSncJFd/zkGIz5y+Ag+IoQT9o68rt2+ox4
         34n6psGPxIAroeVdLq9KuSgNVXIRMjazRCJcC+gmS+FUVuHIuYnw93CQNtlVcuOq/9zm
         g8fZDi3RiVc3VD0Ev1fpEk5Xb964Da0m9Tmycg/vW/wchGfJMF/iZ5A6CQjKbB4+BhuF
         87eRucq7H7ziXe/CyIEAztax3TsvXIIcRLGcMg3tD76sKvyfyMx9JYImvrly4OJtd+I4
         y//eiRnc2r0qvrKdtSPNLJ3iKsR6TQTVOvjSIKL1Kzh7Yg65H4Ovj+QDzRNqAiYDee8/
         g4Uw==
X-Gm-Message-State: AB4q+uGDkWXurZG6cNn9z0s2/uZKEPM1YBmuzh7CL3gYohVwCqY/bqLV
	SSHL29Oz569i6e+d3HAtPPzSRkkc1GFefZiWU+2IxNna6b22wbMJaIYETFsmxA==
X-Gm-Gg: AZFdTZfBv/zHc3lFjgcXVZ4JMne19c4aufk/qKvxnAwmJJUhly69BMGnnMv6IzHMRkB
	wN4IquZqiwA8MkhPfmfCWySmfuT+yp3IJT227rxXDHKwLIUSD+VLLL6UOnbqRqR+h7hlcUKwjg9
	RfRBets2+bRrlkOIz9lAc7t8dK4EYHHgNKQWLSOEMo0K5a8G7GxFHNSuWzSAxnRx2sf5ajRTNSO
	bbswy2z6ABdYZvRz9PghwFeZMSxwTO42uUWmpklp8bd1rjFxFaJ4XaYD06ERNdR3sbrlr1sPSsu
	OzQ/XcOfhPhCySzi5wNcmsbISXX8yYlDuxxAs6V8lJrKDF9UgGiWuUgkm5AdMjFF5zbfGDMTpCg
	kIIDRk78oPY1dkJ4KqY8I4jvE2VP+81uv2cdJm3JpN9a26NfycbPD/KUVhUNb/z555pPXEmxT4T
	Ey9p9OGPPo7jrkVipeB2zk0che84AJDOtDiO98J6fgEy6XeFcXB21q6rO58vA01apgyaUyJh4/G
	MuE4pgjVdruozXfdj2eD+2Q87IDt8pzhnjT8WCXSUGfRrNI58KXxn72JvUvV2fpg07sV+JASeta
	RPbvZu33pHpqbMdDEgNo4IbhUs4WpqSkgpJdHr8kwL2H3FPZV5/ZMJmBJ1tO2APq+08xUdBnsV/
	l87AvAdKh/lax/g==
X-Received: by 2002:a17:906:7307:b0:c46:8913:d89d with SMTP id a640c23a62f3a-c59ea7f8745mr634602266b.14.1798128829147;
        Thu, 24 Dec 2026 08:13:49 -0800 (PST)
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Alistair Francis <alistair.francis@wdc.com>,
	Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Connor Davis <connojdavis@gmail.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Jan Beulich <jbeulich@suse.com>
Subject: [PATCH v5 10/39] xen/riscv: introduce vintc_ctxt_switch_{from,to}()
Date: Thu, 24 Dec 2026 17:12:44 +0100
Message-ID: <887afb85d4f4a6d6975a4a3c15c45d458b0ea08b.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1798128829-F2F916C6-87ABAC49/0/0
X-purgate-type: clean
X-purgate-size: 3395
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Virtual interrupt controller state must be preserved across vCPU context
switches.

Introduce vintc_ctxt_switch_{from,to}() wrappers around new
ctxt_switch_{from,to}() hooks in struct vintc_ops, and call them from the
context switch path, so that this state can be saved/restored without
knowing which vINTC variant a domain uses.

No vINTC variant implements the hooks yet: the vAPLIC implementation is
added separately.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Acked-by: Jan Beulich <jbeulich@suse.com>
Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
Changes in v5:
 - Nothing changed. Only rebase.
---
Changes in v4:
 - Add Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>.
---
Changes in v3:
 - s/v/{p,n} for vintc_ctxt_switch_{from,to}() arguments and also for
   hook prototypes.
 - Add Acked-by: Jan Beulich <jbeulich@suse.com>.
---
Changes in v2:
 - Update the commit message.
 - s/vintc_state_{save,restore}/vintc_ctxt_switch_{to,from}.
 - s/{re}store_state/ctxt_switch_{to,from} for vintc_ops.
 - s/vcpu/v for vintc_ctxt_switch_{to,from}() arguments.
---
---
 xen/arch/riscv/domain.c           |  4 ++++
 xen/arch/riscv/include/asm/intc.h |  9 +++++++++
 xen/arch/riscv/intc.c             | 14 ++++++++++++++
 3 files changed, 27 insertions(+)

diff --git a/xen/arch/riscv/domain.c b/xen/arch/riscv/domain.c
index 53fbeb064a5f..4a17360c8ab8 100644
--- a/xen/arch/riscv/domain.c
+++ b/xen/arch/riscv/domain.c
@@ -422,6 +422,8 @@ static void ctxt_switch_from(struct vcpu *p)
 
     vtimer_ctxt_switch_from(p);
 
+    vintc_ctxt_switch_from(p);
+
     csrs_ctxt_switch_from(p);
 }
 
@@ -437,6 +439,8 @@ static void ctxt_switch_to(struct vcpu *n)
 
     csrs_ctxt_switch_to(n);
 
+    vintc_ctxt_switch_to(n);
+
     vtimer_ctxt_switch_to(n);
 
     p2m_ctxt_switch_to(n);
diff --git a/xen/arch/riscv/include/asm/intc.h b/xen/arch/riscv/include/asm/intc.h
index 7a31c6a298a0..58196927aab2 100644
--- a/xen/arch/riscv/include/asm/intc.h
+++ b/xen/arch/riscv/include/asm/intc.h
@@ -64,6 +64,12 @@ struct vintc_ops {
 
     /* Deinitialize some vINTC-related stuff for a vCPU */
     void (*vcpu_deinit)(struct vcpu *v);
+
+    /* Save vINTC state of the vCPU being switched out */
+    void (*ctxt_switch_from)(struct vcpu *p);
+
+    /* Restore vINTC state of the vCPU being switched in */
+    void (*ctxt_switch_to)(struct vcpu *n);
 };
 
 struct vintc {
@@ -94,4 +100,7 @@ void domain_vintc_deinit(struct domain *d);
 
 int vintc_reserve_virq(const struct domain *d, unsigned int virq);
 
+void vintc_ctxt_switch_from(struct vcpu *p);
+void vintc_ctxt_switch_to(struct vcpu *n);
+
 #endif /* RISCV_INTC_H */
diff --git a/xen/arch/riscv/intc.c b/xen/arch/riscv/intc.c
index cdbc039d0258..70dfe6cd6f34 100644
--- a/xen/arch/riscv/intc.c
+++ b/xen/arch/riscv/intc.c
@@ -190,3 +190,17 @@ int __overlay_init vintc_reserve_virq(const struct domain *d,
 
     return test_and_set_bit(virq, d->arch.vintc->used_irqs) ? -EEXIST : 0;
 }
+
+void vintc_ctxt_switch_from(struct vcpu *p)
+{
+    const struct vintc_ops *ops = p->domain->arch.vintc->ops;
+
+    ops->ctxt_switch_from(p);
+}
+
+void vintc_ctxt_switch_to(struct vcpu *n)
+{
+    const struct vintc_ops *ops = n->domain->arch.vintc->ops;
+
+    ops->ctxt_switch_to(n);
+}
-- 
2.56.1


