Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1144F606A325
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 10:21:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FWSH45Fa;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5W9puDT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:Cc
	:References:In-Reply-To:Subject:To:From:Date:Message-ID:Reply-To:MIME-Version
	:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PIqeubeGN/hJMt1qRh6lrpdqWbjt1/LOhc6jZYilGrA=; b=FWSH45FaGas1fq
	WpWXji0i7gKbHXsv+PPkBn+oplzQCQx6O1T1VWQuTW5t/RJrzeY/DW9zCq9R1RFnDVmzHe/A2HIRg
	b+v21ia2feGQKCo/tif9nO2uEiPap/3k03F1VsK2KgcUOqB6mG2OeQsM0LyCBqRnaf1xMuF17UDtK
	Q7JQoRCbK5rJ0dfhq/la0ymWUt7RXQUIzMshksDn2fb1mgm6GPb+YITGhNj4JdURFEu6jDXpRwE+v
	U+X+yNv78uRVoViL5Yc0nmXGmJ45T7JTEme5qf0PKWkZX6PAqTZFfP0Iedqg8H7qwBWCGkIhxi3Ej
	9GGNfuFbKrQGNhu2VChg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKyk-00000007LVv-2GiJ;
	Tue, 01 Dec 2026 10:20:54 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKyi-00000007LVn-2vSn
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 10:20:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 149356241E;
	Tue,  1 Dec 2026 10:20:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 221E11F00A02;
	Tue,  1 Dec 2026 10:20:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796120451;
	bh=PIqeubeGN/hJMt1qRh6lrpdqWbjt1/LOhc6jZYilGrA=;
	h=Date:From:To:Subject:In-Reply-To:References:Cc;
	b=S5W9puDTkPtYXhCxZIbjsL6AMnLQsuN/ghcmxkoynHsxDrehtG6zE+FkDakzVWbxc
	 EWZP0n89kCWYMq1fjuimh+P2Zm/WfJKkWYQDPif3+IOQELqkQGL0M3X079/gk0EjQI
	 sbAZn+52ZSL2tLDbAIaDMaN4YONG48EGE1qI2NiBHjEzCUPBcsfWHwD1kqSpcAXPqW
	 EBQf5Q0jvjQhNxBAG46ziBsO1q530bPnaDQFxhuUoXW/20Ex8QTyRrNZqS5rFdi1Ju
	 KctO9l7RZZTyXL3qK+SVToRbfbjlMrmbhTjLAY7c5SdCq6SKTOkUzaesYaxEMh/tmv
	 3QUcyr79iGCMg==
Message-ID: <71133dbd8b8d3275d7c532c603ee2183@kernel.org>
Date: Tue, 01 Dec 2026 10:20:48 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 01/32] drm/display: hdmi-cec-helper: use drmm_ prefix
 for drmm action
In-Reply-To: <20261125-drm-bridge-hotplug-v4-1-822722850492@bootlin.com>
References: <20261125-drm-bridge-hotplug-v4-1-822722850492@bootlin.com>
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

On Wed, 25 Nov 2026 18:50:14 +0100, Luca Ceresoli wrote:
> For bridge hotplug drmm allocations are not suitable because a connector
> may have to be added and removed multiple times in the lifetime of a card.
>=20
> In preparation to support hotpluggable HDMI bridges (and the
> drm_bridge_connector) we need a non-drmm variant of the CEC adapter
>=20
> [ ... ]

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime

