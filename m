Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88827606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:06:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=baZfEf2a;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pnnp3luF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2ToZ5v+9i5feXH10ad/6QTsUnUPFE7iPeHJt9TN7RJ4=; b=baZfEf2ayVWTjI4hXYVNNb7b5r
	UDYLSmQs9To8+EFuWA0WkQ5nvn/41PLHYmZlRrqFQs1pI0kOx42AZweXRNJid9TAfBM/lELtzdN/t
	7Ys6pyUxaGkD4LLMvFnNWBmYEcIPj3ZRQYPrNc7LgzHRa/+bz5MGiRA8M4bHBnWUiBPw3K8D0nAAX
	NiWg4ugUEzVXM3QGbiDEY9gcFTyNsMS1SBd5+wjp5amXR/EWA5yVWG9Yl9LC8XYzg0zTOqgXFb411
	kgSFt+SIMIrjOzCJALM1wuiF7iGV4YSBgw8rcJrkq+wOH79e8iX7+q0uIbBbyAyxqXSE/hM8vvBQa
	YVxDcxCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeyV-000000079ff-2ZGL;
	Mon, 07 Dec 2026 20:06:15 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeyU-000000079f8-2lYu
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 20:06:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1B3216245D;
	Mon,  7 Dec 2026 20:06:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50AE31F0093B;
	Mon,  7 Dec 2026 20:06:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673973;
	bh=2ToZ5v+9i5feXH10ad/6QTsUnUPFE7iPeHJt9TN7RJ4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Pnnp3luF7ka9skMZ7Wum196vOmxLTi9nMlncssRlIVzgj8EyhmITWuAq62zxaHByu
	 T/BR1Exo/Ye5NjFwa5X3i3H2UeZ7Mt94k92eYiCPMKIKxhI1MTA5ZWR/h5IpCR1CKQ
	 GTVGqqO4e6YmUVf3LNJ6Wg6BNktzUzMDFoxP+Tzi47lNU1MbykfilfKY7Oi1Cr4gnJ
	 ZfRadWMg/SYJoZU+71i1D6d6LO2KFrIICm1LUQzwSmbgPgXIB7W2/oZ9No4HXxp966
	 mOrrXsQeYu8epFEC3/NeEuQ9PWbEdvDlGCxlcmfjhEDzwzFmIECnCB0PmkAZd7YrMu
	 8xnAvGzDjrN9A==
Date: Mon, 7 Dec 2026 20:06:09 +0000
From: Conor Dooley <conor@kernel.org>
To: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Srinivas Neeli <srinivas.neeli@amd.com>,
	Michal Simek <michal.simek@amd.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	git@amd.com
Subject: Re: [PATCH 1/3] dt-bindings: gpio: zynq: Add Versal Gen 2 GPIO
 compatible
Message-ID: <20261207-procurer-demeaning-aa0fc2d92b7b@spud>
References: <20261207-gpio-versal2-v1-0-6339011e1fc5@amd.com>
 <20261207-gpio-versal2-v1-1-6339011e1fc5@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Dn4E/c9T2gN8h6P8"
Content-Disposition: inline
In-Reply-To: <20261207-gpio-versal2-v1-1-6339011e1fc5@amd.com>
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

--Dn4E/c9T2gN8h6P8
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--Dn4E/c9T2gN8h6P8
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcRsQAKCRB4tDGHoIJi
0gZMAP44AW+kk4y6JtEyzFsXp12lp/TGzToKlfKggZ5pYCsALgD9EhlukNNakdGB
iMqHr+NING+/9hmuAUR4KY5Xj0Qh3Qk=
=tBvg
-----END PGP SIGNATURE-----

--Dn4E/c9T2gN8h6P8--

