Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B8E7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v/uI3Ajj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0WSUuT9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ciPS77XKPRL7tf/Zh4oFP8GaOZ9WfSBCnwx9T5EZXPo=; b=v/uI3AjjbEm9QPgenwH1/KBY6Y
	GBHecSsylwl7FViZ2gPGbZkDCRyGKNreDCalMiR4+v3PmXaTvYgo8/fCY1DLCOXgkMQYF3gp+tSti
	MczK35D5FQaxPouCU3UPXhsq27RAWSXK93sxL50inrmAvYY0p1/4kJ+dlFToa0cOI72f1JvcGlD/J
	5uWUNoSMxQrFxxV6JUPpxyNNr6Mq88U0pCOLcSjZpwrEQFSeP84ERU0ephea1nL/A03lwwsK57lml
	kLPKQVV+LPVXPGhWMdR+xGv7LbBsDusdcpQh3J4RtHzD7Zxx9wFqJEicZdN0MWtZJNzVr1RmXNuh4
	A+iY6VwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiw4-0000000GJ65-0ukQ;
	Thu, 10 Dec 2026 18:32:08 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiw2-0000000GJ5z-2c53
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 18:32:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 04AFA401C5;
	Thu, 10 Dec 2026 18:32:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 117271F0092B;
	Thu, 10 Dec 2026 18:32:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927525;
	bh=ciPS77XKPRL7tf/Zh4oFP8GaOZ9WfSBCnwx9T5EZXPo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K0WSUuT9LzFcZBhcTHgXQmu5nfP8cmWniuwWPTEgB4UZc2iw+z3E9XVSPvYSl1sMo
	 GkJ1CACCmusi138hTljn6rbYHE1zcqDD6e5WkfvdSkR7CS3uyMRotgzO/ozpzpBp+D
	 1/I8OAltvKooW9Ftvmo8RPzlq0kg/Qd3GodBU5P0g5Pn4p+D56LMbu9wBbd5XURyTP
	 GvIvG9aOCSczu8poM6auUqujOp1woS6CrSt8QOD/uhoKvtsvbUnf8+YFzc72w9WqZ2
	 hPY7parP9o+grNyRnbbOaqzGdlEPLSREA/rAtGBNmf97U6RWtyhB/47Cnt8NUuzDPb
	 kIPmQAspBxX0w==
Date: Thu, 10 Dec 2026 18:32:01 +0000
From: Conor Dooley <conor@kernel.org>
To: Christophe Kerello <christophe.kerello@foss.st.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Russell King <linux@armlinux.org.uk>, linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v3 2/7] dt-bindings: mmc: arm,pl18x: Require the
 peripheral ID on STM32MP
Message-ID: <20261210-moody-unwieldy-da05e25cf1e6@spud>
References: <20261210-stm32mp21-sdmmc-remap-v3-0-025f882cf760@foss.st.com>
 <20261210-stm32mp21-sdmmc-remap-v3-2-025f882cf760@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="szmRypIze5DQRTCV"
Content-Disposition: inline
In-Reply-To: <20261210-stm32mp21-sdmmc-remap-v3-2-025f882cf760@foss.st.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--szmRypIze5DQRTCV
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--szmRypIze5DQRTCV
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxrwIAAKCRB4tDGHoIJi
0kqbAQCezluLmrAIQTt1QeY0zmf8JKjItGXNRDnRXZs94qOVYAD7BHjxmb5HPkeo
D8uGzL7y6E9eI5udfEm3LJQ1stLZcwA=
=o8dT
-----END PGP SIGNATURE-----

--szmRypIze5DQRTCV--

