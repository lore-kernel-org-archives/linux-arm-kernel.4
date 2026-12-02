Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B2C560A2614
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 18:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=evffKw/L;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VdRMD1CT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QImgy1NhtJZEYnPmoX0ucySHnvmTGx6NHN/qYzbQRbk=; b=evffKw/LrASP5mT6a2coQs6IC6
	ERy4T8HlvEkMqMUzrokAP39UcCUoRJojJOU6+QdI6oOPSo5tpg6yRSoXhCeeMx2T9UlpP08ZvpQHr
	6qdQDgwTTV+yDhgC7EKcvpPh9EvnOpXwOB3a6ik/xlxYObtWDDphbznCID9HyPXOLNMlnkDfNCmhL
	/Ti4wmk1hF740vEVPPRDpinxJCWr/lz9K2AEl74487JNdMRRxWYm3WTZRdTI3L9IPOrStaVjAMFCq
	MMtp7HSiGKNdDSLEzhTHe7B0EhCJQK12DB1WUR8/xCwouUrsE6ij5c7QjoHivQ7ik+BeTrhwxw6We
	v2/m3beA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYp73-0000000CY9S-25SA;
	Wed, 02 Dec 2026 18:31:29 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYp71-0000000CY91-0nyH
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 18:31:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C6B5B43F12;
	Wed,  2 Dec 2026 18:31:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E9221F00897;
	Wed,  2 Dec 2026 18:31:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796236286;
	bh=QImgy1NhtJZEYnPmoX0ucySHnvmTGx6NHN/qYzbQRbk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VdRMD1CTuGacy7FJjQKGRJ3zQFRyqF+65YXo+RyArRrgoZzog5RFKWPtg9AhTaQwm
	 h3lk/bg3ah/HeeJWoTumCrMyyp8zDqNADXJfP4MDXVa8IsmiqyykSuv9iBabXh3Ghn
	 jtr+Lv3JXE5GP8XzodynnPX1NNMOPHrKvnnEmlZmN5UO+CIcc0ZcCM+C2qKmfxvBET
	 0/JFngsei2wVdwgvgEdVLgUamPXY+3FUYfyyZ7RmKLiD0ATeWDoAtHZXBXg9vLP5N6
	 s7Yost5EynWpoS6b3Wt8pC1+PvocOj/3GX3Ye5ALh8Ymi7H58iVhx7+qRIc7N+KoPv
	 mqBYCmbkhFC5g==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id D008A356AA67; Wed, 02 Dec 2026 18:31:16 +0000 (GMT)
Date: Wed, 2 Dec 2026 18:31:16 +0000
From: Mark Brown <broonie@kernel.org>
To: John Crispin <john@phrozen.org>
Cc: Lorenzo Bianconi <lorenzo@kernel.org>, Ray Liu <ray.liu@airoha.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	devicetree@vger.kernel.org, lei.dong@airoha.com,
	Linqi.zhang@airoha.com, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org,
	Rajeev.kumar@airoha.com, upstream@airoha.com, Weifeng.xu@airoha.com,
	zhengping.zhang@airoha.com
Subject: Re: [PATCH 1/2] dt-bindings: spi: airoha: add AN7589
Message-ID: <6b435a2c-34f7-48bb-b08b-60f60812d3ed@sirena.org.uk>
References: <20261202180735.3591430-1-john@phrozen.org>
 <20261202180735.3591430-2-john@phrozen.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="9b9hliaOWJSO9c/r"
Content-Disposition: inline
In-Reply-To: <20261202180735.3591430-2-john@phrozen.org>
X-Cookie: A watched clock never boils.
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--9b9hliaOWJSO9c/r
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 02, 2026 at 07:07:34PM +0100, John Crispin wrote:
> The AN7589 SPI-NAND controller is the EN7581 one with DMA addresses
> wider than 32 bits. Document its compatible as a fallback pair, like
> the EN7523 one.

Please submit patches using subject lines reflecting the style for the
subsystem, this makes it easier for people to identify relevant patches.
Look at what existing commits in the area you're changing are doing and
make sure your subject lines visually resemble what they're doing.
There's no need to resubmit to fix this alone.

--9b9hliaOWJSO9c/r
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCaxBj8AAKCRAv73Ows9A4
iWK/AP9q7XfUslXRtxvhh3UaRrZ4z4Y8YaY8HwjzKtq4BVTJAwEAxXgLMKKtNefg
swdmPXxLa+u8b5eNXI0sCZZhy2PMFQ8=
=Mo0Q
-----END PGP SIGNATURE-----

--9b9hliaOWJSO9c/r--

