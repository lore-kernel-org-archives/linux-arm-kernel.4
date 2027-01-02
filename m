Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C1B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 08:16:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rkk8TKNj;
	dkim=pass (2048-bit key, unprotected) header.d=eastwillow.dev header.i=@eastwillow.dev header.a=rsa-sha256 header.s=fm2 header.b=MSIztdfK;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=nWl5Xmng
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FakBrtLuyP9AqTrc038x17t2jcqBLhA5TJqjVAv8MSo=; b=rkk8TKNj/c66U2
	wbiFK9Zp3W4suIPCEAT1n8F/CtOeTIOQdeZ57qh6W4P/R1Fnx6mQjqWsR7EqH0zQcL79pVbaY/6TL
	/+aktXSmX42AdBYVwBIN5oF+97/yufSy8TR3abBMaPu9sx/RrGf5LjB9ShsUiEmlvd8O4fsWd2DSf
	Kad5+DwJrxFYDoSxPKP7sgPys7OfkgACpfAkjQK25fAZ9Uem6DWwr4Ms2/JmgwO1JGfCPb4UoRNy/
	yENu6d59qka/iu+uBlSwxgXRChhZJWMSq0J0gbRtrg1Ox0SO5irbgLE/MSZbCed4DgVQH/CX9phhm
	nBcaxfXZgzy3CDmIkO6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjuHI-00000002F7f-3Wqr;
	Sat, 02 Jan 2027 08:15:52 +0000
Received: from flow-a2-smtp.messagingengine.com ([103.168.172.137])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjuHF-00000002F6z-2DwL
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 08:15:51 +0000
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailflow.phl.internal (Postfix) with ESMTP id 8B0A913806DF
	for <linux-arm-kernel@lists.infradead.org>; Sat,  2 Jan 2027 03:15:45 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Sat, 02 Jan 2027 03:15:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eastwillow.dev;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm2;
	 t=1798877744; x=1798881344; bh=FakBrtLuyP9AqTrc038x17t2jcqBLhA5
	TJqjVAv8MSo=; b=MSIztdfKm8I3OIzMnC8DgdoUNVzL+evj6KX4T8i03zUXB1pD
	N2NSt2s7umaZgSJZcD/yK7iz9AyW986IEyOgHzFCox6yiHI9WQGmjNRX8wg/pW7y
	bIRauYxWZlCeFhAsh/FvvCHUp+QJoOqelgLu2h+/Mt9UlzZ+lZmdwgNYgXSd6BTe
	1HfUW6GxupxXoJVkvWmKyQ4vSloEV795J+GMAQV3jsWyL4ecb035fm5W/zSZMXpX
	bz+3z0xYPabWpYn43JR8zx8/qi5uY2yGx4/Lw7j7YwtsyNiACxrsE2Ifrun18Zp+
	enBne03J8h2dMYjteXzgIrJ50H62OPsiTa7vRw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798877744; x=
	1798881344; bh=FakBrtLuyP9AqTrc038x17t2jcqBLhA5TJqjVAv8MSo=; b=n
	Wl5XmngtqWDBe7TP1f22f8nu+aqesdt63qDIUosy+yfBs2hfL/+CT3XTg/Wx67ft
	Lw042pRoBy/7EUGfaemUvYaINGOxQoDzNazdQ0Tt3NXowFb5SY1uA531LratlBko
	f87AtATMsuQM9zbNlISX6BKe0CM6nZDt0kMKOTVB+13CraHaVZ/NvmhSRHIwUHcm
	XF4WujvZIRKrDsGdRyPWkDPQVjZU7Vt9+UDVLDj/O6FK/cuMDZm00bGfEf0Cng44
	w/k+Jo+qz/DwUotk6quORNPIXIfS5U4FMS1I+3tRLxDRpUEHrqQO6kh0yOO/7+ua
	M596HjugyCJis3zR0zYMQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=eastwillow.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798877744; d=eastwillow.dev;
	mf=PHl1dGlAZWFzdHdpbGxvdy5kZXY+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm2:rsa-sha256:Oepu1Vi7o5u1W7wxGCGOOnEzYPZtJAZcoUspSinGqYTQYro
	VX9tgZU6hq+8CLTwmwbeFi3ncsY8XS05Sf3vqt57KU6M8wUuZGBTNsGxb5LzdXgz
	cnUM0x5p+z1PB5mwSjvxFQfJnHio8mu1wNpH7fCN+NJy4godsacx/CVWwfWvITtd
	8z7wsAr0mcasidEx25Vn93yBoJUvGJDE9siyzqofQpQDNhd05/iHR9sX/yTAOkXZ
	rjpzduTjqAABBVcgNokVieVOAd9xrLP1dAuLUOUX2IBvXyLpXuBVZu1MCEmtfAqJ
	hlsXi/kGzATVkSSW+hdznCZSmAFkg1ifeJPZgBQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:+UKliWWW5y8S/voC3q3EwnNQcB3NXURYtsvhkbi4QQE=:FakBrtLuyP9AqTrc038x17t2jcqBLhA5TJqjVAv8MSo=;
