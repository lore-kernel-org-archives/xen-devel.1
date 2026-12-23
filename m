Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9238A606A339
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 17:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=P1s7FY8L
Received: from list by lists.xenproject.org with outflank-mailman.1546862.1721949 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgQ2a-0000sY-3S; Wed, 23 Dec 2026 17:22:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546862.1721949; Wed, 23 Dec 2026 17:22:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgQ2a-0000sL-0V; Wed, 23 Dec 2026 17:22:16 +0000
Received: by outflank-mailman (input) for mailman id 1546862;
 Wed, 23 Dec 2026 17:22:15 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xgQ2Y-0000sF-Qh
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 17:22:15 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgQ2Y-009IsI-2l
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 18:22:14 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2c0330-e002-0a2a0a5209dd-0a2a4505eb48-20
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 18:22:13 +0100
Received: from [74.6.129.124] (helo=sonic309-14.consmr.mail.bf2.yahoo.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2c0344-6ecc-0a2a45050019-4a06817c931d-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 18:22:13 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic309.consmr.mail.bf2.yahoo.com with HTTP; Wed, 23 Dec 2026 17:22:12 +0000
Received: by hermes--production-ir2-7c4859dc89-w8xzb (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 2c513cb1c563c0557574a97143ec2535; 
 Wed, 23 Dec 2026 17:22:11 +0000 (UTC)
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
 t=1798046532; bh=dY+Y6M0owHVihPzGXx3O8T32Ibu+Hvv7uQeFyfi5pSQ=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=P1s7FY8LTawFUgmhCD9uei3bj86O6fDBfCFBqUS+fyZUnR8/0ioSbm7Qid0Pd2vxoWJtOfUxTrC
 zPZd+i0sExxkkntk7QoUqRzxPr3Y/6RLKZSxVVgjnq79q08JuwOA/PV++ypkax6gn/IX0YUBuqkt/
 dcPhqsTMv6xewbcUq7JOqn00CnIeqZ34hD6h8el176LvVhTwZC+RtN3FHzOKqqt8TyHlWnGKBNLmI
 VVI1auQUT1k45GOKBqKxB8Vr9XuJ9I6/+s0BkNQoobHA9FQ8GgAO7Ko/wKjPTpfaQ3SFCnuAEdQcq
 M9K4yRDLHOxcfQG29dbMidUaOUGc+5eGVZlA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798046532; bh=NezialClChSPoyV+GlfmkiwDQN/XAngiqCjdDGv9VD7=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=N6uSRwxCvBgMvFZY5YqYy7UjqYU
 I/T1WFMNnTUKzTQMGmx29NPl3vlGqkVqM3pb0vnUUoMqUwRDl2PY88LddfxhVb83AHO9fEildtxlR
 Pvdbc05/U8YrEWlVmTSjGSJceR02QZD1q1UYrwFMEg73g0FidxjXjvYZs1jkuEXfF1wFXCy7H0epK
 97yL9YrA3YKdcwYQNcyNKQ2KKYrlUs2ZVsa/NzBN3OAG5hU9fyfSVnQUZc6kcoUDG/M4DqQQiVg3Z
 XbL79AutGGSPLuO8iFPO1e2YN1+Wv33UiOS9zWCZ/MinqTKoG10zQggQqOhhCNx1nZgIqZuh+q6Sx
 0hjcyZg==
X-YMail-OSG: AVcCcz8VM1kGUNzcXmWNi.ZX_iUx4Dtggo.JNZynJYpawnOQAysTtLWXheCLfhR
 m07SPizpEFR8HRvTGBrDGmEjWH0yl9IYT3TZMYoGqFukO5rlyz.oUP6dZwBbmRtUkF6Ar3iR0wrU
 9_3MEw.ZrmL.0WmcrYiviQUsxStsEI4cbuTFArK5bI6mIPMJd2sgPDeZXeKmj4wWoXCDtH2tW._k
 BRg7G6cIl1fUD8nqLr8ehBCjp0hIKEeIxsGzahl7bMysqWQkmtTkMEpUxCd7wBsO7YLEMo0F60pG
 .H3jgffvUfLVLJWxzkHGE5RqIEUH4HPscE1R4CO7qBJjgRyR8FcK2mpbceIdDBcCGtNtghjWSQnT
 UzQNHENLV_7FRh7JK19BODaO4jb1o7jPbMwi67G2F_YU1nlibmaCVFEjLQKguv9_BOsX.wyWTaWk
 dDYJ9R4I9TMjYz7Ga531Bm62GY9C753KncHZgse7qy.oNyBjGuAGjvsFZLCAbjbi9dNGqsZbKzXv
 qlIRl2tTetTBJvpTy4lqqLnxi2RPPAG7KmQUlkYKVpTtS82DgZeXB88RJMBYLUATBmR1.LkeufuU
 DoLI7hTJzA467Zwrtr6YyHaFeVoxxV_14wpEkcBGHz1WmL4ePM2W9pbZGh6kG3Jki4apKqsEN2vS
 VJrqZM_o6638vRSLyQ.T.DMHxpG3icBVmjT9fA57EoMQkDFkS9QrcHafkxqyHENKz8BgTHTjO_Cz
 q75LQQ_6QLBxUeMaXOZKgTWvaoa01vXZrWyDAUOn2B9svt67BreF2lCQgXE9I5vlwnRIp3_hc.5h
 cm.NzqiIlAwa8vWTNlsMrZ52AaFlTRZ7mBT0CqLe.PiqRpRIutLcfh_vr0lOzrFqHnRFVJ5HQh2U
 wgff9ZB.svUVtRFp9gLwScAz.Kh72Bembs9D2.IQiTn..peofpXn.e6BoJoRuX1wM22AmmhT135q
 wlkA4YLlj5OnAvnCR7icN3uRnLx4oZy7zPFvkFP.e0xNJhlhMrL5hKCG4cMRo.95ttd1csBnzlPu
 uNS_P3KXCDNRPZb.rkVIdt.bG.CJqvLZeMvVCBsfOT9bknJX58_6nAIikzpkYU1349nkDrRPZZfH
 jSjH5I535EOa3B9rJP8cybc5QHjid.MeY38gqB4_0YEMw8JNjS8BvoqCPIcp.yvuUfeSQOZoY6uQ
 X.I4o34BQ6grhbuNrmxUnLCVh9oqZ.zB31EDgBFc0tVJOeEaiFX7l13Patxdd_EDtxYuNgHQBWfx
 aJ.ZDB2p_4CiSEDSvk6BWOrCLHXAxWUBDJDeocJbhgginYrFaVY3lMvEzY_9TpvAgzLHsJfAlW.R
 Bc4ZhQLRNKlbq4FZbnDryKWlrb69vXI94iq3SO2tso8i2_s4HKIkd0Y8BA1JDyIDaGF544cpqfCm
 M3Rea9_VqciU8asLaRbH3KmjZhH4sQLA0kWOa1lJROf4TPdf2oj5_5VqqiNkQDsjeGYp9CT.fGLX
 qq4Tga7V2qs8Ti_7Gckd1ppix9XBTNUsYTYwyT6p2Lpj8q5md7L2lq5rHRtdkhrHZzU_B3YoW32H
 47PK9gEvf934facc4dNFP7siASDwyukPRqdNp6wVomT04Z6j2k3KkvP8qn.4Ji_BNDbut4w11S63
 fjVzjK_hKHWRK_1vYHMrLhowIJzGLV4jikxhiiYGcCWJPajXq1AGJWHi3YvzZJttkukk0D8Cww3c
 w595J20Kk8ddBv2jlnrYvF_j3ewVcXSTSsOgbeASaSFJeBifrr5pYPAgL3c.a5xfqu3TaI5d9XRl
 GlMVeNnuQzGej68l.VDCrswLWPqL3dSO2DCuOkBszkyQZq7qWr3t64Myxf9IBwU9hfBf.FhpNpiE
 7xp3oqF.OBdVoIE8tQAJeJp_6Sd1M1x0dludyxwsGIjONK8h4YK4BRiPGnK7z.lmxsEN2rMPaItj
 MG_GEMETKuCvkdumoRlhxOF8QPoojd4ir10Wedndpl_uUvSfIKegnkYO53pI44NztrTQNoW327p4
 hjV0Ek5oZgL7BEUuFfGVaOKyBMTUcMTc81jkY8xNKd1fN8GbDckLratIy0P2HWkP2R1T8UFM740t
 sxxZyf5BOT3Pl6hMh9n8gkepGZSzZOMpHLlR0PXJaSkaTr0_poDzuSc0S3UJ7nk._OMVcOzU8GKN
 k0e2eEttTi0EUj0d1ov.M6vu.DST9c7pmdpd5MAySGvp.QUmGXPcd.x4bYniExFJTYBpRhAJ1FXM
 AYQ_lIJlyh801KOsOWnccVzZC.LyRVDtGEPOWMljbkr8hIZINpYnGC6GNgxbbaS7NiPwm46Q-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: f1059ca8-dfcd-4721-ad18-b3f863c094a5
Message-ID: <5f872816-4ce8-4954-9d8c-0a137b5f15ad@aol.com>
Date: Wed, 23 Dec 2026 18:22:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 11/30] xen/arm: acpi: Apply SRAT memory affinity
 information to membanks
To: Hirokazu Takahashi <taka@valinux.co.jp>
Cc: michal.orzel@amd.com, Stefano Stabellini <sstabellini@kernel.org>,
 Julien Grall <julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Teddy Astie <teddy.astie@vates.tech>, xen-devel@lists.xenproject.org
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-12-taka@valinux.co.jp>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <20261221112107.338468-12-taka@valinux.co.jp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-c201ff/1798046533-8595C0FD-08C7E6A6/0/0
X-purgate-type: clean
X-purgate-size: 4663
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 21.12.2026 12:20, Hirokazu Takahashi wrote:
> --- a/xen/arch/arm/numa.c
> +++ b/xen/arch/arm/numa.c
> @@ -4,7 +4,6 @@
>   */
>  
>  #include <xen/bootinfo.h>
> -#include <xen/dt-numa.h>
>  #include <xen/init.h>
>  #include <xen/numa.h>
>  
> @@ -13,11 +12,6 @@ bool arch_numa_disabled(void)
>      return false;
>  }
>  
> -unsigned int numa_node_to_arch_nid(nodeid_t n)
> -{
> -    return numa_node_to_dt_nid(n);
> -}

