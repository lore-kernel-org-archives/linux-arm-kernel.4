Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BEF3606A690
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 14:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V9CdwSUp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VXrd1y0j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gkaBr7Q8R1yEN7cPrcNeR/Wj4MPl6LtYv+J/36OGbQc=; b=V9CdwSUpr5/hVbL0sG5VeDqBWv
	NwPJLntru4mJO14CL5OZZzKWCZJotIZHTShYjMDi6VHJIbhDQ857qHAFj2+b8c9aXDrXcFo+4bQfy
	bSDv6pDffjDDwKdz1oTbYNTwEjnHz33JgvKiLbIReCLLAORB07OUxlz/6BLYovKlhvhOQpW/32pnF
	mUz4fi/t/lZnDZl2NLNLSbU5/01pSOl2K3qGppmsr5wPAgebjYWcsRoVWzd5lBhLrN/cM91v3P5J4
	k9750hSSPm2DaepGO/ad6eSc/+Ccpf40rWZ/u349FJIZ7mZtx1g1YvLUdWsrlmy9kn7LmbTAjVNFJ
	tuyUKAMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa8i-000000065YA-2Ept;
	Mon, 07 Dec 2026 14:56:28 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa8f-000000065WD-1YDy
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 14:56:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AF6C660CAD;
	Mon,  7 Dec 2026 14:56:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C6BB1F00A11;
	Mon,  7 Dec 2026 14:56:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655384;
	bh=gkaBr7Q8R1yEN7cPrcNeR/Wj4MPl6LtYv+J/36OGbQc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VXrd1y0jSEv3zPGAKKe0OSnvc4QGN191QiF/faRfBMlYpdV8vU4YrkOk4VdzKjd2h
	 88fj+iJoEDmDDxk0XSZPWqtiiM1AfAVd/3kfHBQf2AloVhSx/nP5evQycXv+EnFX1T
	 C2kWUln3pG5Gjp4dceiFuWwwHcpWi0ZYl4XmdVfN3DRySzGNPTn66lnCivGwK0epkl
	 3RBwaMgNWed2vglJ1WJmeehiT7ciQixznJNEy5emum04miuNPWfeduvqE8yPVX/SJ/
	 Hw9+YsV+QFWCSJWWCCgCzIu5Fb/X5I8OcqtNHMeFwbYDA6TvXI0M+Y0VT69umt0Efy
	 Jr9zYbGHl3OKQ==
Date: Mon, 7 Dec 2026 08:56:22 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: "H. Nikolaus Schaller" <hns@goldelico.com>
Cc: linux-leds@vger.kernel.org, Russell King <linux@armlinux.org.uk>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Takashi Iwai <tiwai@suse.com>, Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>, Helge Deller <deller@gmx.de>,
	Jarkko Nikula <jarkko.nikula@bitmer.com>,
	Roger Quadros <rogerq@kernel.org>,
	Maxime Ripard <mripard@kernel.org>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>,
	letux-kernel@openphoenux.org,
	Andreas Kemnade <andreas@kemnade.info>,
	Aaro Koskinen <aaro.koskinen@iki.fi>, linux-pwm@vger.kernel.org,
	devicetree@vger.kernel.org, linux-omap@vger.kernel.org,
	kernel@pyra-handheld.com, linux-arm-kernel@lists.infradead.org,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Linus Walleij <linus.walleij@linaro.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	dri-devel@lists.freedesktop.org,
	Daniel Thompson <danielt@kernel.org>, linux-sound@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>, Pavel Machek <pavel@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Simona Vetter <simona@ffwll.ch>, linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, Liam Girdwood <lgirdwood@gmail.com>,
	Jingoo Han <jingoohan1@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
	Tony Lindgren <tony@atomide.com>, linux-gpio@vger.kernel.org,
	Peter Ujfalusi <peter.ujfalusi@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH v2 04/20] dt-bindings: sound: pcm1754: Describe PCM1773
Message-ID: <179665538211.4057124.15037905143912863929.robh@kernel.org>
References: <cover.1795505160.git.hns@goldelico.com>
 <a92d44c4ba920358003d475d4cac7541af037f41.1795505160.git.hns@goldelico.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a92d44c4ba920358003d475d4cac7541af037f41.1795505160.git.hns@goldelico.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 24 Nov 2026 08:25:44 +0100, H. Nikolaus Schaller wrote:
> Extend the PCM1754 device tree binding to describe the related
> PCM1773 stereo DAC.
> 
> Add the ti,pcm1773 compatible string and an optional enable-gpios
> property for the PCM1773 power-down input. The format-gpios property
> selects the hardware audio format.
> 
> Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
> ---
> 
> Notes:
>     Changes against V1:
>     - The standalone PCM1773 binding from V1 was replaced by an
>       extension of the existing PCM1754 binding. Address Krzysztof
>       Kozlowski's request to use current bindings and validate the
>       schema, as well as the DT validation failures reported by
>       Rob Herring's bot.
>     - Add the rationale for the compatible and optional enable GPIO to
>       the commit message.
>     - Commit-message review assisted by ChatGPT.
> 
>  .../devicetree/bindings/sound/ti,pcm1754.yaml          | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


