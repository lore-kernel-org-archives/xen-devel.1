Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80453606A325
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=apertussolutions.com header.i=@apertussolutions.com header.a=rsa-sha256 header.s=x header.b=lBXL6Y6M
Received: from list by lists.xenproject.org with outflank-mailman.1522576.1709701 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbhsA-0006Jy-0x; Thu, 10 Dec 2026 17:24:02 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522576.1709701; Thu, 10 Dec 2026 17:24:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbhs9-0006Jr-Uh; Thu, 10 Dec 2026 17:24:01 +0000
Received: by outflank-mailman (input) for mailman id 1522576;
 Thu, 10 Dec 2026 17:24:00 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dpsmith@apertussolutions.com>) id 1xbhs8-0006Jl-H5
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 17:24:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbhs7-003wRG-JC
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 18:23:59 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dpsmith@apertussolutions.com>)
 id 6b1ae000-2eae-0a2a0a5409dd-0a2a450887dc-38
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 18:23:59 +0100
Received: from [136.175.108.122] (helo=mail-108-mta122.mxroute.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dpsmith@apertussolutions.com>)
 id 6b1ae02d-f659-0a2a45080019-88af6c7ab267-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 18:23:59 +0100
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta122.mxroute.com (ZoneMTA) with ESMTPSA id
 1a260fb9f00000d084.002 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 10 Dec 2026 17:23:52 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=x header.d=apertussolutions.com header.i="@apertussolutions.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:To:From:Subject:MIME-Version:Date"
X-Zone-Loop: 76b6d37540e4b5024c7ed26ac126751e1fe8c6adff90
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=apertussolutions.com; s=x; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:References:Cc:To:From:Subject:MIME-Version:Date:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID;
	bh=RRtRpCrarPJfgcxZQ8pLygpFwKpVLsrZvFSO7+CpLzc=; b=lBXL6Y6M4+WdMVFNOyaFAxW6ni
	9hlNxxGGo7XFfRr65vycGdShf2H64ioL3wKfIHmkUXv/VUj2dUmZ6QorJidrhJnGpXnh2sKz9aYe2
	ME4Bg+f1e/c+DyN9u/qvSQ8dqKdP6t0m6DLN7wSVpOl6x6yuXuf0REK7EgOanqbN4V9WA5jxlAXmx
	WvJE/wCjvHhBWvC8uaWPi65x22hrGKWPmT/VbFfN8MLN/yY5ymUz7hIbOMyb5zx1SbAF1SQMYQCjI
	rP+hYIwUcBooV6qNPUuro7FF8OIejfEwPLcQM+K3a+Ls1zZPH/9zQrik4+2BQjQgQun2qYZalbY/J
	B/yiX4/g==;
Message-ID: <ff3a755c-a4bb-4435-ae86-9c8980ff60cf@apertussolutions.com>
Date: Thu, 10 Dec 2026 12:23:46 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: RFC: Promote FLASK XSM Module to Supported in SUPPORT.md
From: "Daniel P. Smith" <dpsmith@apertussolutions.com>
To: Xen-devel <xen-devel@lists.xenproject.org>
Cc: Teddy Astie <teddy.astie@vates.tech>,
 Andrew Cooper <Andrew.Cooper3@citrix.com>
References: <51ed28b0-1c41-4e6b-95a9-786e59d4cd9f@apertussolutions.com>
Content-Language: en-US
In-Reply-To: <51ed28b0-1c41-4e6b-95a9-786e59d4cd9f@apertussolutions.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authenticated-Id: dpsmith@apertussolutions.com
X-purgate-ID: tlsNG-c1860d/1796923439-CC57487B-3AEBBA48/0/0
X-purgate-type: clean
X-purgate-size: 2776
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/6/26 11:19 AM, Daniel P. Smith wrote:
> Greetings,
> 
> This RFC is intended to start a dialogue following the discussion on the 
> November Xen Community Call. It proposes changing the status of the 
> FLASK XSM Module (the implementation in `xen/xsm/flask`) from 
> Experimental to Supported in SUPPORT.md, while leaving the FLASK default 
> policy Experimental.
> 
During the December call Andy raised a concern over the XSM hypercall. 
As I recall, the concern was around libxl invocations and a suggestion 
that the op should be renamed to flask_op. After looking into it 
further, the claim that libxl spends unnecessary time calling 
seclabel_to_sid during domain creation does not appear entirely 
accurate. The call is made only when the domain configuration supplied 
to libxl actually contains a seclabel (or the related init_seclabel / 
device-model seclabel fields). If no label is present, the conversion is 
skipped.

Separately, when XSM module support is not compiled in (CONFIG_XSM=n), 
the xsm_op hypercall is not registered in the hypercall table at all, so 
the call fails with -ENOSYS. When XSM module support is compiled in but 
FLASK is not the active module (dummy or SILO), the dummy do_xsm_op hook 
is used and simply returns -ENOSYS.

The existing warning in libxl is also poorly worded, it always says “XSM 
Disabled: ... not supported”, even when XSM module support is enabled 
and a non-FLASK module is active. Something along the lines of “XSM: 
FLASK not active / seclabel not supported” would be more precise. A 
simple change that could improve the logging situation would be for the 
dummy do_xsm_op hook to return a different but appropriate error code to 
allow the caller to differentiate whether XSM module support was 
disabled or if FLASK is not the active module.

In the end, making the xsm_op hypercall FLASK-only does not address the 
underlying issues. There is currently no clean runtime interface to 
determine whether XSM module support was built in and which module is 
active. Checking the command line for “xsm=flask” is insufficient, 
because the default module can be selected at compile time 
(CONFIG_XSM_FLASK_DEFAULT, CONFIG_XSM_SILO_DEFAULT, etc.) without any 
command-line argument. Simply renaming the hypercall would continue to 
perpetuate the existing layering violation, where the naming, 
structures, and operations exposed through the general xenctrl and libxl 
interfaces are already FLASK-specific.

If I misunderstood the issue, please elaborate and correct me. 
Otherwise, I do not believe renaming the hypercall is necessary. Was 
this the only blocking issue for this RFC to be accepted into the next 
release?

V/r,
Daniel P. Smith

