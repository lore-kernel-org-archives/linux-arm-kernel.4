Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A131606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 17:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZPdEa8Oy;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=U65oveBZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uF8VPh6TlKKjGAVJhEZmrKntnftvmS6puj+3BWGDQ4o=; b=ZPdEa8OyQeZ7ul
	SXtojQ+22W/OUHL8bDA/PhLewK6NExTbsvRLCxgik4MqKRvRk+sOFHLOVW16AFS5cv64jVpy4IKN1
	geCEuPaD51nEimUCBsZrNDqSMOziShUHZZvhIBwUAqWzHMdTA4zrrhrNK8AYw6cWGd45vaSoOVDud
	/6VQcsaNte0U8t0jkSZsQq3fKv1bc37Mwp6iGqqR04fdQM0GNk8uqU/XsPibNIQeuBDUFRnRW3y20
	EyOAwqz68SyEUjhziMso9zN6dOqmavebe+eov388sO+BR6QwQtmKJj9Q5rd7fKaqigfYQi//OJ9oU
	mMUpwtIlQKVhKGEMCR9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3TM-0000000BBTW-0Wge;
	Tue, 22 Dec 2026 17:16:24 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3TG-0000000BBPc-3WAU
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 17:16:20 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 8E402C072B7;
	Tue, 22 Dec 2026 17:16:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 38045602E5;
	Tue, 22 Dec 2026 17:16:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 747D5103C18BB;
	Tue, 22 Dec 2026 18:16:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797959775; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=uF8VPh6TlKKjGAVJhEZmrKntnftvmS6puj+3BWGDQ4o=;
	b=U65oveBZ1oUPwj4bOHW+qljReaiTZVJq3rRXtkbBBUrt8Zl2YGemHB09XmpkoVFbYIh+qM
	filATwqPvlc8CVj1lQuWMHaJTypg8ruahZEZyB3f1qxym8cmEe/BcHNzft+EKZlWGZCi+5
	W3hCFucw1ncLrfU54k3nbjC/ZamddYoDul7gqLZLOA6NZxkZemEJsldvY0aV0aKfj+HaP6
	oX49diRj7+boWrgjvTxMmIcU1u/DNJRLAJlDAcurta25Su7XUem8r6IqzLoNtt6aw0bpcI
	dCO+J1CBuumphP4in0syFG//LJ52RqZFFY3wlrNHcmuic/sduWhClCBoLekVLQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 3/3] drm/bridge: inno-hdmi: Don't give the DDC adapter
 an OF node
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Andy Yan <andyshrk@163.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Yakir Yang <kuankuan.y@gmail.com>, Dmitry Baryshkov <lumag@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Maud Spierings <maud_spierings@murena.io>, 
 Byron Stanoszek <gandalf@winds.org>, Dominique Belhachemi <db@domibel.de>, 
 Owen O'Hehir <oo.hehir@gmail.com>
In-Reply-To: <20261127-inno-hdmi-ddc-of-node-v1-3-465622e1b7ad@samsung.com>
References: <20261127-inno-hdmi-ddc-of-node-v1-0-465622e1b7ad@samsung.com>
 <CGME20261127161908eucas1p2fae4a07f1d72df6f675b1e4015727f13@eucas1p2.samsung.com>
 <20261127-inno-hdmi-ddc-of-node-v1-3-465622e1b7ad@samsung.com>
Date: Tue, 22 Dec 2026 18:15:35 +0100
Message-Id: <179795973570.362218.8589516864963480715.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_091619_031339_E41822C3 
X-CRM114-Status: UNSURE (   9.30  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 17:19:01 +0100, Michal Wilczynski <m.wilczynski@samsung.com> wrote:
> inno_hdmi_i2c_adapter() sets the DDC adapter's of_node to the HDMI
> controller's node. When the adapter is registered, the I2C core then
> tries to create an I2C client for every child of that node. On RK3036,
> RK3128 and the JH7110 the only child is the OF graph 'ports' node, which
> is not an I2C device, so each boot logs, here on the JH7110:
> 
>   i2c i2c-7: of_i2c: modalias failure on .../controller/ports
>   i2c i2c-7: Failed to create I2C device for .../controller/ports
> 
> [...]

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


