Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E470D606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:08:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lYtNXCd4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghYHisx3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jSVUM50IIZFvouJ2zVUm3aywu+6w9ByZEZdUkyG+H8M=; b=lYtNXCd4UNPvl9UbhMnyIIs/6Z
	K7Tv6/QAi8RRBlFQ4+zeXaM45vxiQ95rvkZrxCdzSaqZHGXQ29k8NTwh63Rp58xiYO3/L/z5/koVW
	bS2sXSXiprLOJtbOX449/bxI3bRHLrWrfRfFaOG/tW0wqguQzu+zM6j+a5ed5tRjd8o3RLVyGYFrv
	c0HGlFxSekCalVS9U/Bg+uGcSqphRFXLc/mP6kbHXtCSHlwoECzTYwntkNvl6HUUkRX1c8QFoAtS4
	JnmegTbZDmKyZsACJGoSFt4f+DnJ5CEPv/phCeliDU/avyq4REf7mN71opPHHnirbclAdykwrCRc0
	ynvMCf8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwqG-00000003mFa-44Di;
	Mon, 30 Nov 2026 08:34:32 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwqF-00000003mF0-0bzd;
	Mon, 30 Nov 2026 08:34:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 4FDCA61D21;
	Mon, 30 Nov 2026 08:34:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1040D1F00897;
	Mon, 30 Nov 2026 08:34:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796027669;
	bh=jSVUM50IIZFvouJ2zVUm3aywu+6w9ByZEZdUkyG+H8M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ghYHisx3jA7hkSrKNqY0MfAIzpYe9F3E+esVwnG/AtnNobR91e9SJc1WcEBfTI1ix
	 nlEHqXAZ03zKnki6yTeyQ+RlZdcLsIoYKpSBw8p8f763nrVQZJ+PImO5N/GeDks3cy
	 QQjVjOFGMnhYSwuo8iv1xtYOMKVwqKL18ZwgVE9d8GfGmCl6z7qMZIQI/ykyZx3lnR
	 MQDApJHflsnGvBpo1VxY0ZE9WCkx7nFYd2FaOBrU3oxOygeDkLMRpMtkz4d1M70rxs
	 iGChiR/UqKBxAWpgW0PBcf0IF8aeiEukfyOXhBEX7T2yspzVAaeOTbCPd9p+OFedO9
	 NGm6h6bDIfAgw==
Date: Mon, 30 Nov 2026 09:34:27 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: xianwei.zhao@amlogic.com
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org, Junyi Zhao <junyi.zhao@amlogic.com>, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, Alexandre Mergnat <amergnat@baylibre.com>
Subject: Re: [PATCH v4 1/4] dt-bindings: pwm: amlogic: Add new bindings for
 S6 S7 S7D
Message-ID: <aw00y9WBIB2ZnMcR@monoceros>
References: <20260827-s6-s7-pwm-v4-0-d28a2015177d@amlogic.com>
 <20260827-s6-s7-pwm-v4-1-d28a2015177d@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ltxi6tac5qrjy357"
Content-Disposition: inline
In-Reply-To: <20260827-s6-s7-pwm-v4-1-d28a2015177d@amlogic.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--ltxi6tac5qrjy357
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v4 1/4] dt-bindings: pwm: amlogic: Add new bindings for
 S6 S7 S7D
MIME-Version: 1.0

On Thu, Aug 27, 2026 at 08:40:10AM +0000, Xianwei Zhao via B4 Relay wrote:
> From: Junyi Zhao <junyi.zhao@amlogic.com>
>=20
> Amlogic S7/S7D/S6 different from the previous SoCs, a controller
> includes one pwm, at the same time, the controller has only one
> input clock source.
>=20
> Signed-off-by: Junyi Zhao <junyi.zhao@amlogic.com>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
> Reviewed-by: Alexandre Mergnat <amergnat@baylibre.com>
> Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
> ---
>  .../devicetree/bindings/pwm/pwm-amlogic.yaml          | 19 +++++++++++++=
++++++
>  1 file changed, 19 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml b/Doc=
umentation/devicetree/bindings/pwm/pwm-amlogic.yaml
> index c337d85da40f..93fa97f4011b 100644
> --- a/Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml
> +++ b/Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml
> @@ -37,6 +37,7 @@ properties:
>        - enum:
>            - amlogic,meson8-pwm-v2
>            - amlogic,meson-s4-pwm
> +          - amlogic,s7-pwm
>        - items:
>            - enum:
>                - amlogic,a4-pwm
> @@ -45,6 +46,11 @@ properties:
>                - amlogic,t7-pwm
>                - amlogic,meson-a1-pwm
>            - const: amlogic,meson-s4-pwm
> +      - items:
> +          - enum:
> +              - amlogic,s6-pwm
> +              - amlogic,s7d-pwm
> +          - const: amlogic,s7-pwm
>        - items:
>            - enum:
>                - amlogic,meson8b-pwm-v2
> @@ -146,6 +152,19 @@ allOf:
>          clock-names: false
>        required:
>          - clocks
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - amlogic,s7-pwm
> +    then:
> +      properties:
> +        clocks:
> +          maxItems: 1
> +        clock-names: false

The clock doesn't have a name? It's fine for me to keep as suggested in
this patch, but maybe it would be cleaner to state a name just to make
it easier to match to the reference for a human?!

Best regards
Uwe

--ltxi6tac5qrjy357
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNNRAACgkQj4D7WH0S
/k6cPgf+IPU1Dh1CByuZ5tM6tH3lDv9h/WNAq34eEaDgxTz1HNKUSVcGKzJTa9gu
pzfD4VPwm0nYN5Diuavljnx7VEp/jOJeZtaQtwl6HjN+s7CnXSp4BEt8Y963vM+Y
QHndQzLGMt+Lmlxpedl3opG03Bq+B2iM2I22L/2fFt4R2ptlwK5KUyHo1x7YP65y
ld352Oq0upiSheO36nySDLsq8Gr6gVz/XEiwqp5gP6piFHtxS0nPjeSTSfq84/bo
mTyo0jpqW3gu/YKGnhDi+txaSHm33GyaH66ipV4ne6j2xt6V6Ht9A05BhUpTp+so
ocgFRmq4ATmuHgntJMetLcwuEad7SA==
=TqpB
-----END PGP SIGNATURE-----

--ltxi6tac5qrjy357--

