Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13BA2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 15:15:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CrROvG34;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AFg9JO5u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QRTzZ4q/nBKdeKs5/wd4t1WVelWK3W0K2Py785V4/pA=; b=CrROvG34bmoydwqxv8Rp3+qKv5
	OaofRA17fIPN8lIBggs3oH0pACQtqv0eiqZ3RSIzUtMegTf9SZW8eN01Hf8xyV4p+d7kXNYXO+F2/
	pz2VCGAitZ7WvJfy+X9XBKNrvbZLrDA7Viqly/J2VJOBB9I8mS9JfR++vjMDffHm0+vnvSLmkHKgB
	IFT6pd7osnAWvv69scg2KtjaesMFBAelbNMbDHBkX+kldMpaeW1r/s4kzLrenAVYLtAo+HeR3j8KF
	gw8gL4SP49Ydrgp6je6cqSb1kaNlLXh/BE7BwzDbIH8GEgSr5Q254LlFS5h4PISW7barDWxjpq1HL
	nwbgsn0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqj0-0000000EA7T-06XL;
	Wed, 16 Dec 2026 15:15:26 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqiy-0000000EA7F-1ais
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 15:15:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0C62E43E2F;
	Wed, 16 Dec 2026 15:15:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08D5C1F00936;
	Wed, 16 Dec 2026 15:15:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434123;
	bh=QRTzZ4q/nBKdeKs5/wd4t1WVelWK3W0K2Py785V4/pA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AFg9JO5ud0mfx2698ObQBcaX/7qt/NwtflJxQM6KqGmM5/L8vHUvOkq21ocIKk/Sw
	 91tQSSxxHQnY7/xff59OWSZdX7UqEsXloRGsCTwI6jzTRi3nR6Lv/LRcNWyAtYs/HV
	 Dg5qY7pGe6WwhPCrjyMMdGwr6oz2y7482ZkW/EqnQ9mEFVHFesy/gUmCljNvvZSdq6
	 pJRpKzoK4wBaZ4amXjGFRzj6isvhaWbf1YdQhae5oi8AWeT+WVmbOkKntki++tWszK
	 2pgfr0gTUu1PFCxGI3F3Z5jQIeIQVcT7iUqvp3aBKjD9bMXu0XWt/+gMcidO3dHDRj
	 jvXKLBgqVBQPg==
Date: Wed, 16 Dec 2026 15:15:16 +0000
From: Lee Jones <lee@kernel.org>
To: Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	"shenwei.wang@nxp.com" <shenwei.wang@nxp.com>,
	Andrew Bresticker <abrestic@chromium.org>,
	Andrew Davis <afd@ti.com>,
	Ezequiel Garcia <ezequiel.garcia@imgtec.com>,
	Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>,
	Grant Erickson <marathon96@gmail.com>, imx@lists.linux.dev,
	Joachim Eastwood <manabian@gmail.com>,
	linux-arm-kernel@lists.infradead.org, linux-pwm@vger.kernel.org,
	Lokesh Vutla <lokeshvutla@ti.com>,
	Naidu Tellapati <naidu.tellapati@gmail.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	NeilBrown <neil@brown.name>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Sai Masarapu <Sai.Masarapu@imgtec.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shawn Guo <shawn.guo@linaro.org>,
	Thierry Reding <thierry.reding@gmail.com>,
	Vladimir Zapolskiy <vladimir_zapolskiy@mentor.com>,
	Xiubo Li <Li.Xiubo@freescale.com>
Subject: Re: [RESEND v2 0/5] pwm: Fix various bugs reported by Sashiko
Message-ID: <20261216151516.GS87716@kernel.org>
References: <20261210201114.3564859-1-lee@kernel.org>
 <ayJ_Nt2-GykWCyDI@monoceros>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ayJ_Nt2-GykWCyDI@monoceros>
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026, Uwe Kleine-König wrote:

> Hello,
> 
> On Thu, Dec 10, 2026 at 08:10:42PM +0000, Lee Jones wrote:
> > Lee Jones (5):
> >   pwm: mxs: Return early when disabling and fix error-path clock leak
> >   pwm: fsl-ftm: Enable ipg_clk around regcache_sync() during resume
> >   pwm: omap-dmtimer: Propagate get_pwm_status() errors in apply()
> >   pwm: tiehrpwm: Enable runtime PM before registering PWM chip
> >   pwm: img: Unregister PWM chip before disabling runtime PM and clocks
> 
> Applied patches #1-#4. #5 has feedback by Sashiko which (I think)
> contains a valid concern. As noted separately I dropped the stable tag
> on two of the patches, please disagree in reply to there if applicable.

No problem from me.  Thanks.

-- 
Lee Jones

