Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54429606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 18:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lPQoyouU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DeKddyOc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MZxsCy7m2i2kvAuDr9/8qA8Vk0A4+hOgYhMUjA9tS9A=; b=lPQoyouUsTkM8bYDEQ7fB0neG4
	u6d3Bn2ZqV9mfuTUkSmPyjGJTb2SRD8LKry/vElscBCCNAjbAJJWZwKhsGZQg2DqnTsitk+6IEkiu
	U0un6RkTboeXQKrzsXddc4sbuCen3kyH0uJuFzBEFcv15iUEysWCgybEsCVSax+gVNjRifUc9Dr6f
	fbnDI0ktbyTrAYNVI/zJpx9L1S+V9t7igUukrjhMlEfI8zkFiZpjv5RxvKoG9KJZETzwWBvGmtuws
	hZv/R8bb8G+3BRWQmIy0yCZ9YLn/OEfs6ctgjEU22nHl2JVaZ7IfMCizLowtFMgXq1EEhfWIL1IPX
	Ui4YTaAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6HX-00000005fwL-1Tzw;
	Mon, 30 Nov 2026 18:39:19 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6GN-00000005fnA-2FvJ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 18:38:10 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4a42b34e930so9626429f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 10:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796063885; x=1796668685; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MZxsCy7m2i2kvAuDr9/8qA8Vk0A4+hOgYhMUjA9tS9A=;
        b=DeKddyOcOCeaOInGapP6XtQMEObYUUR2CuEEPXVZLPdFfCrkuDejZBx+mZwG6yPAHx
         oIsHTV/FzmBInAgiQX4CLco2YtGEpzzjE7hRN97qS4CSr2LLwBBKTY9fqxet06oCd7jE
         +wfXPiPLJ4VDSbYM1KnZ1gQ0EATn5RFBpH9BXigKZZvEz8ZgnRz4Jm17loXSWZ6mOik+
         yfrI5bZc5XA3yYjnQg9wMQlVCDoBEKQXmK2FTQXB4j9U672tCrtn0t6RhAHSQ3s/dcIb
         JfBDi54e/vFmjxU1BQdb+CBT0kJB0Aeb6AFluCS8u602C6GFCv2OP02sz8cv+kfZnedQ
         3k8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063885; x=1796668685;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MZxsCy7m2i2kvAuDr9/8qA8Vk0A4+hOgYhMUjA9tS9A=;
        b=zf5Dl56TrUDIbdECECvN8KlHujOZQkat6T3KvBhyqP6su+oBL+I+TEvDQexZl6+zjX
         Fv/3TFzkVIFWlncsMZUkzKdd39juQE5cmNgSkZkKbumjMNVwv+YROGyBS5gcRNWPA0Rr
         QetjY9WiMmMSIRBdVe4jJRvPBDPtzoO0dH4ZoHJ2D5YJIUjGylqCXw3oH4IrxRuOf6I5
         iOjzbcw0gVhA6gjU5l/glw5VT0VJKNW89lYKgkbPQTINJ/3XLNM2E+6o7KQprrUyRX/E
         n8wVJPQzFmKTIzaH5WmEralyXa5zAA5yZach4sg+rYDrzPEvyuiDWBlCp0zz4TTEals8
         1OQQ==
X-Forwarded-Encrypted: i=1; AL+hErF9rXzgx3zdVmbFJM2q6tG5reWgdxHDImqt5MkPLqJ+dgFBJBSgnwABjogvSRX9jBgQ9jhAXdlzQfdlcdHs1B1Q@lists.infradead.org
X-Gm-Message-State: APuU4Z/zCtWlMTi4J05MGOggWbkTPsAcu8i2qbdsy5nI1s8eOz1/Ntxs
	WqDi0e/tU7JJBgdf4z9qzRhonBwWylt9G4+Cnvc3BQ6r6g+KXA1mQL+c
