Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D319606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 12:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Hc3H9h3C;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGZmUeM6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ue/skeoZDIrhVBLqi//9kM1gd4FgxB4KUMTGPGyCScI=; b=Hc3H9h3CMkbkhh/ATe98/RAZCY
	IH/6A/LOkOvGgM53BMzJcCBuIFKOaJMPRQR4awS2FpIYdaRBw5Fjq7y7T/Ns+RWY5LDjinF9TQTdn
	yFp38HXpTh41tHuUTRAkdOxtlFwXBmWHBW7Ka61DdHg70Vg3Mc22Te8wLX45zJpZ1FwcJkl3TK09E
	8UADX2L2Q+VbBSUcI+qlfWiqgMJJUoDQJixWXaDVfhUADqtj7okPWm+2kAS1W+sgEiI5k4a7edW+B
	lBDOkRRx5bx0DfdsZPP9J0JXZvEDU6VgT43C3HNt/IlKFIBWGc8PxfVxCu6a+3GQenMQ+0dvbP8Fx
	BRf9gEIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnpb-0000000Dfkh-0Wu3;
	Wed, 16 Dec 2026 12:10:03 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnpZ-0000000Dfk3-2Avd
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 12:10:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A2DF761294;
	Wed, 16 Dec 2026 12:10:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D40F81F00936;
	Wed, 16 Dec 2026 12:09:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423000;
	bh=ue/skeoZDIrhVBLqi//9kM1gd4FgxB4KUMTGPGyCScI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IGZmUeM6UIETr5r4aN2GR+e9WOfBNEN3CdcMMhUeTNbe/yN+TR9I9wR6VY8brkjrf
	 JzA4Xhb60S7sA4unDWf8tFq3nNXyEt8f7k5KSCZ9zZMZ+uROQiqoDb8EAtJqGhsh0Y
	 4AVOUumtLLzXyPjZydxhHlg2y0M5ZM0FKo4rF4A42DQwD1cCUrfoSQ6L6iQ9/JD9XJ
	 PeCUZvTmA4pux9ojCZsNNAdjqRgtQjtdI22w6jzzO18TK+ToZtWprxrHbvTQ/lhXRB
	 BUx8EXNc+3CDSCH3PV9l1xLyVl5ivwJyMw9oArjQcvw5byO0ip+2dMw010+t5+Ap/R
	 4BQUg0ciQV70g==
Date: Wed, 16 Dec 2026 13:09:58 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, 
	"shenwei.wang@nxp.com" <shenwei.wang@nxp.com>, Andrew Bresticker <abrestic@chromium.org>, 
	Andrew Davis <afd@ti.com>, Ezequiel Garcia <ezequiel.garcia@imgtec.com>, 
	Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	Grant Erickson <marathon96@gmail.com>, imx@lists.linux.dev, Joachim Eastwood <manabian@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-pwm@vger.kernel.org, Lokesh Vutla <lokeshvutla@ti.com>, 
	Naidu Tellapati <naidu.tellapati@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	NeilBrown <neil@brown.name>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, Sai Masarapu <Sai.Masarapu@imgtec.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Shawn Guo <shawn.guo@linaro.org>, 
	Thierry Reding <thierry.reding@gmail.com>, Vladimir Zapolskiy <vladimir_zapolskiy@mentor.com>, 
	Xiubo Li <Li.Xiubo@freescale.com>
Subject: Re: [RESEND v2 0/5] pwm: Fix various bugs reported by Sashiko
Message-ID: <ayJ_Nt2-GykWCyDI@monoceros>
References: <20261210201114.3564859-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="oczp32gs6itxbfzb"
Content-Disposition: inline
In-Reply-To: <20261210201114.3564859-1-lee@kernel.org>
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


--oczp32gs6itxbfzb
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [RESEND v2 0/5] pwm: Fix various bugs reported by Sashiko
MIME-Version: 1.0

Hello,

On Thu, Dec 10, 2026 at 08:10:42PM +0000, Lee Jones wrote:
> Lee Jones (5):
>   pwm: mxs: Return early when disabling and fix error-path clock leak
>   pwm: fsl-ftm: Enable ipg_clk around regcache_sync() during resume
>   pwm: omap-dmtimer: Propagate get_pwm_status() errors in apply()
>   pwm: tiehrpwm: Enable runtime PM before registering PWM chip
>   pwm: img: Unregister PWM chip before disabling runtime PM and clocks

Applied patches #1-#4. #5 has feedback by Sashiko which (I think)
contains a valid concern. As noted separately I dropped the stable tag
on two of the patches, please disagree in reply to there if applicable.

Thanks
Uwe

--oczp32gs6itxbfzb
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsif5MACgkQj4D7WH0S
/k6LAQf+N+tOi+iV/bVr5d+Q3pdB83jxQNPCD4hfWt/ydzfCFfp4W6CIXGcmHxfR
J12j1q90gMiWNZwAG+vdoFpbT0Ls05SBj9GWhPkszx72U8x4kPdibVHbSs9StSIw
ltAILUJeE9Bf5U1ZWnEQSv83QLktdlwkSxLATRxwqzIlarYU0zxrIDuP/JoyL1EB
2DOxyq3btWcFHu+nuFwW1HAR9AsgEypmOwcG0eEE9xq8HuiCfPP7jdBxNUjcmzNh
5XkaL4yPbIE77E1TSz/iwxmxC8PR+1CulvCj8PgFIQNklcE6eYQkIJXZzByDGM0O
5h/wRphiSGl+sXtQW0YGsTEoumCT4Q==
=RwPJ
-----END PGP SIGNATURE-----

--oczp32gs6itxbfzb--

