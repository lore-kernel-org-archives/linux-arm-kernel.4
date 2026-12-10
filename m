Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46742606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pd8tiiPw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbI/Sxdn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fJ2n259QYnENsDsKh+HKW0hk7zU+EDR05yxYP/cIC1I=; b=Pd8tiiPw8vykE36lykEcye/pry
	nS4C+XKOEtlc4wp+WpDepuWIPCYfk0sMLsJ3Mo+WBLPiFLkjS/0zRzEyp/6QfzYVL5VRfh+F2fHAU
	hY6icVj4fSIQ/UN+zYGvpmaFS4UUfInoYAegmZQ+XkMF7ZtO42hgynwrVHqSz2KEwh1UuaW8DMin6
	6F+MrjerWeP1THJCnLL+IjKV2nrewTfLiX/tEZ32Iktbdv686Nplnh1dc7cZjuMox+LVbzHTNRYSY
	sVpizXiljMbomPAiErGICVAyA0Kf/U1+w5o0kJ1kc43hvMK6rkeyxFTyqs7eQRaNCoIIiFLuHmjKF
	gvPXko9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiwX-0000000GJAW-1Ljx;
	Thu, 10 Dec 2026 18:32:37 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiwW-0000000GJAI-0Khj
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 18:32:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 872F444706;
	Thu, 10 Dec 2026 18:32:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DC581F0092B;
	Thu, 10 Dec 2026 18:32:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927555;
	bh=fJ2n259QYnENsDsKh+HKW0hk7zU+EDR05yxYP/cIC1I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gbI/SxdnkjLdN4+fB8Buv07y8l2kd8OCaUmonCuOtORIITc1nOvi1Nwl6btXlJGXT
	 ko/idkNrGprDTd1PnvUHInXY3+PWec4UXzqtGnangw+97RE9ReguZgfh0FbewXpchL
	 iw+JFZCWFacPzqJq11qmYicFjrTLYbb6L17ZHA30zH/xlyISSBCiOp+AZN12URxeLQ
	 o9N7I6vF01u7uIzRwdret6zRamm8/WwcFvs3FanyOVnwm2jzyCMm0Ms25sOA5dcl3m
	 3xGq/Pq81CpqqDmvtj2ipwETEceqZiDCsZIQwKpBHbzvcPc23k3+h47hV0Ow2dzUdZ
	 YcmVGHM19CJsg==
Date: Thu, 10 Dec 2026 18:32:30 +0000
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
Subject: Re: [PATCH v3 3/7] dt-bindings: mmc: mmci: Add STM32MP21 compatible
Message-ID: <20261210-lived-sliver-f04ca833666f@spud>
References: <20261210-stm32mp21-sdmmc-remap-v3-0-025f882cf760@foss.st.com>
 <20261210-stm32mp21-sdmmc-remap-v3-3-025f882cf760@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="O4zX9rx+rCP6W/T2"
Content-Disposition: inline
In-Reply-To: <20261210-stm32mp21-sdmmc-remap-v3-3-025f882cf760@foss.st.com>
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

--O4zX9rx+rCP6W/T2
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--O4zX9rx+rCP6W/T2
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxrwPgAKCRB4tDGHoIJi
0nxGAQDAsp+zrmuI/7OkMnPmUgCoOZ6POF1mgPEieoFsqDgPCgEAhP1wkqKBSOhQ
hEjvZ8Md95xkt9BGAMrE+9yDkax04wY=
=BrOV
-----END PGP SIGNATURE-----

--O4zX9rx+rCP6W/T2--

