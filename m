Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3FAE606A333
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 13:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PEvfXiU3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=owxm2728
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jd5MW/s+1a7s+r3+0823CV3PsmIu8J/vyAMrqknw+rU=; b=PEvfXiU3fHnPhoQKVdZPJvhhMV
	Aug3BNE47N6zrysCE/vHcgHS24FZo5s5WrHvKdfrodRYvA7bk06Q1sg/UsLOA/UM8Mv+3v0Yd4Ttx
	OUxWHDvi3oyxjfGXxTfnOJ/lbidJYsIRFQjkzlq/DvpJIYFePLK8HOveUoXLB/ALN8vUdP8Npsoea
	bTGEjmAWxBexGuh8mqY4yWOD8FtwSvXwMT15FB14qpT3iw3LhaP/sIvL4zIRpdPKqvk3824hmmPGa
	9JUNqKf0z5ZKqM8Xa7y5ytVvUGGxeSlXifinCAF/zMRxuotw4GJy9rwJKLa5bGROu1QNqRyd/svhx
	69i7cYoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZpwY-00000002U5t-47CG;
	Sat, 05 Dec 2026 13:36:50 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZpwX-00000002U58-0gZz
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 13:36:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3C959601AC;
	Sat,  5 Dec 2026 13:36:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 718CD1F0092B;
	Sat,  5 Dec 2026 13:36:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796477808;
	bh=jd5MW/s+1a7s+r3+0823CV3PsmIu8J/vyAMrqknw+rU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=owxm2728ysjcyqt5FKNGG02/+6B0XxjNIKMpE6jl9UHHrXzgTmZZ+JlJEAOVE1t3A
	 SVUrdSQnLn1hZata3bIO8YDJxbpmMZK5i5BQEw9L6L2viA/1M1b7CignD8Q10YL+s3
	 ecA81IXbv6tNR6w+XGVYikOdrVVET0vtk4ojZJIQfqDFvweSAWLVilNLqGQBbA7s8j
	 xuhtjDrBrpi38QJJ2NGpszt4dUv38QJFLQl97qwWlwM13oy3GSQXlHtgZkqIowYWGo
	 yJbAWifxwSahXqcQ+2jWESO0R/iCn+jGw9PeH3c9NT49809qfXeTb884pN2aSMOyaL
	 rZ5sZTc42woJQ==
Date: Sat, 5 Dec 2026 14:36:45 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: John Crispin <john@phrozen.org>
Cc: Ray Liu <ray.liu@airoha.com>, Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	devicetree@vger.kernel.org, lei.dong@airoha.com,
	Linqi.zhang@airoha.com, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org,
	Rajeev.kumar@airoha.com, upstream@airoha.com, Weifeng.xu@airoha.com,
	zhengping.zhang@airoha.com,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v2 1/2] spi: dt-bindings: airoha: add AN7589
Message-ID: <axQTbY-KPH022gns@lore-desk>
References: <20261204185823.3797250-1-john@phrozen.org>
 <20261204185823.3797250-2-john@phrozen.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ZYQMGtJRxLsHdnEM"
Content-Disposition: inline
In-Reply-To: <20261204185823.3797250-2-john@phrozen.org>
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--ZYQMGtJRxLsHdnEM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> The AN7589 SPI-NAND controller is the EN7581 one with DMA addresses
> wider than 32 bits. Document its compatible as a fallback pair, like
> the EN7523 one.
>=20
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> Signed-off-by: John Crispin <john@phrozen.org>
> ---
> Changes in v2:
> - Use the subject prefix of the subsystem (Mark).
> - Add the Acked-by of Krzysztof.
>=20
>  Documentation/devicetree/bindings/spi/airoha,en7581-snand.yaml | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/Documentation/devicetree/bindings/spi/airoha,en7581-snand.ya=
ml b/Documentation/devicetree/bindings/spi/airoha,en7581-snand.yaml
> index 855aa08995b9..e8f73115e7a4 100644
> --- a/Documentation/devicetree/bindings/spi/airoha,en7581-snand.yaml
> +++ b/Documentation/devicetree/bindings/spi/airoha,en7581-snand.yaml
> @@ -18,6 +18,7 @@ properties:
>        - const: airoha,en7581-snand
>        - items:
>            - enum:
> +              - airoha,an7589-snand
>                - airoha,en7523-snand
>            - const: airoha,en7581-snand
> =20
> --=20
> 2.34.1
>=20

--ZYQMGtJRxLsHdnEM
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxQTbQAKCRA6cBh0uS2t
rDRUAQCUOOJZ9tiG4enw/sYnou6k/sMuX3KXmOrMi9m2Hvxt8gD/aZtzRgzFem0f
KweBnW2MKrm6WXGJcEhsgfj4C/5bjQU=
=Ocsg
-----END PGP SIGNATURE-----

--ZYQMGtJRxLsHdnEM--

