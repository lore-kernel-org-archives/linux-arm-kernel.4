Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 961EA606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 17:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4ZwdObSU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Us7Qo5LN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jdY5zd7JYHjZxgqgN/GhOk4Q2r3jZMyJAb9+8hQ5Xck=; b=4ZwdObSU9Kja8J
	x9gs6fvvr+GwTYQ6DPk6jsMgln4AtvBvCHcGdb52bFV+sG4nXZQRK+GlAvEuzNt5TlYxY6386ybCM
	x3TYXL1DZZhXPw5/QxTjbxCYBE+b+0F561/49TUeAkJaY5dbsAEN0jRISlTgZ9n7wKvo8UIwgdxxu
	2FSOE4MWJC+xRprlNuwqYpioMMudZJvfP3XCQ1Aa2Gy4ZcZKOC4ILcXlFqJKMmTz5Wwb5bl65UsJy
	wAoPatf6uMIDqOF639KJwKb5BHs/0tmYlTMFL/+mlxYcn7sNG0WgzMQdY5MxtLmZwHQVhVQlCH90v
	GVjbYN2ybom8CoYCIV6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYR2u-00000008mkT-0dA5;
	Tue, 01 Dec 2026 16:49:36 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYR2t-00000008mkD-1h4m
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 16:49:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E0EC542EAB;
	Tue,  1 Dec 2026 16:49:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 535031F00899;
	Tue,  1 Dec 2026 16:49:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796143774;
	bh=jdY5zd7JYHjZxgqgN/GhOk4Q2r3jZMyJAb9+8hQ5Xck=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Us7Qo5LN3pHBo73uwxvYEKQ8xyGYRSLPrOLO22kEvepZA18sg46WtUgsPzmFDX1we
	 Nsc2ESxt+q8b25kMWQnQTx+lRTh6issOaaobbIMerToZiXsoBNb1DqOnnfFusXH601
	 DM325bf8faTUiHnxEWJeTuFqiiqEua3155oAlrUj6hMqZ40yfyTtn+0FCh52Lp27Jz
	 qq8D1oOvvgdVcu9R+/hmauH3414JY6jVXOLCpLAj8YyUL0jaIxJgoZHExFHmiWyyiA
	 zK/PmenIJ7XBIWiEmIFw2jb7tS9keSit+xQD1kQBD+wyJn41YoyCzkvAbS6x9pJ+hv
	 WpdpAMNEdIEyg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/2] clk: stm32: add support for a parent table in the
 muxes
From: Brian Masney <masneyb@kernel.org>
To: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, linux-clk@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261127-ups_mp13_clk_rng-v1-1-86bef8c05ce9@foss.st.com>
References: <20261127-ups_mp13_clk_rng-v1-0-86bef8c05ce9@foss.st.com>
 <20261127-ups_mp13_clk_rng-v1-1-86bef8c05ce9@foss.st.com>
Date: Tue, 01 Dec 2026 11:49:24 -0500
Message-Id: <179614376442.410917.2485422085660533165.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=2052; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=+e4qO/IMO9G4CSrhZzaEZn5Xfyr/wSzMS0v7f9E0Zic=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLL5fk1t6Qt7x+iqpudeffWG9tp/keqzRdLTazqUDQTvd
 +8/PuV3RykLgxgXg6yYIsuSXKOCiNRVtvfuaLLAzGFlAhnCwMUpABNpC2b4p2H8LLmuKoX5Xcb1
 9dwOgpZi9xS+xL5iKrjxag4/w84kBYa/YnmcGw48Uj4hyvDR9ZNHgM636fvPnYyM6jxXWtbUtj2
 OHQA=
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gabriel,

> Some muxes have values of their selector field that are reserved and
> must not be selected, so the parent index can't always be taken as the
> register value.
> 
> struct stm32_mux_cfg already has a table member that is not used by the
> muxes. Use it to translate between the parent index and the value of the
> selector field, as the generic clk-mux does. When no table is provided,
> the behavior is unchanged.
> 
> A value read from the hardware that is not in the table is reported as an
> out of range index, so the clock is seen as an orphan by the framework,
> and setting a parent index not in the table is refused.
> 
> Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
> ---
>  drivers/clk/stm32/clk-stm32-core.c | 35 +++++++++++++++++++++++++++++------
>  drivers/clk/stm32/clk-stm32-core.h |  3 ++-
>  2 files changed, 31 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/clk/stm32/clk-stm32-core.c b/drivers/clk/stm32/clk-stm32-core.c
> index e921c25a929c..2e42ff17ad3d 100644
> --- a/drivers/clk/stm32/clk-stm32-core.c
> +++ b/drivers/clk/stm32/clk-stm32-core.c
> @@ -9,6 +9,7 @@
>  #include <linux/device.h>
>  #include <linux/err.h>
>  #include <linux/io.h>
> +#include <linux/limits.h>
>  #include <linux/of.h>
>  #include <linux/of_address.h>
>  #include <linux/slab.h>
> @@ -105,11 +106,20 @@ static u8 stm32_mux_get_parent(void __iomem *base,
>  	const struct stm32_mux_cfg *mux = &data->muxes[mux_id];
>  	u32 mask = BIT(mux->width) - 1;
>  	u32 val;
> +	int i;
>  
>  	val = readl(base + mux->offset) >> mux->shift;
>  	val &= mask;
>  
> -	return val;
> +	if (!mux->table)
> +		return val;
> +
> +	for (i = 0; i < mux->num_table; i++)
> +		if (mux->table[i] == val)
> +			return i;
> +
> +	/* u8 return type: report an invalid index (>= num_parents) */
> +	return U8_MAX;

You can probably simplify this with clk_mux_val_to_index(). You should
be able to also drop the num_table field.

Brian

-- 
Brian Masney <masneyb@kernel.org>