Here the arch infix was warranted, but ...

> --- a/xen/common/gen-numa.c
> +++ b/xen/common/gen-numa.c
> @@ -64,3 +64,8 @@ void __init numa_distance_table_init(void)
>      else
>          ; /* TODO: Initialize the distance-map table with ACPI SLIT */
>  }
> +
> +unsigned int numa_node_to_arch_nid(nodeid_t n)
> +{
> +    return acpi_disabled ? numa_node_to_dt_nid(n) : numa_node_to_pxm(n);
> +}

... I din't see why in "generic" code it would be.

> --- a/xen/drivers/acpi/srat.c
> +++ b/xen/drivers/acpi/srat.c
> @@ -4,15 +4,203 @@
>   */
>  
>  #include <xen/acpi.h>
> +#include <xen/bootinfo.h>
>  #include <xen/init.h>
> +#include <xen/lib.h>
> +#include <xen/numa.h>
> +
> +struct pxm2node {
> +    uint32_t pxm;
> +    nodeid_t node;
> +};
> +
> +static struct pxm2node __read_mostly pxm2node[MAX_NUMNODES] =
> +    { [0 ... MAX_NUMNODES - 1] = { .node = NUMA_NO_NODE } };

This is written solely in setup_node(), which is __init. Hence this array
can be __ro_after_init.

> +static inline bool node_found(unsigned int idx, uint32_t pxm)

No inline please for static helpers in .c files.

> +{
> +    return (pxm2node[idx].pxm == pxm) && (pxm2node[idx].node != NUMA_NO_NODE);
> +}
> +
> +uint32_t numa_node_to_pxm(nodeid_t n)

I'm not convinced the use of a fixed-width type here and ...

> +{
> +    unsigned int i;
> +
> +    if ( (n < ARRAY_SIZE(pxm2node)) && (pxm2node[n].node == n) )
> +        return pxm2node[n].pxm;
> +    for ( i = 0; i < ARRAY_SIZE(pxm2node); i++ )
> +        if ( pxm2node[i].node == n )
> +            return pxm2node[i].pxm;
> +    return 0;
> +}
> +
> +nodeid_t pxm_to_node(uint32_t pxm)

... here (and again further down) is in line with ./CODING_STYLE.

> +{
> +    unsigned int i;
> +
> +    if ( (pxm < ARRAY_SIZE(pxm2node)) && node_found(pxm, pxm) )
> +        return pxm2node[pxm].node;
> +
> +    for ( i = 0; i < ARRAY_SIZE(pxm2node); i++ )
> +        if ( node_found(i, pxm) )
> +            return pxm2node[i].node;
> +
> +    return NUMA_NO_NODE;
> +}

Can these two functions please be more similar with one another, both
style- and naming- wise (such that it then apparent that they're
siblings)?

> +nodeid_t __init setup_node(uint32_t pxm)
> +{
> +    nodeid_t node;
> +    unsigned int idx;
> +    static unsigned int __initdata nodes_found = 0;
> +
> +    BUILD_BUG_ON(MAX_NUMNODES >= NUMA_NO_NODE);
> +
> +    node = pxm_to_node(pxm);
> +    if ( node != NUMA_NO_NODE )
> +        return node;
> +
> +    if ( (pxm < ARRAY_SIZE(pxm2node)) && (pxm2node[pxm].node == NUMA_NO_NODE) )
> +    {
> +        /* Try to maintain indexing of pxm2node by pxm */
> +        idx = pxm;
> +        goto finish;
> +    }
> +
> +    for ( idx = 0; idx < ARRAY_SIZE(pxm2node); idx++ )
> +        if ( pxm2node[idx].node == NUMA_NO_NODE )
> +            goto finish;
> +
> +    printk_once(XENLOG_WARNING
> +                "SRAT: Too many proximity domains (%#x)\n", pxm);
> +
> +    return NUMA_NO_NODE;
> +
> + finish:
> +    if ( nodes_found >= MAX_NUMNODES )
> +        return NUMA_NO_NODE;
> +
> +    node = nodes_found++;
> +    pxm2node[idx].pxm = pxm;
> +    pxm2node[idx].node = node;
> +
> +    return node;
> +}
>  
>  void __init acpi_numa_slit_init(struct acpi_table_slit *slit)
>  {
>  }
>  
> +static int __init membank_assign_numa_node(struct membanks *mem,

membanks aren't a "generic" concept, I'm afraid.

> @@ -20,11 +208,15 @@ void __init acpi_numa_arch_fixup(void) {}
>  void __init
>  acpi_numa_processor_affinity_init(const struct acpi_srat_cpu_affinity *pa)
>  {
> +    printk(XENLOG_WARNING
> +           "This architecture doesn't have Processor Local APIC/SAPIC affinity");
>  }
> 
>  void __init
>  acpi_numa_x2apic_affinity_init(const struct acpi_srat_x2apic_cpu_affinity *pa)
>  {
> +    printk(XENLOG_WARNING
> +           "This architecture doesn't have Processor Local x2APIC affinity");
>  }

How do you know the architecture has no APIC of any of the possible variants?
(As indicated before, I'm concerned of something called "generic" having
architecture specifics right from the start.)

Jan

