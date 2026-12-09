Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC80606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 16:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KkmmjRtn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zhjR2u46
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=15FisAdfOte+U0W4smfN8hXCuktI5bnLGHLlg9KbEaQ=; b=KkmmjRtnLSoljTIqyGXz2wLIfo
	QRPUbzO3IBNQld+ksuxS/6cw8YV7PAkm4yXFVngfqFxbCszCnoe+fJSTbMROUhePAZ2SzZL3bGkaK
	F//1MkWn6HaZgOx33bufuBakDuT39kBk+vShAm6gH/bzdibtyvdcDnc5Nu4KHYxsWA2MH5EskHw4s
	Ba/p55xJ7uEBcdTLifxRs4ahFtyOwT+5/ipl0jFLV2ChE5TAw3UavmocI3IRcaQw+vHkUC3MobJla
	KBy0F4Q7KUQQvF/f30aVrR126+nJ0/or7siDW9pFcuClIkkmojJ+fj4f2Qm3wa8og7NSGOGSg5Lc+
	V+OT3yVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKfY-0000000CeWG-2SSM;
	Wed, 09 Dec 2026 16:37:28 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKfW-0000000CeVI-25v2
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 16:37:27 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1088497f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 08:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796834243; x=1797439043; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=15FisAdfOte+U0W4smfN8hXCuktI5bnLGHLlg9KbEaQ=;
        b=zhjR2u464wic8CTZoUJhCQyB+YBbnxURFMprND33j+lN/PSfyzKi3hvlGc2iboWt1n
         MQFP/ms30FetsCHud0ndpgbT87WaV5zpFAI36zgJjka+G5tr8XwjXw46po1sAqUrviSg
         /B+XuT7jyNbQ3rBZ4x0EexvuXawyEMUN5bblDDs+wV9oxHMWUf54dhh+BfJilSrZ7uEN
         ozZxaps4DDEZZs5kSi+5topEa5F6DoqUtff8JiRgfQ3clq/y4Oblj2mz9KpHh8CVGiJ8
         v4ffIy4L1mMYOw/kmwqFdC7IigUO7kFXxenaXY+IDU+e43opfmt7fESuDPZeBPf+P/bI
         Knyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834243; x=1797439043;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=15FisAdfOte+U0W4smfN8hXCuktI5bnLGHLlg9KbEaQ=;
        b=q7Jq9LQlcBQcbcKOaTilji3xmn+TzT5uIsNj66HY00l05DR8Pg6MMY6/2E3npqP6HJ
         k2XaBkirdHB1ZqiqQqJiYMaWzKvZsQ/IXimPiZ1/h68U56SM+PqXe2dhPhPMRrEArrKZ
         shUABQReF3ORy6qh2TJWbXLSIi5ONh9GyeOW/bVkNbQ/Yyn9CJQs78b3pD3/eQLB46jy
         3+gJ7xat1WyVgCRiN7fL4RKFW2edkZe1YqrUAOcvECIEmi0FJzfh49ARdEHlYLhamhae
         3PE5001B9Wjb5FF0gGi7Ps9ZGVvTk1gtt06Eva+PjLjOjT5T0ZcD57NQNrFXim+RfR+l
         EQ2w==
X-Forwarded-Encrypted: i=1; AL+hErG9xzj5ByMukelbmTGoMZgi0Cp1stSZVOpejGNKh54NlY7m+bqorlhCKqOvHfuzCVHCCx/+WWWx/evmlaepnMSF@lists.infradead.org
X-Gm-Message-State: APuU4Z8EtKjvXqHkuJIo4DvIaMH3ZKFgCKr+zan0OalqlDc1kIrgEece
	7O0XMAv7w6/qhVw+h7ZxEQ6NlZSyS7ZWxMdxV18N3XYlzH7LT095WrGy
