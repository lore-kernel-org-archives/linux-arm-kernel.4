Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C9B5606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 17:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z4S1fGgO;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MTRmRORi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:Cc
	:Subject:From:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wsxvpPPgxg0F78lTnVNeXfr1XFo/VWeSPIyGftmlEzA=; b=z4S1fGgO9ocv0u
	YScVsO+4i4dSpXRADVi8meW8VhO1ojDKNDej+81LT5FWmgJqo2Jv93gn/e0wo6pTZbiT+QLK9nVz0
	eSsgbCr8D78Sa46vTaCjeDlRVe55mADSJJGI132n+YNY31Bubq02zc7ip2r04MOWM9NUtdlSh4o1O
	dx+Dzbwq0veZWbDPJGBfGOeIKWR/ItFqU2zjzveZG8+RDJeK1QE0ELevA3aeYkGLwXmP6ulF+yblB
	nxpELDDDczXNdg0JstAzTIvCH5jYNzx+dhbO7VcEye8kPAGh6XKtOk2gnp0jojKDbMgCqBgnXRUum
	/0+seSD/Hi55JeJCDy9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWY1-0000000BK0H-2HZa;
	Tue, 15 Dec 2026 17:42:45 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWXy-0000000BJyZ-1Vgu
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 17:42:44 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 26B431A1AC4;
	Tue, 15 Dec 2026 17:42:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E23BD60498;
	Tue, 15 Dec 2026 17:42:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4A5E3103C14C7;
	Tue, 15 Dec 2026 18:42:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797356551; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=wsxvpPPgxg0F78lTnVNeXfr1XFo/VWeSPIyGftmlEzA=;
	b=MTRmRORizcikacphz3yhSzShcHCEOP8Av4S0lMXe9ABrwvfGOpjqQHJ+S3l16ma6ho5E+4
	PlQo5Vw/C94Ysoe3sMhVN0mhiYbR5p8jJVnvvHOJKL7CJ+pMn5CoMhUXiHn/KvWIMjVJnu
	drOmiZFV+t9wNHPWqGBINBOU3iw8fOxSSpMo/18lltmPvNyIHZM3TMzlEdZ1xSQCYdAf6/
	0YwREdE7f2fvs3bgJ0sQAUAGfngj4x2iFKJt9q3YA/WFXtelU3JnRvmdXNdFx2/zV9bEeV
	aUWPqvxy5CuRzKs78l+LPpMYffgz2HrfoMF6xx5gtF09+nmwW65bHefyrs57iw==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 18:42:19 +0100
Message-Id: <DNLHPVJY2A5F.1E5YNZ8Q504KF@bootlin.com>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 16/32] drm/probe-helper: add per-connector polling
 enable/disable
Cc: <dri-devel@lists.freedesktop.org>, <imx@lists.linux.dev>,
 <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
 "Andrzej Hajda" <andrzej.hajda@intel.com>, "David Airlie"
 <airlied@gmail.com>, "Dmitry Baryshkov"
 <dmitry.baryshkov@oss.qualcomm.com>, "Douglas Anderson"
 <dianders@chromium.org>, "Fabio Estevam" <festevam@gmail.com>, "Frank Li"
 <Frank.Li@nxp.com>, "Hui Pu" <Hui.Pu@gehealthcare.com>, "Ian Ray"
 <ian.ray@gehealthcare.com>, "Inki Dae" <inki.dae@samsung.com>, "Jagan Teki"
 <jagan@amarulasolutions.com>, "Javier Martinez Canillas"
 <javierm@redhat.com>, "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Jessica
 Zhang" <jesszhan0024@gmail.com>, "Jonas Karlman" <jonas@kwiboo.se>,
 "Laurent Pinchart" <Laurent.pinchart@ideasonboard.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Marek Szyprowski"
 <m.szyprowski@samsung.com>, "Marek Vasut" <marex@denx.de>, "Neil Armstrong"
 <neil.armstrong@linaro.org>, "Pengutronix Kernel Team"
 <kernel@pengutronix.de>, "Robert Foss" <rfoss@kernel.org>, "Sascha Hauer"
 <s.hauer@pengutronix.de>, "Simona Vetter" <simona@ffwll.ch>, "Stefan Agner"
 <stefan@agner.ch>, "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>,
 "Thomas Zimmermann" <tzimmermann@suse.de>
To: "Maxime Ripard" <mripard@kernel.org>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>
X-Mailer: aerc 0.22.0
References: <20261125-drm-bridge-hotplug-v4-16-822722850492@bootlin.com>
 <7aba37598d4850a088d008768f78ae46@kernel.org>
In-Reply-To: <7aba37598d4850a088d008768f78ae46@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_094242_535698_65F6BA20 
X-CRM114-Status: UNSURE (   9.11  )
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

Hi Maxime,

On Tue Dec 1, 2026 at 11:32 AM CET, Maxime Ripard wrote:
> On Wed, 25 Nov 2026 18:50:29 +0100, Luca Ceresoli wrote:
>> With the upcoming DRM bridge hotplug support, drm_connectors will be add=
ed
>> and removed at any time after initial card probing.
>>
>> This means the existing calls to drm_kms_helper_poll_init() at probe tim=
e
>> will not enable HPD on connectors added later on (and potentially not st=
art
>>
>> [ ... ]
>
> Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks! Sadly I'll have to drop your A-by in v5: fixing the nasty issues
reported by sashiko required a relevant rework of this patch, adding flags
and reworking existing functions to avoid enable/disable_hpd imbalance and
potential spurious polls on disabled connectors.

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

