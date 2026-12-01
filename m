Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB857606A336
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 10:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j/ZwLwIH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L2mZUOdt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:Cc
	:References:In-Reply-To:Subject:To:From:Date:Message-ID:Reply-To:MIME-Version
	:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1pSjYuln1m2mkMJ+qgcV2iu9xInONXdMhXkbifzqy8c=; b=j/ZwLwIHYB2JMv
	gbcifwjA9dCjoijDsqtq21GHaY2ShtHZgnzcCNcOGpy3PmyeM/yPwKOKnpWAhp8b/14Zoj1EUlqTT
	3aMLEn4CPWY+x2tq04LTTr8XHsV8LcWlUgrOfsa3jlXHMLVYJyLHPfaFXfTZfk4oLJqmxkJ420UY/
	ARCURj+2hNk1coo5K5vh/KtFTdHQ1Q/gWlsBtJOn80F71pYIDJea9X6pMx9ehAGw9HpIGnswLUmxg
	2W06CeeQfiZ+7XQSUiwEjoDeCZVcdMAIVmK3+cxOnnHBaJ25DEWEndcuGBE5w1HtzKdtwNbYzqCBa
	DhwiC21wrnHSkPI71Rog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLDt-00000007QKo-0DlQ;
	Tue, 01 Dec 2026 10:36:33 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLDo-00000007QJo-3QId
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 10:36:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E86B661D9D;
	Tue,  1 Dec 2026 10:36:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23D451F000C1;
	Tue,  1 Dec 2026 10:36:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121387;
	bh=1pSjYuln1m2mkMJ+qgcV2iu9xInONXdMhXkbifzqy8c=;
	h=Date:From:To:Subject:In-Reply-To:References:Cc;
	b=L2mZUOdttVRMjd9q+iqdxzIcur38EF8PqNmN35foRIdeKUPmnza+UppXW8nXLViBg
	 OW7GUGQJNPpTdhBmEHqpxMMZPH1UE3qZcWjBNAwDVavD876qznGEMyutaoqbvOkFIL
	 JFEvOUsEDPPrCFjuSgkDKf81f/2OVLk4tKv+XY5+vGo5FkYmxR7bvg39MFyW2Natck
	 DhO5wNzx3Vxg6BPCDvuDWtD9eNAyt1/P0FnugzuGnmy/x24ogeA0l+/XpjwDvU2Ff5
	 J77ukDlLP7c1LY7X5KaPd83a6uLo7vtm4bjbxL8O9zo6Xme40qn4uAktj631BHpDD2
	 /wPflsq4djFMg==
Message-ID: <343d26981df9cfb3ef4926acf389c70e@kernel.org>
Date: Tue, 01 Dec 2026 10:36:24 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 21/32] drm/panel: implement .get_next_bridge
In-Reply-To: <20261125-drm-bridge-hotplug-v4-21-822722850492@bootlin.com>
References: <20261125-drm-bridge-hotplug-v4-21-822722850492@bootlin.com>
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

On Wed, 25 Nov 2026 18:50:34 +0100, Luca Ceresoli wrote:
> This bridge never has a next bridge. Add get_next_callback func to expose
> this.
>=20
> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime

