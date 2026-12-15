Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 315AD606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 19:12:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IWmPe9Sn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FHa3dtQm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t5uWmupkOHxgz6GC9TRB1sg86x3WN3Se5fPUrBsIu5U=; b=IWmPe9SnXPEbG1r5DNthweDKmP
	CTYkByIrB7g+3nTFcMYxid/zaiUT7/YBvRrk5XtGJVr3YMzHPxiHnqo9PF5ZXiG+PwgFDEnfHQZPo
	HmH8AM9Ly2rn9wmGyOKfeVKZBTjSXXdj6kMuRPxRfX50NF74MTsOeTsrSu5ESOaa05zut44dtKBBP
	kjCVuogh7kJY/K0lUPkTy5kVJWax0qKqMHJAp5MTv0eJrdHmPhXHotf24a0/Wo8Tef214u6Uiq4Rx
	Bvmb1BbNr9DNDEPz8mv6YDF8a4m+P1j2E/VJUTYUzt6/OE7EnGPFZqc45yxALK6i8jkFt3VbusQvL
	36n8C+vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXxA-0000000BQwe-0lGj;
	Tue, 15 Dec 2026 19:12:48 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXx8-0000000BQwL-2wPK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 19:12:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BC55C61342;
	Tue, 15 Dec 2026 19:12:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 953861F00936;
	Tue, 15 Dec 2026 19:12:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361965;
	bh=t5uWmupkOHxgz6GC9TRB1sg86x3WN3Se5fPUrBsIu5U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FHa3dtQmW86wHOlEw2895gsXGQ8ipfU/odsPZmxnWRsSlz/KfXswYo6BqStM3Gf3d
	 xnu1AMTToCE+SmlQZ2uop+LqhajoTewX7AqgoJQ4ItZOy/l6NMhYDUrplQLv997mSO
	 OhQNyjlozdoFKy7cmlssKzzv+G8Tj0U9WPwKa2DEURPvwKGchM8XL5GWmVhEk0GAdq
	 sJdYz/3lly8k1zoDjak6yWk5SyNOJXC7ati2VsCVWF5iDEEcBa6+TdDkC/qdbvbhgE
	 YjI5lh2jZNn1WCUOFjuaG3bmw3JBehu+wCu9NI2iBnonU36Wd5ISpAclO4ib0jJVH/
	 GmQ+dj0kiU9TA==
Date: Tue, 15 Dec 2026 19:12:39 +0000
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
Subject: Re: [PATCH 03/11] dt-bindings: mfd: samsung,s2mpg10-pmic: Add meter
Message-ID: <20261215-repeater-operator-d122b32bbe6d@spud>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
 <20261215-s2mpg1x-odpm-v1-3-4e28d6b77caf@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="zVw2fo7QQHW1oRRl"
Content-Disposition: inline
In-Reply-To: <20261215-s2mpg1x-odpm-v1-3-4e28d6b77caf@linaro.org>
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

--zVw2fo7QQHW1oRRl
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--zVw2fo7QQHW1oRRl
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayGRJwAKCRB4tDGHoIJi
0tKUAP4uOqfJntcoqOBGvfaJaQwbSE5QHseZ7HagSvSbUTQfwgEAv3hJYUFyUu+w
jYsGU4eE172EhaIIiN6qhnxLJVYjrwU=
=JHIE
-----END PGP SIGNATURE-----

--zVw2fo7QQHW1oRRl--

