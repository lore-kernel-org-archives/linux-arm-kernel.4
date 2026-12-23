Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9ABA606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 08:54:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N2nycaYJ;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=aa23I6+z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aVCDzZfdubTMrazAULn99l2QPoEGNsN+rlwQ8/4NI0o=; b=N2nycaYJuTPNa2
	2au6oW40j46C2Twb2WSe+E4fDeMiizxwVYvg9yS/UZ3QNT1+2GCokrKU2+Rpy8OqMlVKIkrLqGwa0
	AejPInrxMAUYrR8z4JCoi4xReiy+Uv6oEcWIrBRScw6bw0dpxJzR5Dm1X/+zt15Rb8TYg5GzCKlFA
	j/Wa/hpyoTfpbc1bT7pGLGseI81HL1yciCouZxbbi98O1Gu8GJM8bTfKa32qQWwuT4D9QASaTGVYs
	K0GV5oljo/K46Bi4M/J4+uQPDWOO8+e76NuAqgZaLGdT34uSM0L98tiBkZCBJ4RqsSSOxlONhXS8N
	eCouXr1nn3K1+Z/a0mhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgI7A-0000000Cqnx-2UDm;
	Wed, 23 Dec 2026 08:54:28 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgI6q-0000000Cqj7-1AHN
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 08:54:10 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id B9DD61A1AD7;
	Wed, 23 Dec 2026 08:54:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8F15E6088F;
	Wed, 23 Dec 2026 08:54:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F10CE103C1306;
	Wed, 23 Dec 2026 09:53:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798016044; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=aVCDzZfdubTMrazAULn99l2QPoEGNsN+rlwQ8/4NI0o=;
	b=aa23I6+zH/+my6mGhsmtGjJ0gNeCV0ytX1xUtm+UsKbS0L7WpkwFztnTIOEF/TyEN0Q1xH
	aa24jlz4LgVXr+W/OiFuSl1ThSI775v152ogOAFkfRvVn8eqCNcxY5fIY9JKqPmZLVaQU6
	ShESU2+9Ph6trb0s08XPI/w0CPG+azpP0So0FE5KFsDhZJWe2j4r/zBMZkKmdUkzrtswIf
	Aw+OQpVG5/hlQADJ4v94BQHZ7TGJpVUrxdyqkcFEJZZ/a8jMWr3okXOMnvYiqpgReHBJhe
	Khd9e5SAUnV0owIVW3XP0GUDBk20KPVlWSRctymAsYIaqqtMALh/6h9vRpEAAg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 4/4] ARM: dts: imx6ull-colibri-emmc: Add Toradex
 Capacitive Touch Display 10" LVDS
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Francesco Dolcini <francesco@dolcini.it>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Francesco Dolcini <francesco.dolcini@toradex.com>, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261005095006.20290-5-francesco@dolcini.it>
References: <20261005095006.20290-1-francesco@dolcini.it>
 <20261005095006.20290-5-francesco@dolcini.it>
Date: Wed, 23 Dec 2026 09:53:25 +0100
Message-Id: <179801600546.362218.14065403140750118829.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_005408_934481_F1EC20AA 
X-CRM114-Status: UNSURE (   9.47  )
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 05 Oct 2026 11:50:04 +0200, Francesco Dolcini <francesco@dolcini.it> wrote:
> Add a device tree overlay for the Toradex Capacitive Touch Display 10.1"
> LVDS connected through the DPI to LVDS transmitter on the Iris v2 carrier
> board. The panel is a LogicTechno LT170410-2WHC 10.1" WXGA IPS LCD and
> the touch input is provided by an Atmel MaxTouch capacitive touch
> controller.
> 
> The LVDS transmitter, panel, backlight and LCDIF description is shared
> with the Colibri iMX7 overlay, only the LVDS transmitter control GPIOs
> and the Atmel MaxTouch controller wiring are SoC specific.
> 
> [...]

Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


