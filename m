Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27BA4606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 08:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=se2n40IM;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=nWQZ0IqD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=k2jPahfx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xHS55SAR2hGVkdXjFAmdUswxkQCCdmKS1bGNeDj8byQ=; b=se2n40IMH5DF7tqJmL6vMuGWg6
	8aAet89EOf/3ZvR03vLBL2nfz33xYyfGyCXF0LMp/Ee/PFYFnedtkIlfDGGWWUhnf3DAdN6uo8LeY
	NuWwtsrAkxwbG/O8KAyOKRkGfYY4IjGueusyOpaIzmSreUpKjqoGV649W3PRSPv3Ec7U0liCd2GBk
	6/bhNrPuvtcitNWMRzMQst6CAFhqWxyYUkeORKKIxo2jpsnlYQXa1vCAyp0aX55e6yITaolHHR2Tp
	HQ1szB/PAHmbGVq2C5/MAMXrHFOUWpa3EUQHbR0kNEl1v3xg/T9b69Tu6VeqKtmmv0M2+Wh6pQcza
	Uu3i2sqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCgG-0000000BAUd-1Aff;
	Wed, 09 Dec 2026 08:05:40 +0000
Received: from galois.linutronix.de ([193.142.43.55])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCeU-0000000BACO-1Yfa
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 08:04:26 +0000
Date: Wed, 9 Dec 2026 09:03:43 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796803425;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xHS55SAR2hGVkdXjFAmdUswxkQCCdmKS1bGNeDj8byQ=;
	b=nWQZ0IqDXuxyv4Uau/nE4TNM8URqyl0RSljiIGkY0hAQZ8qJtjXVtirfT+e3DzpFAgbMxE
	nyFZaXzhh4+ZEPecQqIhvmtUBmAXXeeHPodKV3w0jNRnBHa0pIC6EkthdSuwV+9Ok/2c43
	zE8Egih1SSddgBkLrc17XXZPcvViVmvixUZcViL6umKuhyOrKvNsOxVmMhica3w+q9TkwT
	fVRiPwSYiZ6MrE7ynNVfVyWNw+1l+yrwkg+uaZUEvW9ibJu2YCd50FTrJOKEFCfh/tcZhz
	g9rBMAKZ+fdJ4EOniQr7KLY3uzSCD5l1/YobnB/1zwejpIIbBuhQAs0nyHPXaw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796803425;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xHS55SAR2hGVkdXjFAmdUswxkQCCdmKS1bGNeDj8byQ=;
	b=k2jPahfxnml3feWrbKliz8/4ma1kf4tfvanZTvrhIxbpKLlr5V+bEZnzJJByTC/aPTdJR8
	7uvCS66wMtRnx1Bg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Liu Ying <victor.liu@nxp.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	dri-devel@lists.freedesktop.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH] drm/imx/dc: use raw spinlock for interrupt regmap
Message-ID: <20261209080343.7BM-0n1P@linutronix.de>
References: <20261209025046.221514-1-shanshanzhang711@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261209025046.221514-1-shanshanzhang711@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_000350_567326_721146EC 
X-CRM114-Status: UNSURE (   7.09  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-09 10:50:46 [+0800], ShanShanZhang wrote:
> dc_ic_irq_handler() is installed as a chained interrupt handler with
> irq_set_chained_handler_and_data(). Chained handlers run in hardirq
> context. It reads interrupt status and enable registers through a
> fast_io regmap.
> 
> Regmap implements fast_io with spinlock_t by default. On PREEMPT_RT,
> spinlock_t is sleeping, so regmap_read() can sleep in this atomic
> context.
> 
> Set .use_raw_spinlock so regmap uses a raw spinlock. The protected
> accesses are MMIO register reads and are atomic-safe. Behavior is
> unchanged without PREEMPT_RT.
> 
> Fixes: 37571feb6c08 ("drm/imx: Add i.MX8qxp Display Controller interrupt controller")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Sebastian

