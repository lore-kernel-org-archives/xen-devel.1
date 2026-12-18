Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83DE4606A32F
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:40:12 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1539895.1717904 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeVNY-0007Oa-OP; Fri, 18 Dec 2026 10:40:00 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1539895.1717904; Fri, 18 Dec 2026 10:40:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeVNY-0007OT-Le; Fri, 18 Dec 2026 10:40:00 +0000
Received: by outflank-mailman (input) for mailman id 1539895;
 Fri, 18 Dec 2026 10:40:00 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <lin.liu01@citrix.com>) id 1xeVNY-0007ON-2D
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 10:40:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeVNX-009Z0L-7o
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 11:39:59 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <lin.liu01@citrix.com>)
 id 6b250d6d-e002-0a2a0a5209dd-0a2a45088a0e-24
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 11:39:59 +0100
Received: from [160.101.131.9] (helo=na1pdmzitismtp02.tibco.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <lin.liu01@citrix.com>)
 id 6b250d7e-f659-0a2a45080019-a0658309c6be-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 11:39:59 +0100
Received: from cdev-nkg (unknown [10.113.40.46])
 by na1pdmzitismtp02.tibco.com (Postfix) with ESMTP id A2972896FE91;
 Fri, 18 Dec 2026 05:37:42 -0500 (EST)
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
To: xen-devel@lists.xenproject.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	jgross@suse.com,
	sstabellini@kernel.org,
	oleksandr_tyshchenko@epam.com,
	boris.ostrovsky@oracle.com
Subject: Re: [PATCH] xenbus: Avoid shutdown deadlock on requests to a stopped xenstored
Date: Fri, 18 Dec 2026 10:39:52 +0000
Message-ID: <20261218103952.1226795-1-lin.liu01@citrix.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <7e7d9e58ef7404cdf6e582bd3ca2091a394e9bd7.1797588454.git.lin.liu01@citrix.com>
References: <7e7d9e58ef7404cdf6e582bd3ca2091a394e9bd7.1797588454.git.lin.liu01@citrix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1797590399-CCB7187B-C07EEDB7/0/0
X-purgate-type: clean
X-purgate-size: 206
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Please ignore this version, I missed the Signed-off-by.

Resent here:
https://lore.kernel.org/xen-devel/a368cd6b9650eef4012311007ca9ca2b706ed6f0.1797589060.git.lin.liu01@citrix.com/T/#u

Thanks,
Lin

