Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7171D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 11:18:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R+enYnd/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SagPiM7D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:Cc
	:References:In-Reply-To:Subject:To:From:Date:Message-ID:Reply-To:MIME-Version
	:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2S2G+eFuByHsgzTiaV8A1rr7FLy7bHaj6wNsMsokav4=; b=R+enYnd/efdsyY
	0B4MVezZhERRokUoH0vhfJ+H+Xeq+1ZAkDSwZcujS9wmP5RsyqVZGKnMsJIFoTY+LerSIq+Z8agcP
	I7birGPPDxMLO8UbOGLUOJczleAc7NOm79zOtc/sgI6o3QyJIJSgAC/T1iApAkIYtUed7kvXx/Mrt
	8XfPNO91lFIYhTyU2GJ4LDbJAHNM0qY1r68o5QDEoaTlcCljrv0L/cmWEpMnwgnkJgr8VksUibQgb
	jhQeBA/Sjx1IpeJbagvyVhYOTNedcE2zksdzHvrhk8JZPs8YT5IcCKuqcXIBs/GKWKnas59NpIrLm
	hqGEhFESjYPq7wLhD59Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKzk-00000007LjW-2Dbz;
	Tue, 01 Dec 2026 10:21:56 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKzg-00000007Lgc-0qtH
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 10:21:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EC222452CE;
	Tue,  1 Dec 2026 10:21:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A4B41F00897;
	Tue,  1 Dec 2026 10:21:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796120511;
	bh=2S2G+eFuByHsgzTiaV8A1rr7FLy7bHaj6wNsMsokav4=;
	h=Date:From:To:Subject:In-Reply-To:References:Cc;
	b=SagPiM7DIuVd5On1MvLYo8MA0uaLNGyzMdgYWUbIWcQny4WQVppmlV/XFj9pgKR/t
	 udKBJAcRwAnoIH/rWpbnIqW8sgWwS/IrYXUWxjz3QXG2cUauBCQ6yZxGbTIBUiCtOp
	 1Gll4K8mvoBgiP3VZ1aMHqdQF7SGdS8vtHIVoSPs0MincbSA/USImcwr9iFIs2c56a
	 /zjNRt7RSyonmVzMCbIr6cHOtcW3EI0qzZuavVXBAtn3m7h4GBI5u2G3KGhf8qV7ZB
	 JLSTbC+qy+Rnd5DJ9BWmFYv5zuCgmkIkqg0S61C//cOiKtvhpjg6kNSOf/2YVAdUzY
	 4mUhM3avR4JQA==
Message-ID: <72b500074ebaee3637f855d791cd05ec@kernel.org>
Date: Tue, 01 Dec 2026 10:21:49 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 02/32] drm/display: hdmi-cec-helper: add non-drmm API
 variant
In-Reply-To: <20261125-drm-bridge-hotplug-v4-2-822722850492@bootlin.com>
References: <20261125-drm-bridge-hotplug-v4-2-822722850492@bootlin.com>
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

On Wed, 25 Nov 2026 18:50:15 +0100, Luca Ceresoli wrote:
> For bridge hotplug drmm allocations are not suitable because a connector
> may have to be added and removed multiple times in the lifetime of a card.
>=20
> In preparation to support hotpluggable HDMI bridges (and the
> drm_bridge_connector) add a non-drmm variant of the CEC adapter
>=20
> [ ... ]

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime

