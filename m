Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E06606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 16:38:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RkMOg6/Q;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CewfMICv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4d/EWILnKjX1PRN3sC3nfTYfu7yTaTLhbqBZqJEvgXU=; b=RkMOg6/QP80Erg
	1jUBbijVT4y3x2MC11UiB9ttlaVWpbKXvWnDYuoyfyJrneO5FYAP4x6nHIcDRACjX+Xiic6Mlnxbj
	hzylJPCfNsjC0Dl+YVnHEpq4+JmMbvceRA02zzuWODwW28JpkiFWzWmH3TROjSImAo/YuF4agqkrt
	s7WZ0sZsKy6jrMu4KfeVlqN7oSsPTllN9EkiCpKBHndcqkGqXcwVkUg3Q+jE+qscNHY24Dzio/mlv
	dhh6wGIYYn81dN//nwl33bB3YhwmLia4cVb98eIOhPu/t0NMiiAwI2JolRCDT0mwN4O7VU+HVtFRJ
	IE8N3+Vp7DUQl/2UTVlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xds0o-0000000ERjy-1jyt;
	Wed, 16 Dec 2026 16:37:54 +0000
Received: from mail-qt1-x82d.google.com ([2607:f8b0:4864:20::82d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xds0l-0000000ERiM-2TJF
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 16:37:53 +0000
Received: by mail-qt1-x82d.google.com with SMTP id d75a77b69052e-537548b811aso13538811cf.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:37:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797439070; cv=none;
        d=google.com; s=arc-20260327;
        b=MIUeGI4qfbwNd2xXvwYpUygiFzzmgPjggTLAXGqlwJE+e9q6aU2h9N3kVz+HIpPFHO
         cmuKG1KFT1txgEiDwkEsQPNUhuFw0llHN/9LzQceVR1685I3FQanDsYxA6R1J7XbykgY
         QkZ486ZGZ/Flodi3C7sun+oJ/y8/LyiJzRg6vscdUxuRSfWUI7b7k94ETrpLFIUHefNg
         56Zv/QLz1LA57zS6y95StGE49K/lKLOx3JHOV6TmDpuX4EuuCLJZkbDPdqvfRTx/cRNe
         JKElPdxF8sqFLiokX8GcuLYEBgkqz1SfatU05S7OO5uO6EYk1kBc4kqt8hONQpWldZQV
         +nWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4d/EWILnKjX1PRN3sC3nfTYfu7yTaTLhbqBZqJEvgXU=;
        fh=xxZnF4dVOad2LybuHtriwPuY9luf/WQKU//FX1fwsSg=;
        b=pg+FyWo4w2WIg6jXjjD3b62u391n0W46yquJsPfCWrEZP1vFUBBlg4lWwfa9oY0Cu0
         rqL5aqFGQU0ZNh+v5JBhHCoDUXD1zEWFSaXjrZrFo8FP1tYLuBuZbEBo14lBqJhmCvJm
         7lJbIkPGTg/wr1cu5BGBLGO0MaoQp3KZaLBx3siA1fxEDpE+A8DAfNYTLL+3rXvATrkF
         hxHEtuS3uxfQILOukPf+n7gVWzi+UOm7A+d1xk7LPKh6NZW0uPynNeOjLNe/CexT12zK
         InIhV7VRzRGs1QxizxQlZZvFdDb1oPXRcW5psIerRnsO2Vx7UOQ39EAQEXFxHXGPxAQH
         VQSA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797439070; x=1798043870; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4d/EWILnKjX1PRN3sC3nfTYfu7yTaTLhbqBZqJEvgXU=;
        b=CewfMICvDjLGKx0VzJ/Fs2CqFtvFR/EFOSsnmF1AZSglPK1CVM9+gKpS+5PX7VknDh
         dlzCmiVKCMJGIol+mo9FGwoOOHuPFxqzxkp9AFFdClWxpMdI32n7LSBioSRhwE263QSQ
         qglB3t64+N13OJCZSDKi2on1+/Q3/gqiC+ZHPiutoowrZOxmxTX6sQZymZqTLGH4Rp+O
         KW7a/7l/rs9XEXNon8KEkUaFtRPFSGNZRQM1ZiRG9NQFQBaxRwex3Gr7AO14akhF4Hbx
         qT+L+LgOOeq64XkoCIhyO8CMB4tCDnoJ82Y7iJ/ljCe1pur9aiYeCSjWgsmVhXWQG0sH
         nVhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439070; x=1798043870;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4d/EWILnKjX1PRN3sC3nfTYfu7yTaTLhbqBZqJEvgXU=;
        b=M5At+XRHUvbvHXn/yoiIx0ov8/7kWs4dDPmxOUGOyQrHEv9IJBhAEg5kq2zA3899xV
         WYWSw05z0Lw3gO/uiDjSztZcxo0IcbAm0/0bzqqvWOXtWIAoJuVNaS6apmjbnyug3z2o
         D4YZWr9O0ByZbvimdpvPgcr6M/MX3YNDQ2gjG5S6vqha0bWUQ2V0MGTipD9oDp6nVE4r
         1zHt3GKiZWtU/DlI1zrrjyA7t4wluMg9I+4UuiIQd179Jnj9Im/vesgAPknvhaJcnYge
         kZBSnKbQxQNeK62biSa2YQwnRCue6XM2FoGcLOzSKsQaPpbaKtALOOsGDNn394yu6OTM
         j/ow==
X-Forwarded-Encrypted: i=1; AL+hErGvyVZ/Va5g5sPlOiNzZNvQiKftPnfNIhjwPrJbIa7OZ9fwXA8nBahIVDyC/kmkKTlDcMEsWsRtXxaQxrUwzqu2@lists.infradead.org
X-Gm-Message-State: AB4q+uFvdoLLFHNzB7x8j83kfESPLJa7c0ndraip0900KzmFQxzGhzSd
	FpIQnKTezpDjjCyV77q1PZgc/4ofz8vZ1KDeLTm5xOVQsWiElNFUSnBzUFZizIlDkjzOUKnbIKX
	/waMQ8fX26FQSN4+JBS51XqsMbKhQyP8Orai29Ng=
X-Gm-Gg: AZFdTZeCIr3FoEsN8UHgg+lnQh4+GMO2eLqi60KnmBc/isdGneUXuIXqh7ceTJuHQou
	ZB5/A3n5C21H2X8DlpklRJM+kxGIh921vfFVdH4oFbWDyQ6R64F+cQrWU1mC5rfXThb1iuBO5cO
	oqNxANc+dguJsdUThFni898OJlKiv60JQjLZbvISQEZOc43prGGQQqc5/8v/g/Z+GbJv/rFWUjW
	Dc53ukanM1rjF3K6igJx4ewhj1ngjpb/lf2xzS85BCjId87cXoZ+NGyTxqGlHIVYeKctsV1EXJ7
	Z3f/9NWwxR6ZRCHfTn2trJ8t9zFjbuMHY3+UQeSOwrP954eMRYeZiXQb3Yp1jzG7Bv+s9+XeC1v
	O+zw1wnmy4hlumnIZQejDe5U2FC+tiOv/BB1HlnJq47p4NcGko15DqX4WGwx2vgWwg4Tg0v6971
	4=
X-Received: by 2002:a05:622a:1790:b0:536:24e4:d8ab with SMTP id
 d75a77b69052e-5603ff78c2cmr43660981cf.55.1797439070058; Wed, 16 Dec 2026
 08:37:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com> <20261216-aries-audio-v2-14-1bfa21fab238@yahoo.com>
In-Reply-To: <20261216-aries-audio-v2-14-1bfa21fab238@yahoo.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Thu, 17 Dec 2026 01:37:39 +0900
X-Gm-Features: Aa3M54oqCCX9ZDMnN48oGLN68iGc_UrtfykpGodCSevoWBvmFaQgs_0XPxIBUPI
Message-ID: <CAKr_iV5+A9Fc5xWCJpmk+BOLvw5+-MxHDH_68xvZD-CTp2F9+w@mail.gmail.com>
Subject: Re: [PATCH v2 14/14] ASoC: mediatek: Add MT6983 sound card
To: venkat.yadlapati@yahoo.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, bui duc phuc <phucduc.bui@gmail.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
	Stephan Gerhold <stephan@gerhold.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_083751_635291_E7FCA0CC 
X-CRM114-Status: GOOD (  21.00  )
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Venkat,

On Thu, Dec 17, 2026 at 1:04=E2=80=AFAM Venkat Yadlapati via B4 Relay
<devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:
>
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
>
> Add a machine driver for MT6983 (Dimensity 9000) boards with speaker
> amplifiers on the enhanced TDM output, which expect four 32 bit slots at
> 48 kHz, and analog microphones on an MT6338 codec.
>
> The capture links are only added when the board describes the ADDA_IN_BE
> link.
>
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  sound/soc/mediatek/Kconfig               |  11 ++
>  sound/soc/mediatek/mt8192/Makefile       |   1 +
>  sound/soc/mediatek/mt8192/mt6983-sound.c | 227 +++++++++++++++++++++++++=
++++++
>  3 files changed, 239 insertions(+)
>
> diff --git a/sound/soc/mediatek/Kconfig b/sound/soc/mediatek/Kconfig
> index b294f8548737..fb581aff669c 100644
> --- a/sound/soc/mediatek/Kconfig
> +++ b/sound/soc/mediatek/Kconfig

> +config SND_SOC_MT6983_SOUND
> +       tristate "ASoC Audio driver for MT6983 boards with TDM speaker am=
plifiers"
> +       depends on SND_SOC_MT8192 && I2C
> +       select SND_SOC_MT6338
> +       select SND_SOC_TFA9865
> +       help
> +         This adds the ASoC machine driver for MediaTek MT6983 boards
> +         with speaker amplifiers on the enhanced TDM output.
> +         Select Y if you have such device.
> +         If unsure select "N".
> +

Does the MT6983 sound hardware itself really depend on the MT6338 and TFA98=
xx?
These are external, board-specific components, and I don't think the
MT6983 audio hardware block or driver inherently depends on either of them.
I think the patches for each driver should be sent as separate series,
and the MT6983 driver should not select SND_SOC_MT6338 and SND_SOC_TFA9865.

Best regard,
Akari

