Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AF8B606A338
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 02:38:46 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1545962.1721099 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgCFO-00052d-TY; Wed, 23 Dec 2026 02:38:34 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545962.1721099; Wed, 23 Dec 2026 02:38:34 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgCFO-00052W-Qr; Wed, 23 Dec 2026 02:38:34 +0000
Received: by outflank-mailman (input) for mailman id 1545962;
 Wed, 23 Dec 2026 02:38:33 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <lin.liu01@citrix.com>) id 1xgCFN-00052N-AP
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 02:38:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgCFM-008fqV-Ni
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 03:38:32 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <lin.liu01@citrix.com>)
 id 6b2b340a-2eae-0a2a0a5409dd-0a2a4501aba8-12
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 03:38:32 +0100
Received: from [160.101.131.9] (helo=na1pdmzitismtp02.tibco.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <lin.liu01@citrix.com>)
 id 6b2b3427-5bcc-0a2a45010019-a0658309b380-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 03:38:32 +0100
Received: from cdev-nkg (unknown [10.113.40.46])
 by na1pdmzitismtp02.tibco.com (Postfix) with ESMTP id 2664785C0108;
 Tue, 22 Dec 2026 21:36:07 -0500 (EST)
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
Cc: boris.ostrovsky@oracle.com,
	jgross@suse.com,
	lin.liu01@citrix.com,
	linux-kernel@vger.kernel.org,
	oleksandr_tyshchenko@epam.com,
	sstabellini@kernel.org,
	stable@vger.kernel.org,
	xen-devel@lists.xenproject.org
Subject: Re: [PATCH RESEND] xenbus: Avoid shutdown deadlock on requests to a stopped xenstored
Date: Wed, 23 Dec 2026 02:38:24 +0000
Message-ID: <20261223023824.1388030-1-lin.liu01@citrix.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261222083015.113261-1-chunjie.zhu@citrix.com>
References: <20261222083015.113261-1-chunjie.zhu@citrix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d62444/1797993512-BF0DD5FD-8999A514/0/0
X-purgate-type: clean
X-purgate-size: 467
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 08:30:15AM +0000, Chunjie Zhu wrote:
> On Fri, Dec 18, 2026 at 10:22:20AM +0000, Lin Liu wrote:
>> +/* Set by the reboot notifier: a local xenstored may never reply again. */
>> +static bool xs_shutting_down;
>
> Nit: this could be __read_mostly.

Thanks Chunjie. It is written once at shutdown and read on every request
before that, so __read_mostly fits. I'll fold it into a v2 if one is
needed for other comments.

Thanks,
Lin

