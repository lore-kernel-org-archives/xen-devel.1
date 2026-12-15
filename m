Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E73F1606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:44:31 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1531519.1713972 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdO8u-0001nP-Pl; Tue, 15 Dec 2026 08:44:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531519.1713972; Tue, 15 Dec 2026 08:44:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdO8u-0001nI-Me; Tue, 15 Dec 2026 08:44:16 +0000
Received: by outflank-mailman (input) for mailman id 1531519;
 Tue, 15 Dec 2026 08:44:15 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <nicola.vetrini@bugseng.com>) id 1xdO8t-0001nA-2V
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 08:44:15 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdO8s-000Xyn-FQ
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 09:44:14 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <nicola.vetrini@bugseng.com>)
 id 6b20fdcd-e002-0a2a0a5209dd-0a2a4502cd70-40
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 09:44:14 +0100
Received: from [162.55.131.47] (helo=support.bugseng.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <nicola.vetrini@bugseng.com>)
 id 6b20fdde-4900-0a2a45020019-a237832fa6d8-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 09:44:14 +0100
Received: from support.bugseng.com (support.bugseng.com [162.55.131.47])
 (Authenticated sender: nicola)
 by support.bugseng.com (Postfix) with ESMTPA id ED2004EE0151;
 Tue, 15 Dec 2026 09:44:13 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
Authentication-Results: bugseng.com; arc=none smtp.remote-ip=162.55.131.47
ARC-Seal: i=1; d=bugseng.com; s=openarc; a=rsa-sha256; cv=none; t=1797324254;
	b=cZIWrTSixKRiIzHfjQliWzx6R0MuY6PWGb3c3nu9EKZGM6zX02+GR3aI6QDUKgcRGPbS
	 Ha+EUryaqyJyPAv7lmtUDMDnR2bfjy0cBzsDOgEGS1oif3bdPzsLhmasrlNNghkRqrApQ
	 KQvS/W4eb9Tq1KMZuHZPWI/ghZZrP8b4Z5CwyZWXtmbiVMeePH4uUtSXvhm7mhdaYl8JL
	 aYzwdNKs/2caomSX+bexTwgUGBEgHC6nY7MHoQtTC3g13NiA3Q5bdutWNh5KKLssbZG6+
	 z5KCxpP1UT6V4fVN83Hjxq63r/zds4+JwdcNO0kwm6xKPTYddldafoyVQ8kCM6yMTxcHx
	 cB76lr3basIICnJhYST2x/b+pB7TK1GK1yblGNi2LQoi8oAxrIqJ5hvnndnVrZOH4ESZm
	 fY8wS3mLkLr+H/G278KYG6Cp0Eyoe/Wc2g+cB8Cn7pJaYIlm8SwB0AxnoPP2hAhyLWDaa
	 u8nZghxkCzfnoakTOn/PtZXw8fptLNxWKAZCysIiWgDan5DO+uqpmfQNzkYzf3oTGBx3z
	 4JmxEDIvZbUra7eAU5sjoEWYgaOzlTHf60ONQSh5OXukERwDrhrOazD4CV7FcvBNHuVGP
	 TqqFGosrqcdIFCSwRSlPsOK3rEiWeESFoPxqDTKcppKq3AFONTEAKos1Ll3k+DU=
ARC-Message-Signature: i=1; d=bugseng.com; s=openarc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797324254;
	h=MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:References:
	 Message-ID:X-Sender:Organization:Content-Type:
	 Content-Transfer-Encoding;
	bh=RAbaL1Pg2TBveKQKt1sPhD9EraPMMzGLsEUvDF+Ib5o=;
	b=Sw70naRuMZu4PITv0S06zyQGgnOqAIDpAsCbvZedQrOlRfL0IV3jRmOedBKVQn1thSxZ
	 YVbs9/EURNVUqmuaCIP2Rp0XUWv1RyX3I0Skoov623OzPTgbl1FFPLxSp4vdpIwqzV1Gl
	 /Us7gXvmm65cmRiZRGVUZBNLCHbCMkSYv+FTpnQvB6mKvWqCQaMrnGzMEhTs0PJVYN5Gn
	 aCnQnSGTnFMPlciecAiOA8mNQs3pIdTFcBrqfSiqHRAbxgOyjbf6asQ18jF6J3pBHMbfg
	 V0G5v4h6DSs6Bchh2x4/K5t62HWqaPCmttVklXmS9aXY9iBJOF9b+y1095npJDhIPbHmI
	 vNkw/4MG8o2RIdPqCnUB2UxQvPxmfywGNmEeCR3LejvGfInHh0lDXkaSRTYM5S6vIK0J5
	 ARGQZBti75YI02Mw+mHcfgti/F+Dpzv6EMSs5zIwXdtur7m0pOwbeNCk/64EU0HJymCWx
	 Vx7M+q+M1sYwcDJvRIH2b+2M964Lmd0bBO9s95EmOucX1gtwX86D5KBXdj+JxkpM0+bP/
	 3n7ejOIbOwi2R2eiTkEX0U7iAU5+NJh1OPVKuCZDOO7m15pCEn4azscl4jr8fyYjGAVNz
	 Q9l8CzedyX/8B7rePYE3SHHJgdY7NWZLpJZaiY2KHDyp08Up17hdoLKOYifVqHs=
ARC-Authentication-Results: i=1; bugseng.com; arc=none smtp.remote-ip=162.55.131.47
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 09:44:13 +0100
From: Nicola Vetrini <nicola.vetrini@bugseng.com>
To: Jan Beulich <jbeulich@suse.com>
Cc: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>, Doug Goldstein
 <cardoe@cardoe.com>, Stefano Stabellini <sstabellini@kernel.org>, Baptiste
 Le Duc <baptiste.le-duc@vates.tech>, Andrew Cooper
 <andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>,
 "michal.orzel | Guest" <michal.orzel@amd.com>, Jan Beulich
 <jan@xenproject.org>, Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_P?=
 =?UTF-8?Q?au_Monn=C3=A9?= <roger.pau@amd.com>,
 xen-devel@lists.xenproject.org
Subject: Re: [PATCH 05/21] eclair: set the STD.macident limit
In-Reply-To: <7b30fa19-cd5f-439e-a505-9868d6a9433f@suse.com>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
 <1e035e95fe5fc2d042bcb4a372f125e65fadd3d3.1797276215.git.dmytro_prokopchuk1@epam.com>
 <7e773253-fa96-45ca-9765-64e6d1245bad@suse.com>
 <b0c3ba5f9699f1c13e7d2237b2ea0269@bugseng.com>
 <7b30fa19-cd5f-439e-a505-9868d6a9433f@suse.com>
Message-ID: <5feb76c11cd731719f1486bb926c6e7f@bugseng.com>
X-Sender: nicola.vetrini@bugseng.com
Organization: BUGSENG s.r.l.
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-720697/1797324254-F87266C6-8A5ABCFF/0/0
X-purgate-type: clean
X-purgate-size: 1030
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-15 09:03, Jan Beulich wrote:
> On 15.12.2026 09:00, Nicola Vetrini wrote:
>> On 2026-12-15 08:55, Jan Beulich wrote:
>>> On 14.12.2026 21:04, Dmytro Prokopchuk1 wrote:
>>>> From: Nicola Vetrini <nicola.vetrini@bugseng.com>
>>>> 
>>>> Give ARM64 and x86_64 an 8192 limit on macros defined in one
>>>> translation unit, and document it. This replaces the placeholder
>>>> STD.ppifnest entry.
>>> 
>>> What is the choice of 8k based upon?
>> 
>> My rationale was "the smallest power of two that doesn't trigger a
>> violation".
> 
> And we're closer to the lower bound of that range (4k) right now, or 
> closer
> to the upper one (8k), putting us at risk of unexpected breakage as new
> macros are introduced?
> 

No idea, I proposed this change a while ago. I guess the easiest way to 
test it would be to run it with the standard-mandated limit of 4k.

-- 
Nicola Vetrini, B.Sc.
Software Engineer
BUGSENG (https://bugseng.com)
LinkedIn: https://www.linkedin.com/in/nicola-vetrini-a42471253

