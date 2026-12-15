Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39990606A322
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 19:13:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4JatnZo5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PK9inmB8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zQHhk0jS8g67kZiLjbX656cUwAmIsctWM1A5Qg7lBz8=; b=4JatnZo5RR616fjvkKVN9oO69J
	LFjFNHnuMfiTmy933LNag+J83qAp4pw7CWMrLiD946wbrti6qCRp6PXt0Co8+oxAx6Ahi4xnG8+TM
	vBkPvFBtwflK99OIsHtfddwVOfOsMgT7XRMhlTIwE7x8nWHqpAHchqqDfod5kYE2mtHvbrcSbnsFI
	KTMEF9YsIt3lt+C41hMoiCA4B8UpyYgL2z/Xrhh/qvTCsCZhXnPhhqwMVMVwxmrekkrRDrgH+i64Z
	JgRiCs+lsUM8JGVCvlwgxN9XodISmidyqWEKltZ07KzUspG6d2h5Y3vSmhlT/pG2kSyRHzte4sVp5
	gWvTegsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXxQ-0000000BR1L-1B44;
	Tue, 15 Dec 2026 19:13:04 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXxP-0000000BR0z-1PAJ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 19:13:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 80BCA61342;
	Tue, 15 Dec 2026 19:13:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C2671F00936;
	Tue, 15 Dec 2026 19:12:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361982;
	bh=zQHhk0jS8g67kZiLjbX656cUwAmIsctWM1A5Qg7lBz8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PK9inmB8fH8bWY0n4SnTcouFlNgiVb1NaisT4cnSSLSoLDSiVroVa0lW9ybgi9vVW
	 X5Ys/vkN709zqZgvWuNkGm52Gx/6V9bE90eGGGoGcmsulxOHgOFNj2Fo+HVyEF4SLO
	 XWRm0cPp9kDW3EzWIFDkhufMc1GG8+d+rTko8L5M+avWt8iUNo8ixubugTiQN8xgpd
	 zKqXPTIjhFFT5wFrrYv1e3yLufzy/EaCWLWolXsqXFgDY58Mg/6e60Pq2xuq4eQ+v3
	 Rix+lZyQ/ODoHjgZdSykkcnXtX6zhT5Sroj+S9ZuGgMcQGDSgoyEHMJCZG7pefEsSY
	 D2fHPK9uIDG7g==
Date: Tue, 15 Dec 2026 19:12:56 +0000
From: Conor Dooley <conor@kernel.org>
To: =?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
Cc: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Juan Yescas <jyescas@google.com>, kernel-team@android.com,
	linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Vincent Guittot <vincent.guittot@linaro.org>
Subject: Re: [PATCH 04/11] dt-bindings: mfd: samsung,s2mpg11-pmic: Add meter
Message-ID: <20261215-luckily-abroad-fca7305636e4@spud>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
 <20261215-s2mpg1x-odpm-v1-4-4e28d6b77caf@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="poc8NzjJu2KKVWlB"
Content-Disposition: inline
In-Reply-To: <20261215-s2mpg1x-odpm-v1-4-4e28d6b77caf@linaro.org>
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--poc8NzjJu2KKVWlB
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--poc8NzjJu2KKVWlB
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayGROAAKCRB4tDGHoIJi
0oqjAP97XGEtR9C92HOh8KEBgWuk6bAjD5WxpkgBNvjhqKEfBQD/RYVyGuQ5hW34
4esNKyUoLo59G/D1G0aFJINCCVy2vQM=
=rgkk
-----END PGP SIGNATURE-----

--poc8NzjJu2KKVWlB--

