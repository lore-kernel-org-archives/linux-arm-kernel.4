Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF407606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 10:31:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hINFknUt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3hH08He
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:Cc
	:References:In-Reply-To:Subject:To:From:Date:Message-ID:Reply-To:MIME-Version
	:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nwmrYboxbQJAPkSsIj665EAWyxbbyws+f6b70aZoEt8=; b=hINFknUtLAlnoN
	uk0Mm/6upaETXMVq2W20JUHQKsN+Xh5C/4d0iM1LwFbr4OVWugHO3mvth/AS009fvmMYJjW0xsixQ
	IYgsHZ0P1bc0kcIDCevHH2bmi+N3a4HJb7NnVW3yZqpnW+hMaLBXf5AHNL8ycfW8UHPLVHBVqCrv+
	FvgTNmGUDSxKeL2DzzNImoyGQNj/PNN6rN+JW6GoRt32h2wYYYIL6Fmvecu0kZdYbG+hmq1XkV4Sq
	qQajJk58Hpov5m6IT8IBNrOzwVM+NuzZtIMXO/2u+B69NzLT+O413fTHD46tdsXZRZOSjcxvKsqNf
	Gs+Cs8TYq5VCiCaUe7XQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYL8W-00000007Osk-1s5n;
	Tue, 01 Dec 2026 10:31:00 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYL8S-00000007Or2-1XLw
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 10:30:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0CCCA4307B;
	Tue,  1 Dec 2026 10:30:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 394EC1F00926;
	Tue,  1 Dec 2026 10:30:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121055;
	bh=nwmrYboxbQJAPkSsIj665EAWyxbbyws+f6b70aZoEt8=;
	h=Date:From:To:Subject:In-Reply-To:References:Cc;
	b=K3hH08He/3tNivgURg2zJUfRKCc+0RGt03J8yhvr9qxQhHuMBgzp4YVyeinNAR3il
	 bAkCv2Cf3j7cOKIoP54+YF/5VXbkkL/eZH1H18ifjXLD5o62TegS8BMcuGe5QN7vOt
	 SkmE0+8671LuJqCtl2CLYB3O/E8J2ut7/eEiwg3e1349ijMQ6PS0inemFVEK1Sns46
	 xUmpQo1gMeJL9qU6l32g61rqD2Q8hrPqrILbJC8Zl8tSMAvlxlQ3Vmd7lieQsgB8jV
	 eJIlgVb0GJXpRNXzieoHzJljRBXtuGleXWnBhEmdo/eFKbqXYjX+F+sLUx/wTtqyxv
	 gUYgnkKT7G0gg==
Message-ID: <eb7042de2ef20f14fb60e2986281e7ae@kernel.org>
Date: Tue, 01 Dec 2026 10:30:53 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 11/32] drm/bridge: constify
 of_drm_find_and_get_bridge() device_node parameter
In-Reply-To: <20261125-drm-bridge-hotplug-v4-11-822722850492@bootlin.com>
References: <20261125-drm-bridge-hotplug-v4-11-822722850492@bootlin.com>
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

On Wed, 25 Nov 2026 18:50:24 +0100, Luca Ceresoli wrote:
> The @np argument does not need to be modified. Similarly to what
> of_drm_get_bridge_by_endpoint() already does, make it const. This allows
> passing a const pointer.
> 
> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
> 
> [ ... ]

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime

