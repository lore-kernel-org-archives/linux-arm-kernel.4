Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B263606A322
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 10:35:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xoFQvYTC;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=josMcs9B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0Kt0SOLkNyfISf7Istdv3oqV7QN8uVXzD8qIZE5sofQ=; b=xoFQvYTCQbk8rJwzqesUF3Ul8U
	vCg2mMuVnvH5hZgUnPR9Ybs/4R5PVW8uhG8newUWNmbAYFkcyENQRT/nDSJv0Kv8Fg4RGkZdK99hB
	GXtNqEnukgSc7C2iyCqAoyKesuw+3bB//G+rx24L6907a7CFqb3yKN0p4CxgKAn02BjW0jc5cfJ/B
	yxGcV4+bOv/in4Yzqb8gtm+jBCGjXLLMM9Y25jBQ1ZHNmZNbGfvpzwxjSBLBwQXDYGR4HWf0M7ZgE
	K1rD1w0igPkmfxvdj6X4HVZPxd3JZJ0QZPTqSfDUF296e5cm/Kg/35H14QGLFTZOltavCRoKWPqqc
	t5gixkcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaW42-00000005Fyt-0Jaq;
	Mon, 07 Dec 2026 10:35:22 +0000
Received: from mail11.truemail.it ([217.194.8.81])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaW3x-00000005Fy0-0NeV
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 10:35:20 +0000
Received: from francesco-nb (xcpe-178-82-167-143.dyn.res.sunrise.net [178.82.167.143])
	by mail11.truemail.it (Postfix) with ESMTPA id 0ABCF1FC02;
	Mon,  7 Dec 2026 11:35:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1796639710;
	bh=0Kt0SOLkNyfISf7Istdv3oqV7QN8uVXzD8qIZE5sofQ=; h=From:To:Subject;
	b=josMcs9BYKsG0SY1kTuDap+JibOE5yRlch7tJEnshsxskB/QZBsCQoEVjQIPb/YDg
	 RgvbMXKrYz7NC2PofKeyQMzS9JiHwyPBZwtDyLBE8heIma24OnqKXpc3U07nFAC+Io
	 o/DdTm1wXKzke6yt87+HgEcdeqrxdxKpHgPnqaHrU3OEMf4SVwhud3z3QDf+5qa6VU
	 ex/zv548FCWBWoEiLUe6HF9K6EJUw718e1OyhLcmTNUqDska3yyLxlyvju8s7OapkV
	 lV6xyAvUUgLvzZrXx1DYhcIfdDrkgUYMWYcuWmPUy2IoJMKXW/RMSMk9oTpHjPuvE8
	 szbqCq9iOhkjw==
Date: Mon, 7 Dec 2026 11:35:06 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 2/4] drm/bridge: Add THine THC63LVD827 LVDS encoder
Message-ID: <20261207103506.GA185934@francesco-nb>
References: <20261005095006.20290-1-francesco@dolcini.it>
 <20261005095006.20290-3-francesco@dolcini.it>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261005095006.20290-3-francesco@dolcini.it>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_023518_195577_E72FB2E8 
X-CRM114-Status: UNSURE (   9.42  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On Mon, Oct 05, 2026 at 11:50:02AM +0200, Francesco Dolcini wrote:
> From: Francesco Dolcini <francesco.dolcini@toradex.com>
> 
> Add THC63LVD827 DPI to LVDS bridge driver. The driver supports
> configuring the LVDS data mapping. As of now only single link LVDS is
> supported, dual link support can be added if/when needed.

This is in the list since a couple of month, any chance someone can have
a look? The binding was acked by the DT maintainers.

How can I help moving this forward?

Francesco


