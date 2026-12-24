Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B1B606A320
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQEeEyfw
Received: from list by lists.xenproject.org with outflank-mailman.1548234.1722415 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglRs-0002Bf-Di; Thu, 24 Dec 2026 16:13:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548234.1722415; Thu, 24 Dec 2026 16:13:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglRs-0002AJ-4H; Thu, 24 Dec 2026 16:13:48 +0000
Received: by outflank-mailman (input) for mailman id 1548234;
 Thu, 24 Dec 2026 16:13:46 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglRq-0001yI-Cj
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:13:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglRp-00EYON-Pr
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:13:45 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44b5-bab6-0a2a0a5309dd-0a2a450bc3b4-6
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:45 +0100
Received: from [209.85.218.42] (helo=mail-ej1-f42.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44b9-c87a-0a2a450b0019-d155da2ab53a-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:45 +0100
Received: by mail-ej1-f42.google.com with SMTP id
 a640c23a62f3a-c59f95a796eso296714966b.1
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:13:45 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.13.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:13:45 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798128825; x=1798733625; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XbMhN5RmnvcvBoKU4lhJbC930INasUe2ql7N/V5zQjg=;
        b=pQEeEyfwYLdFjzTWvg4LWj+sLxwMvaoId0X4nBjMny5Y4puOeIcy4/FeKJfxFpyczc
         ItlXYOsRQnOsxEardQUSUVvXVHIx8KNaYXD+SoEdkyJZpjI4gF8YP1kHgstXVv4RRPrX
         H+vGvbcXZNMsZ8MxCQe/Xx0xQT2fuWHEFwAQ2sOFcXvuyFdG4e1klBrY8FtIWP3Kpdjz
         5xPTkIl/c6CnGTf5MDLaPAdtO2j/TUzMhk7giPCew6uAPFgK+YEQ8gmg2Ioqgnyhlydt
         CAriPB9g+EwkbgkfITm3ev0UC4B+/cIM2WwlAp5lskq78rYwyKa5jaUCmGpWikVKB1Q0
         Ql/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128825; x=1798733625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XbMhN5RmnvcvBoKU4lhJbC930INasUe2ql7N/V5zQjg=;
        b=eikMBwVrcUo5bXEeKvhSu/vG7suiLhqigMGQTuZNqshiekxQG+kn3ZvUAu4rGDDPnN
         pdkkfNUsPQcJHtwBavIyCkib9qtDcPNG/92nNEMc6TsZ6X/e85PEipU9QHLJJp9UlGSg
         T9zcB5mjivNQ651Jghub0bp6ruluMKgbd62WSkRpBt4IIeshE2QqpGjbLs0eMG3OFBpL
         fGv8vmZ3OibpFd3fsjBg8OSlzvJoDlHoHU4WOu87oy+nHIAZc/UpjaYo7h/ntPh7L9q7
         NlyTyoylZtOEirOWDoMHVfgHRtdl3XSZexegvV1rX5Q7/q1Mv6ZuiJNRYGHLRkvb3xfa
         vqUA==
X-Gm-Message-State: AB4q+uF/uFDS7XHcmTUtj1nnsSXhHbriMF5aWMEKn657sbrdmRaKIM5+
	HVk8Rs9v8FuiiGsBIaale2tB/n3qmwdikh3rEBD+rv+ZG6ewSKDBIshvrhOrFw==
X-Gm-Gg: AZFdTZeMC9QW9AVGYyCCiedpgePH66LBFd0bYX0VeU+zdOxh6g0Rpn4B6aHHueRMkoa
	sf4Ui5fifsPjNbTtWlLpIIJ/Dmyl/7EcuIFuN4LU6GCYr0Jdff9R9G8mI04NWZ/yCHXsb6hTaUa
	FRGyscqLCAMDhyIFHqMDJhSspmYzl7kJLg9AZM2WquNONeGXKysUqFXRaD9UY21+SVizLbemMsQ
	Tx4WNkPUwpLIl6tTXVPjGug5x80HLbew4Zvf4b2y1/P1mRY3cIpRa29JijYnDdWXsrZCoY7a8vR
	yG5CSQoDz+4A6d/bvrIv2JI7WAizvxh2WXr29L2A8OSPNURluC9DMhQVOiQ+A2ODH8PMfGPDsbD
	/YmWs5iuOGJsXsmaqS/W+tW8fk4vfaMZgt9mdsAq5ZwwoabpdqPaNnzelvt1ynjryhmLYxPiULG
	TXsjFdS4qf8wgMdjjhTF/wFfTrLr5/V6k6OIyg0YphwAONpiWR32elIq4NO82EKPNpzZGyk8VeV
	qgcyoEQIU6hvAG9+0kqmj53FGgJx2MGnbQLvrP/D7m+R9PNVkHfv4ybeY+HO73UawzVAw2XQ8f2
	xK/V6bIVwVjN14jBn/1nJwxPBe2+uGp75CxDrkgmlKVZo9PvMsYwvfLtaNT3C/7zPGC9yvKmPUY
	0J1UGGyjWIYoHXOA=
X-Received: by 2002:a17:907:1c90:b0:c55:4945:37e4 with SMTP id a640c23a62f3a-c59ea82a2b5mr648373366b.32.1798128825243;
        Thu, 24 Dec 2026 08:13:45 -0800 (PST)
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
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH v5 06/39] xen/riscv: leave the h/w source of an IRQ released by a guest inactive
Date: Thu, 24 Dec 2026 17:12:40 +0100
Message-ID: <311845f19d245821d3b32425672178cec539fb43.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-42698a/1798128825-F497E64D-81B6C55E/0/0
X-purgate-type: clean
X-purgate-size: 2603
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the last action of an IRQ routed to a guest goes away,
release_guest_irq() calls ->shutdown() of aplic_guest_irq_type. That is
a stub hitting BUG_ON("unimplemented"), so destroying a domain an IRQ
is routed to brings the host down.

