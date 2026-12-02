Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4FE3606A327
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 09:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zpFwnDjX;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yr2OjRnm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=w5fDha/RKwqMuWBFedFKw5Wh9XZc1liLr8J3db4xxko=; b=zpFwnDjXYpQFsm
	rYCiBFJBiicXxyHk8v6pCQVCno4OQtbYOFa3OEG/5ufo8U6LKUG0oh/DQlW0z9cAJxcqrPg1bFRsk
	4Dcw1N8cEofz8YfqRYh/qxcwP5c7ZpxhSzHYAQosaw21B7eRwbaHcB3UiEUnDxHjOghxBuGYnBTny
	vlalFk16AwGxOCPXamCX7f2A+xlBK9RheDt91Rk62wQ+pMsMMQcCbpXubDSFQHFMZUq6r1Uqn/g1V
	29N8lrsdorruxlr1Svo2S6tGJUrTG7WZHscijTkmKadTCBRDGMZaEwRUN6mAiFTpdNNHICZ3yY8oo
	af0m7cBnL+ZWWpox4tXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgYC-0000000Aoap-3ITI;
	Wed, 02 Dec 2026 09:22:56 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgYA-0000000AoYs-1fTq
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 09:22:55 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 99714C01332;
	Wed,  2 Dec 2026 09:23:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AE22A6075F;
	Wed,  2 Dec 2026 09:22:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F11DF11EA2802;
	Wed, 02 Dec 2026 10:22:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796203370; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=w5fDha/RKwqMuWBFedFKw5Wh9XZc1liLr8J3db4xxko=;
	b=yr2OjRnm/DLLH8XPxGMQpU864sx1/FLfIGwRgWgtDzuMhdXU5pzOer1M3VczvSOlwrDBEs
	YsC5LGNoqs+fEnClR7Gb1RrRBM6py1dvmBo3XoS1WoZ4jh5rzrFLehpd0FO8Db269Xzkbj
	vsmx7Vl83wqMGynklByeglnmm9lFgug053qKIVrD31Rpma99jkuXL2FLE0TTEPdrb/TSEA
	ewkoYJyYUarvxCfhqKmpCNSW+SeZz/7JItCq0W7hVXIDnwIxB1m+4S1+x6uLy43EZE9oHV
	M6GpEh4gkUqmwtTR12rytvod6Mnz+u3hNvVgZNNK+yGwMggu/DhqVShxxGcalQ==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: dri-devel@lists.freedesktop.org, Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, devicetree@vger.kernel.org, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, Conor Dooley <conor+dt@kernel.org>, 
 David Airlie <airlied@gmail.com>, Fabio Estevam <festevam@gmail.com>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Jonas Karlman <jonas@kwiboo.se>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Maxime Ripard <mripard@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Philippe Cornu <philippe.cornu@foss.st.com>, 
 Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>, 
 Robert Chiras <robert.chiras@nxp.com>, Robert Foss <rfoss@kernel.org>, 
 Rob Herring <robh@kernel.org>, Sam Ravnborg <sam@ravnborg.org>, 
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Yannick Fertre <yannick.fertre@foss.st.com>
In-Reply-To: <20261125075455.772826-1-stefan.ghetu@nxp.com>
References: <20261125075455.772826-1-stefan.ghetu@nxp.com>
Subject: Re: [PATCH 0/2] drm: Fix rm68200 panel shutdown on nwl-dsi
Message-Id: <179620335957.894022.13536491719682322381.b4-ty@b4>
Date: Wed, 02 Dec 2026 10:22:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_012254_589256_B60B6701 
X-CRM114-Status: UNSURE (   8.48  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 25 Nov 2026 09:54:53 +0200, Stefan Ghetu wrote:
> The Raydium RM68200 panel sends MIPI_DCS_SET_DISPLAY_OFF and
> MIPI_DCS_ENTER_SLEEP_MODE from its unprepare() callback. On i.MX8MQ
> with the nwl-dsi host, those commands never reach the panel, because
> nwl-dsi has already shut down the DSI controller and PHY by then.
> 
> Two changes are needed, one on each side of the link:
> 
> [...]

Applied, thanks!

[1/2] drm/bridge: nwl-dsi: Move DSI host disablement to ->atomic_post_disable()
      commit: 5bc8032bca8f4a39c458674a3ee1210514ae7f06
[2/2] drm/panel: raydium-rm68200: Set prepare_prev_first
      commit: 69623df21da0b0f429af1bdad8465c0f29346a91

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