X-Gm-Gg: AZFdTZeEGS2tU9McLSdfWxDnIBSs4Nun3M2kgiJsb/VMpw8VoULhzwwXNJOyjirh8sS
	qP7WHuC5R0TVepDEmIb7RThhH9V4jvR9Ko86VzULL3YtOfevy0WV+3+F23sXOdzwSH7GZTH7qpV
	zKqllb3SARnqVTb3uzYx8k1QFL25wx+Sd5pNDjA6w+7mqs73jVrTRnNtudLwARS8toQ5EQhmHM2
	HkUnHujPDVxkpNzEuw7ntLRclZrR6zB+ecbFMvvQhq5WX8qAPPXjR315OrPBEuevGJDvuDWlACg
	sT4hCLpDd5xGmMd4Kd0tp4ezqLechalzNdOQAUiDW+KOQUE/0MnTCi68wWWOXbNL95Rx7b2nACS
	PNtPvXGN9Q6vW+mEw0d2S0psLALpVJs9m9Mtd9P/svvOUwTB/GMowocWX3hy1HldF8iXk+6zyGb
	LFThUHI7G+E+MMltM60tdB9CHotr85wnR7fhjGxQrD1oGmUgNvCtCKaIj+dFFv0kCohaqIauS2h
	6STC+WdP/+OvsUK2+A2xiQju/fnSN4pY7tnV+1CiUtqrlsgPa78ik6oXJEbRWrLMUcKZgmWZYaG
	jLQlKHxrUx9rMMg00eStfdgyMVTfLLpHlhCTvHFG9dJpVwdFPIaS87rol0HeYfcbaBQSOxYmXx+
	ZxdxoPOJEs6+FAbQY3WG4d1Ezy7A77BFWWadlrJw7+AIrxuj8LnA7gk6qhjSSq7UCreNyPlFZN3
	e5KrMS3jcHcTT0TS9XMbN5RKUFzEfunVWrrLqMqgC4dzXnqh4YM/OonPLWwV+wqiUbIHlBsx1jD
	wK2cxvtlIrYUPpc22EaSvQXsQv82V65ncTWjBFThVN+qjzk45snDlxX
X-Received: by 2002:a05:600c:6296:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bc0ed24eeamr56860915e9.18.1796834243428;
        Wed, 09 Dec 2026 08:37:23 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm7477515f8f.17.2026.12.09.08.37.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:37:23 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Chen-Yu Tsai <wens@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>, linux-sunxi@lists.linux.dev,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Cristian Filipescu <filipescu.cristian@gmail.com>,
 =?UTF-8?B?T25kxZllag==?= Jirman <megi@xff.cz>,
 =?UTF-8?B?Q2zDqW1lbnQgUMOpcm9u?= <peron.clem@gmail.com>,
 Jagan Teki <jagan@edgeble.ai>
Subject: Re: [PATCH 4/9] arm64: dts: allwinner: h6: orangepi: Move HDMI hvcc-supply to
 common dtsi
Date: Wed, 09 Dec 2026 17:37:21 +0100
Message-ID: <Na9TaYv4RByvojmnBrPOZg@gmail.com>
In-Reply-To: <20261204171319.745792-5-wens@kernel.org>
References: <20261204171319.745792-1-wens@kernel.org>
 <20261204171319.745792-5-wens@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_083726_587508_B940E5EC 
X-CRM114-Status: GOOD (  14.72  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dne petek, 4. december 2026 ob 18:12:54 Srednjeevropski standardni =C4=8Das=
 je Chen-Yu Tsai napisal(a):
> All four Orange Pi H6 boards (One Plus, Lite 2, 3, and 3 LTS) power
> VCC18-HDMI from AXP805 BLDO2.
>=20
> Move hvcc-supply into sun50i-h6-orangepi.dtsi and drop the now
> redundant override from sun50i-h6-orangepi-3-lts.dts.
>=20
> Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
> 3 LTS DTB is identical, and One Plus, Lite 2, and Orange Pi 3 only add
> hvcc-supply referencing bldo2 on the hdmi node.
>=20
> This patch and commit message were drafted by Antigravity (AI coding
> assistant) based on the board schematics and user direction.
>=20
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>


Confirmed on all four schematics.

Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts | 4 ----
>  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi      | 1 +
>  2 files changed, 1 insertion(+), 4 deletions(-)
>=20
> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts b=
/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> index 4c500ccc34ba..7e3c8e88d5f4 100644
> --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> @@ -82,10 +82,6 @@ &emac {
>  	status =3D "okay";
>  };
> =20
> -&hdmi {
> -	hvcc-supply =3D <&reg_bldo2>;
> -};
> -
>  &mdio {
>  	reset-gpios =3D <&pio 3 14 GPIO_ACTIVE_LOW>; /* PD14 */
>  	reset-delay-us =3D <15000>;
> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/arch=
/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> index 0fe3e417f134..f1ce38fb3e04 100644
> --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> @@ -88,6 +88,7 @@ &gpu {
>  };
> =20
>  &hdmi {
> +	hvcc-supply =3D <&reg_bldo2>;
>  	status =3D "okay";
>  };
> =20
>=20