A ->shutdown() doing nothing wouldn't be right either: the h/w source
would stay as the guest has configured it, active, possibly enabled,
and with target[] naming the guest interrupt file of one of the guest's
vCPUs. Once that file is given to a vCPU of another domain, an
interrupt still signalled on the line would be delivered to it.

Implement ->shutdown() by putting the h/w source into Inactive, its
reset state, by IRQ_TYPE_NONE, as intc_route_irq_to_guest() does when
the IRQ is routed. An inactive source sends no MSI, and its enable and
pending bits are read-only zero. desc->arch.type stays as it is.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
Changes in v5:
 - New patch.
---
---
 xen/arch/riscv/aplic.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/xen/arch/riscv/aplic.c b/xen/arch/riscv/aplic.c
index 3b90f0a4fba7..ca2e1c424af8 100644
--- a/xen/arch/riscv/aplic.c
+++ b/xen/arch/riscv/aplic.c
@@ -464,9 +464,18 @@ static unsigned int cf_check aplic_guest_irq_startup(struct irq_desc *desc)
 }
 
 /*
- * Shared by ->shutdown(), ->enable(), ->disable() and ->end(), which have
- * no state.
+ * Put the h/w source back into its reset state, Inactive, so that nothing of
+ * the guest's configuration of it is left for whoever gets the IRQ next: an
+ * active source could still send MSIs to the guest interrupt file target[]
+ * names, which may by then belong to a vCPU of another domain. An inactive
+ * source has its enable and pending bits read-only zero.
  */
+static void cf_check aplic_guest_irq_shutdown(struct irq_desc *desc)
+{
+    aplic_set_irq_type(desc, IRQ_TYPE_NONE);
+}
+
+/* Shared by ->enable(), ->disable() and ->end(), which have no state. */
 static void cf_check aplic_guest_irq_stub(struct irq_desc *desc)
 {
     BUG_ON("unimplemented");
@@ -481,7 +490,7 @@ static void cf_check aplic_guest_set_irq_affinity(struct irq_desc *desc,
 static const hw_irq_controller aplic_guest_irq_type = {
     .typename     = "aplic-guest",
     .startup      = aplic_guest_irq_startup,
-    .shutdown     = aplic_guest_irq_stub,
+    .shutdown     = aplic_guest_irq_shutdown,
     .enable       = aplic_guest_irq_stub,
     .disable      = aplic_guest_irq_stub,
     .end          = aplic_guest_irq_stub,
-- 
2.56.1


