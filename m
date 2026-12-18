Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B65606A32E
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 07:50:19 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1539546.1717814 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeSj5-0004v5-OZ; Fri, 18 Dec 2026 07:50:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1539546.1717814; Fri, 18 Dec 2026 07:50:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeSj5-0004uY-LP; Fri, 18 Dec 2026 07:50:03 +0000
Received: by outflank-mailman (input) for mailman id 1539546;
 Fri, 18 Dec 2026 07:50:02 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <lin.liu01@citrix.com>) id 1xeSj3-0004YX-Vl
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 07:50:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeSj3-00DpaI-Ca
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 08:50:01 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <lin.liu01@citrix.com>)
 id 6b24e58d-8faa-0a2a0a5109dd-0a2a450cc21c-38
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 08:50:01 +0100
Received: from [160.101.131.9] (helo=na1pdmzitismtp02.tibco.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <lin.liu01@citrix.com>)
 id 6b24e5a8-f479-0a2a450c0019-a0658309dd4e-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 08:50:01 +0100
Received: from cdev-nkg (unknown [10.113.40.46])
 by na1pdmzitismtp02.tibco.com (Postfix) with ESMTP id D9852864E824;
 Fri, 18 Dec 2026 02:47:44 -0500 (EST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
From: Lin Liu <lin.liu01@citrix.com>
To: chunjie.zhu@citrix.com
Cc: andrew.cooper3@citrix.com,
	jan@xenproject.org,
	roger.pau@amd.com,
	teddy.astie@vates.tech,
	xen-devel@lists.xenproject.org,
	Lin Liu <lin.liu01@citrix.com>
Subject: Re: [PATCH] x86/smpboot: mask interrupts via TPR when taking a CPU offline
Date: Fri, 18 Dec 2026 07:49:53 +0000
Message-ID: <20261218074953.1217312-1-lin.liu01@citrix.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261218031147.85225-1-chunjie.zhu@citrix.com>
References: <20261218031147.85225-1-chunjie.zhu@citrix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d25034/1797580201-014C7A5B-11E12A99/0/0
X-purgate-type: clean
X-purgate-size: 330
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chunjie,

Raising the TPR before fixup_irqs() and fixup_eoi() makes sense
to me. It prevents pending interrupts from being serviced on the
outgoing CPU when stopmachine_action() re-enables interrupts,
without interfering with the IRR checks in fixup_irqs().

Reviewed-by: Lin Liu <lin.liu01@citrix.com>

Thanks,
Lin

