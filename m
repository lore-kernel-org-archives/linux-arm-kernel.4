Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F10A7606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 15:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NHRGtMlK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AsOt3zUG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lVXyBUEqfm0b6ef8AFn9HGcB/Ppx7bMsaoZqoccxTjc=; b=NHRGtMlKzs2gxLAcFsIz6ygrzu
	iGNtHhQq9lHnjIrMDXb0ynJbZbqMMp9z7EfMHbvxd85qTa73JEkszMdh8Zt7WAcKRnFooV26d7Bjz
	p9ZeTEfQoh4Pck0Owo8QA0Rsf3ZVIxVI25y+vr9PbL1Q7B5M9d7FAyyoxSIqai7//7OLtt5xRUOkw
	k/iXrkG8b2SmFihwUtd/bktZU2Go1TjEqEdaWVigTvtZTCifDs5JSdBFml95zyG+P7MibVQbBTLCq
	4/KCGjA/y9dtIDyL35hW3Mla5OoBmLxM0tj8mxa81R2lr99PmjHxAvUTDNfsvuLJXP9JQsp53ZtPw
	6s+ULI4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY34B-0000000503q-1tAk;
	Mon, 30 Nov 2026 15:13:19 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY33i-00000004zzz-1RNq
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 15:12:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 6760E61B0F;
	Mon, 30 Nov 2026 15:12:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id DD6C81F0092A;
	Mon, 30 Nov 2026 15:12:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051568;
	bh=lVXyBUEqfm0b6ef8AFn9HGcB/Ppx7bMsaoZqoccxTjc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AsOt3zUGDnvVC9BvoBPxQpesXS/1ct/wQ5ZvWI814Ir1LZ0cPslQIOu+ny2haaECX
	 Ux1+QN/tHHcn0GPXNhfvrsyS0B9dxwdNP193Trss+FPmkgeQinT01I8gtZnV9bO8pU
	 ljQNXp3ifJrVoS6MBr/20/xWTuv2OaqFhGAstzi4XGHc80glKMfSuHx7ryv9GFSxIo
	 U0mLayEc/bxb5yI6WGAT3F1WMaymyVnBrkTMOqgolMiZnAV9bwlhwwQQFe+70NYNDN
	 bS1kUhMPg0oU2ySJRh4LcBISUOTsf4DjnZ/X/gUlOLEvWEIn5QmCCzWz8HNhF0ytzh
	 fv/ogJpx1VL7Q==
Date: Mon, 30 Nov 2026 16:12:44 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Andreas Kemnade <andreas@kemnade.info>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>, 
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Christoph Niedermaier <cniedermaier@dh-electronics.com>, Marek Vasut <marex@nabladev.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, Linus Walleij <linusw@kernel.org>, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, kernel@dh-electronics.com, 
	linux-stm32@st-md-mailman.stormreply.com, linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v2 1/2] gpio: tc358762: fix reset gpio handling
Message-ID: <2j5ril5llrx63zfukensa44s6cc6hstuerswkmjce2jj7zl5lc@67pjm6ykyvbb>
References: <20261125-tc3-reset-v2-0-32eefcaf1460@kemnade.info>
 <20261125-tc3-reset-v2-1-32eefcaf1460@kemnade.info>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-tc3-reset-v2-1-32eefcaf1460@kemnade.info>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 12:37:20PM +0100, Andreas Kemnade wrote:
> Reset gpio is asserted when the chip should be active, deasserted when
> the chip is enabled. That is the wrong way. Apparently users are working
> around this by using GPIO_ACTIVE_HIGH to compensate for that bug but that
> is not correcly describing the hardware.
> Since this chip is used in a RPi Touchscreen hat, apparently with
> devicetree overlays floating around, add a gpio quirk.
> Also prepare for using the reset-gpio driver.
> 
> Fixes: 3355f4ee561d ("drm/bridge: tc358762: Add reset GPIO support")
> Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
> ---

I don't expect any major conflicts so let's queue this through the DRM
tree.

Acked-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

