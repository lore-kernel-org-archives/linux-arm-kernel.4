Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B09606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 18:04:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AORXO9lB;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=g6WkI0Ws
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:From:
	To:Cc:Subject:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bien3ze7dkCqIupimOpTximwyxkJ3aLPwMd83e7RSiA=; b=AORXO9lBm/4hrs
	9LACJdRCb68habrdssn8dsceZRxjy/nrwCRg8nSpCMlTbURfpBOD7zhVx8YtReSfM7YINFaQ/RRcM
	ce+5vI7zIYfYCt6gfEw0oQtcCIGuVcKqiJwXjdmY3QMCFQU3uJnC6zrgYy++yZQ6OttuUzYKFnp38
	+9+LArYiKi9SGOGMH3+F+Wnh97b0Cf3KGhw5YmyJnB/Uojr4CqJbWZZAXjtUiJy2Lw541k1lITrUh
	gQ7e9FujQyIJsgn88PUdGx5b/zA95VLsSKJsXkBmW4dsYVuvuiULo8VATWigEGKlbX/doKBugb51F
	0pT32ZAW8tHmVXixu5yw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWsY-0000000BLiC-2GHo;
	Tue, 15 Dec 2026 18:03:58 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWsV-0000000BLha-24ic
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 18:03:57 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 528331A1A19;
	Tue, 15 Dec 2026 18:03:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1C19D60498;
	Tue, 15 Dec 2026 18:03:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C3771103C1589;
	Tue, 15 Dec 2026 19:03:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797357831; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=bien3ze7dkCqIupimOpTximwyxkJ3aLPwMd83e7RSiA=;
	b=g6WkI0WslRyC2c3ws5xCqyTk63OBtNKqePi+zK3RNDL6HOCo1mC6Rsi4c/9A+K4nbWgKly
	XRxFOaBe8097/LHpe9UpM3qAMIQuuzlBXCkgepj1w4Z0FjtVfdtVPc05T6VDv4EK7uCcxz
	LeV12UnrMqy1vl0/+NWLpPU6sG3En1GwPPiS1Rn+cuTLBDkfzJU/ovfHJn8nXV3aODySK4
	1hyxUhlYtRlWvzIaiRSfiU3azNZ9eZkhBPLkv490Foaz95hNGS1VAW+AdhYO0a1UFtEZrD
	nj5z9wKZMgtBkHeYXQQgdfhS2g028DwvGbDWQfItL5lz4O9zsU56hssfViyJUA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 19:03:38 +0100
Message-Id: <DNLI674LV440.1H70PVO8UOBAO@bootlin.com>
Subject: Re: [PATCH v4 20/32] drm/bridge: add drm_bridge_get_next() and
 supporting func
Cc: "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Thomas
 Zimmermann" <tzimmermann@suse.de>, "David Airlie" <airlied@gmail.com>,
 "Simona Vetter" <simona@ffwll.ch>, "Andrzej Hajda"
 <andrzej.hajda@intel.com>, "Neil Armstrong" <neil.armstrong@linaro.org>,
 "Robert Foss" <rfoss@kernel.org>, "Laurent Pinchart"
 <Laurent.pinchart@ideasonboard.com>, "Jonas Karlman" <jonas@kwiboo.se>,
 "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Inki Dae"
 <inki.dae@samsung.com>, "Jagan Teki" <jagan@amarulasolutions.com>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, "Jessica Zhang"
 <jesszhan0024@gmail.com>, "Douglas Anderson" <dianders@chromium.org>,
 "Marek Vasut" <marex@denx.de>, "Stefan Agner" <stefan@agner.ch>, "Frank Li"
 <Frank.Li@nxp.com>, "Sascha Hauer" <s.hauer@pengutronix.de>, "Pengutronix
 Kernel Team" <kernel@pengutronix.de>, "Fabio Estevam" <festevam@gmail.com>,
 "Javier Martinez Canillas" <javierm@redhat.com>, "Dmitry Baryshkov"
 <dmitry.baryshkov@oss.qualcomm.com>, "Hui Pu" <Hui.Pu@gehealthcare.com>,
 "Ian Ray" <ian.ray@gehealthcare.com>, "Thomas Petazzoni"
 <thomas.petazzoni@bootlin.com>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <imx@lists.linux.dev>,
 <linux-arm-kernel@lists.infradead.org>
To: "Maxime Ripard" <mripard@kernel.org>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
X-Mailer: aerc 0.22.0
References: <20261125-drm-bridge-hotplug-v4-0-822722850492@bootlin.com>
 <20261125-drm-bridge-hotplug-v4-20-822722850492@bootlin.com>
 <aw6jSCngU3hWVUsD@houat>
In-Reply-To: <aw6jSCngU3hWVUsD@houat>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_100356_088234_47861B38 
X-CRM114-Status: UNSURE (   6.17  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 1, 2026 at 11:40 AM CET, Maxime Ripard wrote:

>> +	DRM_BRIDGE_OP_GET_NEXT_BRIDGE =3D BIT(11),
>
> Acked-by: Maxime Ripard <mripard@kernel.org>
>
> Note that it's going to conflict with https://lore.kernel.org/all/2026112=
7-drm-state-readout-v10-23-0259582d45a8@kernel.org/

Ah, I see, your patch is adding a different new op using BIT(11). I'll use
BIT(12) in v2, OK?

Luca

