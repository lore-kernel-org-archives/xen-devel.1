Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F709606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 10:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=C1vxQNBT
Received: from list by lists.xenproject.org with outflank-mailman.1543788.1719050 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfadU-0005GM-Mz; Mon, 21 Dec 2026 10:28:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543788.1719050; Mon, 21 Dec 2026 10:28:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfadU-0005GF-KM; Mon, 21 Dec 2026 10:28:56 +0000
Received: by outflank-mailman (input) for mailman id 1543788;
 Mon, 21 Dec 2026 10:28:55 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xfadS-0005FN-Vh
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 10:28:55 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfadS-002W00-78
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:28:54 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b28ff66-8faa-0a2a0a5109dd-0a2a4508df5a-0
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 11:28:54 +0100
Received: from [74.6.132.40] (helo=sonic306-1.consmr.mail.bf2.yahoo.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b28ff65-f659-0a2a45080019-4a0684289f45-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 11:28:54 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic306.consmr.mail.bf2.yahoo.com with HTTP; Mon, 21 Dec 2026 10:28:52 +0000
Received: by hermes--production-ir2-7c4859dc89-lmzdv (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 93e8acabb0f97aad82ec78f0f2950df0; 
 Mon, 21 Dec 2026 10:28:48 +0000 (UTC)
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
 t=1797848932; bh=1ioIktoxPeKs9vcNaWQT4C+hoD1jHY45hVfTCaRRUL0=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=C1vxQNBTp37aCSJuBXU2YOz3+LTDeusE8rz1rYcJeZz662rK2bQQ9dor4LgAqNAurzNmbsu2NaU
 7Z7d4jxyiWv5ro+Th6QdsR5L/11LRvTKrg/lqRQ5Di5TOnY6JXBWRVZwrQu+LqojZf0fLqJBi/wlq
 rDifqLeYsCB6nbIVzYW4fNkK2cxn9pErzRzLq6JrdCnsDL56qB4xTkvOovqlmsC+YIExVAElYt3LZ
 Xl7yuhvdl+B64j9zH2TOJAbinVpGsqqySkYFCHWed+hD60asOXBkPfYyecImeDtqY3qnBd9CcYUPc
 32Eb6ADj0Hc+CaA9CwzZfr+kRKDk/0AhFdPg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797848932; bh=zudZ6U0cgivLCoSDcA/iDJfMcyQkaEjCSgmPf6KR1tp=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=M2M3M0BE49gZZMz5SscXrZizK/9
 JYlpEmVdDWH8VihE6RtjlCv+HRQzh/VCyHgLnukVByFupK59QKVVyAUei8InLedoXzpa/9iJz2DNM
 PwNHUgck7qTi3LNC/nIp/r9K7S0O/kWkmO9TYOWYO0FlBp05MTbkKJf3rUXYYA1Lv3vZPCoUz2sYL
 f1E/6vDHRRGsP9yvZMPgieUTBGs+A1fiGiYafYiSiVni6v19krJRlhRSuJUwrv9kgqs7zdzYndCIr
 8WM9FxzX5qTI8cPriR9M0AODpZt/tftVkxFZSP6Jnt8tCwS/OvRde5I+MY9ThSY3n9t2zoSY9dySx
 pCqqutQ==
X-YMail-OSG: kfCm6uAVM1klGQ2rfpxwSnk4b2bvmq0SvcMZrrRhUmWlII_ObUcimZUwU_KHUbq
 PeIdYb5LS8CN1ajACLxcT5kM5moiChiFETAuYw5il78Y4lIsGGbHi7mixw0Y4U.j1cEQqIuDn6J_
 oQvC8ou.CQbRxDL1ssdN_53rkBzk2BM2Tm5Tj7Upr.lNst404Dqkbkt0fna_y9M29L5K6E8WttEG
 MtRO_zTa3ZA34wcE3mlSIoFxlf_gYLRcXHAYKz_SzEuvIaFuPlO_zujwmyRSTThneqgofqO26XNY
 ZYftiQ5ZONiWNxQRT4jJ8jK6cFyPBr6bSujL5j9U8yL47kZkF.nJ1AxZ6t1xDv6zNTNF7VpSUciE
 iC9gv1OdDm2s72c7Lk1iaGdbFJ0eY_ErWQllgArL7eJ.iS1SsZJtf2Sf9dHBTnIXgVBzkpbIv6b3
 oYaMXlpC7M3EWYIe5zBY6O7dslzBa0ECasMWXKQ0QkM1yDpMy0_NwRWjQxQDc40rV0FxGiJFwEvb
 pnwv.oQED26lb97mNtd15FkIhfSHgi3A9VkKYl8TFSXLn3Sx1lcaJQZ2CJfiXOagnCDCUIS1Q2Rs
 nKisFQ.hrLavJWQ16DzYaH9fr8ISpg0udgpCupH.ZrMwadaoquXgAjTbdTN6CE4BP3qBWR1qWH4y
 3hNS0wJrwr5Mjjk3PeboWRHkHjrRQuHi85PNYNzaNxGcEazLLzOx0XU34u0PFX25q6qdYNv1BOro
 yV_a08LEkyRMbyl7EQR4nOunQPvWIK7rviFnZjLXM0Y4Or8bEx7JgQJMv68cVXMZ3lOsIeGlOWh_
 HfzF6haKOI3gPzB.pzSkNz8v01_5bRY3AgmmjoiCEoa_9vO63cXA1oNukQFNrr_PbdxFfGJMoKq3
 u5teMuMzCseOQH_dUZhYTFBwJD4345HYWzYAnpVM_9lORpdy9h37_udV0XwbJk_Y4.YMigmuz8hR
 w19o7HlPVxAPPvddQegLB9B4qOxb2w159ZtidrJGr12qDp5hg3cnKBIf7a2phYCSJN_GeV3UonhK
 PM4kO0gODMTcusVWnjtja4TUupJc7Forgo0nd3cucu4kYvPHM1zn4emuXG4vKBozltUU94FkyLwe
 EGXFEDIZbxid4p41TSUR1Qr6JZ.XRK0Wt8EvnQt0j5cTiIPt_8i9_CONMTYZR1BvOvVkgTqPOCsP
 kSP8b7PdP_zZRwlQQt.C9y.WniXr7U9uwtfzthkmg6HINHJSqlpGPPk17bpv8PbhAk_jOl4boE.C
 HK7hEOe1qL7MX77ZEncG26jN29gEOBVcK1erQsrz7zIoSwUk6kpoygWNcfxVLG3bSf2m2v3vdwrT
 XtZjodqTCMxsMFJi.goMcPeCG.21jCSN82nGStuEUOCORQAycjY5ECXIICpe_F1Aqk2_k_CO7bHx
 dZz3s6uHbfpzGxonc9MLv_8ecjga34K.iobp3fhHVqcGOwO5fO.DsUhEqAg0ZXIk.rr0HGvZDIeL
 BJQ3rixWwy_yi9Ta4AzZT0zKCyEUcvO5ktR3HhmYVoTW5nhckHmrVCNornHfA9XhKqXPf8i5CJGc
 3Pq6Ol8N4mjjC7cv62N0GaS0a52fjV5Q9vY3YTLSZKq136W1mwVEiL6Uh.0R8p0mShK0l85a.obS
 dvZM38CdvKb0Ossq21yrTt4f.2To15vEyMm5sVQwliMdidEmnXMaX98lXoYwx3v7E3dOdNx7Q.xY
 OoAuh2.44xV1i20UT_gVLLKoZxl8FHTPvUbzZkvy2q6d_a6v7i_05m_Eixfq2RyoKWAsbEMhxEWp
 oeqK1v.XhfhZs5wR3hOwPHPZ4H9UQfh8WHfpJ_0LaNOY652YdLvrgj58RVhvLo7vwXpHLrQhQ._D
 jrmkrlT9AOvgpIVrlxlP92j2a99Tk5YxjjU55G1Ao2rIa0boBV28qx0GRNLJT7dWMT3qDMPIqV2R
 snUMRxgo1J6_x0LQOJ14dIeDqqT8B0AzIYEI5xQtGolwoN3hTio1ykXyTaN3h..7jQ1bP6LsAG_z
 powwQr4QPV3cKGuy3lJ0yc_tqpCXPbnsvKyWu5rnmMpAta0D8YFogLhL2P7EeTXB0hJlUNCazXGi
 c3yvCO71jFOno.pMI1npUvAun8fHDN8EFjvlhHexSBn6PnFS0oM_DfI5HZlL9so8aP.i4_aqqICI
 LZIFwIjFQ9H7D2uIQxfd.uCcyGzI7jnzfm1xfEx5agbqdmfNavq5szpc8e.w9Jfi7KGABa0AgS_Q
 Xs8bvuz3gwWQyYXTrwQxOuUvp1rz2UtafkDPjQQdS_sc24DrU4.DZtpo5_Q--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 796fb36f-b296-4609-a7bc-dba6a40955aa
Message-ID: <392db27e-c24f-4717-a1c1-f4593eaabfbf@aol.com>
Date: Mon, 21 Dec 2026 11:28:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/3] xen/rcu: introduce the concept of RCU epoch
To: Roger Pau Monne <roger.pau@amd.com>
Cc: alejandro.garciavallejo@amd.com, Andrew Cooper
 <andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <cover.1797620983.git.roger.pau@amd.com>
 <f7a050b98cc52699b77d3c4a89fd7f8ecc85c4a6.1797620983.git.roger.pau@amd.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <f7a050b98cc52699b77d3c4a89fd7f8ecc85c4a6.1797620983.git.roger.pau@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-c1860d/1797848934-CE74387B-8CDA4B4C/0/0
X-purgate-type: clean
X-purgate-size: 1210
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 18.12.2026 21:31, Roger Pau Monne wrote:
> An RCU epoch signals the lifetime of RCU references.  Each CPU records the
> epoch in force when it enters an RCU critical section.  When a callback is
> queued the current epoch is stored in the callback and the global epoch is
> then bumped, as a way to know when all CPUs have moved past a specific
> epoch.  At that point there can be no remaining references to objects
> fetched during the callback's epoch.
> 
> The compiler barrier is switched to a full memory barrier, as future uses
> of rcu_lock_cnt must ensure the count is increased before taking a
> reference to any RCU protected object.
> 
> Access rcu_lock_cnt, rcu_lock_epoch and rcu_epoch through ACCESS_ONCE()
> to stop the compiler shattering the loads and stores.

Didn't we say several times though that such shattering is guaranteed to
not happen with the compilers we use, even if this isn't clearly written
down anywhere? (As long as the datum is no wider than a machine word and
properly aligned, that is.) As I think I indicated earlier, especially
ACCESS_ONCE() in read-modify-write operations look suspicious to me, at
least at the first and second glance.

Jan

