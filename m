Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74BF4606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 09:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2TOIQP7Y;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=G7iVYdo+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zX6WbciQ260amNLVVFOCqxNUzhuCaRIZ3SNw1FPivnE=; b=2TOIQP7YZw0mEl
	Nw8v0n/DS/r1dU7MUFo6IyV2rqqvJUnJYontwR2IgRe772XoaPgk4cAGP2EEHIVVFrgIK3qLUUpzO
	EOOolVWrHv27nqc+L8G9UBfAU0YGBGdxjLAMj6XuK6YgNvufxnocXotc76dhg96FWTTVvMAFx853V
	evsQ0xL4/P9hqeJ2Vo+FVBDsxI2g03NjtRSIEKgKd2Kr8Qc2PnQuu/nlbVkOQYvSu+dy2+99VGctq
	b6zszDfCllyymEmkJvvht+ICS1kzq1gbOOx2p/tNJiDnM3be4Q8IGTzn13fbjbOUmmNYHiAyPKjlP
	FwpiAgN5IWbejhwNk/tg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPG2-0000000A59U-0cMz;
	Tue, 15 Dec 2026 09:55:42 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPFy-0000000A58n-2akz
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 09:55:40 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id ED1F94E419C6;
	Tue, 15 Dec 2026 09:55:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BE3A160080;
	Tue, 15 Dec 2026 09:55:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2C9FE103C1C3A;
	Tue, 15 Dec 2026 10:55:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797328533; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=zX6WbciQ260amNLVVFOCqxNUzhuCaRIZ3SNw1FPivnE=;
	b=G7iVYdo+cpN8oKhFfXvtD5tA13g4TjA0pC41tzbQaiG+Kz7Kn4RuiIVjFOMIfc24F+/Wog
	nn2nMQTxboE5G70S4E9HY8y68uZi2P/ZEJjDnjMRw//ikBtn1EKuYv3rLNFYK8DJDEp+a2
	FXLrV/nQwIM+y0A8c0HJvmGJ4mGkbABE7WEYCAf0zglOwoeVdvB0FRumyNJBs660wmOu4D
	qVL+3WO5fxhdYdyxcL6IUgg0cCwElxHJ2ZfMY08mKfMnhznkhf9045iq6TRNjR0yNh2NVQ
	6xOa64JB2Q9UCzmAsNeA3I8aOP7WZRHxi0atlWbhBrG1onf+o8qSnNdkA3d1RQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [RFC PATCH v3 2/6] drm/mxsfb: Use the bridge connector
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Maxime Ripard <mripard@kernel.org>, linux-amarula@amarulasolutions.com, 
 michael@amarulasolutions.com, 
 =?utf-8?q?M=C3=A0xim_Pedraza_Padilla?= <maximpedraza@gmail.com>, 
 simon.holesch@bshg.com, David Airlie <airlied@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Marek Vasut <marex@denx.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Sascha Hauer <s.hauer@pengutronix.de>, Simona Vetter <simona@ffwll.ch>, 
 Stefan Agner <stefan@agner.ch>, Thomas Zimmermann <tzimmermann@suse.de>, 
 dri-devel@lists.freedesktop.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261211143522.1625424-3-dario.binacchi@amarulasolutions.com>
References: <20261211143522.1625424-1-dario.binacchi@amarulasolutions.com>
 <20261211143522.1625424-3-dario.binacchi@amarulasolutions.com>
Date: Tue, 15 Dec 2026 10:55:25 +0100
Message-Id: <179732852525.298758.15646485013440395581.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_015538_800400_A1624573 
X-CRM114-Status: GOOD (  11.36  )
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dario,

On 2026-12-11 15:35 +0100, Dario Binacchi wrote:
> The state readout of a connector is implemented by the bridge
> connector helper.

Even if you didn't need SRO, this patch would definitely be worthwhile! :)

> Use it, as the LCDIF driver already does, in place
> of the connector each bridge creates on its own.
>
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
>
> ---
> The bridges used with this driver have not been checked one by one
> for DRM_BRIDGE_ATTACH_NO_CONNECTOR support.

Thanks for clarifying that. I'll be glad to add by R-by when that is done.

Thanks for converting yet another driver to the drm_bridge_connector!

Luca


