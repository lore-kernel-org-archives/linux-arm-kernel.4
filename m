Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C285B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 23:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eRvxTsr4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XF6yrJWU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P7qx4Lzo6cmXMltSdfOr7Mo6zViLwDLzFlgcFqn43NQ=; b=eRvxTsr4F968HvkSX3TRWrnDWg
	8jUDZp1IZKxCo4UMR/+9/KR9OSlpn4DUfqHDwk2aSfqxPeh9aCXKzTqFlabwLeADc8LnsNE0G9lZp
	0KZ/RFUuwbhxvmP8tzMLtWmM3RJc8YIiRfwqa10DJYhMT/zGm2jHcCBsQvZUHOv3vRv9iOfP5wfJQ
	nTsXjTIBeNESd1W8V9QcFYgr9+KHv+IDu5FzEa7xP7EufxU/TmMuPY6qPdCQQTVBtXg7AXOn8vkwP
	mr+ST+do08xlJScW8J69a6rslAID8ZUCw5UeM17kqxHxxG0djvdIH5uIq8ogYvi00DdUF6Xf+S9J3
	lQLUuHAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgVTM-0000000EBJL-2REj;
	Wed, 23 Dec 2026 23:10:16 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgVTK-0000000EBJ6-1bJj;
	Wed, 23 Dec 2026 23:10:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AEFE540058;
	Wed, 23 Dec 2026 23:10:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5B4A1F000D9;
	Wed, 23 Dec 2026 23:10:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067412;
	bh=P7qx4Lzo6cmXMltSdfOr7Mo6zViLwDLzFlgcFqn43NQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XF6yrJWUCtrfoOVYMlSBooJZsHWI20gRm6t6sY6AuI32+DgWGKlEQzjuooqWe/2jm
	 Zgg6DFH1GVGmoeXgKKVkHJcHRPnf56RFpqdRv2bNXQlKx77csKg7VsEE2ci70sjgxt
	 9FXYD/f9b5/eJDduk3fEXBfRd/JHqprzY9iS/sa54D4tb4+YNevRckm/R4B9p1mHfP
	 fdSq0TgUjJaAGEMesP78+PnShFZEj7uMnuHVMoymaXJzP4+jnZj2NDoLYIBL/kzWmW
	 s1/wc6+sDR52uDyo4E1xci7aXApFkBEb/DwCOk8htHHouPgcD98icXCaxmrmkg34hO
	 7OZzdWSJr6VHQ==
Date: Wed, 23 Dec 2026 23:10:07 +0000
From: Conor Dooley <conor@kernel.org>
To: msingh2127@gmail.com
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: pinctrl: amlogic: Add SC2
 peripherals pin controller
Message-ID: <20261223-bazooka-mantra-61d57d5ce88e@spud>
References: <20261222-sc2-pinctrl-v2-0-1c5966113162@gmail.com>
 <20261222-sc2-pinctrl-v2-1-1c5966113162@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="CofbrvmRY4FXmN85"
Content-Disposition: inline
In-Reply-To: <20261222-sc2-pinctrl-v2-1-1c5966113162@gmail.com>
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--CofbrvmRY4FXmN85
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 22, 2026 at 09:08:20AM +0000, Mayank Raut via B4 Relay wrote:

> +#define	GPIO_TEST_N	86

Is this an actual pin?

--CofbrvmRY4FXmN85
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayxUzwAKCRB4tDGHoIJi
0hHjAP4vF7vz7gONsfb3/pK2WRXzOKDjf/W9it6h+wSTAe9BygD/bOSweVpoQy5l
sPC4W3rGpWf+ua3V4PkJaEk15HgnXQ8=
=SLF6
-----END PGP SIGNATURE-----

--CofbrvmRY4FXmN85--

