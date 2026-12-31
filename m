Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2391606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 08:16:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=bEW1W7GH
Received: from list by lists.xenproject.org with outflank-mailman.1553358.1724737 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjBKD-0002TK-DV; Thu, 31 Dec 2026 08:15:53 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553358.1724737; Thu, 31 Dec 2026 08:15:53 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjBKD-0002TD-As; Thu, 31 Dec 2026 08:15:53 +0000
Received: by outflank-mailman (input) for mailman id 1553358;
 Thu, 31 Dec 2026 08:15:52 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xjBKC-0002Rz-2N
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 08:15:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjBKB-00BRe8-Fh
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 09:15:51 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b360f36-8faa-0a2a0a5109dd-0a2a4506c3ec-0
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 09:15:50 +0100
Received: from [74.6.135.123] (helo=sonic310-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b360f35-3eaf-0a2a45060019-4a06877bb695-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 09:15:50 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic310.consmr.mail.bf2.yahoo.com with HTTP; Thu, 31 Dec 2026 08:15:49 +0000
Received: by hermes--production-ir2-7c4859dc89-jpc6b (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID e5ce0071ce5147831644937ae680b3ac; 
 Thu, 31 Dec 2026 08:15:46 +0000 (UTC)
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
 t=1798704949; bh=zxuEgEo6PohM9/SlZNzO2hsI9BSfCbsKSEU03vnqVig=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=bEW1W7GH8+igw9edHSz/coCG2EMwkaKWFrclKOrFQ8NeiRHdwZI2qDAYZpl/npggBHk7XI+IOgu
 DDqnxQeP9EdTe93/vTfQRg2DWnHlh3/8TcHNexV1nXv6kAP4ln/KDYm6LfwK/gR03r0hJvxou4IV/
 W2cCRRsNZ9EWYztjZH1Wbpz4hOKdqJ8I1+B346AYPfisqTv3tO9NqvEAOnAbQi4/MSVppBJz0S9X1
 t+TR0g/QcjUnyCU7xPurz8UGLc0Gc5vHtC70CPLXVtLPHdZf57E2B2bLYPPjfMN5rdDfad3IPKiKJ
 YsOavXQxNSAuobfc3QhqDc8IckpZtXl0avnw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798704949; bh=IWoIEu7hukfYZy01pYUxt8xBKmfCrCrPgHtIeQqNT/X=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=tqeVuT+P6wFH2YnHo6K5z6Wk1mT
 l9bwYY2BjCihiTK1VOyOFwtFjOAG/vP9OdFXZtV8uwJFZ2zT3/L40KXxfh/LcNJRbVe8bcidzY+da
 zOc/i//gA3qar2P8CFSf5Ng4+ZX8IkN9ce9sTZhHJv/Apk/8I8gww5xZaJ4YukTxrE4d6qwjvKuzs
 m9P0HshvzWzxnpdtwnVX3OdT/BMj638I4dB6WrXr+51cxUp619jnGypUp9hx30VxZnf2KB8hFckXX
 YRpF5v6lG8o0y1dNk+Knu+BeOyTddmB84Moi23ToLLjg0xqM5oJuxO3LiW+NHCKXFYsMML9358QwM
 s0c8pNg==
X-YMail-OSG: 85pomUwVM1mQIciomeWm6jCImAqHBb8A3GWtLk3rCYP8qJMO3k4buul2SDw8o.d
 8MfYyQ3GN1RmlnT5oc5u2Sqm1nCjyiZvyq1v0d2a_18PSL_NSnzyi.7SlilMNzZNRH9bQXYqXmSJ
 qrGWyTjsCtzWBv14XHo5uj_PBr6ZHRPDmGQKt17RQwthBuJfMAG92A_rqaCC38r9As6ItmWPyL25
 IzvP0NXpdiicslLiDZIbNtOSL.jjzi.TiEx.BVcnbYAgYB23HfuNnL4qYaz9hG9lNy8OCVBsdRYb
 7oYBSREskOGUkwcS9t78km42.iZMEOSts6BlZA47cgaGQsciPAo5r8hg6q8AiFf0tUepETmTxGBW
 otiQDbGaywZjNr0KMCr5wt5ghc2PajLvA9AssIq5LJJ5gXWuF9lnJDmjskTula9pscIYVYI8yfD8
 jJjOwB710d.QEjDImwgG3NIA.Ai0uXF7LNeXKNWgT1djzsNnikiMu_cIf2sHysXTPeGImc9GWmPC
 tWN1BFdIpaxaWXcq3kZfR5o6ZbqXIcbW9kefmXFQWKxv59YiiLtKACjufS_SQYP9ZJz5QwJWGWR0
 fhElrb7rbRdwkbnwX3iAZjdL.CD2rIus.hs8xz8vfI3Qkr5fZ1mFKxB8WhOxTN.ltvpZ5nQtLfhf
 lsnkMsNeEpFk9PN4ZhVyAdbXrFqV7LsQag9rKXFWj3sFMycElmhzdiCaScMIGddCcHNd.iKjLQkn
 i2M4bwE4JU0SI61FTdlCaGGyS4MhBJOQjzIUmwwFmpA0Ufle.a8B9pJ3yBksSWBMfuKxfAL7CwOg
 Kh49XirECzxmFuDK39uYNUMZyLj3Gx7c9xsFDKuRBkAb4AiipKuTqYxBtEmmdYnLXfdD4LAZDvf5
 XtAMJPgzU.SLSHwlJwvT0Ho53lLfbzrOfCZcSEjfVvPzJ8Iam3vWWkKz6_5smXh.SOvoMS7_jO_0
 DA86COSScGgmN8uK59mw18FcbUZTF79Khal_QvaoJBfsL4djPNgJt954Gg.msLjn1CV.ScWbp52r
 Ckz0gQhrXCEf6l3YMWBX8gePlomwhuBQMLTTWhdiaESVTtXZaPhQxH5FuC2MQVYzbF3vJ88BtA9H
 3CEjsv3sJ3CiXyGFygExuDw5rS5k51Injgg6KYsyPvkH4NPHPmO70KMqjj2.w5X.5.jCWpDTEO0F
 c8uT8OHYJMh0PVI7bZ4P6M8iEY75BWSeqRZF4M3RGvVzI.3425eOnJxRABnXk6QAKG.eeJMsvR_o
 VJpqRPEJ6P0Q7fseWU8vhmpdUkAKWe4pq9.OvsogsmblHR7WoAGpTj5QlTZJ20K2XzYFGhAFg479
 fr_0MSrZZguEEZSh44CFfAJsKl7US6ZdXY2eFf0ahTwHXTFbTlYvVhs.e.OPxRo2cflK.csu9A5N
 VPtFs7NBctfP1b9ElOVxXxiNKpF0oFnR_bnfOhL_v9qc0gsfBU9UilozR5Jl1JJLW_OH2QF89GqQ
 UQMRk23cQmxYhrkwfEv123B_QGQndKN096qNZb9t3zcccHz9yEYJPRhMFij.vJPp8zW__VTVwLof
 UpVn_Gdz.P3OGTNkMrWWeJeauj8kxc79x68XjQe5uvTKMcvSFn75Gd0Rbj8uIT6YncmGiMTPSwuJ
 QlVsHCJ.dgvZGOkZ8_1rcraOiPkSMsVHQZKrrNxW0DL9r7AcjeC8l72WFaQAOLw306X.NSMeLzXX
 nzJMQh8T_e.AaU7RsFBgQQtJwSV_W4TrPa_4NYfFiJXQfjNFoy6HkmPPxsz.u6pjNW1WokMdoTZz
 JekgzQg9_kUPTYo4JWIdHT4ds2jdVina1pH3l31fiWLUKsnApb.5ZjJJBlISqugjT529i721Li3q
 Kea5FDHHssOm.YiBcdhAkz1..arSkJtEtB9uTg2adcj8Fvk_8W4bBiEnEld2xVTzyGP3rcvhKE3Z
 ERAy4XgzEnlpOJUfLcLTSt3ZSDJPPxeSoY_wdaH3x_GLZ4kNvBjK6R7ZI8Sp7zWoC8900G8nxbuD
 mmlE3eifMN9.vP6iqy0FI3xxgz535k7lLBJYC2Zyii2jOuBCK.IXJtxpz_lwSTUC3wPmTf3ugGRI
 nTAxh48inLeaveHGB9_m_W1eRIleH0qKsjMv7w13QvLHLq2.smYeZASVy2dyGSpdpht1ZfybeCNa
 sRRgKct00.mUyICedCTRh2E_G9Z1UPCQyKEkDT.h68s3rMsaibB63da6cPGoB5KMMXGQG3UtPIIS
 djt3cqbfMdDkbzHYaPYI_5H5xlaR.m2yoLNp7yO74DvWBh4vJttQF1o2BXJ_hVs4-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: b148f8cd-48c2-4cae-aa06-02dc7b0b1e2c
Message-ID: <f87125db-9a51-4bc1-9f96-116ccb8a6043@aol.com>
Date: Thu, 31 Dec 2026 09:15:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 06/39] xen/riscv: leave the h/w source of an IRQ
 released by a guest inactive
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: xen-devel@lists.xenproject.org,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
 <311845f19d245821d3b32425672178cec539fb43.1798106449.git.oleksii.kurochko@gmail.com>
 <1798564403.8631fc262581453bbf619ec5b2062170.1a2c2cad8d0000ce5a@vates.tech>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <1798564403.8631fc262581453bbf619ec5b2062170.1a2c2cad8d0000ce5a@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-16d1c6/1798704950-84D47099-C73D3936/0/0
X-purgate-type: clean
X-purgate-size: 877
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 29.12.2026 18:13, Baptiste Le Duc wrote:
> On Thu, 24 Dec 2026 17:12:40 +0100, Oleksii Kurochko <oleksii.kurochko@gmail.com> wrote:
>> When the last action of an IRQ routed to a guest goes away,
>> release_guest_irq() calls ->shutdown() of aplic_guest_irq_type. That is
>> a stub hitting BUG_ON("unimplemented"), so destroying a domain an IRQ
>> is routed to brings the host down.
>>
>> A ->shutdown() doing nothing wouldn't be right either: the h/w source
>> would stay as the guest has configured it, active, possibly enabled,
>> and with target[] naming the guest interrupt file of one of the guest's
>> vCPUs. Once that file is given to a vCPU of another domain, an
>> interrupt still signalled on the line would be delivered to it.
>>
>> [...]
> 
> Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Acked-by: Jan Beulich <jan@xenproject.org>


