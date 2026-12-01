Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B7C606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 10:30:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sa8KhfOT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0EDtDP3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:Cc
	:References:In-Reply-To:Subject:To:From:Date:Message-ID:Reply-To:MIME-Version
	:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=H5UyT9sGoK/Eh6JLRnbKpqkY58YoVV2EsD7OP0mJF4I=; b=sa8KhfOTN5TDis
	csZ+3F2v87GOQkxVv95Z8NHjaDXveA83f3B6dOcL6sJ83yqFSSxvE+WlRf5QAfewYMbmgo0UfJo15
	SlM08YOzFgQsk6quF2QRtNELblf5MeOpwDnntbOYr4xDMDPNcYotg5kZZaiW6BqbwAOMbUT+3Yp6O
	br1LjOs/08ioXQlRivqs+LVY/QhjWo6NDTihLreFMQ1bsrFprm8teciJmSiMdgW9HLsTh2vhEJFmo
	dxZGigdYtIbEs6Jr4Gmdcg8KMTaoYf/xu85dCZXY8sSelfDEBB2EYVv3SRG+s5CE3sO/RNvdbaN/h
	qzuBtJjC3iOsB3nA+pww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYL8F-00000007One-413l;
	Tue, 01 Dec 2026 10:30:44 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYL8E-00000007OnG-0ouc
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 10:30:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9B2EA44591;
	Tue,  1 Dec 2026 10:30:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED0BC1F00893;
	Tue,  1 Dec 2026 10:30:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121041;
	bh=H5UyT9sGoK/Eh6JLRnbKpqkY58YoVV2EsD7OP0mJF4I=;
	h=Date:From:To:Subject:In-Reply-To:References:Cc;
	b=Q0EDtDP3gxD4XTy9bmHcaEFyplYiiT7CF/PoKJNL2EF02HOhW1BMblsHXnVqEmwZI
	 pMAlUXl5C1Nr1NjRv5eer6w0ViZxx/np0K8hKlsFA3mtyly4o994Yztmu1Rh5yBSPK
	 jkCjc1YJuedWb3kGG18ipD+sBGm9MnSJWjWybwyyCSmvp0Z8SrHkZwSysisBcvDMua
	 Be7572AMkiiY81GqBSQ1+KYEVp6nvtiHu2qrWD+VnGa9dF3fEsVtue0V7EiNJPKEwU
	 SsxBfEaYJWBTNQ7Vh3NLPi9KChVD40s9TRZY66cFLT711flldT9OPj0R8SwTopEUJf
	 ud8ZKANOM1Q5A==
Message-ID: <436ee5cc06367a432aec060163516d1e@kernel.org>
Date: Tue, 01 Dec 2026 10:30:38 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 08/32] drm/display: bridge-connector: hoist error
 management to common code
In-Reply-To: <20261125-drm-bridge-hotplug-v4-8-822722850492@bootlin.com>
References: <20261125-drm-bridge-hotplug-v4-8-822722850492@bootlin.com>
Cc: dri-devel@lists.freedesktop.org, imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, "Andrzej
 Hajda" <andrzej.hajda@intel.com>, "David Airlie" <airlied@gmail.com>, "Dmitry
 Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>, "Douglas Anderson" <dianders@chromium.org>, "Fabio
 Estevam" <festevam@gmail.com>, "Frank Li" <Frank.Li@nxp.com>, "Hui Pu" <Hui.Pu@gehealthcare.com>, "Ian
 Ray" <ian.ray@gehealthcare.com>, "Inki Dae" <inki.dae@samsung.com>, "Jagan
 Teki" <jagan@amarulasolutions.com>, "Javier Martinez Canillas" <javierm@redhat.com>, "Jernej
 Skrabec" <jernej.skrabec@gmail.com>, "Jessica Zhang" <jesszhan0024@gmail.com>, "Jonas
 Karlman" <jonas@kwiboo.se>, "Laurent Pinchart" <Laurent.pinchart@ideasonboard.com>, "Maarten
 Lankhorst" <maarten.lankhorst@linux.intel.com>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Marek
 Vasut" <marex@denx.de>, "Maxime Ripard" <mripard@kernel.org>, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Pengutronix Kernel Team" <kernel@pengutronix.de>, "Robert
 Foss" <rfoss@kernel.org>, "Sascha Hauer" <s.hauer@pengutronix.de>, "Simona
 Vetter" <simona@ffwll.ch>, "Stefan Agner" <stefan@agner.ch>, "Thomas
 Petazzoni" <thomas.petazzoni@bootlin.com>, "Thomas Zimmermann" <tzimmermann@suse.de>
Content-Transfer-Encoding: 7bit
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
X-Archived-By: <archiver.kernel.org>

On Wed, 25 Nov 2026 18:50:21 +0100, Luca Ceresoli wrote:
> In prepataion to add more error management code common to the HDMI and
> non-HDMI branches, move error management to be common to both cases.
> 
> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime

