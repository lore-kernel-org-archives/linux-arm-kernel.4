Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92143606A335
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 09:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EEP8QxTS;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GEAuu8ns
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=J55Msoq2jw25807LTEFezvwpDkiSzwaVsNO4ksrG5aU=; b=EEP8QxTSqas7y2
	Yk5yuAbN44lw/Lkt3JTiaaSbx0OlG6jUDBMhWdov/fHQs2cuh79kIIwVTYj831MLMZbNJ0uFY6QNA
	dAtWFhrt0GG4s+bFSiRzxWHt/a8hlyE767DNsiEMZ0qTMnDkMeqgVA8Fk2YBaFANYJoOCgoorCz/F
	5Aw1VWTKhEM+k94sx46FyF/q67MPAEIp7jMA5wVa48zkPSWeRTAXHNeY84MrBlXzBb9W9PIDbRbIO
	X8iWuuko/U3dyvwJDW68ZizU7/23ortYwdkiQPEp4TC/6+lchBvYfCyBbCW5HROSz2H7/O73DlU6Z
	9YKT32bWMSlGs/5Lm5WQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipZ1-00000005IRt-2MoU;
	Wed, 30 Dec 2026 09:01:43 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipYw-00000005IPJ-3axu
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 09:01:42 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 9443E4E41B44;
	Wed, 30 Dec 2026 09:01:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 47E3B604C9;
	Wed, 30 Dec 2026 09:01:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B74ED11550051;
	Wed, 30 Dec 2026 10:01:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798621292; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=J55Msoq2jw25807LTEFezvwpDkiSzwaVsNO4ksrG5aU=;
	b=GEAuu8nsmH+yLaqu7j7+paRhTxdAhBOYK83a9r+8GX1yNzwNegpmQlTO70yaAXBclL31LE
	H5bZQ2qUh3QpS83rYHFhJp6yPcypVqYx9o1TCNNAY+oKFI+KujFB1kQgzSCEAOBx5BRNK+
	+KhzH8rGVhRvCfbqJ2ZwjTQXWt585XStD8hZGrjGsKs42bkuwxoZGiGr+ttLWy/D9E6znH
	sMbP/iYa7Ywer2VhhcFlFL4rriSwXP9zn+np5rhHrNxCnf/3HFykUgVkWQPNgdFz9x9/dS
	g6qDWTN+6NzPDnamJRhrslxg+xz34y+Ziro/eKo/Q3AyUkNf3S/q2jFKahOvLQ==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: dri-devel@lists.freedesktop.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, 
 Andrzej Hajda <andrzej.hajda@intel.com>, David Airlie <airlied@gmail.com>, 
 Inki Dae <inki.dae@samsung.com>, Jagan Teki <jagan@amarulasolutions.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, Jonas Karlman <jonas@kwiboo.se>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 linux-kernel@vger.kernel.org, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Maxime Ripard <mripard@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jan Kuliga <jan.kuliga@camlingroup.com>
Cc: Jugunu George <jugunu.george@camlingroup.com>
In-Reply-To: <20261221162728.916533-2-jan.kuliga@camlingroup.com>
References: <20261221162728.916533-2-jan.kuliga@camlingroup.com>
Subject: Re: [PATCH 1/1] drm: bridge: samsung-dsim: Add platform-specific
 data for the imx7d soc
Message-Id: <179862128435.463734.16315461013915590874.b4-ty@b4>
Date: Wed, 30 Dec 2026 10:01:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_010139_049152_2126348E 
X-CRM114-Status: UNSURE (   7.42  )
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 21 Dec 2026 17:27:28 +0100, Jan Kuliga wrote:
> According to the NXP support, the D-PHY bridge residing in the imx7d soc
> is basically the same as the one in the imx8m{m/p} socs. Therefore, its
> driver can be properly reused for imx7d soc just by providing required
> imx7d-specific data and handling several, similar to the imx8mm platform,
> hardware configuration differences in the video source LCDIF IP block.
> 
> 
> [...]

Applied, thanks!

[1/1] drm: bridge: samsung-dsim: Add platform-specific data for the imx7d soc
      commit: f29e86608869f1f784b3572221dfd01fff8a64e8

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



