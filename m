Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BBB4606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 08:52:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DjkZJhNO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ykk49rQY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=B33/3Kdifnti0CLdZoNYV7wnxLEmlwiRKmJKSRCQZlU=; b=DjkZJhNOzgndET
	ctBGgtkZs6Qkst/YTlS8yXQb8nSQY4uFNPbwdku+QHzsaq7ZdX5ucAqOFBbbTIGk64C9YIbtUN6hL
	r3hi06AD+nfWBl+cBDcsKSG3TrsWp/dHEcMH8WG8M5vDDDQtL/8yZhPfGMNBBk2ZOVzf/XjNQGbTT
	6Z1CGojMNFYNxQziTnMwr0IECGrUPwE+pZIBq+7Z7bS/4Sg1jxXuRZwEU0Q32tVFb6/OFpSTLZrhw
	xOZWe/1S6rlpA7x6m8p7Hz0GAoDOVXfoYXqGOXCJHpAEsKQgrwS3CmDRUB40kJ2HIPRcEHLJp3oyx
	Pkqzv4EDhOyrsMCV05Uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDP7-0000000BIWz-2KFs;
	Wed, 09 Dec 2026 08:52:02 +0000
Received: from mail-qv1-xf32.google.com ([2607:f8b0:4864:20::f32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDOP-0000000BIQZ-19Db
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 08:51:59 +0000
Received: by mail-qv1-xf32.google.com with SMTP id 6a1803df08f44-91c1f548f87so6980266d6.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 00:51:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796806276; cv=none;
        d=google.com; s=arc-20260327;
        b=EjNN2VL3Nh84Ujyx0FxqTlLVZrT87NYNB/FHaiqtgUC7AATCs3j+k1IIDu9b3H/mhI
         gLvxk4frzfAMppR5wg8ydC2lxIMmYtqW8IIROJhnpZdBjJ52q75tWI7X9LbLlPRH3IJU
         /6AGMjFonxyHWhagUOxcYtqxfHTkUizns6BRfjrvGwemXmwsFWQb/l4sA5l2VG69RQZx
         9BMDJ8qjHIDt7slIU/XaTFG2Ni/gxY9K6EDR2psLIfuXF7dCmO5/VukloHKDTWYpr7T9
         UrsUGTv1KnZ2hN/MQQk4ermTlYZaFB1DTNgO8AZQOwNHYQuZc9+CUnUYOBSSOgBh170i
         iE3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=B33/3Kdifnti0CLdZoNYV7wnxLEmlwiRKmJKSRCQZlU=;
        fh=p5ZswnDFIE5h0uiLs4+wRAd931wZWUKyO7QmTgZnRIw=;
        b=hN6H+sqDZ8aLSQVmNJ2jXbAkppzPOTKCHVCVFEaj8x2HNhFxtH2FI01yhA0kSRQtBx
         gBuMu9H0dCGRD649CGnz2Uddibj7newKFdxIRu9rywLzcOWAlAepPUivgy9xfBKqtDin
         uMLWrV0WDBPBKl4cy68Nd+MLxr2Qwi8r7ttx+jPIZq/1Atw6zBlRTMLiHHHUpVFpccp4
         Uv9Nb7O+KyiT4eo78k3u+sYsBkEaWCQ3CBo9/rAjHlQsLfn+uQP+anl1n8owgh/LBaVs
         Fkhma0TvrmNNCwS4Ru0b3EvCIo8dtHPZKWHgeLjmXsT378S9IMIOuXoyDUmD0R2JIIGB
         NpXw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796806276; x=1797411076; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B33/3Kdifnti0CLdZoNYV7wnxLEmlwiRKmJKSRCQZlU=;
        b=ykk49rQYTk3IGi1JVWhewP2lHZF5d8Hz3IjOPH0WN/1aSa+zjd6UUpgZVhWHe5lkff
         pHdVqLwNGq8MQdc+O7Us3o1GpggFIdFx/SxArJi4maUFUoAOHDOL8x6MH6ZfL80IU3dO
         Zgrjhmz2WZ0uxfAX6+shFDGgwFZisE1Tw3aPaVxKvkCM9KVMf8lKgnmjIq5k1/F/lkSD
         tPJ6Uu6vshzzvFcQ3BIzE/1H0ES2Ez5mBdCWn2zwwoOrEfeoVThzBe4z7D/rLBNfQy8o
         6pcWhxx9Bj6FQs9Brn0lYQatPVQGPx6eD4FYe/UeBbDlR3Cgcl0GiyjhSY4OvYAQgLnq
         B3Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806276; x=1797411076;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B33/3Kdifnti0CLdZoNYV7wnxLEmlwiRKmJKSRCQZlU=;
        b=fQj/SwRXwYpDO3hLclMvcPKq48ITCqpP212zELdSmJL2H9Kb6f0nBb985PzNXe/0RJ
         vkc/OuWOC9qc3BlARKQ/13CP13zMWw3jTfi7KYJc3ECJM9L5N/DtRd6XGNRU47RUQeJT
         df9jWLET3jkAdC/LuAFA+Lk7PmGjV51k4PldEIWs87Akb4HwtRE95LCYziJ3UWLwiE/k
         ryZsFqOX4AZNeqnfR/yP2AUj+7Tqz8Itu5WEfx0GtoGZeHgUDuXhArGxB3q/GPfoHUSj
         DV+ZlmYoRawaPE5W6e8resFa9TTVmd3Pk3/xhkQ3jjVUX0R8cjTJEH6epnbA4ULGzNwD
         b+fw==
X-Forwarded-Encrypted: i=1; AL+hErG1CDN7ibBvvpthS4zcuT35ACz0mIBFxGljb7NXw+yaNMZcLhiSrBNXWocKn6K8h5err2bCcxCBAV0XJljH6A0X@lists.infradead.org
X-Gm-Message-State: AB4q+uGDJGMjcudSAuRHvlyw5OHjl3YYfXXhget8hdfXWLNiFZPJxz6a
	15wTH4i9KJGAigZXYTLC2rIAFssqnWl6OBX5PfA4M/tnByD2W/WyIn5wv6Vmi/QCz3D1YmdBjS7
	63S3ma10FfcIu/erlXQM9diSlrT9V5uM=
X-Gm-Gg: AZFdTZdlOPmCP2aeiJxSsxaxlPFgmpcT4mAD1RzYIV6K7216XJAgV6Hk6zzLesBGhDJ
	mbezeQk6yy6hSkBspyASbfe7CBApiaYqRTUI8iQaXqISdO/bLVU59s6a45JlAMFRiHHpFWPBEWP
	5f6fKLOJODTZU5i5D/x0Um14EGCIYyAn2+fytHKyTbuKCK2mYYQT8W2m2pgmE/6CmNj0kkqt/z8
	cAfLC3HUpnaHp+I9+kauBbLrrkxOhJhWugYWDAdTgh25m8lyJ33rIKusL0Dqsba8ZCiZ4xcUEW0
	1PhuBeo+Qt+g6D0gebw1hoGTzpCaZF+gr81YMmPyT1dDJk/VcUCfOhnQ6QiGdsK/2irU4eiH66E
	m/lNBdfcWmRFDAYTWQI2RQHGl58CaVR9OKnHC
X-Received: by 2002:a05:6214:2a4d:b0:921:e572:ddb9 with SMTP id
 6a1803df08f44-923c370460emr24491256d6.40.1796806275527; Wed, 09 Dec 2026
 00:51:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207080058.1529334-1-zxyan0222@gmail.com> <179680331364.3148.9003989757012024433@kernel.org>
In-Reply-To: <179680331364.3148.9003989757012024433@kernel.org>
From: zhu xin <zxyan0222@gmail.com>
Date: Wed, 9 Dec 2026 16:51:03 +0800
X-Gm-Features: Aa3M54qk1i_xsFsi-YbnkUAlVWbWY-rMfzeisJQz3ZveNnErUPh5-m8ayejzvL4
Message-ID: <CAP7veTKXE2VtRs5qPGQCNvMdprNB5ue_-Q=hEMb6+LL321AGQw@mail.gmail.com>
Subject: Re: [PATCH net-next] net: stmmac: enable the XGMAC CSR parity checker
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, 
	netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_005119_524789_FAE6EB66 
X-CRM114-Status: GOOD (  35.36  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Wed, Dec 9, 2026 at 4:01=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The patch sets CPEN (bit 0) of MAC_SCSR_Control at MAC offset
>   0x164 in dwxgmac3_safety_feat_config()=E2=80=A6

- The DWC_xgmac databook revision history lists "Automotive Safety Features=
"
as added in v3.00a, and the ASP field's reset value is 0 whenever
DWCXG_ASP_ALL is 0 (safety package not selected). A 2.x core therefore
returns early at the `if (!asp)` check.

- For XLGMAC I don't have a databook to confirm its register map, but the
same function already enables FSM parity (PRTYEN), FSM timeout (TMOUTEN)
and data-path parity (DPP) under the identical ASP gate. Those have been
applied to XLGMAC and XGMAC 2.x since commit 56e58d6c8a56 ("net: stmmac:
Implement Safety Features in XGMAC core", 2019) with no per-version
handling, and MAC_SCSR_Control (0x164) sits in the same 0x150-0x16c
safety block as MAC_FSM_Control (0x158), which the existing code already
writes. If the ASP gate let a core without the safety block through, those
existing writes would already have been hitting the same non-existent
registers. CSR parity is therefore no different from the already-enabled
PRTYEN/TMOUTEN/DPP and needs no special treatment.

So no additional version/dev_id gate is warranted; the ASP capability check
already selects exactly the cores that have the safety registers.

>
> --
>
> net: stmmac: enable the XGMAC CSR parity checker
>
> This patch enables the XGMAC CSR parity checker in
> dwxgmac3_safety_feat_config(). It does this by setting CPEN in
> MAC_SCSR_Control at offset 0x164 for every ASP configuration other than
> the EASP-only one. The commit message says it was tested on XGMAC 3.10
> and 3.40 cores.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driv=
ers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > index d5bcbd6dfadf0..3aa61e37a9f29 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > @@ -889,7 +889,12 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, =
unsigned int asp,
> >               writel(value, ioaddr + XGMAC_MAC_FSM_ACT_TIMER);
> >       }
> >
> > -     /* 5. Enable Data Path Parity Protection */
> > +     /* 5. Enable CSR Parity Protection */
> > +     value =3D readl(ioaddr + XGMAC_MAC_SCSR_CONTROL);
> > +     value |=3D XGMAC_CPEN; /* CSR Parity Feature */
> > +     writel(value, ioaddr + XGMAC_MAC_SCSR_CONTROL);
>
> [Severity: Medium]
> Does every core that reaches this code have MAC_SCSR_Control.CPEN at
> 0x164?
>
> dwxgmac3_safety_feat_config() is used by both dwxgmac210_ops and
> dwxlgmac2_ops. In hwif.c those ops are bound to every XGMAC core from
> DWXGMAC_CORE_2_10 onward and to every XLGMAC core from
> DWXLGMAC_CORE_2_00 onward.
>
> The only gate on this write is the ASP capability. There is no
> synopsys_id check, and the testing covered only 3.10 and 3.40.
>
> On a 2.x XGMAC or an XLGMAC core, 0x164 could be reserved, in which case
> the write does nothing. If it holds some other register, bit 0 of that
> register would change silently.
>
> If the CSR parity block does exist on those cores but expects a
> different programming order, could the periodic safety read raise CPI?
> Here CPEN is set after stmmac_core_init() has already written the other
> CSRs.
>
> CPI reported through MCSIS is always handled as uncorrectable:
>
> dwxgmac3_safety_feat_irq_status() {
>     ...
>         err =3D (mtl & XGMAC_MCSIS) || (dma & XGMAC_MCSIS);
>         corr =3D false;
>         if (err) {
>                 dwxgmac3_handle_mac_err(ndev, ioaddr, corr, stats);
>                 ret |=3D !corr;
>         }
>     ...
> }
>
> stmmac_safety_feat_interrupt() then calls stmmac_global_err(). The
> restart path is:
>
> stmmac_hw_setup()->stmmac_safety_feat_configuration()->
>     dwxgmac3_safety_feat_config()
>
> That path sets CPEN again. Would this cause repeated interface resets
> on such cores?
>
> The CPI bit has been listed in dwxgmac3_mac_errors since commit
> 56e58d6c8a56. The neighbouring safety registers at 0x150, 0x158 and
> 0x15C are also programmed on all of these cores without a version
> check. Both suggest that the 2.x register model includes CSR parity.
> Still, nothing in the tree confirms the 0x164/CPEN layout for 2.x XGMAC
> or XLGMAC.
>
> Could this be gated on a minimum synopsys_id (and the XLGMAC
> equivalent)? Alternatively, could the commit message cite databook
> evidence that this register exists on every core that uses these ops?
>
> > +
> > +     /* 6. Enable Data Path Parity Protection */
> >       value =3D readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
> >       /* already enabled by default, explicit enable it again */
> >       value &=3D ~XGMAC_DPP_DISABLE;
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261207080058.1529334-1-zxyan0222%40gmail.com