X-ME-Sender: <xms:LbI4a2Y1fSy2FWVru7QPNex5CnPs-hYZcw8cGjJqhjyGga-FxaMPJw>
    <xme:LbI4a-RToh85RQtvFNbrYP-rnul_O7FQQDIDD2Z-hz3QXeK71UwnVxFWOiO68jTjb
    nWuucuBYFEcSCf5vzT2iGggu9y-jBz3dGTlt3NCj2z55MZwXris9zw>
X-ME-Received: <xmr:LbI4a-ig2LXEcbcBb60uGNeAOfISXL6wspMRJvdhe9br6DBJ4la0RmJNfmDXY1bjifwQpZVCncfw3ZwoGnadUaynZATdchlPC08k2JE>
X-ME-Proxy-Cause: dmFkZTGeGA6LtAseNRowAzeHO0ul6hXzjKA/BdJMYqNkmwnX+3DnOlmXwIrjwH9MeJuxQV
    aUztf2iaPCSsNEgGCImpkHx2Wf90vpClLnIoMBhWfwi+/byScX2pTvE3mXgB3wtDgsR1Qr
    TkoyDRK+b0fBDXLdRwL1zbJ3jhi9UERpTOXQNpFbYq9I6P7NHLssOZM3rsYRqgRAW+7wRJ
    yvqhya81S8V8cdWU7fQ422034vIWsVHY6rJYHx41kV3dQ0dOfxZu9st+CGLlMAC7RvlTd0
    pV6kWRWiY5ChXlBOlK3vV7ngUKba9EsszuoEUvmsQ9mdZ5ztFG+9pR09Eetx1qUv8xOrEG
    nM4w57CInziKxwhXqi24oMdoAkIH62zwrw8L/qdo8iCQwkVbcFUItLvvx+H6Di5jUaC01u
    YXXl1vh1wfch7uwMj/kg45/87CTxBVzR0IQiFdmGseqNKNkre7zlQL2qp17J9tAnTRQLuh
    nlIAlYBH3g5ZklXXuUoFEaA/5cd5Y5qbc4DTwbjobKeGEGF31SXGo8PG3RanzmIQmlzmuB
    X0cpNMOR+2HLimXT9gt9f6GkXDGCIBayE397brIpgXLFPg+y57aSeYpVA4ssp/G3VN6rQT
    avK2Fn27Mtw0vmbmPWeAiutBtZWewss57uxs89l0mD1Ze07pW4EwCdaWGP4Q
X-ME-Proxy: <xmx:LbI4a6vCT6AbsvxAbw-5rDKdo9KFTZEbRqOi0lijMl7ZNeD5OfS2NA>
    <xmx:LbI4awzex0ZK8yCFCqAcJA3ACcCXjGfaPEmlaKdO09qBju2C6dqAGg>
    <xmx:LbI4a4Oa0p0qTuK1TM5kXSUsHPvyf5StbJsQsX7CvMq3lurVA8tW7w>
    <xmx:LbI4a627_rxMwWYpc8B_UgHEgVfujGr4PGSpERnQVwJG43CZK4ZkAA>
    <xmx:MLI4a2-Ss-rnU-rGs1h3B7aQ3PLiEBKWjS62QNL8X5hRbHqhoWpWLPIq>
Feedback-ID: i2ab64a9a:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 2 Jan 2027 03:15:35 -0500 (EST)
From: Yu-Ti Kuo <yuti@eastwillow.dev>
To: Alexey Charkov <alchark@flipper.net>
Cc: Sandy Huang <hjc@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Damon Ding <damon.ding@rock-chips.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Algea Cao <algea.cao@rock-chips.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] drm/bridge: dw-hdmi-qp: Restrict register reads to readable registers
Date: Sat,  2 Jan 2027 16:14:47 +0800
Message-ID: <20270102081447.1085469-1-yuti@eastwillow.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222-dw-hdmi-qp-readable-v1-1-4dd8e015201d@flipper.net>
References: <20261222-dw-hdmi-qp-readable-v1-1-4dd8e015201d@flipper.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_001550_022102_8D898931 
X-CRM114-Status: UNSURE (   7.08  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I tested this patch in isolation on an Orange Pi 5 Plus (RK3588) on
next-20261127 with fde80000.hdmi (HDMI-A-1) looped directly to the
onboard snps_hdmirx (/dev/video0).

Without the patch, reading fde80000.hdmi/registers triggered a
synchronous external abort at offset 0x10 in regmap_mmio_read32le()
with irqs and preemption disabled.

With the patch applied, reading fde80000.hdmi/registers returned all
504 registers (skipping 0x0010) cleanly without external aborts or
dmesg warnings.

Note: on this RK3588 board, CONFIG_REG (0x000c) read back as 0x11e0d501
and TMDS_FIFO_CONFIG0 (0x0970) read back as 0x00000001.

Tested-by: Yu-Ti Kuo <yuti@eastwillow.dev>

