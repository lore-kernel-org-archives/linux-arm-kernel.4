Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D600606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 19:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KJTUMoSP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhpYshfQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QjqT6RLqWh9U3Qxioc4sULwTuEv4LCsuXLA2ixRrD+E=; b=KJTUMoSPkjSjfHhOu6aX+ArjK/
	7MeFnDBh9s3tBp4ntMSQlZN3kIn+dy4szZ38HTVDjnRSBCMvR77qM23RWhtMIm+0BJ5i4HlG3CLX5
	Gb1kcCh7zuZjTjPNL8BPnWqsewS8pxaAAQzhNNzCxhIz82z7K5ROmy352gY20XgQFrQgyzr3XoUCG
	uSGVolj+QjR5ZdDdLsbr80WoGLH63Dmgr9gXNHqljXcPovap7zlPyqAlrtOfD+8Rz7j1VSPE8gdL8
	qPGV9Y37IcfY27iM7NCQK4FAA88Oaq+beHT1PHGtGQzfqRHeC20zj1dOS82mEWwaREr9A2gfkK1ra
	9TOqD8/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjNo-0000000GMSb-1dFf;
	Thu, 10 Dec 2026 19:00:48 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjNn-0000000GMSP-0cyK;
	Thu, 10 Dec 2026 19:00:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 77A026110B;
	Thu, 10 Dec 2026 19:00:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6539D1F00936;
	Thu, 10 Dec 2026 19:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929246;
	bh=QjqT6RLqWh9U3Qxioc4sULwTuEv4LCsuXLA2ixRrD+E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OhpYshfQ1qDp/aoAXVfI2nlvQXYb0wHOS6R7OIYdLwpYsuPS7KMADvV6YrQ0DpJX2
	 Xi7JB0YTGwwrgv2SP3tska0Q3QCe+61V/h4U+ahrqV1OPHfzuw6UMv+laN/AgznRAS
	 qsx/rGQZ7wh+3yWhzb7cMN+kKml35C2ibzmZNdaM0T7vipqWEzHLc+QQl5W6tcykc5
	 yJG2S8aVkbJetG0xa4E/ULcE3wG5Ml5sKUT4quFxI278/rqb1G8L7IwRlQPG8RrB30
	 CA34yIuY3Ez5VkjxPufCC6NQImUfBsGS1sEKI8NopAZAAd1rbk4xY5bKj2OrKCVYnY
	 JD2Z3u23Hco/g==
Date: Thu, 10 Dec 2026 19:00:41 +0000
From: Conor Dooley <conor@kernel.org>
To: rva333@protonmail.com
Cc: Yong Wu <yong.wu@mediatek.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	iommu@lists.linux.dev, linux-mediatek@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 1/2] dt-bindings: iommu: mediatek,iommu: add mt6797
Message-ID: <20261210-sliver-isolated-71a3da04c718@spud>
References: <20261210-6797-iommu-v1-0-773147f5c53d@protonmail.com>
 <20261210-6797-iommu-v1-1-773147f5c53d@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="9r35rmQS/I5OfP1E"
Content-Disposition: inline
In-Reply-To: <20261210-6797-iommu-v1-1-773147f5c53d@protonmail.com>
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
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--9r35rmQS/I5OfP1E
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--9r35rmQS/I5OfP1E
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxr22QAKCRB4tDGHoIJi
0jSCAP42H3CEhvK/EgCAshUemLkSczjnONKFGQG8rggHJjNwKwEA1eSCsAyjR343
AWtqKFXWQqHNjKeZW7a1gmC+Z4QWfwE=
=goO+
-----END PGP SIGNATURE-----

--9r35rmQS/I5OfP1E--

