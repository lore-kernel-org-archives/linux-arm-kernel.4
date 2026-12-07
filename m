Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDBAD606A68B
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 14:55:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ddnLU+6R;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUTl/du3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PZANtnRFKp1CGFdj56/YtcXp5TkOywnNEYdKz7Evr00=; b=ddnLU+6RWEulRhH4AYhC7kfDso
	5+uCYl0+Uc5nupx+acVDKOLmBfwS4JkVqcF8GY4trvh1mkcKbjL/gzS6MX4mS7+AUF6rdXtFeIOLW
	qDuXSBmLbkzjnOyjDLJQZCbGh1v7oaXLzfYC5BykielJsqZswykEVawqBi05qJ5YVch1mVGeiWz+s
	Jq//iPvM9BO16gURFoKZh1O/XBB9UEngSKCWu4K6Fu7bxzp8uCIpFsGMaZjvlZ46LzjQcS+1OV5Vq
	dqvsNtfjLcjB46eomjsZZCP3MnBEk6Hes1ro13yAQbKfnETkYaDlRdj1fYORy9ODBDZv21ZHrQw+N
	CHUfsXiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa83-000000065Bi-4Bua;
	Mon, 07 Dec 2026 14:55:48 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa82-000000065Am-35Qs
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 14:55:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6BF9A436A9;
	Mon,  7 Dec 2026 14:55:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F18B11F00A13;
	Mon,  7 Dec 2026 14:55:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655346;
	bh=PZANtnRFKp1CGFdj56/YtcXp5TkOywnNEYdKz7Evr00=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bUTl/du3lBoamHMgb6jn7DnElCdWeAR2zPyYHnkybPjRfYX6s1Qg943zkssWHRB1o
	 15MXWpjPoH0JBKSTbyg57UVAJ4tvniyFTPfPjHhRv6gLZ/BejMHJU8FHtkH5KubFZv
	 nbFyxGgTXTVsXVo+vQoxWKp1q5W1cXnw9hEMEgy9srpkyJIFive0U9UHfJ0PLom8TY
	 MajOiDOPAXyE6DfcpRShF7o+0Q1lY+P4B9yC4U2Z4UA4vcFzvyhKb2PsL1CvndgJpv
	 qNVEqLu4vR9VpH5R5eYiGf1tf9lMMBoyTPaU2k8rCnYYsk4y3amEbFkU1pynYOIXCN
	 KJ9ly5G7j2q7w==
Date: Mon, 7 Dec 2026 08:55:44 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: "H. Nikolaus Schaller" <hns@goldelico.com>
Cc: Helge Deller <deller@gmx.de>, Kevin Hilman <khilman@baylibre.com>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Simona Vetter <simona@ffwll.ch>, David Airlie <airlied@gmail.com>,
	kernel@pyra-handheld.com, Maxime Ripard <mripard@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Pavel Machek <pavel@kernel.org>, Tony Lindgren <tony@atomide.com>,
	Peter Ujfalusi <peter.ujfalusi@gmail.com>,
	Roger Quadros <rogerq@kernel.org>, Mark Brown <broonie@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>, linux-gpio@vger.kernel.org,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	linux-arm-kernel@lists.infradead.org,
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
	Daniel Thompson <danielt@kernel.org>, linux-fbdev@vger.kernel.org,
	linux-sound@vger.kernel.org, linux-pwm@vger.kernel.org,
	letux-kernel@openphoenux.org, Takashi Iwai <tiwai@suse.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Linus Walleij <linus.walleij@linaro.org>,
	devicetree@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Russell King <linux@armlinux.org.uk>,
	Conor Dooley <conor+dt@kernel.org>,
	Jarkko Nikula <jarkko.nikula@bitmer.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
	linux-leds@vger.kernel.org, linux-omap@vger.kernel.org,
	Lee Jones <lee@kernel.org>
Subject: Re: [PATCH v2 01/20] dt-bindings: gpio: twl4030: Document REGEN GPIO
Message-ID: <179665534373.4056047.4108367585040750676.robh@kernel.org>
References: <cover.1795505160.git.hns@goldelico.com>
 <21030cf6957c49c8114829970cf64c2638050220.1795505160.git.hns@goldelico.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <21030cf6957c49c8114829970cf64c2638050220.1795505160.git.hns@goldelico.com>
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


On Tue, 24 Nov 2026 08:25:41 +0100, H. Nikolaus Schaller wrote:
> Document the optional ti,use-regen property for the TWL4030 GPIO
> controller. It exposes the REGEN power-management output through the
> GPIO controller so that device tree consumers can control it using a
> GPIO specifier.
> 
> The property is opt-in to preserve the existing GPIO numbering for
> systems that do not use REGEN as a GPIO.
> 
> Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
> ---
> 
> Notes:
>     Changes against V1:
>     - Replaces the former REGEN regulator binding following Mark Brown's
>       recommendation to model the control signal as a GPIO and
>       Krzysztof Kozlowski's binding review.
>     - Expand the binding commit message to explain why REGEN exposure is
>       opt-in and how consumers use it.
>     - Commit-message review assisted by ChatGPT.
> 
>  Documentation/devicetree/bindings/gpio/ti,twl4030-gpio.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


