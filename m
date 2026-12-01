Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C968E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 10:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3Yidn+km;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jik8IOtg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:Cc
	:References:In-Reply-To:Subject:To:From:Date:Message-ID:Reply-To:MIME-Version
	:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Hs63th6Fi/0CHvS+nxagY2ru+A5aPGGuIZbCdVCX/2w=; b=3Yidn+kmevPyfC
	Q35hKhI93akWaQF2VxOtJ1V2XocVFktlBx+ETFdZlCwmPXJpseXQLUu5VSFjNIHEr2kJgp7C/6+oW
	IptPYVmdKiqFQd114SBy+RZcmMasdS3ITee+iXGvDVtdgasS0w6UuxxB5I5RXc5qzJR5O10lda9aA
	kCd1+F6wxK3zU5iM9lBcyTqV0GjPUSVywLfV0I1PosX7DHtVWVulAj58//tkWuYPfPwLC7jGUP7ry
	0OLAzZhBZmmkiNo2IohguSbQtO4Lsq8CJD6Up92dUyOizNWUgHWaIUwG7SAiw9LOIIhx4iZG4Nsa5
	kvU8doPnN2oCq0Ds1pkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYL9q-00000007PYJ-47zP;
	Tue, 01 Dec 2026 10:32:22 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYL9l-00000007PWF-1O6C
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 10:32:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0FBD244202;
	Tue,  1 Dec 2026 10:32:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31FAA1F00893;
	Tue,  1 Dec 2026 10:32:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121136;
	bh=Hs63th6Fi/0CHvS+nxagY2ru+A5aPGGuIZbCdVCX/2w=;
	h=Date:From:To:Subject:In-Reply-To:References:Cc;
	b=jik8IOtgTAqqOHy9PiWfndR8zNh7wAHOVIAk+PxVQz75h1gBnGHHw9W9ZKMTJ/ubv
	 SSJpNHkUUI1LhLASaS3X5czkx0hDJ0EKrpnF9HRHqSu1yqUj5cOKefmAdpKzFrBmVq
	 U5tBuSUeGGqM/WmwNDkgQQg3q+tHH/nLiPelhG1Co+Ul0YAD5l2lVDlNHFCyWqHlHf
	 uSpHqqXWeexVQ7ocZhLdSlpv9NdB1fnOAQDNjzi7bnW5APJsQSQ4uJMXVEZ4ggMKGf
	 Ud+0ZFLZ3+3g3OaDKYjU380epQuzVP2g+rdt/hWr0+HyCaZY2soV4TeGugrPfECQvL
	 4JjSU+vZeQbeA==
Message-ID: <7aba37598d4850a088d008768f78ae46@kernel.org>
Date: Tue, 01 Dec 2026 10:32:14 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 16/32] drm/probe-helper: add per-connector polling
 enable/disable
In-Reply-To: <20261125-drm-bridge-hotplug-v4-16-822722850492@bootlin.com>
References: <20261125-drm-bridge-hotplug-v4-16-822722850492@bootlin.com>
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

On Wed, 25 Nov 2026 18:50:29 +0100, Luca Ceresoli wrote:
> With the upcoming DRM bridge hotplug support, drm_connectors will be added
> and removed at any time after initial card probing.
>=20
> This means the existing calls to drm_kms_helper_poll_init() at probe time
> will not enable HPD on connectors added later on (and potentially not sta=
rt
>=20
> [ ... ]

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime

