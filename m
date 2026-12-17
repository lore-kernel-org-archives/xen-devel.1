Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 666BF606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=mL9rNHhJ
Received: from list by lists.xenproject.org with outflank-mailman.1537429.1717008 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeCTT-0003HK-J6; Thu, 17 Dec 2026 14:28:51 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537429.1717008; Thu, 17 Dec 2026 14:28:51 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeCTT-0003HD-GX; Thu, 17 Dec 2026 14:28:51 +0000
Received: by outflank-mailman (input) for mailman id 1537429;
 Thu, 17 Dec 2026 14:28:50 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xeCTS-0003Gg-BC
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 14:28:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeCTR-005ONt-O0
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 15:28:49 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b23f1a1-e002-0a2a0a5209dd-0a2a4509d11c-0
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 15:28:49 +0100
Received: from [74.6.135.124] (helo=sonic310-14.consmr.mail.bf2.yahoo.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b23f1a0-be1a-0a2a45090019-4a06877ca133-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 15:28:49 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic310.consmr.mail.bf2.yahoo.com with HTTP; Thu, 17 Dec 2026 14:28:48 +0000
Received: by hermes--production-ir2-7c4859dc89-jbbfn (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID a12e9e014a8c1d84ae48b120f0e63aab; 
 Thu, 17 Dec 2026 14:28:46 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=a2048 header.d=aol.com header.i="@aol.com" header.h="Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aol.com; s=a2048;
 t=1797517728; bh=FYTPWdNKqsI4QWrEnLzgWe3ta7DXD9+3wS29QIUCM/A=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=mL9rNHhJtGGGaiAJm9vY0LnrA1893s8KtTaLXKPbLprIRAFENQi6O6tzFKdLsjPQagfNXZaXLUG
 6mrbkHkq3kJePn0XggAP5OvIcLlx9qkx/kPtzjA1lWdGfvIAZzqFX0Oo+JmX6sQQUxb0iN87OVkQC
 CIeOc6qVGG8EHMiEgiyS65NebXdtNRA7nXoH5WoGqnhIjYLpBdKNrCE56JroG3IUYO99HzF1n/RnJ
 5yZ7UwAAe1RLL4+0ktMcZqXmPc4Zz6DqhnTaZmLHlXbv69vlIlGcq1oACTH7uz0qvjDR3exkEEB0f
 8DulyDezdCdm7ZMSSzO4wxqKXB8ObwHnCMgw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797517728; bh=UQgEW3Gb/eU73yYyYZi23+qbNq9mcHGl4V30jvKKEBi=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=pMJJ9Ua/fqX/EQ1WHLk2cyjK7j9
 dV0qNOJqOfnFAsXIof8Oi3xXvbZDbXt47QuuTXxzlABAkkIikE+rJnEJR9NWCC/d+Ruta99jkMI1k
 lbEC4fs0G3GT+DYB4qLcTzjRyFv7H6gl4zaPH9cbZHh7yijqdLw6rC2nJ0m5wOBQvTsYg1PjH+zIg
 kLKz1oLdfCZZ6Io3q2FLcaJhEnv2Ooqyf4N2I2h8jD4cjDDbg0el8ykkKoz3L0wDbDj70YxiPKnbg
 dl2/0UPJllUZhjXFG0I7cPgzFF2XQJOyY/x5MsNrSdvlalRj/ZANgunLz0AzJhojjLcd110Jp+heT
 bGWo25w==
X-YMail-OSG: 7P7VsfsVM1nOLKDVaLfW.8N26ydkWh2WNKW51XyrjTxCUM17K2dBtUqOjtr9MCc
 T2wQ1O_LaF9n6P5Rp69zkHlqmbk36lVUyDagk1BxCaZjLZXVrNtQLUxggDWpbTbBNCCE.5xrHvnT
 Ss_BWt6fgZJWFJskD6a.zAJZNeJhgnlvpUrsMIMk22bXBRHVWJUedyggQ88P5XkPrIDsznN.Cjgi
 CBBd1182PsBWehglE0WQmXisbMPCo9bk67pSGpAVuBuQCtJmQ3eTuctc8nRS3TYpBW9_qMxFrpVU
 20lAsRH1loJPQ9WphIenfzA7x6UUjTpwIXk5WiQvK8i1JFGGYk1cFdnfN7WQF4U9wyq5_21qBKT3
 U0kOepiXtI.H9TrCWoKW8_zZsi38e4qXIcu4wwG.AEvAdYB90bysjxGbrm_k29CobEXeuI_b4okA
 VZhkBiPgn6Y_q6FZKB.1EP1sse0X5sk2OrNFrlProJGxTuJ_qFxAATVn1j0i8tCT1Sijd8wyyS8D
 ZrUk1ybYpp6OnmnOdwHqIYXC.tifpsstzCXbtNTWr.6Va0bXQkaf.ma1fLTvNnctfJgNB6RHxvJC
 zS18Zc9WGINnhklpxNB8UvJ4PMfbxEY2vkFNFE0JaPA3Tt2JbGiTKviX31EGTOhbklf_PyGeifP8
 5zKvENUqdFr_ecGg1LKhO9VZl8.sG9Uw45nZCr8d61OG0Jzl0V3Rk8UDt0HoydAs9tkrKzCamvLw
 jO5P_YaTTET5xFlGVjSFpIvqCeMdb4RoJSCU5qS0mYT012vBr1AdMBOC5qEmDKoMNshjOiipMZW.
 exY5a0_3VHsg0ZUAucwlVcpLG2o18JZR0Y7NJ9UukBI3ctQ9a7umQU4dxHcbh64MD2KY8y3TDA3B
 sDozjSY0IO8OecH3PUHvptxyvQBcX_XFzbcdABYrlB4tYW9QMJWIyQ4Rrx8BmsKdYgvGd6mqSu_0
 1GVH.vBrgfLhunfGVRN._WAOTzDtb5SpmSYdOYAwzZxlJIlq91ARclNjNvZsrxE1Mu9YyuLpbaJs
 GjTvZyXvzVsR2PLhrpECOdkhotpZleptWkA8KLaZtOruJVXDJ5tb72kg7u9kYPuSXP56poNxK.6d
 g540zpFUWrLgol82o4CRL4TYazSqPABIHjrRg5f7_D2gNRnUlaLJUs61vt7OmOkN9OCxdAh6bLMA
 hZsTQF1O2Ut5Q9p5q1rWtlJVRaMfPjaI4Ks5JonCONEDq2tiWIo.fzA15OONXBIzwbgbJQWP_h0A
 jbPzWrwmi.Yt8lVu0JPZ2wgSoDSLnjSkaevn7V2PXgs6i2.juspjEgHRh_UDAEgTBb1h_jbRHQUc
 7GWiMdeJluL641Y._ZPj0QQESa4PP62FfKjXLS5Wg2YezM5t5cgQXHUjCTtDfhabndbAVfv35LG0
 VZkA9QBCaFabcz7BCWdHdFHG8U09CJzA1ieSXFEyi5X1d6bZ9J5ZVmgE6oguiulkWTQ8WBDqYRUL
 Qk_dTPKFx9SdlsehIsCRey9STYyLcb_BaQGpDUI0ujRK9eBSNOj4MFVCj5mdFbuvUEuPssa9C4kh
 keaIuVddt8xoYRkBwTOlQsNbpOxdRtBOTyFCSvZolQeYQbHyyJQFhdo7jfschOaDfxCOCUCUpVEC
 reUAmETskHfRBOoK_RP6jNxE5uKRRYOOMQKMZMQ.u2co_fWPMxZCxpMZX_gKPN8tCz706CTM1mDJ
 .tLSUA13NoP3Ih1ef2H9YccfIbFJ0ldJyunNdVB9K7hstgF.WxtO9UwOG2ZAASzIQaEK4ydqOMWg
 roNT9hzUo8UkKl2gvuWttkKDW3.oc.ATCoqr6OHxNPtOOnqqTOSIjt_ehc3Yqmt9LQ.6EMbqJprS
 pXw7KX3F2ntTvkxh8aWgjqB6x3fQh4ogylbCTwe_O_AhNcmwRoljxH1lJBGNJPEe4kavtfQbcSjy
 aOqHuZzmldol9Yw_e2woWByYnoDGFD_zyzhvGVLbHnG8Kx.ornmqAJtbyDoOcwvKsc.A0LzphPiS
 6vZ3_0IiJoNmuqm7hSkV1tVg2UDI1fJB0Beild0O2s6ESVrhb7FdXOhSt4ctYdqyR2mVhn91fFEz
 5wPlaNAcnpcul45oMMF2TzU7_5_ahvn8lahv16C2TrlIpAWbljasnYBlvGVYDc2CmC5Yoen1sx6D
 avsd5lN5i9WVGrBr9IRBYOm3VPGYsPWpgLce_mAW37N.og.EU9K51YaZ8kLMPwiva1JwFCmHxtct
 5Oj7UmKi2qbecbHDhpfh3QmR2Uub4OarqpNAY.h1QBG8YP1htmK9cATS7vg--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 45b346ba-6397-4939-90c8-a2a8889b8c24
Message-ID: <8c87b362-b1d1-4059-9929-25ac914b2240@aol.com>
Date: Thu, 17 Dec 2026 15:28:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/ppc: Name the init data output section .init.data
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: Timothy Pearson <tpearson@raptorengineering.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <20261217142539.357628-1-oleksii.kurochko@gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <20261217142539.357628-1-oleksii.kurochko@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-bad1c0/1797517729-3A6DA034-E460B236/0/0
X-purgate-type: clean
X-purgate-size: 642
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17.12.2026 15:25, Oleksii Kurochko wrote:
> When the PPC linker script was switched to DECL_SECTION(), the leading
> dot of the init data output section was lost, so the section has been
> called "init.data" since.  All other architectures call it
> ".init.data", as did PPC before that change.
> 
> Restore the name.  Nothing refers to the output section by name, so
> this only changes the section header of xen-syms.
> 
> Fixes: 97b90f9bf2e5 ("xen/ppc: Ensure ELF sections' physical load addresses start at 0x0")
> Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Reviewed-by: Jan Beulich <jan@xenproject.org>


