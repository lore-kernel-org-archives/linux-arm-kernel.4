Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE32B606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 17:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=11o25ZBO;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=viwbqnxL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=covh9wh6FSZMCDsZH8rOm92Ha1WAiZYeYYwjv4+KVeU=; b=11o25ZBOTFKyw4
	GXwvBBCqoRS2B2CLDAWYxem8LYjtPG22s8YZ+PmGui7XrZEP1nRX2+KlTk6ibrf9S+5AsYXPvLPd/
	qMMAC1ewmgRO9nuVcsIFixd7lV/UF9ZtHBs8EspwoXwjd/84hOwbweOK09bTP1GZxc4GEqnB2+Pr6
	9p+Dd/Tsl+Nbi22+wREY2cMnkK6nH7tKBAnVHRHxe2Euz4V3J9nCj5qpTwIkPY8BUobFKV0A5/NaQ
	UpbJduc6Zf3Dz8wHJl/CHl3ICOPs0sc/G/RlQX7bR2DR3afkWWnrb0+sLSgx03UEWX0mdaMG1mWOl
	qJjHLXG+rn/ML0Mv5FGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3TD-0000000BBOA-3xep;
	Tue, 22 Dec 2026 17:16:15 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3TB-0000000BBMc-1wkS
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 17:16:14 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id C3BE11A1B9A;
	Tue, 22 Dec 2026 17:16:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 91D0B602E5;
	Tue, 22 Dec 2026 17:16:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4388D103C1016;
	Tue, 22 Dec 2026 18:15:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797959765; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=covh9wh6FSZMCDsZH8rOm92Ha1WAiZYeYYwjv4+KVeU=;
	b=viwbqnxL28NDx1fNiUGzoO5UjPczAKVwzpM+vN9hL/VyaJsVGdtLP+FDHb915896auqf6S
	Jl0geI9h6hJOUBYa79MEq+7709D/73l3XC4An6Iji4Hh/l1e1WDmRChIA1o33Ualzs/Ws6
	HcXLuG+CvYqLI/hTOKxEIcCZiNn/6badqUOCW7IV4HoPpih9EB8Cm5UZRF4ekcK3MpiNB4
	/ri9wX1xUMHDUjByAKzC9xCoi43QPfHCiDinSNofWp90PqN9hBdd9SxnBEYn0V9PxyLwpo
	R1By0Vq3KmK6zJoajyn9czc3IRxmtARhpNI07XyuNPsR9K5N0M0eqGg2szGL5w==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/3] drm/bridge: inno-hdmi: Report hotplug through
 drm_bridge_hpd_notify()
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Andy Yan <andyshrk@163.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Yakir Yang <kuankuan.y@gmail.com>, Dmitry Baryshkov <lumag@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Maud Spierings <maud_spierings@murena.io>, 
 Byron Stanoszek <gandalf@winds.org>, Dominique Belhachemi <db@domibel.de>, 
 Owen O'Hehir <oo.hehir@gmail.com>
In-Reply-To: <20261127-inno-hdmi-ddc-of-node-v1-2-465622e1b7ad@samsung.com>
References: <20261127-inno-hdmi-ddc-of-node-v1-0-465622e1b7ad@samsung.com>
 <CGME20261127161907eucas1p1686924e9c6528a60f5a0f030b39c8436@eucas1p1.samsung.com>
 <20261127-inno-hdmi-ddc-of-node-v1-2-465622e1b7ad@samsung.com>
Date: Tue, 22 Dec 2026 18:15:35 +0100
Message-Id: <179795973569.362218.9008216946341760711.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_091613_649156_C3F7F2CC 
X-CRM114-Status: UNSURE (   8.12  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 17:19:00 +0100, Michal Wilczynski <m.wilczynski@samsung.com> wrote:
> inno_hdmi_irq() passes hdmi->bridge.dev to drm_helper_hpd_irq_event(),
> which dereferences it in its first statement:
> 
> 	if (!dev->mode_config.poll_enabled)
> 
> bridge.dev is assigned only by drm_bridge_attach(), but inno_hdmi_bind()
> unmutes the hotplug interrupt in inno_hdmi_init_hw() and installs the
> handler well before it attaches the bridge:
> 
> [...]

Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


