Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3340B606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:51:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ca1XRGQp;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=s65TyBsi
Received: from list by lists.xenproject.org with outflank-mailman.1537309.1716946 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeBtG-000272-L6; Thu, 17 Dec 2026 13:51:26 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537309.1716946; Thu, 17 Dec 2026 13:51:26 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeBtG-00026v-IK; Thu, 17 Dec 2026 13:51:26 +0000
Received: by outflank-mailman (input) for mailman id 1537309;
 Thu, 17 Dec 2026 13:51:25 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <bigeasy@linutronix.de>) id 1xeBtE-00026o-PL
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 13:51:25 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeBtE-008dYM-5x
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 14:51:24 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <bigeasy@linutronix.de>)
 id 6b23e8d1-8faa-0a2a0a5109dd-0a2a450b9006-34
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 14:51:24 +0100
Received: from [193.142.43.55] (helo=galois.linutronix.de)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <bigeasy@linutronix.de>)
 id 6b23e8db-b7e8-0a2a450b0019-c18e2b37e078-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 14:51:24 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=2020 header.d=linutronix.de header.i="@linutronix.de" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:In-Reply-To:References"; dkim=permerror header.s=2020e header.d=linutronix.de header.i="@linutronix.de"
Date: Thu, 17 Dec 2026 14:51:21 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797515483;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=NLzEdfCc1AWK2injpe1hQYAtJAnkBvb73tAWs1Si9Ig=;
	b=ca1XRGQpo8jhaoikse70qV/B+LAjwwueoB8dgg6g2zBKkCsR0S2zfQxnMCZ5NrWPzlK+d5
	buAqFUKOQ4w3uM4i2YR+hdIeg9kDRn3naxei9xgIjbF6z90dmXxyMT1+rnD4VEAOory70Z
	4Si/2XGOVR5GNy385zMEIMSEiqHes2UEn/WEK84OkjF8XE8PIJdeFwSPYtGWKBxzwy7tSl
	I/H8rhpsSNW239HWgIsiLN+HDYgbeoZuKUCTAVbFbjXIcUhKQ3JacY3zhcg6sSqtDsHWyP
	e9EpOUsTD7gFrHbYV6TGWBYXLo0hB56D3K10IWtWCjoOQ97maYDeprCnXXAoLQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797515483;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=NLzEdfCc1AWK2injpe1hQYAtJAnkBvb73tAWs1Si9Ig=;
	b=s65TyBsiCtanVvlBEFZiP7zOWX/ikTiRSuRok9MUvZygxKwq7+NNqB0K8MCOZ9OLg8/6gz
	kO7Kpkgd7Mc0DNBg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Sasha Levin <sashal@kernel.org>
Cc: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
	xen-devel@lists.xenproject.org, linux-pci@vger.kernel.org
Subject: Re: [PATCH] xen/pcifront: make sh_info_lock a raw spinlock
Message-ID: <20261217135121.L6qYbsAa@linutronix.de>
References: <20261217130440.2742547-1-sashal@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261217130440.2742547-1-sashal@kernel.org>
X-purgate-ID: tlsNG-42698a/1797515484-1B8D19EA-73FC302B/0/0
X-purgate-type: clean
X-purgate-size: 1462
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-17 08:04:39 [-0500], Sasha Levin wrote:
> Reading or writing the config space of a passed-through device in a Xen
> PV guest through sysfs (lspci, or any user reading
> /sys/bus/pci/devices/*/config, which is world readable) goes through
> pci_user_read_config_*() or pci_user_write_config_*(). Those hold the
> raw pci_lock with interrupts disabled and call pcifront_bus_read() or
> pcifront_bus_write(), which take sh_info_lock in do_pci_op(). That is a
> spinlock_t, so on PREEMPT_RT it is a sleeping lock taken in atomic
> context, and it can really block, because do_pci_op() is also called
> without pci_lock from the lockless config accessors and the MSI paths.
> On other kernels lockdep reports an invalid wait context on the first
> such access when PROVE_RAW_LOCK_NESTING is enabled, which is the default
> on x86 with PROVE_LOCKING.
> 
> Make sh_info_lock a raw_spinlock_t. The section it protects copies the
> request to the shared page, notifies the backend and polls the event
> channel with hypercalls, may print and may queue the AER work. None of
> that sleeps. Without PREEMPT_RT the section already runs with interrupts
> disabled, and under pci_lock it does so on PREEMPT_RT as well.
> 
> Found with slockdep.
> 
> Fixes: 956a9202cd12 ("xen-pcifront: Xen PCI frontend driver.")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Sebastian

