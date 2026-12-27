Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36F16606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 14:27:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jxwCQmXt;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=EF2Zwee5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Aqm82o2Rp5dJSOU3FZ9qdrRXFB2xT28ioXYeUOc81rw=; b=jxwCQmXtjZkNIZCmyK8X6KjOIJ
	2T5HCc3SNQW2+Jo+XxFRmMDCCI/7250L5zPRIJUDjCD8Erywl4tTaHuoniMVy0+GEuFvcD5IMLRiR
	rvatq6XAyqCwV5sOo7iW0iLYwVLulLIJrNPP9g4lCjdXmjMNZ0eV2CvgKdoBHxmMpvN0fjTAZeth1
	f4sSId9K8GhxfJ4sA1vizVExu4UohN851H/FbLnw7SDfxOgP36AK/eNkIoac4Gat2PAwhnrQiPQY2
	oyz56RY0uIWshaupd7TbaM7aqjOvO3umFyOmObmeJotjTvkblD7mXk0hUz5E4A0OZpS3sJnRUv+lN
	lRGOB0DQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhpDz-00000000lh7-01qC;
	Sun, 27 Dec 2026 14:27:51 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhpDw-00000000lgN-1HiL;
	Sun, 27 Dec 2026 14:27:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=Aqm82o2Rp5dJSOU3FZ9qdrRXFB2xT28ioXYeUOc81rw=; b=EF2Zwee5fzVrghwRUGwxSxfFlF
	HTM30f0GL+2wTqGi3pOl7gn8Zam6HuC4BAJG7/M+/KjbNGJYzVONfh2j6bomCJQBR1QGcUlz2SNze
	iittfHgWvC2ayBOO6SnI2Yr+h9/fcZP7oYRja4rX1f3i0+KwQCxxHETOr3/wQ/QQazoXRFvA5yuMC
	VMxY8nWKxsPTi38R7/o1dZC73LAAIlsljZzrRf5jUo/DEKPRoVMDDKY9GTPZaNv5tdKyQTMsWXG/T
	vkmETVYyDxG+GSTrxFaFPvu616GoRaJ02ucVk/+BidNYck9RuLvNFCA9E8pzIJ0kE84NIUzqPD6Z3
	XVxWmCIQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: Mark Brown <broonie@kernel.org>, linux-rockchip@lists.infradead.org,
 phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Sugar Zhang <sugar.zhang@rock-chips.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 cassiogabrielcontato@gmail.com, linux-sound@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, bui duc phuc <phucduc.bui@gmail.com>
Subject: Re: [PATCH v2 3/3] ASoC: rockchip: rockchip_i2s: Let runtime PM control hclk
Date: Sun, 27 Dec 2026 15:27:39 +0100
Message-ID: <ugA7Qp3ZSuC6Bf6l732XkA@sntech.de>
In-Reply-To: <20261223125105.4862-4-phucduc.bui@gmail.com>
References: <20261223125105.4862-1-phucduc.bui@gmail.com>
 <20261223125105.4862-4-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_062748_406488_DF59E49A 
X-CRM114-Status: GOOD (  13.92  )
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Mittwoch, 23. Dezember 2026, 13:51:05 Mitteleurop=C3=A4ische Normalzeit =
schrieb phucduc.bui@gmail.com:
> From: bui duc phuc <phucduc.bui@gmail.com>
>=20
> hclk is acquired with devm_clk_get_enabled(), so it stays enabled until
> the driver is unbound, even while the device is runtime suspended. This
> wastes power.
>=20
> Get hclk with devm_clk_get() and enable it from the runtime PM callbacks
> together with mclk, so that it is only on while the device is active.
>=20
> As hclk is now off until the first runtime resume, set the regmap to
> cache-only mode in probe() to avoid accessing the registers before then.
>=20
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>

I assume this was tested to hardware, just to make sure there is no
behaviour change?


> @@ -101,9 +102,15 @@ static int i2s_runtime_resume(struct device *dev)
>  	struct rk_i2s_dev *i2s =3D dev_get_drvdata(dev);
>  	int ret;
> =20
> +	ret =3D clk_prepare_enable(i2s->hclk);
> +	if (ret) {
> +		dev_err(i2s->dev, "hclk enable failed %d\n", ret);
> +		return ret;
> +	}

please add a blank line between the clk_prepare_enable calls



>  	ret =3D clk_prepare_enable(i2s->mclk);
>  	if (ret) {
> -		dev_err(i2s->dev, "clock enable failed %d\n", ret);
> +		clk_disable_unprepare(i2s->hclk);
> +		dev_err(i2s->dev, "mclk enable failed %d\n", ret);
>  		return ret;
>  	}
> =20

with that
Reviewed-by: Heiko Stuebner <heiko@sntech.de>




