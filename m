Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3AF1606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 01:51:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gG+//XV4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gGyYXlSQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nMJrM/tF69ttf8WBGBCa7VQv8/+JdA/uGCwjAvtD6Ng=; b=gG+//XV4W8Crok
	ANlR7ErHdxkTcBa7213z/IgjJyBRBTCOL+onxUHM5xNA47jj12dV/ebB5qLROsfXcMTQSU92q43rM
	3LkAhywAt1CqKUeRMLbxHv6A0nGjoBEVfsJ6WN6Z5/TaxJzE995xMiO2tXmaTCrOijVV9xsYazeVd
	L7P8gl45vj8PujXcnL2FYrGmtPdWdrnO3IfWWvDxjFX/juBIyyipFWcY/dFMGRaW5kqmxAfPjcpVq
	lxaZRMx0ZvkNkKcZ4tssxXYmEHNHL+zU1nffAQ3J5rak+TzZPsGDVy9/swMmC8HmD3TT3zzcBxCmd
	IxrlaLchLPpDUh+45vIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNsz-00000004NEn-3zW2;
	Mon, 07 Dec 2026 01:51:25 +0000
Received: from mail-yw1-x1132.google.com ([2607:f8b0:4864:20::1132])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNsr-00000004N5W-4Adj
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 01:51:24 +0000
Received: by mail-yw1-x1132.google.com with SMTP id 00721157ae682-8b4fb5d96b3so36451447b3.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 17:51:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796608276; cv=none;
        d=google.com; s=arc-20260327;
        b=diWJwCO04yBayfzdESskinNLU8raHw89KYV0a1mS2lbB3mKepWN5P2aDnTXM9dBsSx
         XkMPHs+O/Qqex/D+kbAkgDCJhb2V7Lhs7IWyQjD49zlWoGr8z52QaMKy55Oo49ty4iIU
         Ig0vL1Qs+8MmkFgWp4WqeW72FsnVE9XfbZ544BkefE4maxEUd2maWXjpE/60AHR9LzjZ
         +mDE/gglYKxGZv02P9vt8a5WaMvCfFiEebNt+Tw/3sT/TcfhAaFZR+L23mkftgOG/NBg
         6SEhyKzq4y3wrON109sb3fZT1Z3RU4EYY21j1l4mNOIX6OsCToVESw7WSOYY2dmx0VwU
         3VTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nMJrM/tF69ttf8WBGBCa7VQv8/+JdA/uGCwjAvtD6Ng=;
        fh=jB7mRqkFG/O+MdeAPX1jEeUOTkG1qkR1y+jBb2Onx6M=;
        b=IdwfyFDiOyjk/4e30q5FBHlrgAczKnvKjr1WlVE5ywP1ez87I+Da1vUE657gx3GFJH
         qD2zBmp5OGQl4/juCUSIuOyKoIpbb+VzTjZilN7m697iK2tYrn33hK3HmaryNhFVSLWb
         TTKpxtIm8Pe/UuZEyTbMBqYB31EzUn9xVGQZwgZODy2i1opyKTm+XsN9PKRv/TdNXocw
         vaDk96QbAZsWG2k8F3PQ+5p7ZA2CoKXPphexwNeryobi/ndI5sMnIXqkpA1AdmJPluzB
         fH6GBSgLhyogUFjUiLVKBChCAJu0p7KK3T5SCqZJ3J5wh2lza73iE3FxiZKpjl5W33dM
         +JpQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796608276; x=1797213076; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nMJrM/tF69ttf8WBGBCa7VQv8/+JdA/uGCwjAvtD6Ng=;
        b=gGyYXlSQs0fCCVhcVA3qoVGt2f9DirrdZy1TTgWPor43q9F7xNrk8CywRScvRJuWIN
         t+mQJInQMoQzNvafvCUfZWFLhLq9SA2RhMXANCT3Q7/+reOKBBeY8C/D9MwM0tQPDme8
         P06G4+9ozXERJZdTxxeRpN4KoGalIlCpbxVaQBeERcMVo5hjYTNW2ks6+r3Yh+cKImsT
         3XLMZ2wfGlWb/HoJCdkid1vEMZFT/RsXUdsQLaltssC1MZQAKSP8palZ84bCrUfQN8sE
         gaxAatkskGiEL25nXZ6dT6zX3B7Ss9TWrR85R4X0i+WPSg9sroA7QcQOLHi90G6n6VbA
         Ewpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608276; x=1797213076;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nMJrM/tF69ttf8WBGBCa7VQv8/+JdA/uGCwjAvtD6Ng=;
        b=qAYGHYozimZsgKvhc7BG7PSto+8zH6GGQjAL67W6QHuO4p8csKYnfUDqbCXPcRxvjM
         7arXYT7OTl7I2Gp84c60rkZAbhb3lbHDWnQ/Lhfuv7z9f6N6W9fbhvHNkI/jKMFwoVoJ
         L+K26Eew6L9mX2zPneR8UfkK9tpSoSkQ1KUArOq4h1gFiylWeKkOoBRCVIxX7H4oxeEF
         7lniqZG8sehGCr38AoJtQSREYKxqi/QjW1lgQrgD/z1yHSMbl9KM85inJjMoyIfclnYV
         QFK8Nga10ZJtBVq7GC+6ZUcuR1dWl0XrktGzee1eJ2Js/MVqaB4k1uqkgZ+vzxALSUjp
         ZmZw==
X-Forwarded-Encrypted: i=1; AL+hErFt/5dDQT1BtECojyrZCOQJDzXbKgMpoetmrPikx9BwsqNVqHeySjQirCexdx5uDsKUZ6wgqUgtemVBwTqm+0uR@lists.infradead.org
X-Gm-Message-State: AB4q+uFk9CMGIKTgyQ/2mkm5hbWRJ1OYKDdbt0htFYou5+mUyHNGsT1L
	ZMBsjdDXs4MmZnoVC4SV4kaS/C0+D9QebZjDbfJDs8xk23U5r6FUxEz+jrgnqQYFTFG167x33wq
	5jKwG4KuE+JTM6FUbd0KNR5pGgvkGDUw=
X-Gm-Gg: AZFdTZdiYhj0hp7E6zsmu5JwcHNWGyygSx41lLoQO+tWo8cgzbpn8uKlBLlpeJzEN1V
	dDxDdaT0YIpqzYtwCXBWmsLq8k4SPplRLfWIrLKH3+xCZ9K4+YdOA2ApYL1JHHCCA7N/0196swk
	K69SAZp0mD0VUrge/cCRb9ELU9Y+paIYYY3rprwkMjZoXMxrf7VmIfhnhz9R93rUitbXFTin73n
	EpZa4blUlnPdMGXrBEJjKlPrVxts2ZnCUp/XfkwwEMDDHf5Q7l8cUqilJk/vrOTc0i4tiUTOffe
	LSo1rj+mo5aSS9ysGZvxS6rhRvwijKlb/5j1bkxfDFbBGgQnCTeh407IS3H4MTUgOCZ0YPrtbUr
	HT6iWg6pMPZ8Tj7SDculgW+S2620bx0WlyxcDfXRXa/gJWqrI86EsfITEX3OG/uLs0UNgPmntfA
	lzuY1RuLlcEp9+
X-Received: by 2002:a05:690c:112:b0:8b5:d95:da05 with SMTP id
 00721157ae682-8b5f596eefdmr54566397b3.5.1796608276088; Sun, 06 Dec 2026
 17:51:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207013537.329845-1-ansuelsmth@gmail.com> <20261207013537.329845-8-ansuelsmth@gmail.com>
In-Reply-To: <20261207013537.329845-8-ansuelsmth@gmail.com>
From: Qingfang Deng <dqfext@gmail.com>
Date: Mon, 7 Dec 2026 09:51:03 +0800
X-Gm-Features: Aa3M54qTdo4VX9G1yxyL8SZ5EmtFXzKfR63isrjyw9G35MQfbjo2MR6SjifJZpY
Message-ID: <CALW65ja+=fk1hcEQn3fqdoywNNGJu5etAYzj5cAu30N2FC6+oQ@mail.gmail.com>
Subject: Re: [PATCH net-next v7 7/7] net: phy: mediatek: add calibration logic
 for AN7583
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Daniel Golle <daniel@makrotopia.org>, SkyLake Huang <SkyLake.Huang@mediatek.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Joris Vaisvila <joey@tinyisr.com>, 
	Ahmed Naseef <naseefkm@gmail.com>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_175118_138971_ACBF36A8 
X-CRM114-Status: GOOD (  15.81  )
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

On Mon, Dec 7, 2026 at 9:36=E2=80=AFAM Christian Marangi <ansuelsmth@gmail.=
com> wrote:
>
> Similar to Airoha AN7581 Switch PHY also the Airoha AN7583 SoC
> requires dedicated calibration and tuneup to make EEE correctly work.
>
> Airoha AN7583 differ from AN7581 by having a dedicated table for
> calibration and additional EEE logic tuneup.
>
> Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> ---
>  drivers/net/phy/mediatek/airoha-ge-soc.c | 231 ++++++++++++++++++++++-
>  drivers/net/phy/mediatek/mtk.h           |   1 +
>  2 files changed, 229 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/net/phy/mediatek/airoha-ge-soc.c b/drivers/net/phy/m=
ediatek/airoha-ge-soc.c
> index 86d675cf80bd..e50eb2957a17 100644
> --- a/drivers/net/phy/mediatek/airoha-ge-soc.c
> +++ b/drivers/net/phy/mediatek/airoha-ge-soc.c
> @@ -160,6 +160,106 @@ static u8 an7581_zcal_to_r45ohm[64] =3D {
>          52,  50,  48,  46,  44,  42,  40,  39,  36,  35,  32,  32,  30, =
 28,  27,  25
>  };
>
> +/*
> + * 2 chip revision
> + * TXMR or discrete
> + * 2 MDI type
> + * TX AMP test/TX AMP 1G/TX AMP 100M/TX AMP 10M/R50
> + * 4 PHY
> + */
> +static int an7583_tx_amp_compensation_tbl[TRANSFORMER_TYPE_MAX][MDI_TYPE=
_MAX][CALIB_CONST_TYPE_MAX][4] =3D {

Nit: You can constify all the arrays, if they are not modified at runtime.

Kind regards,
Qingfang

