Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70488606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 10:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NBoVuCul;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5tWDsbt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:Cc
	:References:In-Reply-To:Subject:To:From:Date:Message-ID:Reply-To:MIME-Version
	:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0uu9cbH0nmH+hxltPIWr8SnMtnfsHDuCD+OnWB40IPQ=; b=NBoVuCulqZ85t2
	GrYO2VKKPlvSyYQT9zP/HHVRYYfFYdD7kcFOB4WwUM1fFQdMb3x1Cye0wtFREhmp7tvtEPK/1mwGP
	/sGPTJUzZFLqP+GBMIsj4qQXnUSEz54y0NfiEbHnQlzWhCuxh9nXN0XGH8wSMJGs3eZQuiV1mMZE0
	ulXa/SazMt804O//XRbPsE9W4DIg6b5WflQg4WiuT/GAVtcHNIIHS/DCfZzURSBJ9Q29UfynlCutQ
	AoC1FYRg+cyKxR+yw8j8YV5Nq2u/NZFnCRBpl46Xri+E0QpeWuk/w9aTu67CL1pqsQU6qd3cvkxEb
	NnqrS+tfYk0Bm6+vt2bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLIR-00000007R6K-1Oc7;
	Tue, 01 Dec 2026 10:41:16 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLIQ-00000007R66-0gTE
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 10:41:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 84E3460CB1;
	Tue,  1 Dec 2026 10:41:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACE101F000C1;
	Tue,  1 Dec 2026 10:41:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121673;
	bh=0uu9cbH0nmH+hxltPIWr8SnMtnfsHDuCD+OnWB40IPQ=;
	h=Date:From:To:Subject:In-Reply-To:References:Cc;
	b=P5tWDsbtqX+HX5W8LnicObMiFdetlCgBHLIANRBJULgaoCE494BuVI9tDSFg8LcrB
	 6dEOOoM9Nj6Kr1ogZ8yONPGf5+JwTMtGKs7o2DL79ZCvkLC8tU2cmCSz+0nL3QG2lH
	 xs1bHqJTf6m3wyqk3cAv2QRJ9ko2GJ21Okzbte5sTBxqnRC/qN8nzb5Pukqqojk2Mp
	 y55HXdPb5OGiveeXtiEkaMtQpxnmiWJODYb/CvKrRuGLtHyIfmOXz1CLJLLKo1TNlr
	 J7BvDf60GbXTICDoAhKfvZVxqoI5DJP4ZHqjRQTFigtRx25S3TqrbaFhFCrGwpq5UH
	 U5fuBSDiS2t/w==
Message-ID: <e0354267d60dc8b557593945300f8f3f@kernel.org>
Date: Tue, 01 Dec 2026 10:41:10 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 22/32] drm/bridge: display-connector: implement
 .get_next_bridge
In-Reply-To: <20261125-drm-bridge-hotplug-v4-22-822722850492@bootlin.com>
References: <20261125-drm-bridge-hotplug-v4-22-822722850492@bootlin.com>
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

On Wed, 25 Nov 2026 18:50:35 +0100, Luca Ceresoli wrote:
> This bridge never has a next bridge. Add get_next_callback func to expose
> this.
>=20
> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime

