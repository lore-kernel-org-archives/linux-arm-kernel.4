Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7719606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 09:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OvwN2iEc;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lymPCHnp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VwLBEd3m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=50G/Q9vCFx4BF8eA8pGXilX38nYpKCduae++dkSPa7M=; b=OvwN2iEcuiia+AOllimGjNW9KE
	qI6Lcfm/Oi7gXWKN75x13RuVzFYa7cQAmg/ROsq6rmjDV9OzG1nz9daLBwFalvoa/Swv9XvT16Zjf
	fBqoLb+Gk2t3dPS0UFYyv1hOTOt+1T0CYdMLljRBF5ZjdJJyZ8LLGuv3JDMPL5005tTg4o9d4H5+8
	3euVcSlFwG+YlT0ZevJ8Lt4Omx8vbcelfYMGi4u9dXB24Y9r2RjgMufJhr/f8KGyB0EoP2Rh5FNk5
	KBwXoHtkaqsZlao/dECZ4VzMLRsgHV0bFAtQyZGZ6Kj+ILW4H3uwnJjrI3Ca7YtOi0z583oqvG1i1
	wPYKTW+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPIA-0000000HIPD-1TFK;
	Fri, 04 Dec 2026 09:09:22 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPHy-0000000HIOJ-3Cmr
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 09:09:20 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GIWJ232933
	for <linux-arm-kernel@lists.infradead.org>; Fri, 4 Dec 2026 09:09:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=50G/Q9vCFx4BF8eA8pGXilX3
	8nYpKCduae++dkSPa7M=; b=lymPCHnpb1+G91OwbVo9WO4zYAmXLzgFpJMe95g/
	PM/6lUKOUfWnnvgZUrmbECe3vCNvt0bXJtaqQL3yIkN42pmKcp0YW2S1eVLBkFMp
	wcn/RqdaIT1S3Nq5u9wKHnPQqnoaMbWccbi866Jav2LpL9ET8c3SkbEpKfk83xNn
	fvkyYe6DW+4gHGR75H4Xi7Xv1h7JV/4oc2YEZUWfeBJLGq2ZW4RbQ3Aflzhs/igv
	QN7HBb/wy5aUuCfQSZmftHHYVvIpaQcdZR4DRejakz4YzmYByRvlLpsmDuBz41cy
	8s4Cupmcc+OtOyFjyIWpMMnJXEhoRaVk6UGw11lMSfXgzw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r0nbx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 09:09:09 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-934963b2bc0so117752085a.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 01:09:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796375349; x=1796980149; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=50G/Q9vCFx4BF8eA8pGXilX38nYpKCduae++dkSPa7M=;
        b=VwLBEd3mjG4zLYdJdqP6bMICqJTOfp+BX3m+o7HQFPD2G++xL3NVrsP+vZEAocN6FV
         wJbUuShZURhLNnB6P3nQDvptsHj0FMmnP/YqHYYL+YQBn4mIFVQVEoTofJ46Pvyzvbz7
         WQwiGMPOHsfd4iX3qtSMFXO/lxkAXo96UpCdwSb3eGXJZH1UWzcdQJ2vAiyroYt/d0wA
         ZUTCymUh7CJYsZEg6aR+gPEOYswRsBFs2BFse79+LBqc1yn1rWp9nsiQePTetpIA6Dbd
         GkgIpMlFrVTj+VdO9JcUwba2FXG223IysDxFlUXkHmej8+W9/9yD/lyZdCwWQhx72S6J
         daYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375349; x=1796980149;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50G/Q9vCFx4BF8eA8pGXilX38nYpKCduae++dkSPa7M=;
        b=pdmi1peZwxrTAAsOR4498bhZPT7Q16hGL+W5EkjjpB8SD0ifOs1MZCHPSxwYixet98
         PCVLFBCtwYZdJxdlMtODu150PcbEjSiOKvKN3YdlDemKdRM1ApdvcfRn58KX1ye9rBRK
         /GpEOFXIUS9aorQd+XBPV3k84kPghwmXEK+0yP3Uyp1S0afgZMKxS1twKfLwFSsOdlWs
         KeL5Z+Ax4kJS2/aMUAiySX3qPxSHaVlNyNRLkRHxv/P8Rj4d/1c//eN0qPiw0yR0+tUK
         u67ADYkXAInMV5wJmgVMs/YQx11eznPJkvJCNdAu4oe6kwTagphwzNvTO+/LJHopi1dy
         LqXQ==
