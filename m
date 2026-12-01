Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC8A6606A325
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 10:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wWvYzWaJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPFUwb/0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:Cc
	:References:In-Reply-To:Subject:To:From:Date:Message-ID:Reply-To:MIME-Version
	:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OcvSMej0laeGBPR556Sjry0P4BbB4U/liiFaKBXbPx8=; b=wWvYzWaJdq+/EF
	fumxbtDfmLbsY88uOQp6hJWDodhQjfEbNhP8uzejqIQUeppkbnKKEghPwu87umnIiY1He5hkdc9Cy
	ueL/Okny1eek9KPm+ae+gbGDQOnFhOc1FbzJkZ87+dCwSK5Pe/77mc/b76djLvMkkBlD9uDxAC+hh
	7GSRoWq37VLLw5Cp3Bo2tBu8WSmRilUPBPM24PzSJaFmYUd6byB3XiLO3p4E5ZKr2MVi2JfQBWKtv
	/b/Q2MxZY3gN07EF5t2wdtW5mVCBxOVsLb+f61Hmtt/GZo8PHf2/C9An7uJWqW9d2KKa0Jw0tMdmb
	ae9Nyp9KUvM4qLurMPyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYL97-00000007PKG-2w7n;
	Tue, 01 Dec 2026 10:31:37 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYL97-00000007PJg-0FRL
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 10:31:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C94AB44741;
	Tue,  1 Dec 2026 10:31:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DB991F00935;
	Tue,  1 Dec 2026 10:31:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121096;
	bh=OcvSMej0laeGBPR556Sjry0P4BbB4U/liiFaKBXbPx8=;
	h=Date:From:To:Subject:In-Reply-To:References:Cc;
	b=mPFUwb/0+xkfkB9i0pjy+hv7DvpUd1Kas5CVp9KLh+zwmVZiRosKQfbeOQrIWeUG+
	 pXVjyJaR1X7xFnECge3fNxcY70gxvGaR9VgZqhJk9UmXv3K2jty7aoE2Z+Wz3Uotym
	 W8RTZ3Xm5uN/EpZ5qBlwo1+N60Ws12J/90KH6l2BXIU409Xua/40aP+rTa9bRLVrMC
	 QWOr3B/sYuLzGH25M/DkmxsOIk1z+dypsP2ANLaO0WNtSw3yiLmz/eH6SVikjhI7rM
	 YiHTHRnmfVX8FXqyEz4cvWNoGzReujTwg+c/IxBGsz5XOwxrXm71ca05aivapTBg92
	 DgNumJPdPSWEw==
Message-ID: <41b142a15402d3a4a46039ea99db27e0@kernel.org>
Date: Tue, 01 Dec 2026 10:31:34 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 13/32] drm/bridge: initialize chain_node list head on
 detach and attach errors
In-Reply-To: <20261125-drm-bridge-hotplug-v4-13-822722850492@bootlin.com>
References: <20261125-drm-bridge-hotplug-v4-13-822722850492@bootlin.com>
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

On Wed, 25 Nov 2026 18:50:26 +0100, Luca Ceresoli wrote:
> When a bridge is detached it is removed from the encoder bridge_chain lis=
t,
> but the bridge::chain_node list head is not cleared. This is going to be
> problematic with the upcoming hotplug bridge support because if a bridge =
is
> detached from the encoder chain but not yet removed, when later detaching
> it the encoder code may think it is still attached, thus trying to detach
>=20
> [ ... ]

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime

