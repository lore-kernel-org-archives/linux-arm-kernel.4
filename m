Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 254A1606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 10:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OXgz3UDU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRXL6Yin
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:Cc
	:References:In-Reply-To:Subject:To:From:Date:Message-ID:Reply-To:MIME-Version
	:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NYB0CLOvYjO5CT+auoR2tCwiZ4gi1xjqfwhNYCEmsKE=; b=OXgz3UDUXJm4y2
	uZBJn5hOsT66FUBp63N6CVCLWGE/dt8ovfO+LnL08zRehaO3uDuPXd7ylDiC5aA/y0vqORqKnSJ1L
	UQqL3rcTsoKs6R1qQocyo4ClqFRfl4D3jjtH8MFq/cZ6xbLN0NgFF9j9+mTGyeouat/h94Y29iQkE
	EeUWj9UXCGPxIYqjaHmBk5N4ys6vU6+lb6CEZn+kScQ8/hrVR42bXM/YatgQAHv4HLK6tXd37Xg2Q
	AubJR/UL1F5fULwg6keacUCvf0FkLqefW82QQURlkqEiFTBQOsLkWSya2mfJrGsz+BZuRgnFBjRmA
	aHEc7dtOtEQNjIYN57DQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYL8v-00000007PEZ-2Mcm;
	Tue, 01 Dec 2026 10:31:25 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYL8r-00000007PCU-3o7X
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 10:31:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5789E62450;
	Tue,  1 Dec 2026 10:31:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 374C61F0089F;
	Tue,  1 Dec 2026 10:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121080;
	bh=NYB0CLOvYjO5CT+auoR2tCwiZ4gi1xjqfwhNYCEmsKE=;
	h=Date:From:To:Subject:In-Reply-To:References:Cc;
	b=YRXL6YinDYaCN87O7qNYein8dLT5v2Pq/DjO0vjWyNQfgQK0GGY0ZfQd2Cxt2giqj
	 ydFbqZ/cl+oLoGkoBGJc91VZRkgs2ecWO9aUX4QG8Plm1BZXYnXU3kmjV4LOVm3W15
	 //dqiyICr7q9oeiWPqR+IgABaZALLUjqKnI/GJSXxJe8PdN22PI/aXnM8WgGZisF2e
	 2OJGB8rGYFG7jb+V5LmyX3YkB6zWDVhWN6tzIakXYs2pHMnwtdRmv1+8oyWybxVTRX
	 f09d8vxItZfyW5UuMaOfenvSAlb9HiT+mmX022uolpEwUvF5e0AKYg3ztDVjlQlToW
	 LbFzU/um3tzHg==
Message-ID: <02dc42a03e97244ed932869f25f6c686@kernel.org>
Date: Tue, 01 Dec 2026 10:31:18 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 12/32] drm/bridge: initialize chain_node list head on
 allocation
In-Reply-To: <20261125-drm-bridge-hotplug-v4-12-822722850492@bootlin.com>
References: <20261125-drm-bridge-hotplug-v4-12-822722850492@bootlin.com>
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

On Wed, 25 Nov 2026 18:50:25 +0100, Luca Ceresoli wrote:
> In preparation to add a check to detect whether a bridge is not yet
> attached, ensure the chain_node list_head is always empty [as in
> list_empty()] since it is allocated, until it is attached.
> 
> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
> 
> [ ... ]

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime

