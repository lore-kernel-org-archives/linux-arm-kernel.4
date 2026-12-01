Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBDB2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 05:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4BFhkq1X;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yewKP1+o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BY8G9j0e7aD+Mg1FQG7+SqCAdOcXZYWPgrtPsADdaHE=; b=4BFhkq1XGf67EU6dDy5rvnkqSE
	zs2MfKDmyOkXvYvdLgAeKFM3fimzqTuCkapzCAgqDF+uOFnI/rhsTGM2D5OtYkHsz44bAAIOK3TBh
	6XGZqH1BI5i+0Z1k9Isbdfg2jicPhHH94Jw/3LAturCfiWnKJ+2aG7VQa6wXMWxQ5tJpNxOdZLDR7
	fkri9qxGL8H6WVXT1VS04g5yY6GJRet0SJlr4ESM99enhn9GIyhcmEGiF7XdRYL+WWPq9WtcbxgHa
	fJ9Ay/BRcizI3dZwz8o5Zd1aKhoCQGBeoZmglMKFt7ioO+AW5uAxj3LorBpyhH30jniwwy4kIxveo
	Q4MgU79Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGE5-00000006hOZ-1jo7;
	Tue, 01 Dec 2026 05:16:25 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGE0-00000006hNV-2EXC
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 05:16:23 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so6901006f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 21:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796102178; x=1796706978; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BY8G9j0e7aD+Mg1FQG7+SqCAdOcXZYWPgrtPsADdaHE=;
        b=yewKP1+og6OXzVMFbjDLN/+cdbfyV1wUR9Cyg8HHHz2JxTXcCJwjY9zrPZEFP1ADKI
         YQticYyuUxPsRPYSgb0UHnNjcmH7ScDnO8yxtKQGotdRdrW/d/WZJnCUqXLyoQEZMpJ5
         XAGVp2eamZLTXcIkGd23PSxNGlpXflSYd7Y4zrrJfxs0i2f/ROelYhQoKzCnH2Z4raMy
         Xkwb9NxwAJ5ub3mUxSkXwFDjAs84gNkBUt9TDXjAAOhtmhesgM62l2Usfrk2kpDLN8mn
         hwXIHmjNAvfNIXO63ewHdNlPLD/LaOyXCNskwkQTjO4cvAiqRV7CqlKKBlWik7IMaX1G
         fnng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796102178; x=1796706978;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BY8G9j0e7aD+Mg1FQG7+SqCAdOcXZYWPgrtPsADdaHE=;
        b=bdLKMayQrs1Htd1BHZXP0mziH7riNAh1YQteko6Jknem19/ZBljtw7sECBivwz4FVO
         zc8bXsq0Mf1QHzFvHjcDF3/RhjE7+8Vpo1CwPFBUatPdHvyjlpW6THF2CuiXG+kVxOsT
         hK/0zneqgRtv1wfvOFCm65Mwu6ZHiXOkveTp3qebT8j3/v4orDXiWy9iRFyR2LcU52C+
         rf4WlM70gd4NWeK5/HPDAYt+DUv/nsmkAO2xHCC6nD8VccKVu0LFP0QYiJjI5pfaO9rG
         RWeo1HT+UvdGgDYHk530eWaDPYgOJk1TsicPa3nE9TitPs+uxoE4GxVs/tkdKZOxyfr3
         N/pw==
X-Forwarded-Encrypted: i=1; AL+hErGhhzfYqx0PmsreJEnGDf5Y660fXFU4n4T7ne1vs7CAIHGtmCD6sQxIpoHknVgyfHt3VmGOQQw9CAzmH1DizQiF@lists.infradead.org
X-Gm-Message-State: APuU4Z9wueuYa/tAOj4oQpcNDEJBV+dqwoUvR9XPDSBPYrPXJsw4B7Sd
	82CxCt0/Y+9k0NuHSpImqJbL7zH794kTUVN2J132WTjQkOcjr4fMOAlA
