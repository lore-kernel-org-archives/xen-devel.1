Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98FB2606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 08:15:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=pAbBr8y2
Received: from list by lists.xenproject.org with outflank-mailman.1553354.1724728 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjBJl-000238-6I; Thu, 31 Dec 2026 08:15:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553354.1724728; Thu, 31 Dec 2026 08:15:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjBJl-000231-3B; Thu, 31 Dec 2026 08:15:25 +0000
Received: by outflank-mailman (input) for mailman id 1553354;
 Thu, 31 Dec 2026 08:15:23 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xjBJi-00022t-Uw
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 08:15:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjBJi-001Utj-4J
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 09:15:22 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b360f16-e002-0a2a0a5209dd-0a2a4503b76a-4
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 09:15:21 +0100
Received: from [74.6.131.40] (helo=sonic303-1.consmr.mail.bf2.yahoo.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b360f18-b64b-0a2a45030019-4a068328b155-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 09:15:21 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic303.consmr.mail.bf2.yahoo.com with HTTP; Thu, 31 Dec 2026 08:15:20 +0000
Received: by hermes--production-ir2-7c4859dc89-7fxqz (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID ef12d4de414e47e0ac8eb44acaaf6232; 
 Thu, 31 Dec 2026 08:15:18 +0000 (UTC)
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
 t=1798704920; bh=Ftpw0rjHzbAiDxufFKYUhaQwsYNrFrV0W/xeESZmaKI=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=pAbBr8y2r7GhvGvUhHs9wfJZ+IHw/jqqhyhB7JkAVG7ObiVYokEFHFRAIsafSrxWYVBa+uX7BQg
 GZGK/rXcCA+m2Dqt/Ae1VRwt2UQc9GnpZ+oGcuT7KAQoOy0N+5g1qUDHNeQM46/e9F+xIVQC5bQlR
 k+ELzgRrtH7bHKZ8w92eVhvhKXSHRoO39XTaRkaqKUyIhT/jzpGUQN/PsgZdpCbEQLR6eaMfQHoTn
 UQf8MZuA2qaGhh4pQ9CS2UMweH5SlIws5oSjyfVqJFcqdGr5lJndEvWm1zALUtX8T1uCAsQ9jADfe
 XbAVti0xJRHsqVla9gNDNCg9E28UnQnSZwSg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798704920; bh=1UjaUKhatd/1oOz5jIXKt5dmOFo6ieGNPtZsWbwnrsB=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=aq0OWf25r3RwoUpEoYqxFR3Q8Xf
 a182x2CTznEKv7wFW0ruu323rMFCu6HiAihxHzZc8p89tEnYXAMx2dChBNih9H9MZ04yFS22s+SQ9
 4MRQ8k5cdQFjq3xRqXasYdabPQhQb7Mm3zyf6m9ERqE1BVcibMak5Eh7KqbpRR3vEvqyXXBmjLcsG
 6sUCxW9pff1QcHdjcJvqL3nKPkR9H/oqU3lJNq6Ji/HOSgwR7kI/doYRyoINZpGZPCCwl+fNjbaBW
 5vTCHio9rT0GpgcGmFY18fO/o7X/bZiheNUGOemu2DjD6OMxQvaPFA0y9RkrpnybWW/hpS5HRwBP5
 S55IoIA==
X-YMail-OSG: w7R75SAVM1kYpMTj50pTdP2t9nxv5pRRnvmAjtZM5AVr2dhuaIzAi_NptrP.1D6
 xOh87DWaDIV49CzDHv.4ZHUFp751n4S5MG12qNM2ui1SCOW0qkWyi3ULLoRs8mFIYisqdI3qHc4J
 NWZFFKybF.Tnl2fPuBwvOGMplydVcRxPe_6KvXn92HhZbV2sr7rBDvpePphZoBxH2dwJ.Ry8HQ0L
 cayA5WB9.ha8Li3oVihLo_t2ykcdl.22rmwaP6JJFRa_Q5JfEgxRDZtozX5F4pv5MqPmWDZ9R4qJ
 aUYRjOClvqQtrtmwaLkkrsPV0rwqZySBgjZLGYG.ZESK6BodsmkdvNo7Jo8IPFhNA0JriHseVosY
 50Sq5M8G_4JzFeFVGQzHG..Q3xr5m7OGkZh.gvBaRT9kLPo.YuLt6UAocZdD13HC6MabgoR6xBFm
 xhahZxwpznq2KHBUWulwplSxeJ0ITnr831bJhM.5EOlG7t.7nT_GS3fg3TDuX_I8BBlPq6f4mBsG
 dTTe.o7G89AX16WPa_569.1_ENlgw4tm1ZPPZLVmwwE5JmjvyUryhwjYdj0ngA48zLDCxYmXakQM
 47XguvTGnwsSdjRUHBXKKECU9uUpILP_80uyCyjOz8Q6WKPWCFEFjypgqe.63UJHjfB8nt1ul5Sz
 m8p7HDO5yCRHSYWlPz4PX_71EwIF_5RcD3QwX7JqDcyDJ2rBHOcgDd.d2i.UgkTokmDirfBoYFfW
 8gaPLZ7LWcBgYUkIhzTyt_j.ZsrWXbQp312hnXZB.21EaPvi_Jw7UMLNaGNy8pg1YhwCPXNJFh2F
 qyhqrN2VM41IoMUolVf2rh6yDRZG3J3ALI33S_J7fu6PdlDvCQ4jdIMxVeU9UV.leYxbWGvSYqww
 OzxFnr4KevrQ80QhYMCS1LFHjQkzOjjghUt5EdQnHbtPHQ.wiNYYVR56SwDT25Gt6H4G3_qZWzvN
 G6lvq_rd1pI0UFGVDGFd2uLCD9kwslcvhldZopOOHJFodbh3ZVcrYjR8QMumhbuSJiTi.4I7cP3I
 Rw.gW78f_E7S2DepoeT.wG7O.Ii7L_m4B_zqum4OHZHluQ07eZ.Qmmcexz1IUartBaPwbuj5Vd5O
 FvZ8yQbt6txOg.T4BochN7SkABnN7tj.TJQ4PmooQEVx1LDOo6owKrzqYxWN5iMx9_6R5qK2iL5j
 B4xqJQYD6GSvRDBa0J2hzMzF22c4E_3yTFkMuf_IUMvEepyzKsRtm55GftpmKW0.TGyaOoL.CeTd
 mgIRaL0zT_OK74F_UjK_s.ynl4UIGIup3yyi9mVQlxNQo9MXlErTBNb6V3jH3bq3BL8dRSfGsVHC
 GeUSfKAavNDgD94BUt7lZ5gva.9Jp2z7AF45YPt4KLw5hPAM951EwXWTl8pS1.swoFgw3gRMyQWQ
 vizjbDgWiuMEdx1RH5AK1GSJGKGUVdhtwa5bPfbNzJMKeMD4cu1Nh4kJxe1wge.UianiH1g5fE2j
 Ym71YWMgJHaUZdcmceB1gGMFzlg82YORZyzvxxbiKejNsQPcz324ivaAGMwnwbBEh6dQ0X9sQdnD
 BS_HXjaKa5XoCWNLSrzg0X2jgK4OrnVZmprpKyhICkI_sB8dTWtPQaXqPZahqfy_nSyj13tzDY96
 zWkO_g5SGSB00BRUif7WU4fHMGGBDLRZaDvGARtDhX0L403Ol_ehcVW7CVIJQTyJbV.AdIIoPVD2
 yBbSbPWmfHoUXqB.nBAafsttuB5ZV4cmRG2QHA71eNAVI45DXbM4rMGvqd4zitLpzkfegXRBrJ3V
 Z7IckwRCd.xXkfthOYWj2JZQzIzlUx5r2k61K3npi5e_udr.ic9WWvNpRkcCWsuZ59rGUKHNNJV4
 ILonsW71P0.DYSs_dhqy9zcSlEkmWak_A7QpXXRRKaAWAWAnOkJ9lv6pQI5ZAPs1O4Nhpk6_2Ki5
 .n5j0Mq0s5IVjbddoop01kXJrDqFCjT5AjjPC4JcSgG8khX8KKU.To1UScbhFWSJcqNvQGLPq46U
 t9KrCCLVx3PrDxH5cPOgei.daSaWH_XqfApQ26RFWLtjswN63hcUaYdYZhqW5IkBKA9rINq_J28s
 jC6C9DMi9WjA9HGTPgezcGvrHtGBvIATSHOXp1C3w3pl0dgG54myNmqoZKiUAhXvhfbx9dVPAhS7
 BupuS9431ktas0GhVElPIAbLRC8feI92.DyZY.2aGRh5B6xAgaYmy.qPAGA.SibP09Od2PmIXvx.
 Hc.9LvmUsuyM0E_5bFu1ImH2eIzTCoCZMwTgMSrOYz68T_YynEssoV2rYrj1mDSE-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 56b841f1-5a96-4bf9-9db5-e63ed8312e1f
Message-ID: <f3252006-a4af-4586-8d90-f6d9b3e06390@aol.com>
Date: Thu, 31 Dec 2026 09:15:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 05/39] xen/riscv: leave the h/w source of an IRQ routed
 to a guest inactive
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
 <fd87cebdd1515a58910f8ccfbeb9d1a3a337d34a.1798106449.git.oleksii.kurochko@gmail.com>
 <1798564403.8631fc262581453bbf619ec5b2062170.1a2c2cad7ea000ce5a@vates.tech>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <1798564403.8631fc262581453bbf619ec5b2062170.1a2c2cad7ea000ce5a@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-33051d/1798704921-A045887D-A8A57353/0/0
X-purgate-type: clean
X-purgate-size: 851
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 29.12.2026 18:13, Baptiste Le Duc wrote:
> On Thu, 24 Dec 2026 17:12:39 +0100, Oleksii Kurochko <oleksii.kurochko@gmail.com> wrote:
>> When Xen routes an IRQ to a guest, intc_route_irq_to_guest() sets its
>> h/w source to the trigger type given by the host DT. Yet, until the
>> guest configures the source, it should be in its reset state, Inactive,
>> so that no unexpected interrupt is raised. Such an interrupt could also
>> come from the stale state an earlier domain left in the h/w source, as
>> nothing resets it when the IRQ is released. The guest then configures
>> the source itself, as vAPLIC passes the guest's writes to sourcecfg[]
>> through to the h/w, overwriting what Xen wrote at routing time.
>>
>> [...]
> 
> Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Acked-by: Jan Beulich <jan@xenproject.org>


