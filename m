Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4698606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z23uP0xd
Received: from list by lists.xenproject.org with outflank-mailman.1548233.1722407 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglRr-00021Z-Qw; Thu, 24 Dec 2026 16:13:47 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548233.1722407; Thu, 24 Dec 2026 16:13:47 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglRr-000218-Jy; Thu, 24 Dec 2026 16:13:47 +0000
Received: by outflank-mailman (input) for mailman id 1548233;
 Thu, 24 Dec 2026 16:13:46 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglRq-0001sO-7V
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:13:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglRp-00BzID-7b
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:13:45 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d448c-2eae-0a2a0a5409dd-0a2a4506cfe2-32
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:45 +0100
Received: from [209.85.218.51] (helo=mail-ej1-f51.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44b9-3eaf-0a2a45060019-d155da33e9f5-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:45 +0100
Received: by mail-ej1-f51.google.com with SMTP id
 a640c23a62f3a-c59a3761303so465218066b.3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:13:45 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.13.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:13:44 -0800 (PST)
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
        bh=jhfstiq4gE9E9y1HUEihMEDO7BPDH4akgRE62RC8KMQ=;
        b=z23uP0xd0YAVJjMJus7sJhWdltpMZNEF24kij54clTZJwzW3jz37lDxaaGBmbcsHi2
         ma3djyGAPUEcl/lVqgEIWF+GnixZaMNhVHKSru1PRGeOlyLUA+D05tf5MUvUBBMch7Ay
         8suRP/x6GWJZSCoBOas96eMbt+y7sPeRuOsahlm2BfBPygEELhx4xQyFfGZnCKiWBDm9
         L8kDbarhRuw573A6Y8G12uIhNy9nhGmt9GVUD473x3TDEz+8G1l0KOPoFzthG50sk21q
         iJoy2X1WwgHbdDCCDcmAafaDXqJ1uh/Q0yC9FWAe9XePk09pds9EF8FScDjaxrTHgsC3
         rDLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128825; x=1798733625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jhfstiq4gE9E9y1HUEihMEDO7BPDH4akgRE62RC8KMQ=;
        b=C+LuT3gL0m6PEjJGX1+IRk02xsoJuzlA3xlkNtpVKRvlKrV+bxMjarve44pfrVUBnn
         EUXzGv+Ix1M/axsjZFkdysUWOv9uJYqcvhTm7NFcls76+4BSItEuJFwJ7jLBytTjEYe0
         zpn6aQRTjfVUP95geJ4R+dt8gaR9SqA+avrKYFka207Acg/sDahHO4sMYrdC7T4LEpdL
         YG/PqBiFiuIgzYGXsdPzbKtCh9oWTZJUYKIt+qZArKB31ofB4tNvbi8BMWf0Qye0WIWo
         aSGGhJzbD9tG8og+UnMpHU3Oxc0meTpL8TvLpzU2cc5PAcUo7RmU1x8G+odvvlTV6Itz
         inWQ==
X-Gm-Message-State: AB4q+uEYjewXHq+uTyCm8W8E2yc8k3zPkdgpW/TBmhTOF+sVH3VhZtAi
	duu0VohDKF2wYejNUx1KNmT7q4ziyNBQR9b41Es8HeImd5aTBrspzR/2xMBh5w==
X-Gm-Gg: AZFdTZddr0Si04Qeeevnk5H79Lz3uq1hTUA89PLDDbavxbghGTQq5lgLkSrME+5qGy9
	xhqDWE+/mMlUidF/dU1CtYptHo4Pzxxxw3ihhnMNgBkG3BmqUoiaYDVS30XWhtFXZGUTbEn33mX
	4HNpkiDGCWxr/l8tJzVKsnOm1JTvKFEMCOWXblyJHl3+juEX9NglbjtDOWS/0WvRqzthc23wI8r
	zhGOQIvopw9HuWCREx3v1bz9GTL41HEq/CDfEeMJpSpvA6Cv/RuWW2UJ5Mqd4ovhXejzu6Gacy6
	V4nF9FzdsMLDO5xrq9QnIs+WPohxYp89MDnkf5jKAH8RUjxBGQbMcpM5p308KVLOxMHEgaD2BJF
	XM75XH3CCKdlGmHmw0ZW8CQN5d2D1jbngy6HWjNT/3wRsOp416AZomo3IXX7y1ckYPyRuFw+wg3
	Dh+FNQcpQlYj0O3h9mEeuFNDqBZM0rVTAx86WWyNK1Iic5+nlIGfFIFZV94SSxyZNYIIGuOe+JA
	5MEtrU+t42OfieZIAivuTZlsvWMMVr5gDXGiYmozrDEhuUSpy1dB+bYePb61UFT1ZPwGDIpD5WH
	DQV6HVjoEYComd5pg7hyZT57KMxB3zYY6LDGYlgWGrn/Vqvu6sr85SwzCIDJw62yjhKiWfljQYV
	/8tQ8eoXfvu+vQA==
X-Received: by 2002:a17:907:3e1f:b0:c55:4409:71b8 with SMTP id a640c23a62f3a-c59ea805198mr657384266b.20.1798128824467;
        Thu, 24 Dec 2026 08:13:44 -0800 (PST)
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
Subject: [PATCH v5 05/39] xen/riscv: leave the h/w source of an IRQ routed to a guest inactive
Date: Thu, 24 Dec 2026 17:12:39 +0100
Message-ID: <fd87cebdd1515a58910f8ccfbeb9d1a3a337d34a.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-16d1c6/1798128825-FE14D099-B7E39D36/0/0
X-purgate-type: clean
X-purgate-size: 2221
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When Xen routes an IRQ to a guest, intc_route_irq_to_guest() sets its
h/w source to the trigger type given by the host DT. Yet, until the
guest configures the source, it should be in its reset state, Inactive,
so that no unexpected interrupt is raised. Such an interrupt could also
come from the stale state an earlier domain left in the h/w source, as
nothing resets it when the IRQ is released. The guest then configures
the source itself, as vAPLIC passes the guest's writes to sourcecfg[]
through to the h/w, overwriting what Xen wrote at routing time.

Put the h/w source into Inactive at routing time instead, by
IRQ_TYPE_NONE. desc->arch.type stays as it is, and the guest learns the
trigger type from its DT as before.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
This patch doesn't depend on the rest of the series, but what it
prevents only shows up later in it:
 - from "xen/riscv: introduce IMSIC h/w interrupt file attaching to
   vcpu" on, the h/w target register of a guest's h/w source points at a
   real guest interrupt file, so a source left active could deliver an
   MSI there before the guest has configured it;
 - "xen/riscv: emulate the pending bits and MSIs of virtual vAPLIC
   sources" reads the h/w pending bits of h/w sources as they are, and
   these stay in line with the guest's view of the source being
   Inactive only if the h/w source is Inactive as well.
---
Changes in v5:
 - Reorder the commit message in the order things happen to the source.
---
Changes in v4:
 - New patch.
---
---
 xen/arch/riscv/intc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/xen/arch/riscv/intc.c b/xen/arch/riscv/intc.c
index ac9c798ec36b..cdbc039d0258 100644
--- a/xen/arch/riscv/intc.c
+++ b/xen/arch/riscv/intc.c
@@ -95,7 +95,7 @@ int intc_route_irq_to_guest(const struct domain *d, unsigned int virq,
     desc->handler = intc_hw_ops->guest_irq_type;
     desc->status |= IRQ_GUEST;
 
-    intc_set_irq_type(desc, desc->arch.type);
+    intc_set_irq_type(desc, IRQ_TYPE_NONE);
     intc_set_irq_priority(desc, priority);
 
     /* Connect @virq to the h/w IRQ: it isn't a virtual source. */
-- 
2.56.1