X-Gm-Gg: AZFdTZfyleIbK2KMvRU3aR7ZURzhuvXVF1bjdHxCv8f00ssQpJSQ9J7vEjMQygSHepi
	Vav0WMJ4C6HezCA0fX8cC/IksBSYuy0DY4rSp0zQtpAq0cez3sxWvFOrVAq+P2e+d9++Vb3LFf3
	B0qDV1UWv4yuSKB16Kk1+1CKdxIzgJ61w5dcdfBQUkF5SG6pIjrtW3Dh3R0PVNk7ItKYo4QcSRn
	RQEeVoHnLy62ZzvmeAGQCMnYVxVqhRayYAEJjFKVsB8ow2gomPfBh6grh90pTFsQ2efcuvzXSY4
	XXbhYjXrb8aQNXSRhv57WFCERbBYVbBAf0Oz+jatF6FfEhQZzQtefcpFcAdgJv2P9WVNeB1E5ka
	zMoNLvAUBNeHf2hcF3oJ1GAUftYtPhQa5wwJ0svA2bZ139nk/a9CqzNowKI0B2UQBlY/SMm7zhd
	lU97zl8Mzqi6kQvJ9zjOOSvNPqh3QbKJFO6IsKwJRek6v4r9ugF6cMPwnTtLi8m8ilnLA1+3GQb
	rqAG+uVDcanBGk/ALHNpMR1DNbJ69no8A1Q3bqyYGy48YWDVbEwrbxhr/jqyEHSsyoez4I6rbCn
	Dovaqn+GymdxIJOHx9p+EBmkWmqlqd0J6gJZ44PGP6aI+w/87PYrvC+lUl/V4P7g2wS/Rb6yilH
	StLXsAZ2LzhkpEzc3+QhmqTZ7JtNreUWmg+uQppir3xM6rMqPZIrAGPC7TqXMQI9ogp8ipr70b0
	W/dmsO8aRfBtX8psoTtFQHmFJhErUqC/W5715GLEAwIl3dKKU9dLDDAixCH0g5B7RTsvGdDbcnc
	oDaxx8z71gNT/VSVL6TvbDbidC3laSl1QYeCiGXdisyEB7xxaHtwWFTa2kpuaI=
X-Received: by 2002:a05:600c:c086:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bbab2c6d69mr251198815e9.8.1796102178454;
        Mon, 30 Nov 2026 21:16:18 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net. [77.38.7.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b3a7sm1094824835e9.3.2026.11.30.21.16.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:16:18 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Ian Rogers <irogers@google.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Nathan Chancellor <nathan@kernel.org>, linux-phy@lists.infradead.org,
 llvm@lists.linux.dev, linux-kernel@vger.kernel.org,
 Ian Rogers <irogers@google.com>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>,
 Paul Kocialkowski <paul.kocialkowski@bootlin.com>,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject: Re: [PATCH 01/10] phy: allwinner: phy-sun6i-mipi-dphy: Set .owner =
 THIS_MODULE
Date: Tue, 01 Dec 2026 06:16:16 +0100
Message-ID: <sPybf0hCTDqm7P1-tlu10w@gmail.com>
In-Reply-To: <20261130225428.99361-2-irogers@google.com>
References: <20261130225428.99361-1-irogers@google.com>
 <20261130225428.99361-2-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_211621_870801_DC8A4EC7 
X-CRM114-Status: GOOD (  13.42  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dne ponedeljek, 30. november 2026 ob 23:54:17 Srednjeevropski standardni =
=C4=8Das je Ian Rogers napisal(a):
> phy_get() and of_phy_get() call try_module_get(phy->ops->owner) to pin
> the PHY provider module while the PHY is in use, and of_phy_put() calls
> module_put(phy->ops->owner). Because phy->ops is const struct phy_ops *,
> phy_create() cannot populate ops->owner at runtime, and
> try_module_get(NULL) returns true without incrementing the module
> reference count.
>=20
> Set .owner =3D THIS_MODULE in sun6i_dphy_ops, found with Clang's
> require_explicit_initialization attribute.
>=20
> Fixes: bb3b6fcb6849 ("sun6i: dsi: Convert to generic phy handling")
> Signed-off-by: Ian Rogers <irogers@google.com>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/phy/allwinner/phy-sun6i-mipi-dphy.c | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/drivers/phy/allwinner/phy-sun6i-mipi-dphy.c b/drivers/phy/al=
lwinner/phy-sun6i-mipi-dphy.c
> index e5a9aa3f4aac..663b3d4d295b 100644
> --- a/drivers/phy/allwinner/phy-sun6i-mipi-dphy.c
> +++ b/drivers/phy/allwinner/phy-sun6i-mipi-dphy.c
> @@ -535,6 +535,7 @@ static const struct phy_ops sun6i_dphy_ops =3D {
>  	.power_off	=3D sun6i_dphy_power_off,
>  	.init		=3D sun6i_dphy_init,
>  	.exit		=3D sun6i_dphy_exit,
> +	.owner		=3D THIS_MODULE,
>  };
> =20
>  static const struct regmap_config sun6i_dphy_regmap_config =3D {
>=20





