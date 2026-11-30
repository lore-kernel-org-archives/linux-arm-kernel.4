Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55A6A606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 19:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K/JGAMHZ;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=BhleCZ0G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Subject:Cc:To:
	From:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8Yc+OaT3xURvfqcT0dnH2CWKaumt5jN/INXMkr0X248=; b=K/JGAMHZWuFN//ORGhQV9BuSYj
	6M6OMvSrLaACaOmOZg91XXwvFTQyLMbNgb/8N03ZoJbte6oTKeh5MppGW+vR7UBRZkVnW/PApkSGc
	cbQrBzcqpzSNpjU0lh0agOpk0G76tygZmtNtq0nOmcoiIZv2l3X5Icvx0Ea6S5zffc1V9g7hBbQjG
	AnldGg9tGJW7+ln3kajmp1LGwcWTVeAfp7G2IRnl5CNYlow3NJb/0+NGeVi0fQuf9qvpr3ONGy8tE
	7skw1CZqPUV0J5OenEkN42ehVdc/4ORTbHVN4JvYfDVDUBiY+FENOBfnICy0n2mw7Pnf8QGfKgRAq
	tMmUbC8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY7ST-00000005kpy-3CTG;
	Mon, 30 Nov 2026 19:54:41 +0000
Received: from xmbghk7.mail.qq.com ([43.163.128.43])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY7SP-00000005kpV-2sK8
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 19:54:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796068469; bh=8Yc+OaT3xURvfqcT0dnH2CWKaumt5jN/INXMkr0X248=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BhleCZ0Gk4sD7+87si5XjTeSL4Lqz6JkVstrjBCn3FfGkqZEhzBE9BIsb2417KgEs
	 2coobK4liAlcAmuPEfc3LCT40mXP6klnzWCzEcmG1pZHmsDD8PEqr07PrCPnEQ1Quf
	 D8NDRQAIqu6ROsP3cyIdpXEkPKvwL/G4mxQrLpRg=
Received: from [127.0.1.1] ([5.195.0.150])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id D991AE3E; Tue, 01 Dec 2026 03:54:25 +0800
X-QQ-mid: xmsmtpt1796068465t2rosd460
Message-ID: <tencent_C2A9B2AC5EBC880E725B97CC890350E39705@qq.com>
X-QQ-XMAILINFO: NGZp1yYNf7Y+BhMxGTE1w+V/aqsVglqX0RNZKV/UUiXS4e3M6ovayAAd08tfsa
	 OiAdxXeV/cs7bGpKcRMaxLJNRKfQF25Nfh2QFuWLt8OM68/ecDE9oM2+pBcMIw/4yKJMH/oqe4aO
	 c60bEreDkNrXxmoPXKD57vesJJMZrM/rW3C0VV1x1O8MDPC4qd8BXUNqFrJdN3vb62QSedtOKs+2
	 aRBeBRXIUfQzdsDqSlTW5fUknWO1KbmDsaFLDHoFOytKLY6vPGyL5s+cUkjwQaHtTLKpqGJDfNDC
	 cT1ujxQzHSm5ssdlKi0WMwwOzhIONssn066KW/GVF9TBbBAJSEHjJ5ppZ98HTioAd1lwLBQ5sqxw
	 r9NYFN3pbzqQ+prH6sFNvYmzhJBFjeg6yXI3YhhwPjTcNbBlyPWJO8883pflNtf3hQss8Kih9/L2
	 Luphyzlfkg5oeknTzcmMKnsv4aWLBoKTIDxCYWYge3uT0Fm506I42GWNvURL8fZrzk3qeMIy8SGE
	 hS8ITGGNGFBKe4PcsCKr89K4ZR3jkaP306r0dQqrm57EFXd1927yVbvBTZtBpjgr20dYCVt9SYDE
	 VUo3nrI3mV9NU5egMFDZlxgHeXiHYzLL+y5G1TGECoq5k+y+NSeLz6NG7H7JwB6cZvFsSctUjH5N
	 QFs3lBMriJKl4SNa5hQd7He3uEo22p6uTrnnSsigPY3YdjqNpYvDU6McRtLG1nX9hgdvHlmFMeEb
	 9Bd2syuqTgSLi6naODTijlJuz9LtXV1RvSHZ5ur/ypalYUi572KKReaNsmACX58MAXc+3oP9y6Kl
	 lMq9MErmf6xDUuRSX4VW9RnitlB7PeguTuvmKpXonMyogW1ZY6hbsU/5RIvjuxdk5l88cmko9PaC
	 JC+YeuWb6Zado/AaNvW0+HfE8NgHFpIMS5pHS+ecaAgBU8uOzNT2F/iQWghXScV2GEkyS1ClNgrQ
	 ITXfIYO535KAIQsLQ4LL7XvH7yWtLN4XelH9veyKLqpJJ7t2eEHb6RsznYCfrzch7kHy0fO8d5yc
	 LP4x7vXDP66J6xIpQ//2qUfL5luL8qtvulxj44rQ==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
Date: Mon, 30 Nov 2026 19:54:25 +0000
X-OQ-MSGID: <179606846589.2563946.2972346807736765524@qq.com>
From: Jiawen Liu <1298662399@qq.com>
To: Jernej =?utf-8?q?=C5=A0krabec?= <jernej.skrabec@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Samuel Holland <samuel@sholland.org>, dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] drm/sun4i: layer: stop frontend programming after resume failure
In-Reply-To: <S2Q0E1SGRoeWU9AbICSpyA@gmail.com>
References: <fe6c5928c90337afceaa.1.20261129142251759663@1298662399.qq.com> <tencent_116B9511F5BF45E29044BA914EFC8068BF08@qq.com> <S2Q0E1SGRoeWU9AbICSpyA@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_115438_286606_A983F8E0 
X-CRM114-Status: UNSURE (   8.29  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jernej,

Thanks for catching the stale framebuffer case. I'll disable the layer
before returning from the failed frontend init and use
dev_err_ratelimited() so repeated atomic updates don't flood the log.

I'll also correct the commit message. The put on disable doesn't balance
a get on every update. The existing PM refcount issue deserves a
separate fix.

Thanks for the Reviewed-by on 1/2. I'll keep that patch unchanged and
carry your tag. I'll send v2 as one thread with a cover letter.

Thanks,
Jiawen


