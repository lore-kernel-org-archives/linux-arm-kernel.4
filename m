Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB19606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 22:23:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ocRJjpfS;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZ8jfFvi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4kYvqkwTOGjurm1WgAIZOzJ/AVHvNzSTwS/kt5S7TG0=; b=ocRJjpfSsCA6qC
	29p4XMUbMOR2ReyrXaaEhr23VHNFDKPYNsa25XnayJ35Vc1rNMcz7EJXjkUUFTACFNxakPX+Q4oer
	nNBjC5ZHa7ExUF+nBmI98N7TnrwrQk6XZReT5CME4qwSkhou/0NBTVSjXAekLI6vVGDOi4dSfVwom
	uhO/zNpxxhTTxdTOyAzXOiL74qnOaYluIKyYyJ0yJJPqXPRnIoCRPxDr+pCqWJ7VEFWQ/n0mV8BPb
	Y/prMYJTt9dJ8LuLAtFMiMNAvUnn/XqxL8g1ARJ7mLbc9EN4SaxaIl44hVFz4Ud6HO+NGGumROG6z
	mtW/34AZnZlOqMgAJH4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbmXS-0000000GloG-31Yn;
	Thu, 10 Dec 2026 22:22:58 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbmXQ-0000000Glo9-3AG8
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 22:22:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1765C45A97
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 22:22:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDB711F00A25
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 22:22:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941375;
	bh=4kYvqkwTOGjurm1WgAIZOzJ/AVHvNzSTwS/kt5S7TG0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gZ8jfFviejJkC0kWnjZbVBd55DseC9oj/VKJV9Saia9qImH+SUpfP2j+lqfX9oY3K
	 FSKIwTLxb1DPjnBxTniBRESPxrIuljoI4V3/zu1iKVwNkrV92Hfnslj5o0ogLeDZv4
	 1CpEsqpTXQ6t8uN1aG6x7a2iMemzNVAUW0Snhou3bNE4zU/8ZBmXd1ht5DkDKZz5+6
	 jOGDo+rB8wulM19+YY/6Uxeajcgc5NwIspFR3UV3QScjHWJU+nkbvmTLzWSjYCJpjs
	 9RAX3FvspH4lvJpqhkDtuWtj62EUPS4BOBoA9OMiY+2suC/DTkOgNzWYpuPKI7hNhq
	 VnN42sb9/xdKg==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5bfbc67991cso159241e87.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 14:22:55 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE8Fj2d3F2d/RiXBdm/1k7+vB2i6I44cxGdTBTdXMrzU+GileFh1YIv54CZPqF+zSpQ8hzwA/QrEtc11hhJ5HHA@lists.infradead.org
X-Gm-Message-State: AB4q+uG0TLShMormbNlDppy3dweUe7hAA+iM6my4uPFhVLGWUft/m/Vd
	pgt+S76s9bASO2OmImjcTaOnOf7+V0nkZ8hAEQGjQIgeTmj6ixtDRs9+Wpx8wpRxwkFR7aDjCM9
	AjWO+KUyY/1SWT2f2F67MpQOIlEyK0nA=
X-Received: by 2002:a05:6512:2512:b0:5c3:35f6:bc44 with SMTP id
 2adb3069b0e04-5c50553647amr151123e87.42.1796941374618; Thu, 10 Dec 2026
 14:22:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208153145.1241156-1-lee@kernel.org>
In-Reply-To: <20261208153145.1241156-1-lee@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 23:22:42 +0100
X-Gmail-Original-Message-ID: <CAD++jLm0_aNdu=V8o+zaTAb2MBP4ZgDb-Qbgs7Sza=bieG_xPw@mail.gmail.com>
X-Gm-Features: Aa3M54pSxIRLL3uMlwKsH9Yz1A-D6k867RPBJ4lZnpHRTPxIn3vEzXFPHjMF6A4
Message-ID: <CAD++jLm0_aNdu=V8o+zaTAb2MBP4ZgDb-Qbgs7Sza=bieG_xPw@mail.gmail.com>
Subject: Re: [PATCH v2 00/11] pinctrl: Fix 11 critical and high bugs across
 pinctrl drivers (batch 3)
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>, 
	"Vineetha G. Jaya Kumaran" <vineetha.g.jaya.kumaran@intel.com>, Alexander Sverdlin <alex@sverdlin.org>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Andy Shevchenko <andy.shevchenko@gmail.com>, 
	Antonio Borneo <antonio.borneo@foss.st.com>, Dmitry Osipenko <digetx@gmail.com>, 
	Dong Aisheng <aisheng.dong@nxp.com>, Fabien Dessenne <fabien.dessenne@foss.st.com>, 
	Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	Gary Bisson <gary.bisson@boundarydevices.com>, Gregory Bean <gbean@codeaurora.org>, 
	Haojian Zhuang <haojian.zhuang@linaro.org>, 
	Husaini Zulkifli <muhammad.husaini.zulkifli@intel.com>, imx@lists.linux.dev, 
	Jacky Bai <ping.bai@nxp.com>, Jacky Huang <ychuang3@nuvoton.com>, 
	Jonathan Hunter <jonathanh@nvidia.com>, Kees Cook <kees+treewide@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-omap@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-tegra@vger.kernel.org, Lokesh Vutla <lokeshvutla@ti.com>, 
	Mark Gross <mgross@linux.intel.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Nishanth Menon <nm@ti.com>, NXP S32 Linux Team <s32@nxp.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Shan-Chun Hung <schung@nuvoton.com>, 
	Shawn Guo <shawn.guo@linaro.org>, Sowjanya D <lakshmi.sowjanya.d@intel.com>, 
	Sowjanya Komatineni <skomatineni@nvidia.com>, Thierry Reding <thierry.reding@kernel.org>, 
	Tony Lindgren <tony@atomide.com>, 
	Vijayakannan Ayyathurai <vijayakannan.ayyathurai@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026 at 4:31=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

> v1 =3D> v2:
>  - Rebase onto next-20261207
>  - Drop pinctrl: sunxi patch to avoid conflicting with Yang Siyuan's earl=
ier in-flight submission
>  - Rework pinctrl: imx group parse error handling to preserve non-fatal m=
alformed DT behaviour while preventing uninitialised group_desc insertion
>  - Clarify why pinctrl: stm32 must retain pctl->irqmux_lock with hwspin_l=
ock_timeout_in_atomic()
>  - Collect Reviewed-by tags from Antonio Borneo, Bartosz Golaszewski, Fra=
nk Li, Ju Nan, and Neil Armstrong

Ripped out v1 and applied this v2 instead.
Much more successful!

Only two patches needed a bit of fuzzing now.

Yours,
Linus Walleij

