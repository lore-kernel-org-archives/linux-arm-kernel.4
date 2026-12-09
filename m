Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D71606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 08:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PypPBI5d;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=NPJ50sMW;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=D8uHiMUe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=V7YE2t1zblT7sDrH/zG6njPG9BDL3v5583LyKe6KyA4=; b=PypPBI5d2lw7Tls/QAA+7oIKca
	pYJm5dgZYgFZdqXTeroREIrj6P9s3V9i+UdIzdt0DrM+/UvujVcu9hNYhD9Ayyx0Als8WBl1u4JHT
	gvoN6C1WaLGxuHPbl8f3VHiHsrZZcPez5V4TVGN8d+qhV/uEPKnWAPwAKUlaxSjn/rGkbNACV+ybS
	15uuXgGekjHFra8SOXD2DMZPF56HA2nzPNiY1BViYIWLdns9mxtKBRLo4gpv/D/Hfx573n8WXVL4X
	/vf3A9PClDJP7+qPxUQxtAY/DIrF3NDdw8M/UKwA3Mb9JgNby9+9BWIEgW1y0IPyE0aDBV6b/AKnP
	JgjE++Sg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCrf-0000000BCSL-1aKu;
	Wed, 09 Dec 2026 08:17:27 +0000
Received: from galois.linutronix.de ([193.142.43.55])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCqs-0000000BCKV-3PSu;
	Wed, 09 Dec 2026 08:17:02 +0000
Date: Wed, 9 Dec 2026 09:16:34 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796804196;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=V7YE2t1zblT7sDrH/zG6njPG9BDL3v5583LyKe6KyA4=;
	b=NPJ50sMWlcoe9gy6WUEGOoV3ZLsWzlCMINJmpLXCM11h9t3J7/OXz49eMr3pVrX0a0eP6X
	9a7UrSP/v2Bpi2tlej9XlE0xD6CML4Mja27C1tXxv06JrlSCfZ+8K6R+8bM+d/hS8UiqQ6
	u2FrGhX0R+2YbMpLOZTee6P9IZAeHyfRIt9QiN1T1cQuD0CtH0fOLYsVreUESAKht2WvWd
	cJ9toj41/w/AvT1AkTXOaNDB0qZVhoybmmIj1mZ4uW2VZOYyyeRRNbVIYZgQx+HaFi/o3G
	jubSezEYFyhRWt66WjWsnkB69xvK5WJTSbCSs8MVUYzqGJn0ZHJOA1GrCc6BIA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796804196;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=V7YE2t1zblT7sDrH/zG6njPG9BDL3v5583LyKe6KyA4=;
	b=D8uHiMUe0Qbj4O8kWmkH0Cj0oLyZNrD1wLxDn5SJ5ZMrxny1W+tPtZ34ybM0jndrmWQr6D
	zZgJkBXrPKcmxKAA==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Xin Yin <yinxin_1989@aliyun.com>, linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH] mmc: meson-mx-sdhc: use raw spinlock for the regmap
Message-ID: <20261209081634.ZQ9pFasM@linutronix.de>
References: <20261209034654.237594-1-shanshanzhang711@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261209034654.237594-1-shanshanzhang711@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_001700_823859_8C2B0160 
X-CRM114-Status: UNSURE (   7.29  )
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

On 2026-12-09 11:46:54 [+0800], ShanShanZhang wrote:
> meson_mx_sdhc_irq() is registered as the primary handler with
> IRQF_ONESHOT. Handlers of such irqactions are not force-threaded on
> PREEMPT_RT, so it runs in hardirq context.
> 
> The handler reads ICTL and ISTA through an MMIO regmap. MMIO regmaps
> use a spinlock_t by default, which can sleep under PREEMPT_RT.
> 
> Set use_raw_spinlock so these atomic-context reads use a raw spinlock.
> There is no functional change without PREEMPT_RT.
> 
> Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogic Meson SDHC host")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
This looks correct.
Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

However, this has been like this since day 1. I don't understand why
this is split into two handlers. Couldn't this be just one?

Sebastian

