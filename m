Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4738F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 10:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zTmOon04;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9U8jja0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:Cc
	:References:In-Reply-To:Subject:To:From:Date:Message-ID:Reply-To:MIME-Version
	:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=txPs4jkcYOWtGvJFLmAScozHHTtE8xuM2UqmYCNI/l0=; b=zTmOon04yZM0cG
	7aB04NzBJvBu6R8Hedwoew+zvPmlrYIkQFz8CVZgu2mMTmIN8PgWiwyi8gMT/BuJqf4IaOwtPwN+X
	rr6yscFPK+sCSNEOx9gW+ehvW+NsuxBgIiZ0JL01EpMUIGUx3gB3HL8ts0er8qy3mH3s1ro5VYP09
	hBrpf85GiwZHQHt1x0Ci/mmXvn2ma+kY8QYgu6TIB44yMStf1Zbulz3bsSc+5fhRSU6iofSJb1bsq
	iZoIR9f1GKuxiFTPaOqjlBvHpXstFuuEJ9B6Wbh0m4XqpiHzjXl594plzQk8fEwYt69Qct84u5WAe
	Th6m+6UWKjTg+DNRjm6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYL1o-00000007MH6-2pKF;
	Tue, 01 Dec 2026 10:24:05 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYL1m-00000007MGu-17QK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 10:24:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 50387609FE;
	Tue,  1 Dec 2026 10:24:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C3C61F00893;
	Tue,  1 Dec 2026 10:24:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796120641;
	bh=txPs4jkcYOWtGvJFLmAScozHHTtE8xuM2UqmYCNI/l0=;
	h=Date:From:To:Subject:In-Reply-To:References:Cc;
	b=l9U8jja0ymKxpDuisIhzwUATE/P78HbqjjLMivOyl+wBYg93M206aR1PH8nyRskVN
	 a+91tq7KK3nrIV3X173Di+Ekl+CD9igHuZYcnXdtsKT6s94Rg1ytsDTlj5iLWqThqX
	 rs1+IdL7JYZ2nsLEHdRy483NfDmjeyERX1LjcbfvYsAmOZs1VJNpSxk5Fq6cZfmEIU
	 EI8wmi0rPj12Ng3y1ANpF60s/FLJ8ZG9fePTIPVYrtVtAWkPF9ToLCUqvsxQjhevIR
	 tKUouMncdrZVUbUh2Agna6rV5zwV8LgEPb1cNEFQNAKymjN+VjkFrKSQNmJGna6j96
	 5Rj5Lcd32SzGw==
Message-ID: <5b6e8e55b61644fef9a9fe972b06415e@kernel.org>
Date: Tue, 01 Dec 2026 10:23:58 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 14/32] drm/bridge: ti-sn65dsi86: protect device
 resources on unplug
In-Reply-To: <20261125-drm-bridge-hotplug-v4-14-822722850492@bootlin.com>
References: <20261125-drm-bridge-hotplug-v4-14-822722850492@bootlin.com>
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

On Wed, 25 Nov 2026 18:50:27 +0100, Luca Ceresoli wrote:
> To support hot-unplug of this bridge we need to protect access to device
> resources in case device removal happens concurrently to other code.
>=20
> Some care is needed for the case when drm_bridge_unplug() happens before
> ti_sn_bridge_atomic_post_disable(), so the latter cannot release supplier
>=20
> [ ... ]

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime

