Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E440606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 06:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hd6k949/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6j+fAoi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+1Ujt2h3RMZanl/zHtw220XH5CkkRzIEIT8WqIaPVMs=; b=hd6k949/bvHAk2
	OM8FX6K5IdNOSaUjU8/io26oH2F3APWRFXiJXpGOC0wvjvatXgXpRqFDl7stk3rPwqYAOMvOhxtjP
	CkU3FTZDax5qFheXFvgpYdH0c8fn+C6MRSw5O/fDSkCHiwkIWy27hccIcmjtZGLlMK/kNl0+tbZdn
	m2RYhhMOiX47npjR6rvDZ9PYHdxpIen4BfQLxDKyYYMU1JDcVLf2SrDFsmR/VbAXozRISb6IL18fy
	AJHki81iXZmkbYUIHMnZ8eIOWnWD4psLLPHIG0SA2Zhuwta2zmPQzWn3rLcL/U+/VCgCJFrKuxlDf
	a+w5mvrTL38J1ZfsI+kw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbB6N-0000000AxWA-0aPd;
	Wed, 09 Dec 2026 06:24:31 +0000
Received: from mail-qk1-x72a.google.com ([2607:f8b0:4864:20::72a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbB6H-0000000AxVI-24W0
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 06:24:27 +0000
Received: by mail-qk1-x72a.google.com with SMTP id af79cd13be357-94a08e4f95eso55777985a.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 22:24:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796797462; cv=none;
        d=google.com; s=arc-20260327;
        b=p/uWJDpPwGSkdYC3K+9FUhYUUaUlK3/oWSLkE1zZ/jPyXJY5UDXYi2oXZ/LqzQa7TT
         NeJY+mSOGAXwq27UqotI3jBQ8SKYMn+FjJC5cfujccuSr3vzNdVuPlBxxctiXHkdOPrZ
         dhnKPci0h/ddQlYbb4Nbygqg0pZ+OY2lDtdxyFDDUdVP/n37S7KCp2afcOCW27YrjUxS
         J1+CheQjWRTehlhEfFtKFpAksxwa+OYDpMk4xNdkoGAUFXcz1CnVZrlpmF6GX+3n+5zz
         XeGUpt5JHnJFwd4wQK++W0VTYFxeZkZ4ovKtPgk//bdI9EPOmup7BlOg6s9lTxoKD14L
         1ZQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+1Ujt2h3RMZanl/zHtw220XH5CkkRzIEIT8WqIaPVMs=;
        fh=S243NnVG4U/nvQJHzd/EE+WYjlPOYOXDgf//1MhkdUQ=;
        b=mB6iWfF04K1QQ1SCEX6c0E54euTl0bNXNQkGeGt4WLnQ0wbp413J3lwtT8FlDhQWlY
         KQCMonaLg6UXaCBY0eRd5bdwUuXd3l91xNrleBlfXpBDBGYdYPyDlrERrd+lPgLdcIyt
         r1A6RP2Zy5gGMk45dihr9RYRX/ftb3qGMDiqHM6ebM+ThZey+YnB0FlN82vvTAHcbmFT
         To9nZ/FS4sZ4IC2MWttfnDDXT9/QZS0AhMi36UkEBlMh9HjHrwpidb6/SyokujfSDZOK
         +/zjb514XENV4ImWjZppwExKtdtgbeQ8qSqtoGHPXAQB77qrMfM+6+DQ+3etXdDcJ6xs
         Y8/Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796797462; x=1797402262; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+1Ujt2h3RMZanl/zHtw220XH5CkkRzIEIT8WqIaPVMs=;
        b=B6j+fAoi1YJAx6L3fY/wL+mzpS3NRW3uyjery1sbUKLshrXquGUb7U40UmSt0tAFd9
         pqXqviCaIxrCd+joV+mbYokYHcXmadBHBn145jhZBeVkZObH2sb9MSEcqXLfPE+o9BgH
         mBrsAHA/k/IX3VHIuqEugAZQAUJpu1+/qkIt1c00aICa1c32g9Tlv31uJ16RPN/sG252
         hWyNif63KD4SztShzuS+IB2OmVyq6pBpRgkqV4Gr4nMsDScxj2TRbHC5/JxNeANuo0Ya
         cUm2zxh/ipsBxQqWcaTeQscndeQDU1gIqsHIZbfowAvqjKDgXV6Mx9doSlgiSkajSZlv
         8tNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797462; x=1797402262;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+1Ujt2h3RMZanl/zHtw220XH5CkkRzIEIT8WqIaPVMs=;
        b=IF1pcco8J9634HxJU9Tn5Vsi4dVzrMACkJAQ+5xVcd9VO1ZNY4VvPCVIznidoHKyiZ
         EVk2idtDGr0fQ1Q/sP5YdwoLLczY9H3yxvGchhnMLhK5Ouday/K2m2B1VGVXzgTGEIaV
         FE/swBa6eSDGSTPOf8P2G6+7kH+oOoq1vnXL0IxCUaRVWmdLd69M5Jn2ikPVgA8rxphg
         QmS/be3ua5zVZsVAAKKep3Oyvix8C0RevNIufylEHKN08n+424rCdUklH5hRMCwgtLVm
         qPaJida/A+ciAwxTQBUWtSF6WMpWWMDbz+sBx9/n93g6oiSK6VEmC+yL9ZvA5Nz51bJq
         toXA==
X-Forwarded-Encrypted: i=1; AL+hErHcEyExX9qJpUj05Usc11DGETLf/r8xiOGeIGT/5S2EJMGAO8rt0GqTUPWKWAHF8ulPtRK2jB0iyzZsAl/TW/Dd@lists.infradead.org
X-Gm-Message-State: APuU4Z/el4SYq19FZsDKtgxMWgqvFcXTZ6s3cFzubGd/A060lG3FgQg6
	rcw4jh2s+TaB0ggy31+9AYmDfv9wQpj6zRp9YccxgEQ8VMP9MVwCfsWfy2Qmgwcg7RWJ2xw62J7
	Ueflw81tuRM1SMDSrh4R7q9blRTAfcj4=
X-Gm-Gg: AZFdTZfq4DkLkwQsCKj1FceboPqqPAawa9pp4soQ8BZBxNKJ5sWXcMe8+IaLXE2KHdg
	u1Vrl8e9LMwMUVHtgWvk9aZpqWiXQzEmO3CeNmPoFAxidor2McXBxbojE5bD15ePozuUdyBTDAc
	liN2VEd6hGUE32e61sysDhEoKChiJ1jCFn5Zz4C39BauTEdNPo5fcNzx4J/3kFgoy5XKiGrSZXs
	p7qcFS/Q+dU0Skt/loBTapv9nHurdGQCSSB+nSCEUY7cEH9O4ve+tMoP74b4y7vOQ2hylySOoi2
	tqjFp9JSD1J8hwZ2W5Vq6mRbicWna/HklUAuavIYWYjqRjP/SNR0pnDlTB9R1zlU5CpX0HbaNvR
	paAJPrvQSMh2wVxsWjFnb0n7OablsoroXS4L0
X-Received: by 2002:a05:620a:6c06:b0:93c:6417:f9c8 with SMTP id
 af79cd13be357-94ac2ea5f08mr316526685a.29.1796797462319; Tue, 08 Dec 2026
 22:24:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1796744156.git.jjc@jclark.com>
In-Reply-To: <cover.1796744156.git.jjc@jclark.com>
From: zhu xin <zxyan0222@gmail.com>
Date: Wed, 9 Dec 2026 14:24:09 +0800
X-Gm-Features: Aa3M54ovKJ322qttvr-tyOH3K5Pu2Y8CjPmf3XXVvyoJ6nAYG6-5-AI-8aq0AbM
Message-ID: <CAP7veTJURz6S-SeAaQidgeMKg1YjM7Fye5e993LanJXY1W0M3g@mail.gmail.com>
Subject: Re: [PATCH net-next 0/3] net: stmmac: xgmac: deliver external
 timestamp events
To: James Clark <jjc@jclark.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Richard Cochran <richardcochran@gmail.com>, 
	Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>, 
	Rohan G Thomas <rohan.g.thomas@altera.com>, netdev@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_222425_545722_D4EB0CD3 
X-CRM114-Status: GOOD (  25.73  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi James,

Thanks for posting the series.

Tested on a DWXGMAC2 (core 3.10) board: EXTTS, ptp4l transmitting,
and TSIE arm/disarm hammer (and combinations), no panics, errors,
time jumps, or event losses.

Tested-by: Zxyan Zhu <zxyan0222@gmail.com>


On Tue, Dec 8, 2026 at 11:36=E2=80=AFPM James Clark <jjc@jclark.com> wrote:
>
> On an XGMAC core, external timestamp events are not delivered after
> being enabled with the PTP_EXTTS_REQUEST ioctl. There are two causes.
> The interrupt handler reads the timestamp status register at the GMAC4
> address, and the timestamp interrupt is never enabled. Patch 1 fixes
> the first, and patch 3 fixes the second.
>
> But a local Sashiko review of the fix for the second revealed a further
> problem, which was confirmed by testing. With patches 1 and 3 alone,
> with ptp4l transmitting and an external timestamping channel enabled,
> the XGMAC timestamp interrupt fired continuously, a CPU stalled for
> about 20 seconds, and the TX watchdog reset the adapter. This is
> because a TX timestamp waiting in the MAC holds the interrupt asserted
> until it is read. So patch 2 makes the interrupt handler collect TX
> timestamps and hold them for the TX path.
>
> This is joint work with Zxyan Zhu. This patch fixes the critical bugs
> that completely prevent external timestamping from working on XGMAC; it
> replaces patch 3/3 of his v10 series:
>
> https://lore.kernel.org/netdev/20261109134506.2794160-1-zxyan0222@gmail.c=
om/
>
> The other two patches in his v10 series fix other less critical bugs,
> and these patches will be sent separately. In this series, patch 1 is
> based on patch 1/2 in his v4 series; patch 2 is new; and patch 3 is
> similar to part of his v10 3/3.
>
> Tested by Zxyan Zhu on a non-Agilex DWXGMAC2 board. Tested by me on a
> Terasic DE25-Nano; this board needs an FPGA design that connects a
> header pin to the EMAC's auxiliary snapshot trigger input, and a patch
> that makes dwmac-socfpga take that input from the FPGA instead of from
> an HPS pin:
>
> https://lore.kernel.org/netdev/cover.1796460469.git.jjc@jclark.com/
>
> A suitable FPGA design is at:
>
> https://github.com/jclark/de25-nano-debian
>
> I used an LLM coding assistant to help prepare these patches.
>
> James Clark (2):
>   net: stmmac: xgmac: collect TX timestamps in the timestamp interrupt
>     handler
>   net: stmmac: xgmac: enable the timestamp interrupt for external
>     timestamps
>
> Zxyan Zhu (1):
>   net: stmmac: xgmac: read the timestamp status register at the XGMAC
>     address
>
>  drivers/net/ethernet/stmicro/stmmac/common.h  |  10 ++
>  .../ethernet/stmicro/stmmac/dwxgmac2_core.c   | 111 +++++++++++++++++-
>  drivers/net/ethernet/stmicro/stmmac/hwif.c    |   6 +-
>  drivers/net/ethernet/stmicro/stmmac/hwif.h    |   5 +-
>  .../ethernet/stmicro/stmmac/stmmac_hwtstamp.c |  12 ++
>  .../net/ethernet/stmicro/stmmac/stmmac_main.c |   4 +-
>  .../net/ethernet/stmicro/stmmac/stmmac_ptp.c  |  11 +-
>  .../net/ethernet/stmicro/stmmac/stmmac_ptp.h  |   2 +
>  8 files changed, 148 insertions(+), 13 deletions(-)
>
>
> base-commit: 05827910a89999b962ed9ac21026b881b3f11c24
> --
> 2.56.1
>

