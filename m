Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B57606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 18:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aHeWraiI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RLEoiojl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xMobrSjLYCopeEfva/4mHS0NddLBE5Vc0ls2uih/PEE=; b=aHeWraiI+TBOdATs9LbSI95V6i
	/K/VCEz9WCVQxRCKRwXfF70EHjPyteJ2HgcRo8LeWIRWIVeqCPdILvt+n6NfTbR1Zx03YoKxFgAoT
	4nztKOYmM+pQfBjl8Xuan0YOfP6SsR02hBIUZE4747nn8kwBgWOGxpbSULqnqoSAU9mZrf8TbbaxK
	DfmTC2yYpLSgfi57Zwr1Dyu4ahRMqAB9KT3++9hkm68bjpSyToObnQk+6WKfhXTXqp0JZkTNRwn57
	hEWEXBkQhfJHUCmQR1HBOrxMSRV9eDgmT7wKJ1SKNzclcsDzv+a2OWYF1x95xf3yqBSAzkiyoZqhy
	0Yklbb7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecwd-00000003QRp-1gqK;
	Fri, 18 Dec 2026 18:44:43 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecwc-00000003QQy-09xa;
	Fri, 18 Dec 2026 18:44:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7BBCC40AFF;
	Fri, 18 Dec 2026 18:44:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41A3E1F000D9;
	Fri, 18 Dec 2026 18:44:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619481;
	bh=xMobrSjLYCopeEfva/4mHS0NddLBE5Vc0ls2uih/PEE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RLEoiojl6QuKaf8w9/glsGUV14kmwdEg4Ujf+m1gcAfGWW8/EhF2LG50zUY4DTq2B
	 g0fVl7N/IlAJAZC5FG7KutYLYZr9sTyh49t2cE6KLUEerFrC8XPKhT/uIDYAcDr3vF
	 KPPV+zH/9amp5HujQCLxScUFrDjnhTG9hxycEeG27Vgqb1wi7eSiwQxO0aCWnEzscV
	 brBSLDT413F4sdxxPN8m/HsVEofcEum+Q9KOCUrokn+a/unApd0wv9H0mkPeLc1rSH
	 kCeiAYZcsDDy8B1sprPJfaggyEUiFi91YEIgm955aTVXJWXNFvbphbRviOufVpW4xz
	 gKdGWiKPvt9bw==
Date: Fri, 18 Dec 2026 18:44:36 +0000
From: Conor Dooley <conor@kernel.org>
To: ao.xu@amlogic.com
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 1/5] dt-bindings: display: meson-vpu: allow RDMA interrupt
Message-ID: <20261218-untimed-program-83de1e814a4e@spud>
References: <20261218-meson-rdma-v1-0-274311e2dcf7@amlogic.com>
 <20261218-meson-rdma-v1-1-274311e2dcf7@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="TobaypPxrBR3Lg7b"
Content-Disposition: inline
In-Reply-To: <20261218-meson-rdma-v1-1-274311e2dcf7@amlogic.com>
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--TobaypPxrBR3Lg7b
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--TobaypPxrBR3Lg7b
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayV/FAAKCRB4tDGHoIJi
0vaAAQCF4dJ/NSyDNzFg6DQa77Hef4Dybi3p0cok6m69j81aQwD/QGtDdv8pwBIQ
X4LtmGYD5D3DAhvL2OazSv7rsB5jQg8=
=oWMs
-----END PGP SIGNATURE-----

--TobaypPxrBR3Lg7b--

