Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0334606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 14:22:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rn1eShwm;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=YoeQZrYD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EW+lBDYEueFKB048Ges0G0h43eovn9yo7lGxEwW1BUw=; b=rn1eShwmQPjUb2+bTyimXEHGRj
	a3YM21OBoiSQGxfYhbjn6u4hbnqeS7y0XhGoNlZLhZgBimzkaREtr2IDuRlCLhBpxtcs5iY29c9aY
	ZjBOjI3jjIoWK4m6hJxwYboWR+ym1ScSIM4m4B7j7H038gsFTQCCBmxaFi2EfngmKv7s0jN8vr3d+
	thVf0jcrykpjce+KN0X7SXOKqxwwZ01MBZAug8AcUdaQAkzUJWAViaNaVj4ONNv7nJlYMMaum39dA
	IrSeV3hZC7rwI4VMfKFi1r4uRVfCvB3NyyTC3Don1oDkVZeek4dbVMyGDhRxLY0tpqbVOwCbU9kq5
	zucTkxzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhp8b-00000000lDl-4Boo;
	Sun, 27 Dec 2026 14:22:18 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhp8Z-00000000lCi-1FsB;
	Sun, 27 Dec 2026 14:22:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=EW+lBDYEueFKB048Ges0G0h43eovn9yo7lGxEwW1BUw=; b=YoeQZrYDUO2bsB0bjNf4FGe4p/
	pJJU+q2THG5jB76g4sonxvnD2Ksj67LJwLWkvhmwHbAaHRm3EuZx9/H748OAjSjxCrdmDQ4mQTqWy
	jcqj7PaNhyQX/xFslZChVYYnKXijFecSeaBgIbB2UJaY5UmqpG+2NJ4jCkoa7vrzg8oy37Fc8TvtR
	twzg7rY6Nqo8Mzbkfo1AycM2Olis2bFIo2Ab2FsOxOApWpqUy/VPuzilOx+ws89trRyOLvsw4CmlN
	c1ULehNlWnaPH+rjOgUiWDza5QHahhCeWMv/15bgVn+00R+776KNsfEwaLDwvk61xTaCS3y7t5coo
	lNixngeA==;
From: Heiko Stuebner <heiko@sntech.de>
To: Mark Brown <broonie@kernel.org>, linux-rockchip@lists.infradead.org,
 phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Sugar Zhang <sugar.zhang@rock-chips.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 cassiogabrielcontato@gmail.com, linux-sound@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, bui duc phuc <phucduc.bui@gmail.com>
Subject: Re: [PATCH v2 2/3] ASoC: rockchip: rockchip_i2s: Fix unbalanced clk disable
 on probe failure
Date: Sun, 27 Dec 2026 15:22:08 +0100
Message-ID: <nhMSLXt9Rv25lSn-3U3idQ@sntech.de>
In-Reply-To: <20261223125105.4862-3-phucduc.bui@gmail.com>
References: <20261223125105.4862-1-phucduc.bui@gmail.com>
 <20261223125105.4862-3-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_062215_334626_814B3C2A 
X-CRM114-Status: UNSURE (   7.46  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Mittwoch, 23. Dezember 2026, 13:51:04 Mitteleurop=C3=A4ische Normalzeit =
schrieb phucduc.bui@gmail.com:
> From: bui duc phuc <phucduc.bui@gmail.com>
>=20
> With CONFIG_PM=3Dn, probe() call i2s_runtime_resume() by hand. If that fa=
ils,
> mclk is left disabled, but the devm action registered earlier still runs.
> So the action calls i2s_runtime_suspend() and disables mclk although it is
> not enabled.
>=20
> Remove the action before returning the error.
>=20
> Fixes: 2d90ecdfa326 ("ASoC: rockchip: i2s: Use managed hclk and runtime P=
M cleanup")
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>

Reviewed-by: Heiko Stuebner <heiko@sntech.de>




