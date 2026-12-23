Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB5B9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 00:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ljI/SgfN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZATmO1UK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rXjl1K8UnmGtfQ1lXiy9axjZFshdz2ajaG8AWp+4SS8=; b=ljI/SgfN+35VD5/Q8NM8n21WxY
	xWvOA9NZ66brXuso2B+5sesECufAwIT0LtdjROm/i7PxTIo24HPJ4AvRiDHCWlXUItXy4hUqwuq4N
	yGpStgdBj0gEXTEFjInWM+fyRGBrhN2OxNPMDaBXT6FBTHa8uKElU6+19jKQtQFuQ2MtFYI3V9irL
	h8+MiORP3qoVphDXoZA0evKiHQMMMw4Wn3nPRqCHP0njMA+z9+iNaTkD/x5I4k4U9xj59jB+E2BYY
	+QAiqWiONhD1o95bl5Wk6uBl0GcktXRvpulwrqfV9yoamG8FBCGr9M5tEWSmGzOqsFoqQB7i+Gem4
	XSktz+8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg9zz-0000000Boao-0hyM;
	Wed, 23 Dec 2026 00:14:31 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg9zx-0000000Boai-3WWc
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 00:14:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8D80660576;
	Wed, 23 Dec 2026 00:14:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25A521F000D9;
	Wed, 23 Dec 2026 00:14:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797984867;
	bh=rXjl1K8UnmGtfQ1lXiy9axjZFshdz2ajaG8AWp+4SS8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZATmO1UKlaJUa6kAnsS+M+RFE9QD1Erf+Xev0HiwPr3GW8KnNt9e4+J7Pm4M6fk5U
	 +IqH5uDzzufjg7F4UyVSVqkJ2pYibENt6g5UxBSib2sYXum3waNL4W1A0puF+vPyLK
	 G8E2Q3s1t7+yMAU2MbGKAQiqcvT54szu5WAOOudbgnKxo2om4d7IWdKTNSYBhDYi/Z
	 3oCF9bOcqcvXhZYYZqE4Ipw+wsTkmil+fMYGQYj2BPa5V3OS8jLcUH47FRSrRarkSC
	 dWtI10L9yxiCvXnnIhPbPHAjMuTdmpHKHnJD5oLJnrO53fBZhRMwThZD9pTONY8KwM
	 5W0cEvVO6jR/A==
Date: Wed, 23 Dec 2026 00:14:19 +0000
From: Conor Dooley <conor@kernel.org>
To: Olivier MOYSAN <olivier.moysan@foss.st.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org,
	linaro-mm-sig@lists.linaro.org, linux-sound@vger.kernel.org
Subject: Re: [PATCH v2 01/11] dt-bindings: iio: adc: add stm32mp2 mdf filter
Message-ID: <20261223-stalling-dropkick-5cf105b19767@spud>
References: <20261118-upstream_mdf_v2-v2-0-7939d3c3720a@foss.st.com>
 <20261118-upstream_mdf_v2-v2-1-7939d3c3720a@foss.st.com>
 <20261123-barbecue-trickily-4ae8d9f01b3d@spud>
 <a11d734e-3c08-405b-86ac-96cc10bd6a34@foss.st.com>
 <20261203-acuteness-front-db9dccc3746e@spud>
 <6c9a9a78-efb2-462d-83ac-459335fab323@foss.st.com>
 <20261217-slip-perplexed-232c0536bfcd@spud>
 <c209f2d7-ea8c-41de-8fb7-583637a8e782@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="WWJNe//OjSwAjgw5"
Content-Disposition: inline
In-Reply-To: <c209f2d7-ea8c-41de-8fb7-583637a8e782@foss.st.com>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--WWJNe//OjSwAjgw5
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 22, 2026 at 10:38:14AM +0100, Olivier MOYSAN wrote:
> Hi Connor,

Just FYI, I am highly unlikely to respond to you this side of Christmas.

--WWJNe//OjSwAjgw5
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaysSWwAKCRB4tDGHoIJi
0gJ6AQCEuOxKuEfnWSV9Q0pP9unp8yTCa9BxIsm6KWh6ydjfcAD/TVa7Ig7CkZZC
7afbcIaF+dtVhFFF5DCuyFxyduY5fAo=
=PUOF
-----END PGP SIGNATURE-----

--WWJNe//OjSwAjgw5--

