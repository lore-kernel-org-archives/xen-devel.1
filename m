Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 084F6606A32F
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 15:43:19 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1510703.1703388 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYmTs-0000gT-BQ; Wed, 02 Dec 2026 15:42:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510703.1703388; Wed, 02 Dec 2026 15:42:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYmTs-0000gL-8A; Wed, 02 Dec 2026 15:42:52 +0000
Received: by outflank-mailman (input) for mailman id 1510703;
 Wed, 02 Dec 2026 15:42:51 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <abdelkareem.abdelsaamad@citrix.com>)
 id 1xYmTr-0000gF-3I
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 15:42:51 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYmTp-00DDwM-Rp
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 16:42:49 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <abdelkareem.abdelsaamad@citrix.com>)
 id 6b103c78-bab6-0a2a0a5309dd-0a2a450b84ea-2
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 16:42:49 +0100
Received: from [160.101.131.9] (helo=na1pdmzitismtp02.tibco.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <abdelkareem.abdelsaamad@citrix.com>)
 id 6b103c78-b7e8-0a2a450b0019-a0658309906c-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 16:42:49 +0100
Received: from fedora.eng.citrite.net (unknown [10.113.40.46])
 by na1pdmzitismtp02.tibco.com (Postfix) with ESMTPS id 45B9B854C7B5;
 Wed,  2 Dec 2026 10:40:59 -0500 (EST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
From: Abdelkareem Abdelsaamad <abdelkareem.abdelsaamad@citrix.com>
To: xen-devel@lists.xenproject.org
Cc: jbeulich@suse.com,
	andrew.cooper3@citrix.com,
	roger@xenproject.org,
	jason.andryuk@amd.com,
	teddy.astie@vates.tech,
	ross.lagerwall@citrix.com,
	stephen.cheng@citrix.com
Subject: Re: Re: [PATCH v3] x86/nsvm: Fix L2 VINTR intercept merging when only Xen intercepts L1
Date: Wed,  2 Dec 2026 15:42:40 +0000
Message-ID: <20261202154240.365423-1-abdelkareem.abdelsaamad@citrix.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261120024306.139976-1-stephen.cheng@citrix.com>
References: <20261120024306.139976-1-stephen.cheng@citrix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-42698a/1796226169-A9CC79EA-9ABD6D54/0/0
X-purgate-type: clean
X-purgate-size: 641
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ping!
Could I kindly ask if there is any further feedback on this, or if any
remaining concerns?

--Abdelkareem

On 20/11/2026 02:43, Stephen Cheng wrote:
>On 19/11/2026 11:46, Abdelkareem Abdelsaamad wrote:
>> When nesting SVM, if the L1 hypervisor has not requested a virtual interrupt
>> (VINTR) intercept for L2 while enabling the V_INTR_MASKING for the L2, Xen
>> should not force one.
>
>The change looks good to me. The V_INTR_MASKING clear case keeps the
>old behaviour, so it is not made worse by this patch, and it can be
>handled in a follow-up.
>
Reviewed-by: Stephen Cheng <stephen.cheng@citrix.com>

Stephen