X-Forwarded-Encrypted: i=1; AL+hErEdl9CU8UVm5Fs+TW4ZSiJ3+MzlnG3EKEE0/iUq8wFA84GgJUAO3Kax89HazGqiVh9PvDdTjAa7l6ITt4j/+EtS@lists.infradead.org
X-Gm-Message-State: APuU4Z+4H99hgB2kittX68jm5uqLwYA2XIatOY1hq5LsYrfsCbVd9hed
	v6BuR27uEXeAh7ye23iV0x1ZvKOxutoNjARuwVya+lanMHIiZ4K8XW3Xt2gNyuaBuVvR+gY4FqT
	9+6shrzHhh2SFM4sTO4IPmTJJ3ZxeQqXRZeq1ZtdvVtMmOeSB17cZzgK49RwzXDmKNLWC0L7QEU
	r5yw==
X-Gm-Gg: AZFdTZdlu3rqnhouHWo84ZFqJw7T3dt0S7AityaWK/4Hw14Iuv30qslLexVryQe25sa
	v0ZKp7UnoiqTAF8ZgaNmoGTslxqie2wCXQLiUFq7qWYVzA+VyJIh9zVQYCooaFedEV9zonK8Vjg
	bCaFD+720HTv/EPvA1/FbWeE8IOz8ZDfOmZLviVY0T6aPt+YgToTK2+rSTXqMAJ3MH5upPyy0tK
	dNcn07LlU6+PKSkgOIcpLh96DECJ+wOMh9XNrqNbk8JiGVtWwMUEzT5VimvoC0o0qBnIZ0imodk
	ZcxnyoYx7OkicjB3GrE3K6sJ/8QoB/kJYwGe5VMVQu+E8bDeivXg7fbM1w3g9hfOQLLnf8CJvNM
	VUFc6CY4ArvRElZaI3gT9G0oori7nXMQJvY/oCisbjnSFl7++D6WPxvw9FXuDIQ==
X-Received: by 2002:a05:620a:459e:b0:949:5c62:e77e with SMTP id af79cd13be357-94a827e24b0mr192979585a.14.1796375348514;
        Fri, 04 Dec 2026 01:09:08 -0800 (PST)
X-Received: by 2002:a05:620a:459e:b0:949:5c62:e77e with SMTP id af79cd13be357-94a827e24b0mr192974185a.14.1796375347717;
        Fri, 04 Dec 2026 01:09:07 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm144570335e9.8.2026.12.04.01.09.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:09:04 -0800 (PST)
Date: Fri, 4 Dec 2026 10:09:03 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Zxyan Zhu <zxyan0222@gmail.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Jose Abreu <Jose.Abreu@synopsys.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        ClarkWilliams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org
Subject: Re: [PATCH net] net: stmmac: remove STMMAC_DOWN
Message-ID: <axKDL2SQzua5MIH3@lore-desk>
References: <20261201091256.3000677-1-zxyan0222@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="njy6SjcLUqM3dG3C"
Content-Disposition: inline
In-Reply-To: <20261201091256.3000677-1-zxyan0222@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzNiBTYWx0ZWRfX275X9Mp2rn/7
 bSgruAJ0KS7Ts9c3Rvg4efFFgva8WZL2ptfCQ+8LOl5CRr2xP0E6Pgv08cmx9tgItGqh4klwhJ1
 DwvECAWscNLgnMEOsDWWJKmGrpkPH9s=
X-Authority-Analysis: v=2.4 cv=bIaDs/+Z c=1 sm=1 tr=0 ts=6b128335 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=icsG72s9AAAA:8 a=P-IC7800AAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=OpNRSnF71uYn7RV7dREA:9 a=CjuIK1q_8ugA:10 a=W3BaX6b-MBztgYQyYMUA:9
 a=PEH46H7Ffwr30OY-TuGO:22 a=T89tl0cgrjxRNoSN2Dv0:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-ORIG-GUID: InMMBsFViOMUQq39-NCxdbnlUyeIZ_9T
X-Proofpoint-GUID: InMMBsFViOMUQq39-NCxdbnlUyeIZ_9T
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzNiBTYWx0ZWRfX/s+SZi5hpfHy
 HQfotk2vpbOTJNJpEYayGTgsiCiUs2jaSsUlTol6IVWP6QI9nHX2cD4hENNGwe9Kjl7pyz3FKGz
 HxnUhLx9vhU3P9ir9K2Qjo8VJIbDGoYig8nT28rkoeh0JrezOIaSvfkzQ1E6dk0nyjZc3fREYkV
 K0s12SpEYIZzvT3wNfU1sYm3MGEN8gzxGlqn0qX9WSVCJGVgf7eijFaBBCYdxCHsmK7x1I8ZDKc
 81PqLN+Kg6AV0ZgKF7R1Nlw8bjAWuDvBKsC1PJVwbHYwXbcROsjpjAQjbi1h7Wd/izgUSTLuRWQ
 nz/R9kbNZ7G9DiOkEtfHmjEgXL8eqOZGA9OYUPAy0OzbfNzfc9d9eNFVi0a/5dCcmAGN5Zyt6E1
 rj4T4bfy3sw9Murau3/ThVgv/oZIV9LLEnnnB/uIwuQm0BJAuD3ZacPMi2UYIcoqBeTZqT2OMPs
 WUpVJKI0K693h5V4B6g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 impostorscore=0 malwarescore=0 clxscore=1015 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040036
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_010918_005542_190CFD09 
X-CRM114-Status: GOOD (  35.24  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--njy6SjcLUqM3dG3C
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> STMMAC_DOWN was introduced by commit 34877a15f787 ("net: stmmac: Rework a=
nd fix
> TX Timeout code") to mark the window where stmmac_reset_subtask() runs
> dev_close()/dev_open().  However, the flag is only ever set and cleared
> inside stmmac_reset_subtask(), yet most of its call sites treat it as if
> it meant "interface is down".  That mismatch is not just misleading, it
> is the source of an interrupt storm.
>=20
> On a PREEMPT_RT system, fault-injecting an uncorrectable dwxgmac2 safety
> error (src3 FSM RX parity) while traffic is running makes
> stmmac_global_err() schedule stmmac_reset_subtask(), which does
> dev_close()/dev_open().  While dev_close() blocks in synchronize_net()
> waiting for an RCU grace period, a pending level-triggered DMA interrupt
> makes the handlers bail out early:
>=20
>         /* Check if adapter is up */
>         if (test_bit(STMMAC_DOWN, &priv->state))
>                 return IRQ_HANDLED;
>=20
> without clearing any interrupt status.  The level IRQ stays asserted, the
> interrupt counter storms from ~2.7k to ~14M in about 28 s (~500k irqs/s),
> starving the rcuc kthread so the RCU grace period never completes:
>=20
>         rcu: INFO: rcu_preempt self-detected stall on CPU
>         rcu:     0-....: (7499 ticks this GP) ... rcuc=3D7499 jiffies(sta=
rved)
>=20
>         __wait_rcu_gp
>         synchronize_rcu_normal
>         synchronize_rcu_expedited
>         synchronize_net
>         dev_deactivate_many
>         __dev_close_many
>         netif_close_many
>         netif_close
>         dev_close
>         stmmac_service_task
>=20
> The board then panics on panic_on_rcu_stall.
>=20
> The STMMAC_DOWN early-returns do not actually protect anything: the
> concurrent teardown is already serialized by free_irq(), which
> synchronizes with in-flight handlers before freeing the DMA descriptors,
> so the interrupt handlers can run normally during the reset window.
> Remove the flag entirely and let the handlers clear the interrupt status
> as they normally do.  This matches the direction suggested by the stmmac
> maintainer: the flag only causes problems while the call sites already
> work without it.
>=20
> The remaining uses are covered by existing mechanisms instead of a
> dedicated flag: stmmac_service_event_schedule() is already guarded by
> STMMAC_SERVICE_SCHED; stmmac_xdp_xmit() and stmmac_xsk_wakeup() now test
> STMMAC_RESETING, which stmmac_reset_subtask() sets before dev_close() and
> clears after dev_open(), so the whole reset window (including the
> ndo_open() half, where netif_running() is already true before the DMA
> rings are rebuilt) is rejected; and stmmac_reset_subtask() is guarded by
> STMMAC_RESET_REQUESTED plus STMMAC_RESETING.
>=20
> With the fix, on a local board (dwxgmac2), injecting the same safety
> error while traffic is running completes the reset cleanly and the main
> IRQ counter no longer storms.
>=20
> Fixes: 34877a15f787 ("net: stmmac: Rework and fix TX Timeout code")
> Suggested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> Link: https://lore.kernel.org/netdev/20240327110142.159851-1-cathy.cai@un=
isoc.com/
> Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
>  drivers/net/ethernet/stmicro/stmmac/stmmac.h  |  1 -
>  .../net/ethernet/stmicro/stmmac/stmmac_main.c | 32 ++-----------------
>  2 files changed, 3 insertions(+), 30 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/e=
thernet/stmicro/stmmac/stmmac.h
> index b76acfe0d958..f5c0ff3af1d2 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> @@ -397,7 +397,6 @@ struct stmmac_priv {
>  };
> =20
>  enum stmmac_state {
> -	STMMAC_DOWN,
>  	STMMAC_RESET_REQUESTED,
>  	STMMAC_RESETING,
>  	STMMAC_SERVICE_SCHED,
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index a685ce4638f6..7f7be965604e 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -337,8 +337,7 @@ static void stmmac_enable_all_queues(struct stmmac_pr=
iv *priv)
> =20
>  static void stmmac_service_event_schedule(struct stmmac_priv *priv)
>  {
> -	if (!test_bit(STMMAC_DOWN, &priv->state) &&
> -	    !test_and_set_bit(STMMAC_SERVICE_SCHED, &priv->state))
> +	if (!test_and_set_bit(STMMAC_SERVICE_SCHED, &priv->state))
>  		queue_work(priv->wq, &priv->service_task);
>  }
> =20
> @@ -6487,10 +6486,6 @@ static irqreturn_t stmmac_interrupt(int irq, void =
*dev_id)
>  	struct net_device *dev =3D (struct net_device *)dev_id;
>  	struct stmmac_priv *priv =3D netdev_priv(dev);
> =20
> -	/* Check if adapter is up */
> -	if (test_bit(STMMAC_DOWN, &priv->state))
> -		return IRQ_HANDLED;
> -
>  	/* Check ASP error if it isn't delivered via an individual IRQ */
>  	if (priv->sfty_irq <=3D 0 && stmmac_safety_feat_interrupt(priv))
>  		return IRQ_HANDLED;
> @@ -6509,10 +6504,6 @@ static irqreturn_t stmmac_mac_interrupt(int irq, v=
oid *dev_id)
>  	struct net_device *dev =3D (struct net_device *)dev_id;
>  	struct stmmac_priv *priv =3D netdev_priv(dev);
> =20
> -	/* Check if adapter is up */
> -	if (test_bit(STMMAC_DOWN, &priv->state))
> -		return IRQ_HANDLED;
> -
>  	/* To handle Common interrupts */
>  	stmmac_common_interrupt(priv);
> =20
> @@ -6527,10 +6518,6 @@ static irqreturn_t stmmac_safety_interrupt(int irq=
, void *dev_id)
>  	struct net_device *dev =3D (struct net_device *)dev_id;
>  	struct stmmac_priv *priv =3D netdev_priv(dev);
> =20
> -	/* Check if adapter is up */
> -	if (test_bit(STMMAC_DOWN, &priv->state))
> -		return IRQ_HANDLED;
> -
>  	/* Check if a fatal error happened */
>  	stmmac_safety_feat_interrupt(priv);
> =20
> @@ -6548,10 +6535,6 @@ static irqreturn_t stmmac_msi_intr_tx(int irq, voi=
d *data)
>  	dma_conf =3D container_of(tx_q, struct stmmac_dma_conf, tx_queue[chan]);
>  	priv =3D container_of(dma_conf, struct stmmac_priv, dma_conf);
> =20
> -	/* Check if adapter is up */
> -	if (test_bit(STMMAC_DOWN, &priv->state))
> -		return IRQ_HANDLED;
> -
>  	status =3D stmmac_napi_check(priv, chan, DMA_DIR_TX);
> =20
>  	if (unlikely(status & tx_hard_error_bump_tc)) {
> @@ -6574,10 +6557,6 @@ static irqreturn_t stmmac_msi_intr_rx(int irq, voi=
d *data)
>  	dma_conf =3D container_of(rx_q, struct stmmac_dma_conf, rx_queue[chan]);
>  	priv =3D container_of(dma_conf, struct stmmac_priv, dma_conf);
> =20
> -	/* Check if adapter is up */
> -	if (test_bit(STMMAC_DOWN, &priv->state))
> -		return IRQ_HANDLED;
> -
>  	stmmac_napi_check(priv, chan, DMA_DIR_RX);
> =20
>  	return IRQ_HANDLED;
> @@ -7150,7 +7129,7 @@ static int stmmac_xdp_xmit(struct net_device *dev, =
int num_frames,
>  	int i, nxmit =3D 0;
>  	int queue;
> =20
> -	if (unlikely(test_bit(STMMAC_DOWN, &priv->state)))
> +	if (unlikely(test_bit(STMMAC_RESETING, &priv->state)))
>  		return -ENETDOWN;
> =20
>  	if (unlikely(flags & ~XDP_XMIT_FLAGS_MASK))
> @@ -7418,7 +7397,7 @@ int stmmac_xsk_wakeup(struct net_device *dev, u32 q=
ueue, u32 flags)
>  	struct stmmac_tx_queue *tx_q;
>  	struct stmmac_channel *ch;
> =20
> -	if (test_bit(STMMAC_DOWN, &priv->state) ||
> +	if (test_bit(STMMAC_RESETING, &priv->state) ||
>  	    !netif_carrier_ok(priv->dev))
>  		return -ENETDOWN;
> =20
> @@ -7527,9 +7506,6 @@ static void stmmac_reset_subtask(struct stmmac_priv=
 *priv)
>  {
>  	if (!test_and_clear_bit(STMMAC_RESET_REQUESTED, &priv->state))
>  		return;
> -	if (test_bit(STMMAC_DOWN, &priv->state))
> -		return;
> -
>  	netdev_err(priv->dev, "Reset adapter.\n");
> =20
>  	rtnl_lock();
> @@ -7537,10 +7513,8 @@ static void stmmac_reset_subtask(struct stmmac_pri=
v *priv)
>  	while (test_and_set_bit(STMMAC_RESETING, &priv->state))
>  		usleep_range(1000, 2000);
> =20
> -	set_bit(STMMAC_DOWN, &priv->state);
>  	dev_close(priv->dev);
>  	dev_open(priv->dev, NULL);
> -	clear_bit(STMMAC_DOWN, &priv->state);
>  	clear_bit(STMMAC_RESETING, &priv->state);
>  	rtnl_unlock();
>  }
> --=20
> 2.34.1
>=20
>=20

--njy6SjcLUqM3dG3C
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxKDLwAKCRA6cBh0uS2t
rNOJAQCkWC2z0Zr237SjRVjtsP4Ec5KHRShhw8sSXTKgBhdelgD/WmpceB0Z7vwO
cmz7dkYUriEKbBBHZeSKF5rJjorrAgY=
=JTel
-----END PGP SIGNATURE-----

--njy6SjcLUqM3dG3C--

