Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2052606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:30:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rgSZVbtW;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=CK6/C7Lg;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Pul+z9Yg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z/9fJUsF13lN4dYVHBPEha2o6YyA9PJSr3g3SaWI5+g=; b=rgSZVbtWbTdUJ11UQhdh1+5lEF
	RgQOvNBMxdNcmCoPq1rH2GlZqipoCyw3JFvaumCjP9MI0KCIdAqjjQ8Bidx1fHcy42fEO0yVlHmDT
	o4lDqi+tH9Pfovcwx1iXkiTMn0IR/19Cp/if8vFjpWM0h8kFZQ88k+OQ6t+KDhxJeznOUtzxTYKmR
	FhxSsVymrwIR8nNfFoxRG8ODE2948e48uRqQ/0yJI5lTRgf3p52Jp7qw8xrWZ10XH7bzWf2zv7FQx
	vktPSvKFG8YxbkOB8LSAEejs1vTjXg6Fsxe38180IfvYxU2Q3pLM7zb3IyMZ4ZZOzoZ5CcXFEmLpb
	UPErxmiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJck-0000000CRfG-3z4S;
	Wed, 09 Dec 2026 15:30:30 +0000
Received: from galois.linutronix.de ([2a0a:51c0:0:12e:550::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJci-0000000CReb-03lr
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:30:29 +0000
Date: Wed, 9 Dec 2026 16:30:22 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796830224;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Z/9fJUsF13lN4dYVHBPEha2o6YyA9PJSr3g3SaWI5+g=;
	b=CK6/C7LgQLLO9yckZq0wOdF8BxIzlAUlshNIss2qeBQrNtS7uQQ1W1jei2ftwWeieLWmCS
	dx+nq5fS6vZngpfQLTK8eheoYHPKvi4T92zZMtD7sxPaDCwQbQfPHccxa7ty3jlaRcuOkV
	8+E1nSGyYFfRDsYjh1G92iJBz6sbd/TXRNCm5UqS+yihtnbHQCk40A4uz3Nowb3kvH7zKe
	QnIXv5BysORUeVh4Kx18ZlLPPnDgOh1SA41dFtM+7WqjoYD+KI6XJzPFKiUKDsNIQtWoHz
	mMSrUkh+NhtkJXdQxOC47F4bwsmBXlUlgpLabMLRHs1gMJoVlPOu+MO67HIi/Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796830224;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Z/9fJUsF13lN4dYVHBPEha2o6YyA9PJSr3g3SaWI5+g=;
	b=Pul+z9YgmN4USWeJuNi7aXelCWQW+k/jaKhW02eUGk+Zcy/kkUGGHgEPgnEhWHaG2f86TR
	mneGw+yBZ5Q8bRBw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Lee Jones <lee@kernel.org>, mfd@lists.linux.dev,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Denis Carikli <denis@eukrea.com>,
	Markus Schneider-Pargmann <msp@baylibre.com>,
	Juergen Borleis <jbe@pengutronix.de>, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH] mfd: fsl-imx25-tsadc: use raw spinlock for regmap
Message-ID: <20261209153022.aPLWU5wN@linutronix.de>
References: <20261209114750.283399-1-shanshanzhang711@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261209114750.283399-1-shanshanzhang711@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_073028_191193_5DD4712B 
X-CRM114-Status: UNSURE (   6.95  )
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

On 2026-12-09 19:47:50 [+0800], ShanShanZhang wrote:
> mx25_tsadc_irq_handler() is installed as a chained interrupt handler
> with irq_set_chained_handler_and_data(). Chained handlers run in
> hardirq context. The handler reads interrupt status through regmap.
> 
> The driver uses MMIO regmap, whose bus is marked fast_io. Regmap
> implements fast_io with spinlock_t by default. On PREEMPT_RT,
> spinlock_t is sleeping, so regmap_read() can sleep in this atomic
> context.
> 
> Set .use_raw_spinlock so regmap uses a raw spinlock. The protected
> accesses are MMIO register reads and are atomic-safe. Behavior is
> unchanged without PREEMPT_RT.
> 
> Fixes: e2fccf5c1515 ("mfd: fsl-imx25-tsadc: Register touchscreen ADC driver")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Sebastian

