Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22FCC606A325
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:24:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ylalNspJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PX+US10u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:Cc
	:References:In-Reply-To:Subject:To:From:Date:Message-ID:Reply-To:MIME-Version
	:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=A+fouN+FHirPfyMrqTTIlukNNg1m3Ghlh9esiRb/pH0=; b=ylalNspJqZ+652
	RA5TnItw+JoVGb7Gl/ej5y80YnA5E2jcNDB++aeVqJqy0r9nmHeFu3Y4rXCFBiPt38mH/5F9Qa33N
	4BaLwmRtsKDHplzXdKFIWxx0FFVfKJhLbN5om4Msz88yiHoRaRplnIvgTxNtOsbyOsTRu1UIjELW3
	xNjlfnHlj/L2v/EalNkp12ToHrZh75Q/Bo7+x9oM4ue+MxhKfR2r+Ysb5kAF6FeWA3i1d3ictRieg
	wo9quGxlWGBgJ+7GI4B65ros4MZlzch+CrKrV/qRVZSAQPSjl3ylJh1GSjivJIItolsmVWXn0sUEu
	bHQUk6Tvd4S3jxktIJ9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPih-00000008X3f-43HJ;
	Tue, 01 Dec 2026 15:24:39 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPiX-00000008X2S-23XF
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:24:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2EBD7439EF;
	Tue,  1 Dec 2026 15:24:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6721E1F00899;
	Tue,  1 Dec 2026 15:24:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796138668;
	bh=A+fouN+FHirPfyMrqTTIlukNNg1m3Ghlh9esiRb/pH0=;
	h=Date:From:To:Subject:In-Reply-To:References:Cc;
	b=PX+US10udgsBS5Jh2S7Ck/RghUfGWzE2xgHkIYoL8Vm50nue3bxnB3QGONBjDsoMc
	 cixbsu1GvzGwf39MV8UWvt/N4rHiHNVY+EVZNdRmP27h75RyOQgCtdIvkzJu7DaA7d
	 MU2BHZFRMz6Acx1+ZBt31/z0ljts1gP+zzXSnzja43Uc4NeMs67OVjGngCBoxApHHl
	 1nON5MC2eGmWk6AUfjmX25K5X8I8eEunHv8kfxgE/NE8kR2dz1eMYky39ZjYODxcGN
	 M7OB4a6zP5WNqZr6DXbP1tLzWFk9vVLMFEGwlgsX2rUAmPALa5MteF6RmTHrXjgVzK
	 Lk5sx2q0SOLYg==
Message-ID: <e060b62979964ff9432a75c2daf1172f@kernel.org>
Date: Tue, 01 Dec 2026 15:24:26 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 29/32] drm/bridge: clear bridge->encoder on detach
In-Reply-To: <20261125-drm-bridge-hotplug-v4-29-822722850492@bootlin.com>
References: <20261125-drm-bridge-hotplug-v4-29-822722850492@bootlin.com>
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
Content-Transfer-Encoding: quoted-printable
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

On Wed, 25 Nov 2026 18:50:42 +0100, Luca Ceresoli wrote:
> Attaching a bridge to an encoder rightfully sets bridge->encoder to point
> to the encoder. It also sets it to NULL in the error management path.
>=20
> However drm_bridge_detach() does not set bridge->encoder to NULL.
>=20
>=20
> [ ... ]

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime

