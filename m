Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A51E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 08:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CW3okxPd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QTkQnREX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WIh+/1kHyeQJyldKb7exLg855H0i1jojyylg3lol0Xc=; b=CW3okxPd1ZTf9EmERsqupj7zz+
	rwln+UdqotvMwcw0txF2ezC5yaJo2/ENVesZt1QweFWwGieyAVrrCLtELf7Se7wi6wYTjNR5CxGBH
	FK+BNLTk+AcAunYCqPq18TRlOdqSa2WE1dpLrZ6xhyPDv+sjUgQwyISV5lcDKu9gnEUPdyo8P5WGE
	85GsVsVlZOvxU1ggyyxRA9Se8zn74kHg/cUiuBgSKq0Q1d4w/SSiUA2sYgKVLgh36rJpr+cVblJ2L
	02G4FuGv6kw/3Ng4mJlBRr4f8icxeN1taF8nqSmF+i115I2BZnBG3mBhP7SQxuSVXRWdJvcOOMmKZ
	AF+Itu8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSUk-00000003b9d-2OXh;
	Tue, 29 Dec 2026 08:23:46 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSUj-00000003b99-2lzH
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 08:23:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BDDE360E64;
	Tue, 29 Dec 2026 08:23:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B39431F000D9;
	Tue, 29 Dec 2026 08:23:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798532624;
	bh=WIh+/1kHyeQJyldKb7exLg855H0i1jojyylg3lol0Xc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QTkQnREXqfGT7kAYH8dQoZKq4L1yMDy31du7KFqlRhHzgZSS8gWQ+NMklKNBqrZ/g
	 GNxQ7xQFXhUah6RPmy2m/kaADfjO0pgp7mnvEy0HAuCqQgcei5ZOhHhys+DrepGaJ7
	 odrApFpneljHn90XkY1EuoYzyO7CXA6c+HZO/mM+F4wVTPTsGo7bXx8XvvCESI+ivc
	 qTcA5foiINXVI23QzAaE7EPtyt30/bTHfzzSMMuyg1XP/M5kFIzHh2DcFamQj6e3PQ
	 snPxEbvaFOO80q6660dsMEXIm2xLBBaiHXS5hkON5EAi7qE5kDvkHj9wSIQVspU808
	 /1uHNpOW04E/A==
Date: Tue, 29 Dec 2026 09:23:38 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Andreas Kemnade <andreas@kemnade.info>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Andrzej Hajda <andrzej.hajda@intel.com>, 
	Robert Foss <rfoss@kernel.org>, Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
	Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Marek Vasut <marex@denx.de>, 
	Aaro Koskinen <aaro.koskinen@iki.fi>, Kevin Hilman <khilman@baylibre.com>, 
	Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, hns@goldelico.com, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 01/11] dt-bindings: display: panel: Add panel for
 Epson Moverio BT-200
Message-ID: <20261229-hairy-blue-seagull-af8556@quoll>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
 <20261228-b2-panel-via-bridge-v2-1-d33db8c0c0b5@kemnade.info>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261228-b2-panel-via-bridge-v2-1-d33db8c0c0b5@kemnade.info>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 12:09:54PM +0100, Andreas Kemnade wrote:
> The Epson Moverio BT200 has two DPI panels with SPI control
> input in its glasses. The chip is unknown and not feasible to
> non-destructively find out more, so just add a more generic
> compatible.
> 
> Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
> ---
>  .../bindings/display/panel/epson,panel-bt200.yaml  | 52 ++++++++++++++++++++++
>  1 file changed, 52 insertions(+)
> 

Feedback from Sashiko looks reasonable and I do not see it being
responded to. Dropping from DT Patchwork.

Best regards,
Krzysztof


