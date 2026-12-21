Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C086606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 10:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=VvjfjUQ0
Received: from list by lists.xenproject.org with outflank-mailman.1543818.1719102 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfb4C-0002M8-BU; Mon, 21 Dec 2026 10:56:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543818.1719102; Mon, 21 Dec 2026 10:56:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfb4C-0002M1-8l; Mon, 21 Dec 2026 10:56:32 +0000
Received: by outflank-mailman (input) for mailman id 1543818;
 Mon, 21 Dec 2026 10:56:31 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xfb4A-0002Lb-WE
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 10:56:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfb4A-0036VK-Cr
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:56:30 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2905d2-e002-0a2a0a5209dd-0a2a45058e22-48
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 11:56:30 +0100
Received: from [74.6.133.40] (helo=sonic305-1.consmr.mail.bf2.yahoo.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2905dc-4cb1-0a2a45050019-4a0685288673-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 11:56:29 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic305.consmr.mail.bf2.yahoo.com with HTTP; Mon, 21 Dec 2026 10:56:28 +0000
Received: by hermes--production-ir2-7c4859dc89-4wlgf (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 8659ec4742e41b18c9e8ff55331aa541; 
 Mon, 21 Dec 2026 10:56:23 +0000 (UTC)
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
 t=1797850588; bh=Kat3N2pzPdU/OLzi+0MdiR5jgT39RIe5d4B8tk4+VMA=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=VvjfjUQ0T8f24FFD3lAF1HTa93pVejm4b2kRj7bWEUyZ/wkP9aeDiWP3HDrATmxL4sIDi1GvO0P
 kOJzvt1DrqoNhBzRos+2mk2sK+hRY5DB8XtfPmwScvbfIGcjn1XP3qDX6xT4RiQjJ5jHKF0Qtc5mG
 XWWbhULWVD7z8pKzr43UNtmfpRB8NAzgx6BBvpgnWRLHK5VMEwerVz9iGXx3Zk0aRSpc+p1m9t0Dr
 y/X368sKzAXdQN21yT9qdVYwFBr55K6qOgdJc7OqYpDk0vlBxOKtIqhrbDXvrDiUq1QGyr4RMnBis
 Q8D3jGrn2eHvK6su5rh/TxRzOzxJYzkHLrxw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797850588; bh=VQFpGuqS0o16rmeloIcZLG+UbT+nuWrbOykirJDt4bG=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=DayV2IW4eB+BmHoyj+FwNLWMe6O
 KMxy/OiCJkJUTBOAQR0m773ZCy8OSi7zXBkaZSbHEMvKOhiMHXVlTWdCLiOUB2idN0tAn5uerpSpN
 QhM37Eqcg4hNK3u3ja3JjRBzmleqF62PzbI14fFQoWqjgGx2XBiI5BaS7YBUZqjc5rmjC4RrD6wm1
 2fqp3qzmhK/FOjVwbmu+jjo1KYf4LWES2hJCNusRm8VxBE+kTke4k+35oFC1xGxhA6b+4as6cwJ8Q
 D1+cEXNrsOQtRVmJ+wtdS9+OCh9VJ4OBJjzAnQ+DLLasnabk2M8Fxx3xZY9EUFX4poaRN6sPmXFus
 OiKJWhQ==
X-YMail-OSG: 00fZVpQVM1ki1duTqhMdZ1VBPu53kGU5jgPo4MVa_cq1NFlcbR2YMSfY9XR5iB9
 g_cMMr1jxRyP6.IF0QLSLVRs1gAbsEYJhn1h8TZ2c3sVVG3JMEycVLEzycyaIVzAKe2WpyYCI3mE
 0Vjv_nwV41KE9mE7bDxNApLhDwA0BYDlTChYXwl1V3XoILTITOngZ9kkGgVpQyNj_jeJiVn07t6F
 4v2.IAPoLStJLFHanw.GbELA7Q4SObokRdOJKFpj7we_QkoqVDZ7seKbbQhJX.qD0R868riV_QO1
 MPYXPVu1zPJqbBHWSM5Vd5qPf.B9jpZlE4OvPGixeVEDKNacRyeVrGUtOYDvP3wsaMeaBhzy9JRN
 8eJHWAIQRA8HfjkJzl3nojN4SLx9qPaiH2dNAPgoTVaDhMSNjCmJgBpAPk5KxpPGGULiiWherIGf
 5Mh3hLo1fiwABxPWbcJRaMsW9ddeX2wX5emr0qrFXBQM4ZiX7.B8XSXRSXqxZDJsZicGAKmEaxF_
 rawD1Zks_7HP0yFXG7ip.lvTyTK4wuRxUkYHs4b6Z.8vbuUKDWdckMx1sWp3s9MkXf.s4A7P4DBk
 2LNPv5HMj0t6SD.zXc6xAgT6ct.uOh1_0ubxbIG9AE1jdcB3a55APT1M5xBCtZSfG0nZ9TeClg6s
 YcdByBXK8mN0YjsucffYsn_QuNaGg4n_BVKOjkm6bMDf7mFHh3oVWg36mMJ6DsNyw4ZirnKWngKJ
 NgnqTlbqaLolQPMOLoefn1m8uH7BRpBXi_fZKOR9Moxwn7.dcPS_d5gUxREoyh4KkFtPwCAxOUVa
 _a8.iIObZRzuUQNUzF31UK19TkqwQJzDabLnD0KHM8LVaQ93v7Qje0pcra_fbvNwBeNDHLUNeM7B
 UU8tdZ6xXr5Pmc.P.jw4wRDxUB13LlkQ0wlspm69xGmK9YtyEkscv7A.ma50fVh5oEunmq..J5e9
 NgnPXEYIIaL32TUnYA4UTSnA6Do_gXwS27dLzBGtY5KNluZFv_01i1eQKt3nfVs2Y.ZOUGuu53md
 qdJwCyvTfIHp03Ak.GcsPTR_xHRcsduZnBYTfp9t0hVv9oCMZA69WfdYedY9t63e5URrzzKKd3dA
 dUFhN9.Q1Md7zs9N2_N6eYdj1dd7xBHS1V2zhQX31kntLaNim__2ggOIOxLrI8kM9GFZuaqrBmlJ
 _TOa4GlpTSVNGBp3QHLeXSIIn.7VRPICqBzBiQUuMU6nioWdmwFrXK1RQHLEPuVOewOfpABVmxhv
 jVkIxCXUPlC2hRE1vR_Ac1d5WV1qjfyx6y3k2Y2Ew6IAf4bJ9jVyeln55z_3kd4Fzm71sPi9FD52
 43WicbtggrWxU58Ue.QxgGOCR7DmBa3S3ozuDo1BV7BD.DnOiRhGDOg.SO7VW85CM3zU.qhUb2P4
 j2n0T6o2.214BRUDhUy8TAv1AtS9JLXWEE9GU6Zkm7br2z0_n3J78O7mK8d4kn0EcziWi1.SZCvd
 s6bHs2JXJ3si4no2g9YWJr5z5tI056E.79Wk5VlFHiU9LZa9gGvKv2HIf_eT3PG8auYpDqv38rF7
 kbIPYA.cmtPOsExaVzcTIhYo9FlnuJF6AbZIOktzw2dcsmMN2DXtRl28FIB8r1sohpehitp437ts
 jtvDpvxu7F45zRDWHD5W_523zXHLz9.ChXjxRZsOYo_xXqVsk1Oi998JUWPXI1wfm5YNQqvdF33R
 bgOnayiMlmPo6Nif8ROkEKDUzzE6HCFcl5.RXhrEYwRl.I.Ms45qz2d_tvSKufYuR9z0HG6yBvAZ
 VEVIEhcVYyiAypBAtwfZFJKZYYaALH1EYY3_fIY0QMQh_N1UkZjiETtGO3ezsAAxvrm2s.7mtS93
 vpgMdCkDmRYcqgEW6bNlPz_NIYmwwm2IeGA.Vrg2kzRYhEH.xpcU3CcCW0WDJZfYZgWwpJHgfrjn
 2i.c_tJcSZsklragM1cchj5G9KM11sxx3QFYhguJVmwIw1gIwseH_qz4Zul_gNVLie3c7iI8tBEd
 tZRqdfTrPaeTYae7pmc2knVAdgU9_BLXDCvhy2OkJ2VgLiueIJy7zZRyZM5IdYEEBDLHF7iqr6GN
 KYmk3_tW4cP5wDXCMWzxubmjIlsiB3Ai.6mmmNp2a9N9JL2aAC6Rak8eqPMn.Hw12ALt1M.SeVNe
 Abk6hFk8hgXSpjqmc3Q2k4eGgumMRpGy663B5v8wh6DEmSrCi297gxixjBJ_jeWn6cJopyBHt7XD
 E2NiBQfigDfW4cZn_Y25kQHZAL.Ly41ejL232cj7pgKWHAuH3oEDO3I94mb0OIbZ_PoHjug--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 150d7671-ec84-41f7-85c6-4affc207a8ff
Message-ID: <98705a12-f9e8-40d3-806d-92426513adb0@aol.com>
Date: Mon, 21 Dec 2026 11:56:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 22/42] xen/riscv: add guest store emulation for trapped
 MMIO accesses
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: Romain Caritey <Romain.Caritey@microchip.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <7bcb598b5f1b8428b5ab57e70302fa260147fe63.1794562488.git.oleksii.kurochko@gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <7bcb598b5f1b8428b5ab57e70302fa260147fe63.1794562488.git.oleksii.kurochko@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-c201ff/1797850589-F6AB72A1-FD8E522E/0/0
X-purgate-type: clean
X-purgate-size: 911
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 13.11.2026 16:48, Oleksii Kurochko wrote:
> Extend the guest page fault handler with store emulation to support MMIO
> write accesses.
> 
> Like emulate_load(), emulate_store() obtains the trapped instruction with
> insn_fetch_faulted(), which also deals with a fault taken while re-reading
> it, and decodes it with decode_ldst_insn(). As with the load path, the
> access is completed synchronously through do_mmio().
> 
> At the moment the only MMIO handler registered is the vAPLIC one, so in
> practice every trapped guest store ends up in vaplic_mmio_ops' write
> handler.
> 
> Together with load emulation, this completes the basic MMIO handling path
> needed for virtual interrupt controller support on RISC-V.
> 
> Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
> Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Acked-by: Jan Beulich <jan@xenproject.org>


