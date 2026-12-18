Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C3D606A337
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 10:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rWLkRumE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E2jLIDvA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7KvNED+n8KQtHcJSqYL1ArfCjdP8ZFBLm8bSvlORxGM=; b=rWLkRumEzQXT9wPlWd6HJXwoct
	bDWhMXr/OJH16Jlzp0fjHbNsw0aROeP7UX0X+3Wn/jD0F5E2Ln90kT9f9779LLjnD9HBehHJX3r4X
	D+su+ND+R+ZcOgMxEMzZDhswdaz3gb79DsVBmpw9ruX6IEPHQ4sSnqSGQITLCK8luB7a7DuG9+ILm
	/3PZk2zsUn0I4YgOqUvskQ7SLtrjwrr5rL8/7vq7rqb2Q52Bb3elimsk4f4iZ4L/3NLwKDRe6jCeJ
	7XwUr5dzaL64txpG8gM8l80IrRSrrXMAop2Yp6G1aEQ6oU63cgphDXRrvX3DM0YE1M60wJzWLBIi5
	ai5bydzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVOf-0000000240u-445O;
	Fri, 18 Dec 2026 10:41:09 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVOe-0000000240b-0KSO
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 10:41:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 4BB2345061;
	Fri, 18 Dec 2026 10:41:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4CF791F000D9;
	Fri, 18 Dec 2026 10:41:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797590467;
	bh=7KvNED+n8KQtHcJSqYL1ArfCjdP8ZFBLm8bSvlORxGM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=E2jLIDvAl72hHNjcRKbvzcFdv4Zvq0fb+gD2yAoJOZG6gUih+yJNTJs/P6FoM75JQ
	 cNvi5qjEpxpw+28vApYPxagezVFiU8R47h9QFm3r2aWO+AVP9NcC3y2m9H4XvNC5Jw
	 5GOVdSiA2zS5OojMXbtg9yjv8bOncldsg5yexruUke56w6i8w40SWCscw9LYu/nSFA
	 dMZazYTKf7m7TrzKjqDKsi6hsFCvgoCzXcMsPRiGpbeqILcy4ek0AClnh13zCC4PQl
	 GxEPaT1iLzHdmSvaBg9kH2EXlbW1J2otdGPXuoEObHBfyonk+tpJRhjhMBhI6YHPEK
	 NqLIOEpOpbDtw==
Date: Fri, 18 Dec 2026 11:41:03 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Shenwei Wang <shenwei.wang@nxp.com>, linux-gpio@vger.kernel.org, 
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] gpio: imx-scu: mark the chip as sleeping
Message-ID: <lkacuk3oj4szsyp2y4gjvc26phrw7wbrzc3kg4ihmqjbe2ux6n@o4awmotp4dmi>
References: <20261218011013.1668682-1-sashal@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218011013.1668682-1-sashal@kernel.org>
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 08:10:13PM -0500, Sasha Levin wrote:
> The get and set callbacks of gpio-imx-scu take a mutex and access the
> line through imx_sc_misc_get_control() and imx_sc_misc_set_control().
> Those call imx_scu_call_rpc(), which takes the SCU IPC mutex and waits
> for the firmware's reply. The chip does not set can_sleep, so
> gpiod_cansleep() is false for its lines and consumers may use them in
> atomic context.
> 
> leds-gpio is one such consumer: for a line that cannot sleep it installs
> a non-blocking brightness_set callback, and the LED core calls it from a
> timer callback for the timer and heartbeat triggers. An LED on one of
> these lines with such a trigger then sleeps in atomic context each time
> it toggles. The GPIO aggregator likewise calls the line accessors under
> a spinlock with interrupts disabled when none of its lines can sleep,
> and the *_atomic attributes of gpio-virtuser call them from hard
> interrupt context.
> 
> Set can_sleep. leds-gpio then uses a blocking callback run from a work
> item, the aggregator uses its mutex and gpio-virtuser refuses the atomic
> attributes. The only in-tree user of these lines, the fixed regulator on
> the imx8dxl EVK, switches its line through the regulator core with
> gpiod_set_value_cansleep() and is not affected.
> 
> Found while looking for other instances of a report from slockdep.
> 

Same as the other patch: this really doesn't need a novel-length commit
message. Please use a shorter one.

Bart

