Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C8F9606A32F
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=SIhVADZI
Received: from list by lists.xenproject.org with outflank-mailman.1519389.1707782 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbGrV-0002Z5-DH; Wed, 09 Dec 2026 12:33:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519389.1707782; Wed, 09 Dec 2026 12:33:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbGrV-0002Yy-AM; Wed, 09 Dec 2026 12:33:33 +0000
Received: by outflank-mailman (input) for mailman id 1519389;
 Wed, 09 Dec 2026 12:33:32 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25acb654900079ba@swg.vates.tech>)
 id 1xbGrU-0002Ys-KT
 for xen-devel@lists.xen.org; Wed, 09 Dec 2026 12:33:32 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbGrT-00GwHe-Ti
 for xen-devel@lists.xen.org; Wed, 09 Dec 2026 13:33:31 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25acb654900079ba@swg.vates.tech>)
 id 6b194a98-2eae-0a2a0a5409dd-0a2a450cc4c6-12
 for <xen-devel@lists.xen.org>; Wed, 09 Dec 2026 13:33:31 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25acb654900079ba@swg.vates.tech>)
 id 6b194a9b-f479-0a2a450c0019-b9ff1c239501-3
 for <xen-devel@lists.xen.org>; Wed, 09 Dec 2026 13:33:31 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a25acb654900079ba.003 for <xen-devel@lists.xen.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 09 Dec 2026 12:33:28 +0000
Received: from [192.168.1.61] (142.220.66.37.rev.sfr.net [37.66.220.142])
 (Authenticated sender: ngoc-tu.dinh@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id EC9F081E10;
 Wed,  9 Dec 2026 13:33:27 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=ApyK1CPIevDQ0LnLQ1MtQfm4PFxXEs1LeHZbcoTbEB8=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=SIhVADZIIvJq62P44viR/wdESCWTiMYt20EbsoTLAd/+YbrGWurmCujjyLI7mWy2GcFod6fJd
 Z2njsmYAJaLNSRdZqSgiIcG02GIInHqly1RNyWIsI1U92PI3/uAj1eKYWBeRmirWGbbH5ySfVAt
 TXTaakO4LF1CHloDxiQ8z4Jghyp8hxmLYCYhCHOjbySlTJlfTSGeIl4Hub1QZ+f/D2V9VJe+vlE
 tjcxGREgYjVRapuBiEVQwfD5sgwLdxVgBhAYSvgMTV5GJoDYp5O/h2BsSYt1bEpEspOgwo9SRvJ
 ndXt05tmRa+gxMpJKy8irKWxDGFwLZBXCrm1sfSbEAeQ==
X-Zone-Loop: 9387d8cbf55677911117d26103944bc6d41d0acbdb10
x-campaign-type: default
x-transaction-id: 6ed6eb69-744d-4cfe-ba17-78b023ce2300
x-swg-uid: 01-38dc0a1f-3d00-469e-ac9d-bc96a6506e6d
X-Mailer: Sweego
Message-ID:
 <1796819608.8631fc262581453bbf619ec5b2062170.1a25acb654900079ba@vates.tech>
x-swg-bid: 1796819608.8631fc262581453bbf619ec5b2062170.1a25acb654900079ba
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Wed, 9 Dec 2026 13:33:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: guest clock drift with viridian and hap=1
Content-Language: en-US
To: Jan Beulich <jbeulich@suse.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 xen-devel@lists.xen.org, James Dingwall <james-xen@dingwall.me.uk>
References: <axfa5Pag_BRrTiMq@dingwall.me.uk>
 <1796756768.8631fc262581453bbf619ec5b2062170.1a2570c85e6000b28c@vates.tech>
 <a8549261-2edc-4bd0-bcf6-e8f3da5c36e8@suse.com>
From: Tu Dinh <ngoc-tu.dinh@vates.tech>
In-Reply-To: <a8549261-2edc-4bd0-bcf6-e8f3da5c36e8@suse.com>
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.4ee.b72ac45f2e122568.1a25acb61fb.80a3cb1cddbeb25f=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796819608059
X-purgate-ID: tlsNG-d25034/1796819611-52132A5B-DF7EEFD5/0/0
X-purgate-type: clean
X-purgate-size: 1576
X-Spam-Status: No, score=-5.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.4ee.b72ac45f2e122568.1a25acb61fb.80a3cb1cddbeb25f=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 09/12/2026 08:19, Jan Beulich wrote:
>> What about adding a pair of
>> arch_domain_freeze_time/arch_domain_thaw_time functions and moving the
>> Viridian logic there? domain_pause_ext/domain_unpause_ext can be added
>> to use these functions depending on the flags, and then
>> hap_track_dirty_vram (plus any other places where time freeze is not
>> desired) can use these pause calls instead, one by one=2E I have a seri=
es
>> that I can post later=2E
>=20
> =2E=2E=2E whether these are really the only two uses which would need co=
nverting=2E
> I suspect there are more, and I wouldn't exclude it may be a majority=2E=
 In
> which case maybe the approach wants (needs?) to be a little different=2E
>=20
> (Btw=2E the "_ext" part of the suggested name is of course subject to
> improvement=2E)
>=20
> Jan
>=20

You're right, by the definition of "explicitly suspended", most of the
pause actions during a domain's lifetime (paging_log_dirty_*,
XEN_DOMCTL_monitor_op, ioreq_server_*, etc) should not pause the
Viridian ref counter=2E

I can change my series so that Viridian time is frozen only while the
domain is paused by the toolstack=2E In this case, the _ext variants
should become unnecessary=2E


-- 
Ngoc Tu Dinh | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates =
solutions

web: https://vates=2Etech
---=Part.4ee.b72ac45f2e122568.1a25acb61fb.80a3cb1cddbeb25f=---

