Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFC06606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1sfzplje;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpmniN2U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=plQL1SJo/hJxP3qriw8Avg0A29XCUV+s+UX50C+gMA8=; b=1sfzplje/Dod9nmpcjksgwViNY
	xpUGv4Q3OY1PyJ0SrRN0ZdLYKZDxeDBKS3fWnewiR7rAxkEoF29vHycXVpdQANzxV6G+WqgYBTzJy
	EFdImcVrLWgilThJrJh1P2t4LZAEBrCBscu7AcLMSdkzdkAYojO1mrEzNMw0EcwbSdhIAFLeKZ5DO
	wiZGgcUDVLCq55ym1uaFONL9FXAnqkx4j16DvczusVvf/WVojivz/zTiD2QK99ChcZ20pVr5eGT5H
	uN+71xIBqxl7ervUaHGgZUaIlnhGm4DZNClq+u57HApJJI7AVcWGnLJy9DHN5ncXF7ANbjAq44Bq2
	v88uG6qg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbj5T-0000000GKKo-3WaW;
	Thu, 10 Dec 2026 18:41:51 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbj5S-0000000GKKe-175x;
	Thu, 10 Dec 2026 18:41:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A49D64242E;
	Thu, 10 Dec 2026 18:41:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 454381F00A07;
	Thu, 10 Dec 2026 18:41:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928109;
	bh=plQL1SJo/hJxP3qriw8Avg0A29XCUV+s+UX50C+gMA8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QpmniN2U+xT5bSKnaw+PcLpiglE0BoEaQ6SmAh5KfAgwZk0A8Kv9MaqFYdz/6QpcB
	 EgZP12ezm/W9hUodi9UoJI2KaANZSohqaQJ78sPKTZy00aDox0wD4VovOv9Z84e+n7
	 ib3RU/egjdK30W+Tav67RhaqMupHRq/AeL12+nDhwA/dyD8o+eOWRtnZWJKT5mehZR
	 DtyyFw46+5VeTGitVYXuK3btVedTfl6aTH1j8Mll7qkqceYVPSa/FSLbLUysLtvX5/
	 gPuIKqKHDPv39waDsbfYvXg0M/EthPNPKDWgFKn5h413GYn/H47pmu7UdI8nnayXTA
	 H/9SrLVguvxdA==
Date: Thu, 10 Dec 2026 18:41:45 +0000
From: Conor Dooley <conor@kernel.org>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Weihong Guan <weihong.guan@gmail.com>,
	Simon Glass <sjg@chromium.org>, Jonas Karlman <jonas@kwiboo.se>,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: arm: rockchip: Add Luckfox Pico Mini A
Message-ID: <20261210-bulb-trickster-b797aabbd67e@spud>
References: <20261210130821.2029783-1-angelo.compagnucci@gmail.com>
 <20261210130821.2029783-2-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="gKLzKtHncHRMl93Z"
Content-Disposition: inline
In-Reply-To: <20261210130821.2029783-2-angelo.compagnucci@gmail.com>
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

--gKLzKtHncHRMl93Z
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--gKLzKtHncHRMl93Z
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxryaQAKCRB4tDGHoIJi
0uzpAP9OhW4otH7c0U7F2XIA8Yg+9xlVg3BtuyEkyR8yyt4TBwEAvaPhvWgmtVKl
zE8p+gwmXc6kdK8B6+i8f44rwSAD/go=
=WdXy
-----END PGP SIGNATURE-----

--gKLzKtHncHRMl93Z--

