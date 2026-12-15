Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E767606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 01:54:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E56C8LD4
Received: from list by lists.xenproject.org with outflank-mailman.1531220.1713805 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdHka-00019u-I9; Tue, 15 Dec 2026 01:54:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531220.1713805; Tue, 15 Dec 2026 01:54:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdHka-00019n-FI; Tue, 15 Dec 2026 01:54:44 +0000
Received: by outflank-mailman (input) for mailman id 1531220;
 Tue, 15 Dec 2026 01:54:43 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdHkZ-00019V-Lb
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 01:54:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdHkY-00GruZ-UG
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 02:54:42 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b209dc7-2eae-0a2a0a5409dd-0a2a450798f6-20
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:54:42 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b209de1-b4ea-0a2a45070019-ac6904fec3d4-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:54:42 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1C97F600ED;
 Tue, 15 Dec 2026 01:54:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21A911F01564;
 Tue, 15 Dec 2026 01:54:40 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Date:From:To:cc:Subject:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797299680;
	bh=Uc2D5+OI+u4zGf+D2khbnHl0ExL83WJSMdY/TtkWg6A=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=E56C8LD4hZiPOkdZHWHBPmps4b1T/lB2RKNXqU4qUs2emJfae2IWe/DiGqP12Byhq
	 TodsWRbFqz56zDpsLLaNFOj4pGZsOzVNaLLVlfAlncSEFNn+yI0j9k8eashvz2cpc1
	 nLS5XvH2e5KcHtgdKrB18JMhsfcyQJtASLQHc5ZScfcgFn20C3kZFRU+HiI50PBACO
	 EiWUhm4Rt/BnrIXVH45wskU8W+h4qLXnSa+7zKb0i/yf5tqX7KjW/sxV4RYx66cGjs
	 q2gL6WN3A9xNNKMp+KPvq6smclZ8Y3V1SpBuxIYEK5HY4IxdXkcOJIko1L5xvgTiXn
	 lrr8qbMyx4stw==
Date: Mon, 14 Dec 2026 17:54:39 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Dario Faggioli <dfaggioli@suse.com>, Juergen Gross <jgross@suse.com>, 
    George Dunlap <gwd@xenproject.org>
Subject: Re: [PATCH 12/21] sched: address Misra C:2012 rule 13.1
In-Reply-To: <41f8230118ae3f22da6734f8d58fc703c216e214.1797276215.git.dmytro_prokopchuk1@epam.com>
Message-ID: <7fed9828-4432-e921-68c0-dd0d62a218cb@kernel.org>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com> <41f8230118ae3f22da6734f8d58fc703c216e214.1797276215.git.dmytro_prokopchuk1@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-ef75cf/1797299682-A78D1AE4-04C406E0/0/0
X-purgate-type: clean
X-purgate-size: 546
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026, Dmytro Prokopchuk1 wrote:
> Several tracing initializer lists in credit, null and rt call
> functions such as has_cap(), c2r(), is_idle_unit(),
> cpumask_test_cpu(), and sched_unit_master(), which is covered by
> Misra C:2012 rule 13.1 ("Initializer lists shall not contain
> persistent side effects"). Use intermediate variables to overcome
> this.
> 
> No functional changes.
> 
> Signed-off-by: Dmytro Prokopchuk <dmytro_prokopchuk1@epam.com>

I'll stop replying but I think this is a regression in ECLAIR.


