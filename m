Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08CE2606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 16:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=S93jQIrU
Received: from list by lists.xenproject.org with outflank-mailman.1544266.1719531 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xffz4-0004UU-2h; Mon, 21 Dec 2026 16:11:34 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544266.1719531; Mon, 21 Dec 2026 16:11:34 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xffz3-0004UM-VV; Mon, 21 Dec 2026 16:11:33 +0000
Received: by outflank-mailman (input) for mailman id 1544266;
 Mon, 21 Dec 2026 16:11:33 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xffz2-0004UF-UQ
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 16:11:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xffz1-009fN4-No
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 17:11:31 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b294f92-2eae-0a2a0a5409dd-0a2a450a85da-34
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 17:11:31 +0100
Received: from [74.6.130.41] (helo=sonic308-2.consmr.mail.bf2.yahoo.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b294fb1-f2d2-0a2a450a0019-4a06822980bd-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 17:11:30 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic308.consmr.mail.bf2.yahoo.com with HTTP; Mon, 21 Dec 2026 16:11:29 +0000
Received: by hermes--production-ir2-7c4859dc89-4wlgf (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 9a19c2a5640a6a99002baa4c66f553fe; 
 Mon, 21 Dec 2026 16:11:27 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=a2048 header.d=aol.com header.i="@aol.com" header.h="Date:To:Cc:From:Subject:Content-Type:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aol.com; s=a2048;
 t=1797869489; bh=07JIqu0GTHTbBdGU4qlswkA1FhmqNRNXFvAzVQ5ao/g=;
 h=Date:To:Cc:From:Subject:Content-Type:References:From:Subject:Reply-To:Content-Type;
 b=S93jQIrUBOh5f1m07pKE+CH71yz4HpnLsaCyH1CjnGVBDboL95PDWzFkKrsA/oxl4tSGRKdbjrG
 P9N4pFHN9U3dKIKWRtoGJ8+kp6CxeY0IGsYAE2LH/vBTYULGddZ0J6aApiqHFeWMN/0412trXuw/k
 nzBznywHT7rDvnYwZEcbHlFrmcKf5rrrJ4s05tolTRqK16Ls9Ub6G3tQPZdFQXokPewHDefAZfe9Z
 QBtseioO1wdCQT+rn/622wGIe0XlXX7guGNqrAgPHkidZAzFpIC4ohrOVEZpscFZvoajJQ1qYBWKz
 ltWV1Fq6Fzf1hodsrP9ZGgh50aUkgRyepCmw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797869489; bh=G+jah1ChnadJ/uEUlNk0Vnmw3/v8pCY6h3pMH1Kynf3=;
 h=X-Sonic-MF:Date:To:From:Subject:From:Subject; b=XTDv3YJXKwPIB7QiZrKvQ3TyOwj
 wPLquCp496QfH0deiViHYZg34MZm2xkXeDa579hBb8pNfYJLIBimxjSZHAdqwtT0x76s+TKOIsiYB
 CAu9hhE1VnJe6od0+MJuUWGCG1zn817z/de3b1AU8xM/Rb8p+zUxVH5D8mD+dw6iJvpPojEgKVLAF
 kWbnju5ZoWAQKJdgYJCgIwcJ3/0B/RQktFI4JJSnvDwNgzBFBsmb343zk/DtGXGlBB4USQIe/ZPwi
 zfxra3/aWDJ+zqvb16iw9xE7tYbFbiNaRoJ2VHtSSHeNWnhy2+z6j6lijpakfh9tVrI3UdJCjgXT1
 hL4ydmg==
X-YMail-OSG: ED8473cVM1kU.TRZ0I.g8c1XJ0Wfa3xz98CHTGrVAVumPcrG2tje8goGkLYHTKX
 1a0qx3V2tRVq77YsyRXtcVmcOrdr.4beqXWtggNzyqfj.gSTF373x13KOx_O3obhm88JZfCct9_z
 ltZtqd_EFFLR3WAqQeO_3VkW5m7fggBbUaOL0knqmMyPYGHTPvHVC7gmfaO3oN.qlN0XZjPBaugN
 WCygKXpoPdrEKijMyYPAKVYgTwzF5iBF5z3zC_ydXqWDUj_k1z_xQKDjiJqL8_eibO2r4uOtne6z
 zmju28nbGUdZGdacBdnB5BTItw.kZW9qgvH9wXCxAnyMKMuaIuyAO9B63R_1Wr8JDms7kt7iJkSh
 eIdS8vyVzVb26zzt_waeIS3WzXp5_Ql8l7sW9NSkqexwAQ2mLOxCzCnLjZ8vK_YqIqifBoREIYax
 Mt8xw1rf6RNQxtpHYxqos6aiUWkan51MBFtYtSp4fFKs1X6vDuKYa7mKyYy9nJEWnhlZ8nSAAmCJ
 WsZ_fs5idg1_93ZEbam8ClXq9x83kbKJQi9agBNwNUdQ.f2yH.k0g1HUylAsIKVbpBTGWg7ktvOG
 qp8_OCFrNoUGVs7wU11EM2j35tjIgvul5695F56589QH5QZUHbX6gjbIh3r1XtgTHNRysC9u5L8f
 cF8yU_3eY.LpczWwxjiWQR8mh9pxK1.Xhs6_V8qo9CvtOqLz_rPb3kdwmxtP7Ul3S07OBHSKqFES
 q2.jFDL9RyxB4Y0gaSlHABWU6LC1z7EYL4wV06QqPWJuI7LQ9yxHkSGXphTNSOCEWr3tPUfInNMF
 c4J3pu6BVOvBcljr7E.xkQb1GTc6rPcVGCSxYfBY2YXatiSJQxukszL9SX4Ph.y4iVQvjdGMnPLc
 00yzfSRQ1bvhArO51GpcTMxi8d6.74HFJBO12QFCg4awJHCeEU0iHlWwUdCXe02P8468uEpkDKAY
 Qh2_.uOBkwVzwnXrGxze4r6m5.zGv8BEEYg_wFfdGBTevCCH38t2ut7MIb0DQDzUHe_kIH7a4GqF
 Vb8k2_YSqeUSWwQuf6SM64uyDA44S2ehTx6Zxredp.boHGLfJzciLUmogwguLhpSLCNVrhxCiozo
 phtOF4xxx8YuZpzGejVPpVRHCr9K5ekEB_V.LmAY8fg275fko4EIVUc8JvA._l8l_n5crOIDShFw
 bUIkO0XWiv0UH7fVu0CvAAHL6K49YsyqLxc6d.KklDAtr.IZaNJ9VRtF6bX7lw0L8ufSSs3JyuGj
 i8OnWs7ZIaEJdlOG7kziNoPnflLfn8qfvds_ZjO.HcyWkPHppreMFKSqHsxasZX_qoA2P0oCnoPs
 IUU_88mExpFLDdVdSE0Qvr57MQny7Cfmqw.pIYpuSrP6w0wRnGreORBmOiYmUGX2BaiA8Lznuvrt
 .QrQyag7cO.S4oflEuNjzV43j7mbbQ7l_xukUwvwXYRT00QZ3oy8qWdmi2pNcudBYyO7A2.Jnns8
 6EGnWyI.K_7j7J_C2aXHF95bGx4qrhI_nNupbGdsq4R_6_68iwgPRI_7mnKRPbJjEtNH1n8ctW4c
 AADHdPtV.xw662Eax20KMZke96sBcl.khvhlmxznMiJV5L5zVD50Sfrn48hc_dq9xt6VEFYbsXfg
 PhNQue2eJgPFjt7aika3kh7FzEuCfd0YWT7oEuH3BeNtlgKeR6VDtYtSQFL62xAk.ZvMpnK14JOG
 dSrwIFGT2CZOacNDgl0KOhdFXF8d2MX3UcZZ9Z71RkZS2vQuoPRzY.ci2FQM4U_LqeKYKWyn0fft
 J9yvTFT_AuYraWvOdc4XFtMxZZx1VSPhlwfBC1ROc4IQdFlcWQhVhoisisW.Y8DJ8v4DVDDXWSb7
 NgF2VRrKyGyGEwb1JFbvI6H3RYoj06S6GSKUlcYQD.jAzxRivlymZ6yqf.Lt9Wf_HaIp4KbwKKU7
 _4_1RpUetvprIQ6td84_wbSv.fC5jWteHCRBt9E_fMdp.tCcY36W0srfb4j7xme6ISDxfH.ZGHub
 eXGdItxjdEDc0YF39ZyTKycSkSGKBKk_rODTTebwjUCw_TGH9GlRTmhu3wwhcMm_qvRhOd4E2Vq6
 tir450gpckv2tCFpOT9Mgsx6PGDOlf.9coaPK.yx1gAuvCrZiwav2QKfk8NKs.u3k46xrxvaHfus
 OjS9rx9gzsoxXOTvBqrkoQJH7mdq1X_y20W_7GbMWjFrSHai7Cvk9SYyw.Qk4x9EJ8Ec33E1ggd1
 pm9IyfG2ol0832E59ar8xtjBFhMvtY24IWRKxzscZqBt3fZwlYID1qc1T9cdD6Hth0ALw
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 174a2d9b-acb7-4828-9d6c-20121106e14d
Message-ID: <5bed482a-0ea8-4957-a07e-06027fb705ea@aol.com>
Date: Mon, 21 Dec 2026 17:11:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>
From: Jan Beulich <jbeulich@aol.com>
Subject: [PATCH] x86emul: arrange for proper backout of 80-bit stores
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
References: <5bed482a-0ea8-4957-a07e-06027fb705ea.ref@aol.com>
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-4011c0/1797869490-59BC0CFC-0D1592F3/0/0
X-purgate-type: clean
X-purgate-size: 1108
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Their custom handling leaves dst.type set to OP_NONE, but the put_fpu()
invocation to back out FPU state updates after a failed memory write
requires it to be set to OP_MEM.

Fixes: 3f9b01d651c1 ("x86emul: make all FPU emulation use the stub")
Reported-by: Teddy Astie <teddy.astie@vates.tech>
Signed-off-by: Jan Beulich <jan@xenproject.org>

--- a/xen/arch/x86/x86_emulate/fpu.c
+++ b/xen/arch/x86/x86_emulate/fpu.c
@@ -293,11 +293,13 @@ int x86emul_fpu(struct x86_emulate_state
             case 7: /* fstp m80fp */
             fpu_memdst80:
                 fail_if(!ops->write);
+                dst->type = OP_MEM; /* For put_fpu() in case of fault. */
                 emulate_fpu_insn_memdst(b, s->modrm_reg & 7, *mmvalp);
                 if ( fpu_check_write() &&
                      (rc = ops->write(s->ea.mem.seg, s->ea.mem.off, mmvalp,
                                       10, ctxt)) != X86EMUL_OKAY )
                     goto done;
+                dst->type = OP_NONE;
                 break;
             default:
                 generate_exception(X86_EXC_UD);

