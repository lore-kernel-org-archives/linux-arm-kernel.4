Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A666606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 11:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Mhustb/1;
	dkim=pass (2048-bit key, unprotected) header.d=stek29.rocks header.i=@stek29.rocks header.a=rsa-sha256 header.s=fm2 header.b=DVHYv2UU;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hMkNz98H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jYXJr90Ee9gKAKjHY3zmHJEdgpNwrpS7GruZE9hAG/M=; b=Mhustb/1PPdFXx
	t3VJm6lDrYP3MyospG4Au7ji2My5H2AFClD5AbZDoQCwKa/yMInSUi7/2M2AU5cubwmWNrZt0surB
	tZluTYR2JwyHX81H34+apeQsavmfQT2Ze7M8ICZYs6iCsFMnNxPqP40F8rKxQPIslWd3QozOVGxf7
	5Ofbdql2+IhaaoAqnPhl3zDW/HOJ+9K45LVUc9xInmgidREXLnAfZaehVfyWM9lE5xThQDaI0kNBQ
	EF6qDTwNPF+DMOdCOqDg698PICq4ncSW64vIsKJ9gRx0Hy449mxof3utZI2wlF1LDx/WX5NNuWfAt
	PU662HYS8X/lPMwZmHEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRII-000000007oN-1MY5;
	Fri, 04 Dec 2026 11:17:38 +0000
Received: from flow-b3-smtp.messagingengine.com ([202.12.124.138])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRIC-000000007mI-35ze
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 11:17:37 +0000
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailflow.stl.internal (Postfix) with ESMTP id B2D0C13006FC
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 06:17:29 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Fri, 04 Dec 2026 06:17:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stek29.rocks; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1796383045; x=
	1796390245; bh=jYXJr90Ee9gKAKjHY3zmHJEdgpNwrpS7GruZE9hAG/M=; b=D
	VHYv2UU0Hby8bB242fbz5vk4XE+kzje/6UGdPRxYQNtcDcxFX+zkYAwsmnfsPJYo
	S/P8gcAzU7YmQdulcg/A1lOt1YoNXjnMOCq234ukyv8Kfx8+oYmgXrFuoXI6IWbl
	H5dPq/BqsMOmH9c1fXRN6GyqovM9l2rzDF3wVQaSG0BC5x6zFqN1ZatYJ3we8HCJ
	L6fFDF9RO/vQKbuJSkkGu3fWq5P9QxVUvmNdhf1Q+anLcCupjdgccNQ0pNYneYy3
	AY6jv6H2XiBN0uEzyz8p6+CUzX79P1kDNM+IpjNDSfmQX0+xIuHOsThOpFCSuj7E
	dCb289F3G03VSzAxB3lUA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796383045; x=1796390245; bh=j
	YXJr90Ee9gKAKjHY3zmHJEdgpNwrpS7GruZE9hAG/M=; b=hMkNz98HiF/IGQNUu
	hJBkzMNbbsQ4TO86f/Oy1RphF1XmUdAS5ZyperU6uEDUINwcGRCjTjMvsoev1JBw
	jOxGP6u8pLWLiNy4WMmglY8lhhclrcweQLpwusRyf8XE31UZHute/GbXpOpsJjD6
	Jv9dWs7U/59aLQiUm4Te+kzFaIBpjklrb/5pLORKIHyklItXeAw4Y7xacbL/WgxV
	MsTAaKRZQLOKFlb3GEVgmgG/aVpWwTot2FEPikUbGXHK4YXW6dgvWgZKjxgV1CG4
	JReumNKKxWQgG/tGSJrRMP6VcH/RbpYEh/jiuPn+ntKG5byOzHkMztrVAB3e5Yyf
	51dIA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=stek29.rocks a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796383045; d=stek29.rocks;
	mf=PGltc2VsZmlzaEBzdGVrMjkucm9ja3M+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm2:rsa-sha256:EQI3CecTWs7eA/p7sOBhCqkkmL0tG+ZpymneeeW+MqvdFwi
	kIo4FfhqSEIDlic8vf0b77xnAvIDbxFar3xULZ6cvWyudzlMx+5ssP7f3Z0CuH1x
	hzd88IQ5yIfoQ4fD9W9gH33Kgy7yUH4s3hQgn7gwuYn/ytU1pTKPTYIXejn6x0Kz
	Re1edeInUv7Vlnxf6YSus0O9oNMQMmodWvSWhfYRppiv0uJbkKSXPG2J3boJwPsl
	upWhfaIV3kmrpFxYxj4SEiC7X8Wwj8oH7cMVh3qaJlumPTecEOZw0gCTwK3Vmfmv
	X2ZEVPPN7wJyszLgPmfwzqY7D9sppMIdCNOQSkw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:/rNdLjg8EZ1gKZNd/hSlBhElnTAZnBqTY7V2eAZXzaw=:zBqDveRzDZE9OeUXByAlT2k3SlSzQUztmRMeEDuUxvo=;
X-ME-Sender: <xms:RaESaxGAMcIKpKWtaP6peSODXqD46Kts1uPNgOr9IhOMNAZIKq1Siw>
    <xme:RaESa4BoK4keWiUQQOa7flU6gdNxz098_4hrx4xrIoGu55uikGUpfw-4a7HE-b9G6
    I8GGumHn0Il-DMzkNkSiq6vDeSw4x5pTy2_kUZhFKTieJ518GTpM_huiw>
X-ME-Received: <xmr:RaESa2kvXbqOY-Ul-eKCM3rkw0Ne7nhUCv2czRikiDaysgt7GlNbw6xlDuQ>
X-ME-Proxy-Cause: dmFkZTFjSC+cQ6yxAs4SKPP+m0PCrDDnsEZ1b6fQn/BLD4Wb+iU5yrDg7e3PK48+yGMnzi
    FGEVswOYntwlCm/btvbyTlpkH2sQxwibJ6Kf6nFOBtJ9yuZSM7Is6XNihHJglIen27enKM
    SeUTRFbdAI4voGQtma9MffqgoGmrF2HJh9c9vg/G5dqp7cRhtC0Pou/dwcAraD0YQgqsIy
    dCBLeY61CtRzOqHjkQXEWunQa9RYMmXoc+pJrIwFjiGX5mgOZtly1sh8reVOqKaz9HKkLc
    I+WutIuF+ZRBcCkmLRPnv0hrLRPcTJuH1DWJigRR90NkJStHJJ0jSa5lgZhbSD4sgsqSPE
    0AVuulW4a5PkKjWA6/QEz1NMhMt76PRe4yhNKlBmr+3k5TI0Ebm+CLeKNHRYAHvCk7uNQS
    EO4Hold9ohZ4FnX2sm/YmOs5VDsNcQ95Y3+gxiPzYOWllPo4hjGaH+YjmWU9veQ7u/KNbh
    K1Wcd1Hddz2+cBeBbTyANtnrZZvm3KXtQALli+hBM8ao6PL5eDI7Jf4EUCKI/2irEoNNAD
    XvdvYUxehojMdaCbzvY8BNWDHDZYS9oVuX6JPKt4tRspPo2xrpAt1FFa0NvL2ZTmeMWge2
    zs7Se9sJwpbSOF8BpkYuRWeAiQvui4U4Oe0/DOW2IuN9Mj+989P5eRGmZRVw
X-ME-Proxy: <xmx:RaESa257gC4Q6YI_wLuKwMSND5qg3S8fLBox54tu_4x7oJ1ruS-0Rg>
    <xmx:RaESa9u-bW3zPfkB7tUPMTs_WzdUpwxzEiTG5xakOkKdHVSMoa4sAA>
    <xmx:RaESa2WE-S3XxuSoWa1cnDb-FEyGomx_VS4O2dqqUppV4IaeCUUfEw>
    <xmx:RaESa-EjJLo6MV0Q5cU2-6B0fcNMqGokrEY1OvwBmOxmpbyxRAgC-A>
    <xmx:RaESa-XECzpqnoUdkeEdkzfcDjL7aIVM0FmcOpMtvwgdBff6eggkJjIS>
Feedback-ID: i1161465f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 06:17:21 -0500 (EST)
From: Viktor Oreshkin <imselfish@stek29.rocks>
To: Joachim Eastwood <joachim.eastwood@gmail.com>
Cc: Sandy Huang <hjc@rock-chips.com>,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Charkov <alchark@gmail.com>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 0/4] drm/bridge: dw-hdmi-qp: Fix HDMI output on H96 MAX V58 board
Date: Fri,  4 Dec 2026 14:17:12 +0300
Message-ID: <20261204111712.14198-1-imselfish@stek29.rocks>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com>
References: <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_031732_982094_958F1CEB 
X-CRM114-Status: GOOD (  19.10  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Joachim,

On Tue, Dec 1, 2026 at 16:34 UTC, Joachim Eastwood wrote:
> This patch series is an attempt to fix the broken HDMI out on the H96
> MAX V58 board. On this board the on-chip DDC controller doesn't manage
> to read the EDID from the connected monitor. The root cause of this is
> not known. I attempted enable pull-ups and lower the DDC speed but it
> makes no difference. So the solution is to use a i2c-gpio driver on the
> same DDC pins.

I ran into the same EDID timeout while adding this board to Armbian,
but on my unit just enabling the internal pull-ups on the DDC pins was
enough to get the on-chip DDC controller working, and Armbian now
carries this DT change for the H96 Max V58 [1]:

	&hdmi0 {
		pinctrl-0 = <&hdmim0_tx0_cec &hdmim0_tx0_hpd
			     &hdmim0_tx0_scl_pu &hdmim0_tx0_sda_pu
			     &hdmi0_tx_on_h>;
	};

	&pinctrl {
		hdmi {
			hdmim0_tx0_scl_pu: hdmim0-tx0-scl-pu {
				rockchip,pins = <4 RK_PB7 5 &pcfg_pull_up_drv_level_5>;
			};

			hdmim0_tx0_sda_pu: hdmim0-tx0-sda-pu {
				rockchip,pins = <4 RK_PC0 5 &pcfg_pull_up_drv_level_1>;
			};
		};
	};

Tested on Armbian's v7.3.7 kernel, with no driver changes for this.
With the pull-ups, EDID reads were reliable and 4K60, 1440p144, hotplug
and audio worked just fine, while with the default no-bias config on
the same setup every EDID read failed with -EAGAIN.

To be fair, I've only tested this on one board with one monitor, and
without a schematic I can't tell what else is on the DDC lines, so it
may depend on the setup.

Do you remember what your pull-up attempt was exactly? It would be
interesting to know whether the snippet above works with your setup.

> Patch 3/4: Fix HDMI by using i2c-gpio for DDC and enable HDMI sound.

FWIW, my earlier workaround also used i2c-gpio on these pins, but with
the pull-ups enabled; I never tried it with pcfg_pull_none as in
patch 3.

One advantage of i2c-gpio: the internal controller can't do DDC/CI.
dw-hdmi-qp returns -EOPNOTSUPP for address 0x37, so with only the
pull-ups, tools like ddcutil can't control the monitor. Over i2c-gpio
on the same pins it works: I could read and set brightness and volume.

So for me the pull-ups were enough for EDID, but i2c-gpio also gives
DDC/CI. I'm not sure which is preferred here.

Patch 4 is the same as what Armbian enables for audio.

[1] https://github.com/armbian/build/pull/11671

Thanks,
Viktor

