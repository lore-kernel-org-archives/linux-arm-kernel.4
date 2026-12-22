Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7747D606A6B0
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 11:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tNiEYc7+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TeNFztTH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Vo28uPa4fJrzcUSi0ZJQlSp3ar/XdTp5J5nVM/J7zWw=; b=tNiEYc7+uVV8FXfaGaEhDW7PKz
	Z7qec/lRvWU1Jybc7HZ64Y/cFECnfxLxQ23xoVpZj2UmCsmkJbQEdXUJFV1xpCVuV9yKAA1LyGeZw
	IpnuhS0COhhx5+MYkrPIhh5CGwIEeZIRGHKoNB8w3vdIXz1cJ26jLEahbhkpAm2DyxSHHDo4iMMMj
	9Pq9EuSuNxBBNZ7Iq+NcsmkqYfScSOzcs8yj9pBQhL+uVjOxfbGfnFBgQqH1/IwJ6cv6JfiQQWZpj
	HP8WWsghTW1/I2LJmMJimmzJBhUVASzDikzYf3aDPCAa6MHvYIjIJltJ/5eCFHzbpt8k9n1LWJbjA
	Wslm9JWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyB4-0000000AYDB-1Caw;
	Tue, 22 Dec 2026 11:37:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyAZ-0000000AXiI-3utX;
	Tue, 22 Dec 2026 11:36:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A5EA144380;
	Tue, 22 Dec 2026 11:36:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D89701F000DD;
	Tue, 22 Dec 2026 11:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797939399;
	bh=Vo28uPa4fJrzcUSi0ZJQlSp3ar/XdTp5J5nVM/J7zWw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TeNFztTH9BckuYy12vygxa6qlEuK3ZP/Xgq8Ax1UtfBpjBIFiXoG/sEp9PENNjU6/
	 XleyT909Mk6IBfCD03nFodrsGzBOvlzz4RL237xqmobK1BxdyZRyKVQgEe+kMe4yNz
	 COHPtRICMn5dDFS4tIM793KzUWr2eK3cGGegEL9Q+ubwI7RMaQVlsBDI0SEreVAooI
	 3DnwDfgr+XoQ2Lfmf6G1wXKFTrsw5JR1sh/MnGShcCZd2EBmbULaXLThIDtjODuWsO
	 O8u+cN7lVP2d6VMa9GHX++4qyxE7wrBFr+/TlCOAB4IMYTUVTTAjWKWUviLTISMNvB
	 zzRZL1jwby8/A==
Date: Tue, 22 Dec 2026 12:36:36 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Philip <dieselnutjob@tuxtab.com>, Andy Shevchenko <andy@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, David Airlie <airlied@gmail.com>, 
	David Lechner <dlechner@baylibre.com>, Heiko Stuebner <heiko@sntech.de>, Jagan Teki <jagan@edgeble.ai>, 
	Jessica Zhang <jesszhan0024@gmail.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Rob Herring <robh@kernel.org>, Simona Vetter <simona@ffwll.ch>, 
	Thomas Zimmermann <tzimmermann@suse.de>, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-arm-kernel@lists.infradead.org, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH RESEND 5/7] dt-bindings: iio: accel: Add MEMSIC MXC4005
 and MXC6655
Message-ID: <20261222-cautious-jaguarundi-from-tartarus-b2b50f@quoll>
References: <20261220223720.483103-1-dieselnutjob@tuxtab.com>
 <20261220223720.483103-6-dieselnutjob@tuxtab.com>
 <20261221192808.0eafbe56@jic23-hlaptop>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261221192808.0eafbe56@jic23-hlaptop>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 07:28:08PM +0000, Jonathan Cameron wrote:
> On Sun, 20 Dec 2026 22:37:18 +0000
> Philip <dieselnutjob@tuxtab.com> wrote:
> 
> > The MXC4005 and MXC6655 are listed as trivial devices, which rules out
> > the mount-matrix property that the mxc4005 driver already reads and that
> > boards need to describe how the sensor is mounted. Move them to a
> > binding of their own that allows it, together with the optional
> > data-ready interrupt and the supply.
> > 
> > Both parts have a single supply pin, VDD; the I2C bus level (VIO) is
> > set externally by the pull-ups. The supply is optional so that existing
> > device trees without it stay valid.
> > 
> > Written with the help of an AI assistant (Claude); reviewed and tested
> > on the hardware by the submitter.
> This AI tool use section now belongs under the --- 
> > 
> > Signed-off-by: Philip <dieselnutjob@tuxtab.com>
> 
> Sign off needs be a recognisable name. Whilst it doesn't have to be a ful
> legal name, there are a lot of Philip's in the world. 

It has to be a known identity, so if not full legal name, then known
identity requirements are applicable (e.g. signed key, vouched identity
etc).

Best regards,
Krzysztof


