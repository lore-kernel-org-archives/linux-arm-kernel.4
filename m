Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BABAF606A6B0
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 19:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Sn6tQhiO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YnV1N/cl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BxT5o49HXea+iMWWUUHF49FkRfDOArFdfTrfLf7Calc=; b=Sn6tQhiOCuJF2Vrkf1qZSwsasg
	y5YeLMZt8lzxzgwhkU/Mr1ly0Ya++YvD0embU2n16FI6j73JmrucuTwBfTA4caZD8Rx1AGvJFWPC0
	jvdDT1xDAHODJEWh6h3vLJr8d7SPwoHVK/JybJQBMQrv5jRZNykwXTa3/U2uFv7yHLrdgVHC3tPy5
	EEsPlkFKvdKa2k9nSiTvNgLVAAoUSOC3SFv7AQD/NE1O3S21YAYxZ16qHTCnpTz4peLze3gfgr4go
	4/+RQCxuDZ6k0wFgDdiKO0KFBO8Px9wLowzchOHcKqVLHlXxz7braxgOXidUXlQbY1TG9Ol/oKap+
	5wKWGFIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHB0-00000000Fs4-39vs;
	Thu, 17 Dec 2026 19:30:06 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHAz-00000000Fq2-2IID;
	Thu, 17 Dec 2026 19:30:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4E99B45C54;
	Thu, 17 Dec 2026 19:30:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 287D41F000D9;
	Thu, 17 Dec 2026 19:30:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535805;
	bh=BxT5o49HXea+iMWWUUHF49FkRfDOArFdfTrfLf7Calc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YnV1N/clHRjTwmCaW+vl3Ntn8nQ7hhnZkai9ori1A/I68hw4XuBhLWprgi5Hxloyb
	 ShyHfVmPH5kn5rIQF1ON3Qiw31MH05zGgnhW6/t+9U+YtEXKw73X0P+a9HIr2FzVAl
	 VCoysrHOs3i6JdlD1iNBZBhEe5nnqzYkouk61L+2+0asnVQypnhgYp8B8D7fO3CXJG
	 2izxOxI+/474EQpfcTgluRXqINYiDzE7AD6UBDOsx1RfOjO3trdxYrTSfzn/1sxSaA
	 vAL4hQq4m/XBTbKFsRpNI1Zr910rwoXaqPp2VbZmzvRhzn9csEdxAc7EoKS8S2rc9S
	 oFv1k8LkoGMBg==
Date: Thu, 17 Dec 2026 19:30:01 +0000
From: Conor Dooley <conor@kernel.org>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Zhang Yinkui <yinkui.zhang@nanocode.cn>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] dt-bindings: arm: rockchip: Add YourLand CodeBook
Message-ID: <20261217-churn-proving-54f2996beaf0@spud>
References: <20261217165244.2284702-1-weihong.guan@gmail.com>
 <20261217165244.2284702-3-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="sYXkMDYtePlX/WIW"
Content-Disposition: inline
In-Reply-To: <20261217165244.2284702-3-weihong.guan@gmail.com>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--sYXkMDYtePlX/WIW
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--sYXkMDYtePlX/WIW
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayQ4OQAKCRB4tDGHoIJi
0vN1AP94vBzlHj9yyecgJe0OlHsQOICCEeunyCbpbMHvw9StVAD/bsSe6KRF7wF6
XDOQx7kkq36yhZxtGPCxkjoaWmxCYAk=
=KEmZ
-----END PGP SIGNATURE-----

--sYXkMDYtePlX/WIW--