X-Gm-Gg: AZFdTZe7LtEk+HqO31i0GuRwdG/OMpgG7ZTBzdfRu/8xGrOZVY8DHYNDVFrfU7Nl7yG
	Io1SKEkME0JwNzrezQ5g1d+gi4Uzm4j9RGTIHWrsotxDnbvk7iVXLqx5Ze71Brcrrag6/pZBPIE
	Y828AocxBlVgzgBv9WvI+xD9gS0DZKk929EDw5fEl3xlVu1w6uFBmRZa3pY/dUV+NdDrSZcQPvs
	b3rYJCePYzZQlRKgRDQQAZooR2KUHogNaipP2QdkVZH6QdLKXFWfh/UFVor+GvW8s2/gHUl+lVI
	cOP5vxtCswExRmFi+8L+LMnb5ggF3DayFGQlo2JLnkO0ZxSbOt1d07MRrlIN5TgceUEx3oXAEEZ
	L4KtjDkaUN/37mYeP4wVn3P2I0I3itPFff3lmVmZ9YdOKOVO/BGfpdwHjbsqdD5SJqSDOyr485y
	LERajXv1YyD5ggxpoeWJ67UX0Tf4OcL7OMfNq76DI1H5H2QZZihvfHbijejTz87gUX3YTHSdCWK
	rOfytm8P73QJT9ZNePAN1aRiaTlS9R/cx8NLpTShoYHe5G37Un1r3+3D9vQNu9aNcxhAuaIptCJ
	jVhKfodw+df8Y6VMm8WZQ94TBAOEsStiwRRsxA6fdatpbrh3OMz4DM3WgKAfPY4l25+59DSceCf
	X2IKxqpUtloVdmNvmflAbhUUNGOBg20S8maj71uYYt7VxFZxCeABQBXZWBiseZzU2FV9/Og5eSi
	I0uuMGsfUmPYmNLlWzClKXLLJZE39+OSJ0GtXF3ORJU81AbF9Izq3XoUnGd/tBnEWN0pzCxcZeM
	5Pfa0/+59YPO4TI+baXK+w28sS8kO4Jah0A7ku3zInUi3ZQb3S6mFxUH50cT7k=
X-Received: by 2002:a5d:584f:0:b0:4b9:8ac3:f5fa with SMTP id ffacd0b85a97d-4b98ac3f6d5mr36193133f8f.48.1796063885441;
        Mon, 30 Nov 2026 10:38:05 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net. [77.38.7.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bc8ce06sm63260587f8f.47.2026.11.30.10.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:38:05 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 linux-sunxi@lists.linux.dev
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Maxime Ripard <mripard@kernel.org>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
 Zunyi Hu <roberhu001@163.com>, Zunyi Hu <roberhu001@163.com>
Subject: Re: [PATCH 1/2] dt-bindings: arm: sunxi: Add AiLian MR-DHV3 board
Date: Mon, 30 Nov 2026 19:38:04 +0100
Message-ID: <quIurHd-R0WRtNR-ot2NWA@gmail.com>
In-Reply-To: <20261129172027.2410-2-roberhu001@163.com>
References: <20261129172027.2410-2-roberhu001@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_103809_259053_A18CC746 
X-CRM114-Status: GOOD (  12.92  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dne nedelja, 29. november 2026 ob 18:20:26 Srednjeevropski standardni =C4=
=8Das je Zunyi Hu napisal(a):
> Add the ailian vendor prefix and document the MR-DHV3 V1.0 board
> compatible string.

Before going into review, where can I find any info regarding this
board? Google doesn't find anything.

Best regards,
Jernej

>=20
> Signed-off-by: Zunyi Hu <roberhu001@163.com>
> ---
>  Documentation/devicetree/bindings/arm/sunxi.yaml       | 5 +++++
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  2 files changed, 7 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Documenta=
tion/devicetree/bindings/arm/sunxi.yaml
> index 28437c47ac01..f91c7f6159f0 100644
> --- a/Documentation/devicetree/bindings/arm/sunxi.yaml
> +++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
> @@ -579,6 +579,11 @@ properties:
>            - const: allwinner,mk808c
>            - const: allwinner,sun7i-a20
> =20
> +      - description: MR-DHV3 V1.0
> +        items:
> +          - const: ailian,mr-dhv3
> +          - const: allwinner,sun8i-v3s
> +
>        - description: MSI Primo81 Tablet
>          items:
>            - const: msi,primo81
> diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Doc=
umentation/devicetree/bindings/vendor-prefixes.yaml
> index 5471a06f93f1..80315fd860b9 100644
> --- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
> +++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
> @@ -76,6 +76,8 @@ patternProperties:
>      description: Aeroflex Gaisler AB
>    "^aesop,.*":
>      description: AESOP Embedded Forum
> +  "^ailian,.*":
> +    description: AiLian
>    "^airoha,.*":
>      description: Airoha
>    "^al,.*":
>=20





