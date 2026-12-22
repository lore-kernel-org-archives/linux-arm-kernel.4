Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8DCA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 02:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2pPlYCw7;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c3v1NuN0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VCfzvKUR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=d/OKDSSrr7tMWt2rHJ+AT9nuUAcQproEkw6FMGey3rA=; b=2pPlYCw7aZgult
	H1MANXdZvtCWSGlUnmaCmKgjsGLFluEtzj2aa67mayB1+uy1ScXboFkzVgBOnfNDjaN4PwVuNngsZ
	S5RNVPuHzwKaNmwDlMwm4B6QTYKzxGg720WqZsodPNtujdhc+EN2K0Jh88ZjT3qTjPTHroA1FSPHa
	ZekD+JQfT9qvUnleJCj4OSVEfVvf53kr192QpwDeJgogJl2Z69RQm9V48r5zSymiVnsxa2XCeVS0h
	hCwqye9qwljEl4aG8P7mWLwMftnDH+RVKG73Ah1L6mEucF42XV3uxK6Y2MJzggN563m/Zc/+10Wqc
	8zoQpSKY76u/Ry4CoLtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfpTk-00000009UG8-1TF9;
	Tue, 22 Dec 2026 02:19:52 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfpTg-00000009UFD-1iAw
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 02:19:50 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0kmXr1046183
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 02:19:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d/OKDSSrr7tMWt2rHJ+AT9nuUAcQproEkw6FMGey3rA=; b=c3v1NuN0WVO1qT7J
	3eEO7Q6cLJSo4bBgWtFBq9Art4t9OFLJLiBSItPOQkh7BK2r1SOkkbw6wVK9DPd3
	jCJsfP98ZQkEZs9qo63rskGpQ74YON6D/6JjPjmUMsD09KMpzImLFG/WxGKN8woG
	x4vcq9Pa/aVDApmDOccWbAJcH4UIwVHElMSP2dFT7Wrpa4d3lYXYBvGJyfk5Ny0U
	mDyRGbi1zi8YR0EGWtW5cIHJiGa1FDzYYssmBsm1KhG7LZE+y8/gIkzwRgXvitpr
	unHpxLXjtEbawCGD1Byyeg6IH1KBzW5gYwyDDwwsyMg1qK/nvufauoOxigvZxO4b
	76JE4Q==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wyjw80-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 02:19:47 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b18c67095dso4759557b3.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 18:19:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797905986; cv=none;
        d=google.com; s=arc-20260327;
        b=CprKDPXEyZK2E2XXB+IWve/LItZR6ygOAKVwTbllKihP8+7bqkPl75/wjOtjiX4SSD
         n86LbuOH8S3TGrCBN8GafMsr1Rj4T5+a7LMmSMHnuh1fuwkqzUNk6iISA9XCbPSKL6iY
         +LNzRIvQ/hlX4SIY3pFBrC68oPhwNAU4R40lYe2dEd4+RtwsDOb2ZP8uhki9gv7C3vch
         zcN8ZHDAIZ/M46mnQR8tzjhk6yAnADZem/HyVPk+/8ZQXjDlCT5cqrKRl9ZsLwe+t9Yj
         Y/lyM/TJ7Ns9TvJGwDHSn6kVtZlBKm7e4JUHe+a7tZT/RuosDYZQimbeGYlKgf9G2Qq3
         y9IA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d/OKDSSrr7tMWt2rHJ+AT9nuUAcQproEkw6FMGey3rA=;
        fh=+iOU66MxLLOgzKJAUCtikzdRm2w7BVvUK+6wETVxn3Y=;
        b=HrC0XTaJyMkNYNken+IV8SwUjDkhDBeeg8dhGevOsTl/1h9wV3ozbMoYUQ+d34Z8N8
         DhdL3DzSVWy6dONlwWV/jPXz+S6bbZZq8NxccapiD0DCjkbrIRUAd1KQebQHd4GTyzSY
         I7knIEx5gPDaI0IOa06qeabDUR+BzyzjHfmbK/5AfoSyBmKS3pkWL4f5aL+waLncpIhQ
         4eetGMBdt+X6IaehJCUekvCo9ADvR5FLz+rNcjUWpZ+gPOgzEqZdLQx6VfDYU6PZWwej
         1xB98e0sCHF9JvavaRZmzkIcX6DScOjH6gjTKl1CplB27fZ6AhZ2h1orFUuRWOKxomCf
         srew==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797905986; x=1798510786; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d/OKDSSrr7tMWt2rHJ+AT9nuUAcQproEkw6FMGey3rA=;
        b=VCfzvKURP6Uc3V0gO16dn1z00Sc+4hsrgo/vpbvSuJZrZDhW5uFEs8Z/zjrWHYqqDM
         Fr70hVBN8k+fndNBZquMqbufpklja9abYqnXclTjP8LytkN5q2hzSVE25d8ek/aTJb+C
         30EtJ51xrIpJ64JyPFGxZFP6dB+ciEx8nGKsjbYrC1eD8eWGqsWr6pnVO4qIbGsVuGu0
         sxvBWIidxX7NGSs+r14zrKL9KahFrTQ1hgGgi+3jbPNNMldMGfpMH1IqX2fPY/z5+XuF
         Sb6L0y2fu5xt+EO/z7u8jyqySnQgoq0xxifIRSo32wRlOVq2sHtcIEStlPxAq5Ceopp0
         XnmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797905986; x=1798510786;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d/OKDSSrr7tMWt2rHJ+AT9nuUAcQproEkw6FMGey3rA=;
        b=uoO6pZD6IDx83oVQ4nLVuw/EyckZihgw+azlLWHLdIohGp+jFF/kfsNsQqk3H9ehgl
         vwPQwP0p5qC9c2TbPSxnUGjilaE8oe5CLCdykuGPzVxmhs9cFCpiqoBbhRWr6MjroNYa
         NomGg3E/zhLnbOfNsCFWIRUkuYxUl9XQv9BhYrpxa2PyU/MbzkuwlmESeucmjlvydXgc
         ZTrlZNFJTwUeayiUMecB+XiPVkPs62SY6IAhjJ8g75MKLLtOE2UVk/zoRxkTgqquP9a/
         VlXwaZ0WdL2G3k1yozX6g+IveLEA8oVB2lNLGyr0cS5t56jun9yNqHMMewq1yGOXfnl5
         Nulw==
X-Forwarded-Encrypted: i=1; AL+hErF6acy4DwA6TBaUWey1S6/u6XEWhfh7zplUCxuHsFh+cXEMchv4BhcJ7gQjjuYNewbD9rmwwbf1NuhhznGFXzqB@lists.infradead.org
X-Gm-Message-State: AB4q+uGN7y+O0hKCR3UxdyOwYyLfGFWb7gsmE9rLnyqRnx8HiVgGfWek
	8Qs5ylCrxBcjGGnwKlM2cQGPNhBBEJHXwtNViTPxCApPj5zdFMI+uEDeh9kuoybIFGB4MPTX8VQ
	PeJiMNgghF6hEbijMrQZxHdHIw4ec+kHN4ZcUDF13ZLWACymmFiXkX0TFrxepTQQ4nv/IhiRF+o
	dpQ1jmWZqC9Se+5NsOr6h1HNIFj+zjBjuVlzXG6An0aOvEuL6Ew4E4
X-Gm-Gg: AZFdTZfd92qxap9oHOFHoMTqOF5X0gzBgK4wkHTnQstVLQqEXyOy/O55xtN/0WpKY6X
	g/0MqG3HHj0ruVTRu+1TS7EYE5Z5N99RAhSHqaPmTEV3IhJfAdnPSVPL2ba4UW4XxYbc/XPZzVZ
	h0d/358ODTay9uOO+u/YT5XEBLOJqG+OgeGwIrdxGaidLku/H25xSRORLUJEjRWvhX2QWX
X-Received: by 2002:a05:690c:f82:b0:8b4:e905:e785 with SMTP id 00721157ae682-8b919297dfbmr2126197b3.43.1797905986149;
        Mon, 21 Dec 2026 18:19:46 -0800 (PST)
X-Received: by 2002:a05:690c:f82:b0:8b4:e905:e785 with SMTP id
 00721157ae682-8b919297dfbmr2125807b3.43.1797905985477; Mon, 21 Dec 2026
 18:19:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217-stmmac-safety-fixes-v6-1-faa1ed842f2e@oss.qualcomm.com> <179783995732.3147.10385315819650287785@kernel.org>
In-Reply-To: <179783995732.3147.10385315819650287785@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 10:19:33 +0800
X-Gm-Features: Aa3M54qS9KOAah4WwcPXRw5QmMy2LNqxttzD8oEP3_uG-xE0kvigEVY6vqh5X-w
Message-ID: <CAPTcHHSn6=VsbS-ehWKfw_VJmjfo+UguxEfQyVdSi6D9xuyY+w@mail.gmail.com>
Subject: Re: [PATCH v6 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
To: netdev-bot+sashiko@kernel.org
Cc: mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
        davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, mcoquelin.stm32@gmail.com,
        alexandre.torgue@foss.st.com, brgl@kernel.org, bigeasy@linutronix.de,
        clrkwllms@kernel.org, rostedt@goodmis.org, linux@armlinux.org.uk,
        ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
        john.fastabend@gmail.com, sdf@fomichev.me, fancer.lancer@gmail.com,
        andrew@lunn.ch, netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwNiBTYWx0ZWRfXwa/6ZogY71Rj
 lRJ158jRrDiUMFewA4Dd0y0nlrOtYBff/a2k+duxjfiwjOT3IIjIbRErOMaUOBLAElnq1VGzsmp
 HK3KhV6tcPc2i/vs2s/+oAofIfIW8ts=
X-Proofpoint-GUID: Qrn2bJfzvc-qXQsTpT41fDvsGNqBcyxG
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b29de43 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=9R54UkLUAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=0wrxjEsnTtJ4lXzq7f4A:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=kLokIza1BN8a-hAJ3hfR:22 a=YTcpBFlVQWkNscrzJ_Dz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwNiBTYWx0ZWRfX8Cs/n1zJvBFl
 ugjFH0NA3e5RWo1LmVXSUqMzc4Sjocok6ONsVI7B4LeLb55qCn95lDtyfVEx+aitck4e3ihUK1e
 2GfgNqwsv1R0B1XEJ2fuocgwMoSw/eiEBpCZYvE+BYV/KsXF0/W7t43iDKD4zM2vMZKIBVtaj/R
 PX1TUgFdOPpJlpv2Za8oRM+VcPSOiPPHll+9HymLmeWWWDKvLHTrU380dZFyxy7ifI7d/8hg8oZ
 6fztxLeBtrelRi8M+OhTTZqsJvFswIafUMIB6pUK5Us6+NG3W0igW+RiPZJkSmbnC7C6yo9V+KY
 yLr+ycMpUTLJcPTJnza7tNgDWMgVsLm/418AxPBzX4/VpSjDLyCnCs56mRu2shFYdlPJ9gfGIAe
 PxEF5T4tDBUGoRaQEUlX7dl3+SdfmvJ4kvqaJaBkximqZGAVprqyUfR8FxlWUrFAvj747ESTzeO
 OsHKmsS203836kpqckw==
X-Proofpoint-ORIG-GUID: Qrn2bJfzvc-qXQsTpT41fDvsGNqBcyxG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220006
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_181948_589661_1D4F0B4E 
X-CRM114-Status: GOOD (  38.32  )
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 3:59=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] The commit message understates where the fix applies and
>   misdescribes what the code does.
> - [Low] After this patch, the comment in ethqos_scmi_setup() (dwmac-qcom-
>   ethqos.c lines 848-859) no longer explains why the code is there.
>
> --
>
> net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
>
> This patch adds a pre_reset hook to plat_stmmacenet_data, and
> stmmac_reset() calls it before the DMA reset. The Qualcomm ETHQOS glue
> uses the hook to turn on SGMII TX-to-RX loopback and the functional
> clock. Without this, the DMA soft reset can time out when the SerDes has
> just been powered back up after a safety error triggered
> dev_close()/dev_open().
>
> > After a functional safety error (TXUES), stmmac_reset_subtask() perform=
s
> > dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts do=
wn
> > the SerDes. When dev_open() calls stmmac_reset() shortly after
> > serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> > so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
> >
> > Add a new pre_reset hook to plat_stmmacenet_data, and assign callback
> > in Qualcomm ETHQOS glue driver implementing pre-reset setup (SGMII loop=
back
> > and function clock enable), and performing the pre-reset check in
> > stmmac_reset() before the actual DMA reset in stmmac core.
>
> [Severity: Low]
> Is the safety error path the only way to reach this timeout? Two
> userspace paths do the same release/open back to back:
> stmmac_reinit_ringparam() (ethtool -G) and stmmac_reinit_queues()
> (ethtool -L).
>
> stmmac_reinit_ringparam()
>     if (netif_running(dev))
>         stmmac_release(dev);
>     ...
>     if (netif_running(dev))
>         ret =3D stmmac_open(dev);
>
> Both paths run the same sequence: serdes_powerdown(), serdes_powerup(),
> then stmmac_reset(). By then ethqos_mac_finish_serdes() has already
> cleared the SGMII loopback.
>
> stmmac_release() drops its runtime PM reference with the asynchronous
> pm_runtime_put(). stmmac_open() takes it back right away with
> pm_runtime_resume_and_get(). So ethqos_clks_config(true) never runs in
> between.
>
> The new hook in stmmac_reset() covers these paths too. The only caller
> of stmmac_reset() is stmmac_init_dma_engine(), so the hook runs before
> every DMA reset on every ETHQOS variant. That includes RGMII-only parts,
> where qcom_ethqos_set_sgmii_loopback() returns early and only
> RGMII_CONFIG_FUNC_CLK_EN gets set.
>
> Could the commit message mention these other paths? Someone bisecting an
> ethtool -G or -L "Failed to reset the dma" failure could then find this
> fix.
>
> Also, plat->pre_reset() returns void and only writes two wrapper
> registers. Would "pre-reset setup" be more accurate than "performing
> the pre-reset check"?
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/=
drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > index d24509a4b4d7f..6596b5b9d74ca 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > @@ -632,6 +632,20 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_p=
riv,
> >       ethqos_pcs_set_inband(ethqos, interface =3D=3D PHY_INTERFACE_MODE=
_SGMII);
> >  }
> >
> > +/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGM=
II
> > + * TX-to-RX loopback) when the external PHY clock is unavailable (e.g.=
 after
> > + * a safety error brings the link down). Without this loopback, the DM=
A
> > + * reset bit never auto-clears and the reset times out.
> > + */
> > +static void qcom_ethqos_dma_pre_reset(struct stmmac_priv *priv)
> > +{
> > +     struct plat_stmmacenet_data *plat =3D priv->plat;
> > +     struct qcom_ethqos *ethqos =3D plat->bsp_priv;
> > +
> > +     qcom_ethqos_set_sgmii_loopback(ethqos, true);
> > +     ethqos_set_func_clk_en(ethqos);
> > +}
>
> [Severity: Low]
> This isn't a bug, but should the comment in ethqos_scmi_setup() be
> updated? It still says the explicit ethqos_clks_config() call is what
> sets up the wrapper before the first DMA reset:
>
> drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c:ethqos_scmi_setup=
() {
>     ...
>          * whether the device has already gone through one real suspend/r=
esume
>          * cycle in the meantime. Call it here explicitly so the wrapper =
is
>          * always configured before the first DMA reset regardless of tha=
t
>          * timing.
>          */
>         plat_dat->clks_config =3D ethqos_clks_config;
>
>         ret =3D ethqos_clks_config(ethqos, true);
>     ...
> }
>
> With this patch, stmmac_reset() sets the SGMII loopback and FUNC_CLK_EN
> bits through pre_reset before every DMA reset. That guarantee now comes
> from the hook. The rgmii_base mapping and the link_clk handling in
> clks_config are still needed.
>
> Neither comment mentions the other mechanism. Could the ethqos_scmi_setup=
()
> comment point to pre_reset, or the new comment mention the older path?
>
> [ ... ]
>
Will update these commit message and API comment together with patch 2
code change.

pw-bot: cr

Best Regards,
Hongmei Xu
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261217-stmmac-safety-fixes-v6-0-faa1ed842f2e%40oss.qualcomm.com

