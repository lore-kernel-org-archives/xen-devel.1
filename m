Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB0C606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 17:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gsD3qkKh
Received: from list by lists.xenproject.org with outflank-mailman.1552221.1723891 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiaaT-0006uN-RL; Tue, 29 Dec 2026 17:02:13 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552221.1723891; Tue, 29 Dec 2026 17:02:13 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiaaT-0006uC-LO; Tue, 29 Dec 2026 17:02:13 +0000
Received: by outflank-mailman (input) for mailman id 1552221;
 Tue, 29 Dec 2026 17:02:13 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xiaaT-0006u6-5P
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 17:02:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiaaR-00ALna-Px
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 18:02:11 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b33e774-2eae-0a2a0a5409dd-0a2a45028bf4-36
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 18:02:11 +0100
Received: from [209.85.128.52] (helo=mail-wm1-f52.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b33e793-4900-0a2a45020019-d1558034dc4d-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 18:02:11 +0100
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bce42696e3so58544105e9.0
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 09:02:11 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb4d445bdsm811903605e9.4.2026.12.29.09.02.09
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 09:02:10 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:Content-Language:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563731; x=1799168531; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iJnEVT/f7X1bGMCzlIs6J/rrffWZN3YYUfo3JBrKcVA=;
        b=gsD3qkKhlamGBejadyn6Z6ek/nJvOFd+lzlp064chSlU9PKtu4rvSh/QEEAczlNfIH
         STLTv+4+jIwDNVUUxZQd73DTUqAXerYSz4GYwi+E3oLF1hRoZTEej4rQLUD4x/K5Dvw+
         PdQrpVYtepaY5dHMzMezC0AgVsW77Q5xXZdcdccaA9zC/TbrbtOzlnYmOUqSEufWXLL3
         OHa7wzSQ42QFsXD4lLOblkf/W/aA1X8BGJRBIypYgZxj97YINf1adJT1spY5SUloJA9S
         1d+iVwEnrzHsTSOmScsABFw9/XqiCbtIOxpM2iTpRjvfR51UakB2S89rEI9r85Jbccwq
         ruQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563731; x=1799168531;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iJnEVT/f7X1bGMCzlIs6J/rrffWZN3YYUfo3JBrKcVA=;
        b=xl/I2uvlsIiR8FdP1oN5VZiGObH5BRgT2OlGN+BwNJTTvEli7BsemSXVL1DKPg7qYA
         7bEK4i0hoX1w7NCmA90T/Wqxff2VIeHDidPQ4FxcDOnwKuJGcT8QcVpgYu+e3REezJRY
         w453Nt2kcvmINvwuAbJwE34moe54SRtYB3CBdaTByleAby0mZgvOqaMne3CrDWu1gjbo
         QRwNS6+e6OM7tBA1yJJ3RfQMAs2hG7lC6T8R13XX6rEV4nw4kY9L5h5+u0UC8UGtFOzx
         b8it+1bWQsYzW1JGyR2Hqx7xwJvvAsPznKvFa2mGSLGSwklKfyj4W2LxXEy/dTUccaej
         EX3Q==
X-Forwarded-Encrypted: i=1; AL+hErEYiDl6x1B9QFLAHmQL6EGDmK+wRkwD6N19pkSQ6ESJ1eWCeQtVuWPSCxOMZYELFZv+uvGyH2tlrME=@lists.xenproject.org
X-Gm-Message-State: AB4q+uHAH8Bye/U6BBBkujQsb4piwnjEKNI8K6Tc5aiCJFCReovY9+Oc
	Lvo0O6IiNN6GNjarV7AKb/O3gQ8uIdUKtgYtxshqW0HMAb4RtRurAKzi
X-Gm-Gg: AZFdTZczYG0wr7EziHgbiwC8M9CSG3KPWLHSm/5i5rwFLBAWYAbBVxTrL0X3oCl1RDz
	ACO+uJYECEltVXwQcAhS3v/I+pCV+uq1gRJnvPQeVfRHfZs6aG8hLjVovkTsDS1iiBa3qxu9d15
	2YoarZ3VEMKNuLs1vQjz7jVmbCetMtPJ2k7DiDB7Qx4i2ezz6KIUJosnbxQ6LUx+3e76vcSKcdq
	4TiBAksEhMoFfWrW3MK9ytc07QQsMe2wus55vS5CJfkTadmrxkWe61ieAhejyaKcEkH7BU3CLnA
	qdYZycP+oBJEGAkFzAo95DfZrFmdpDRvcqQzx1GKfuxAoBropN+cZbfPxpdmOmW6D8lqCMDLYA4
	oRM5lC1j8duWNnahD+t1VelYXVNJP3uJCwZdatY3D/u/zGUhWwt0bcAAaAiuf1TJ86pPL7jIOFs
	2KCMJ8HsN5nRZTtlra82JK9IYxbb4ghZx5zILPvOLaiP+2sp5Y3QVG5njRKb9rz2k9M5p1uGN/W
	CN7F8Og3wrnUQBEx23l+UGjbuyVBzMRz0p9RSvBH5OSc0h31yFmZ15TEBOl7q/+Q3Q9G1CAutzA
	KPCckwigfGJY6PNQeHtnE88GF9xISn/OZ3Hb/VEs83IzYcByAZTetLEF6tmMdpqRx01+hWmYfge
	uWAIJ0R5rytML76olCMZROQ0=
X-Received: by 2002:a05:600c:4ed2:b0:4bd:acdd:b37e with SMTP id 5b1f17b1804b1-4bdcf8c6ademr368329595e9.35.1798563730690;
        Tue, 29 Dec 2026 09:02:10 -0800 (PST)
Message-ID: <a9a5732c-0cc9-4089-b7d2-b068c01575e3@gmail.com>
Date: Tue, 29 Dec 2026 18:02:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [XTF][PATCH v2 8/8] MAINTAINERS: add a MAINTAINERS file
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 xen-devel@lists.xenproject.org
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>
References: <1798454137.8631fc262581453bbf619ec5b2062170.1a2bc3851060005ffa@vates.tech>
 <1798454466.8631fc262581453bbf619ec5b2062170.1a2bc3d574e0005ffa@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1798454466.8631fc262581453bbf619ec5b2062170.1a2bc3d574e0005ffa@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-720697/1798563731-F1F896C6-665689A8/0/0
X-purgate-type: clean
X-purgate-size: 9629
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Baptiste,

On 12/28/26 11:40 AM, Baptiste Le Duc wrote:
> Andrew Cooper maintains the whole tree, which has so far been x86 only. Now
> that XTF gains RISC-V support, reviews of the RISC-V specific files should
> not all fall only on him.
> 
> Introduce a MAINTAINERS file, derived from Xen's with the guidelines and
> the check-in policy simplified to suit XTF, to document who looks after
> what. Keep Andrew as the maintainer of the whole tree, and add myself as a
> co-maintainer of the RISC-V specific files and as a reviewer of the CI.
> 
> Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> ---
> Oleksii, would you like to be listed as a reviewer (R:) of the RISC-V
> entry?

Yes, please add me:
   R:	Oleksii Kurochko <oleksii.kurochko@gmail.com>

> ---
> Changes in v2:
> - Replace the GitHub CODEOWNERS file, which only works for owners with
>    write access to the repository, with a MAINTAINERS file. This also
>    matches what Xen does.
> - Drop Hiago's Reviewed-by because of the above changes.
> ---
>   MAINTAINERS | 146 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

Considering that adding of MAINAINERS and how it should look requires 
Andrew's opinion please apply my comments with caution.

>   1 file changed, 146 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> new file mode 100644
> index 0000000..e82fcde
> --- /dev/null
> +++ b/MAINTAINERS
> @@ -0,0 +1,146 @@
> +
> +	List of maintainers and how to submit changes
> +	=============================================
> +
> +This file is derived from Xen's MAINTAINERS file, with the guidelines and
> +check-in policy simplified to suit XTF.
> +
> +Please try to follow the guidelines below.  This will make things
> +easier on the maintainers.  Not all of these guidelines matter for every

Nit: I didn't check but it seems like word 'easier' could be put on the 
previous line and so it will look a little bit nicer for my taste, at least.

> +trivial patch so apply some common sense.
> +
> +1.	Always _test_ your changes, however small, by running the affected
> +	tests under Xen.
> +
> +2.	Make sure your changes compile correctly in multiple
> +	configurations. For example, x86 and RISC-V, with both GCC and
> +	Clang.

Considering that support of new architecture could be added probably it 
is too much to update this line each time or control to not miss this 
update so maybe it is better not to mention architecture at all?

> +
> +3.	Make your changes available to the relevant maintainers in the
> +	list, either as a patch or as a GitHub pull request against
> +	https://github.com/andyhhp/xtf. Be prepared to get your changes
> +	sent back with seemingly silly requests about formatting and
> +	variable names.  These aren't as silly as they seem. One job the
> +	maintainers do is to keep things looking the same. See CODING_STYLE.
> +

"in the list" is ambiguous here. Could it name the list and the
subject prefix explicitly, e.g. "as a patch to
xen-devel@lists.xenproject.org with an [XTF] subject prefix"?

> +	PLEASE remember that submissions must be made under the terms
> +	of the "Developer's Certificate of Origin" (DCO) and should include
> +	a Signed-off-by: line.

it: XTF has no copy of the DCO text, so the reference has nothing to 
point to. Maybe link to the DCO section of Xen's CONTRIBUTING file, or 
to https://developercertificate.org/.

> +
> +4.	Make sure you have the right to send any changes you make. If you
> +	do changes at work you may find your employer owns the patch
> +	not you.
> +
> +5.	Happy hacking.
> +
> +
> +Descriptions of section entries:
> +
> +	M: Maintainer: FullName <address@domain>
> +	   Maintainers should be CCed on patches.  At least one of them
> +	   needs to approve changes to the covered files.
> +	R: Designated reviewer: FullName <address@domain>
> +	   Reviewers should be CCed on patches.  However, they do not
> +	   have a formal governance role, and are listed here
> +	   simply because of their own request.
> +	S: Status, one of the following:
> +	   Supported:	Someone is actually paid to look after this.
> +	   Maintained:	Someone actually looks after it.
> +	   Odd Fixes:	It has a maintainer but they don't have time to do
> +			much other than throw the odd patch in.
> +	   Orphan:	No current maintainer [but maybe you could take the
> +			role as you write your new code].
> +	F: Files and directories with wildcard patterns.
> +	   A trailing slash includes all files and subdirectory files.
> +	   F:	arch/x86/	all files in and below arch/x86
> +	   F:	arch/x86/*	all files in arch/x86, but not below
> +	   One pattern per line.  Multiple F: lines acceptable.
> +
> +
> +	Check-in policy
> +	===============
> +
> +In order for a patch to be checked in, in general, several conditions
> +must be met:
> +
> +1. In order to get a change to a given file committed, it must have
> +   the approval of at least one maintainer of that file.
> +
> +   A patch of course needs Acks from the maintainers of each file that
> +   it changes; so a patch which changes arch/riscv/setup.c and
> +   common/setup.c would require an Ack from each of the two sets of
> +   maintainers.

RISC-V specific details in the common file I think isn't a good idea. 
the part after ';' will be useless if we will have just a maintainer 
script which could be mentioned here. (also, see my comment below about 
this script)

> +
> +   See below for rules on nested maintainership.
> +
> +2. Each change must have appropriate approval from someone other than
> +   the person who wrote it.  This can be either:
> +
> +  a. An Acked-by from a maintainer of the code being touched (a
> +     co-maintainer if available, or a more general level maintainer if
> +     not available; see the section on nested maintainership)
> +
> +  b. A Reviewed-by by anyone of suitable stature in the community

Is it R-by really enough? Above it is mentioned that " However, they do 
not have a formal governance role, and are listed here simply because of 
their own request." so sounds like it even Reviwer doesn't have enough 
power to approve changes.

> +
> +3. Sufficient time must have been given for anyone to respond.  This
> +   depends in large part upon the urgency and nature of the patch.
> +   For a straightforward uncontroversial patch, a day or two may be
> +   sufficient; for a controversial patch, a week or two may be better.
> +
> +4. There must be no "open" objections.
> +
> +In a case where one person submits a patch and a maintainer gives an
> +Ack, the Ack stands in for both the approval requirement (#1) and the
> +Acked-by-non-submitter requirement (#2).
> +
> +In a case where a maintainer themselves submits a patch, the
> +Signed-off-by meets the approval requirement (#1); so a Review
> +from anyone in the community suffices for requirement #2.
> +
> +       The meaning of nesting
> +       ======================
> +
> +Some maintainership areas are "nested": for example, there is an entry
> +for arch/riscv, and there is a section at the end called "THE REST"
> +which covers the whole tree.  The meaning of nesting is that:
> +
> +1. Under normal circumstances, the Ack of the most specific maintainer
> +is both necessary and sufficient to get a change to a given file
> +committed.  So a change to arch/riscv/setup.c requires the Ack of a
> +RISCV maintainer for that part of the patch.

Do we really want to have such detailed explanation and again RISC-V 
specific one?

> +
> +2. In unusual circumstances, a more general maintainer's Ack can stand
> +in for or even overrule a specific maintainer's Ack.  Unusual
> +circumstances might include:
> + - The patch is fixing a high-priority issue causing immediate pain,
> + and the more specific maintainer is not available.
> + - The more specific maintainer has not responded either to the
> + original patch, nor to "pings", within a reasonable amount of time.
> + - The more general maintainer wants to overrule the more specific
> + maintainer on some issue. (This should be exceptional.)
> +
> +
> +Maintainers List (try to look for most precise areas first)
> +
> +		-----------------------------------
> +
> +Continuous Integration (CI)
> +M:	Andrew Cooper <andrew.cooper3@citrix.com>
> +R:	Baptiste Le Duc <baptiste.le-duc@vates.tech>
> +S:	Maintained
> +F:	.github/

Nit: .pre-commit-config.yaml is CI configuration as well.

> +
> +RISCV
> +M:	Andrew Cooper <andrew.cooper3@citrix.com>
> +M:	Baptiste Le Duc <baptiste.le-duc@vates.tech>
> +S:	Supported
> +F:	arch/riscv/
> +F:	build/riscv/
> +F:	config/default-riscv.cfg.in
> +F:	tests/stubriscv/
> +
> +THE REST
> +M:	Andrew Cooper <andrew.cooper3@citrix.com>
> +S:	Maintained
> +F:	*
> +F:	*/
> 

Probably, i is also needed to introduce something like Xen has then in 
scripts/get_maintainer.pl. Xen's one can't be re-used but with these two 
lines added to THE REST:

      L:	xen-devel@lists.xenproject.org
      V:	xen-maintainers-1

it works from the XTF tree, e.g. for patch 4 it gives Andrew,
you and xen-devel. The L: line (and its description, dropped from
the "Descriptions of section entries") would also document where
XTF patches go.

But it could be weird to use Xen's scripts/get_maintainer.pl script so 
maybe better to introduce a separate. Could be done separately and not 
inside this patch, I think, if it is necessary at all.

~ Oleksii

