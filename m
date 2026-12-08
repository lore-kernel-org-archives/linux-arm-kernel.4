Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E2C2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 17:48:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nA68EqkF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v9/7IEtk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=77gH+ADMc1Hx8H1KeVdlT7qjmBNSDpzADzY808FJY+s=; b=nA68EqkFjinEWGZaQwP9X+yIHD
	sedH8EhG4fLw1PZJ+oZMCZIWJqkf4Nt9vjXFHCNfsiDlY6TK2VD4aJ0PghU9X5f3b17EC9aIvkPpg
	4yTBb3f3y9bvbPcpOPpcmsS/1CeBRb7M4dPrg+MHZad5wd+wYWVXs4+BKGgukg9cE4bI39zNRAjGV
	VORHYckH0eY9uqbdKJaUiNMZaLLtDa+xnEkl7EXykX8oNThseuC2TldmfPByQ97tO1EzORgCGpxt1
	MR0lOBpLsS2GTP66vt01jnyjE1y1IDpoR9+2q2rOKEFGDwLIuAAe4AEPOl9jZtn/xO8kpt0S/Y9pz
	2Rw7ogcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazIZ-00000009sxj-2S8w;
	Tue, 08 Dec 2026 17:48:19 +0000
Received: from mail-oo1-xc30.google.com ([2607:f8b0:4864:20::c30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazIS-00000009su2-3ALW
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 17:48:18 +0000
Received: by mail-oo1-xc30.google.com with SMTP id 006d021491bc7-702dedeb70dso2524834eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 09:48:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796752091; cv=none;
        d=google.com; s=arc-20260327;
        b=fd2JBq5qo0mMZbIstpehwiGvaRvfM1U1cZbWoJk6YCv9KyPdRuRv30lgXlRYVyBZpF
         r9IR3VOKUrJxoyCN0Tql4F11AP/P9lEoDI85t+OOSdB69dWdIWC0DY4XZ8nl0ZYWhI+3
         +Y+UN9RoUzVqTv8MiuoQdUy3UpYgEpXbBkrFlNe0mEDTDdOECCZ52rnWVuZu8zO/vzP9
         GqS7ON8RtXW/5fuvm9vwoYBZdaK0Okb3pY31suLrhg7ehjLeLvrCR1wSEetyQMWbfjgC
         58vWvQb0SUXRLTKvd5mWqEM9gmukiXcT/5DdHhX+PJ8uVVfWd+xWKh1XaPNGuOatETOd
         Ou/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=77gH+ADMc1Hx8H1KeVdlT7qjmBNSDpzADzY808FJY+s=;
        fh=ZEBnu6CjmMzEr7Xn6594SwgSF20keBpegzXheTgnCvw=;
        b=VCslnLHS5G4uoTYKuJP2p3LWzPmq6Kipq3uRa/K5m3XkUFIhS9/xRABF+76aJUkWVR
         MfzUuFztqSR57kr3vsThJXcLZQa7B50PcbT8Fu/DmLkMO/HjfQXOMGYpb6CfpThrj1/g
         ohrAO1byjfPahTrTMjHzxSew0B+VLsDZcbFIVbB9KaP7oLA8uX9A/R09sWFbohPR+B9h
         UVuRBcgFDkYpYSDOv2GfBTKFBZrqQ1p1XFnYHpTYkOsl0Hm+YGxS8JYwW0001ZsiIqIX
         /iv2m3JwayL4zfgqItAM4n99T6XS29T9ci7g8GOV2OlGKWbG8ZRvzg1I06by3/SMRGB5
         Yt3A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752091; x=1797356891; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=77gH+ADMc1Hx8H1KeVdlT7qjmBNSDpzADzY808FJY+s=;
        b=v9/7IEtkLc9nsZTaklbFdwwCVW4Vkd3KBOl+xmP6BcWKv2v4lXIlA67C38R05K20VI
         kz2KaWYrrTQ9pJuzwV1zEhvxURD33q/fpG7z4UwMuaM3D+obCiZ9BY7Dsd8TXYxA9fmU
         C+7Pu6aSI5ZI03aReiIir61fbQApheaBLy+I179KqqS4lfBmCCUNib2huGemKQUNNQ6Q
         PQBEL0IS2/lcUdZ8CdiQiQOEFIcvHR5ymPXV7Z+SPiUgCc07ynWrgRz2z4PDKZAbP0H2
         0DPtGm3hxqDOAwRiaUO5zeaFPNCFnzAOq32ynlb7rhFaJUidSQr7+0xOr/cRuUt5YnkY
         YRpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752091; x=1797356891;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=77gH+ADMc1Hx8H1KeVdlT7qjmBNSDpzADzY808FJY+s=;
        b=npgOwQkey1nzQwVI8FFBs+V5jwmCzbhRDnp49bxcvBEI2ZiACqFyc0CyTxfrH55prv
         NzlkrYqjKJu2pm4HvAYS092wu7xhCcBYLRBf+zl9UoD+q9N+4ChOcZ3TJx5fQCd8wVTR
         k78wHbVRs/2Ia8nTfOmjwxp0MLOin76KP658xZYsSla1xSXok/+eGoBXDPLuKTj+/ifl
         FhqKob5GDygk6SMwlcAkokEnQ+ATWCGpQ+lFzwRsn++mJogxg4MQlE/3fz4iY0gKRVi8
         2i6r1hAKGl4ZmlV+XK2S+IK2CUFeYoDA9TIpEK33hKEtYWHcPKIzh71RQlu/2yoScP2E
         DC3g==
X-Forwarded-Encrypted: i=1; AL+hErF5nEsSEIu0iRXt4gimEYgT9W9wwQbydflHYhTGS33kgrRxzQ+rKT6zwXohRkVsCnRwqPJ/ljtpHSoRz5BCh5ZW@lists.infradead.org
X-Gm-Message-State: APuU4Z/ieEqXjCCyxMvim5VOxqb4DJBQ0JUGH/2Sym3KGn2bcxrrvJ1g
	IMAmYaa2NGx55IrUnLJdAZR+Ymsg/4b+gKpvyftZAzs/u/euuNOYEjseqGUIQooTZe+K9bac0pC
	HpaVnN3JBH4lTUS6lzD0Pr/QuPE4xAh0=
X-Gm-Gg: AZFdTZfqqQnOG6qHUfzDrtgaDrphxW074uZvh6cZ9C/cSmvJ+gcdadzFMl+1ghOGLVl
	h8Z1c8rEBQpNejfcbbRSdJn4OlTLDq9yZPuHMLmC6UCJWKoCKy26JIEUngK36nbfBtsXpYwSXTs
	ueBJ0BchfGCsjwt5f5wWqL2Wjp3wRKOkhrrYGxSeKwYS+8PCk9yJznlogdzZESBJE5nsR12UNnE
	84ET61vJcE+163x7FmGEEWvmhhMq9t/kVtKvDPweAegtVuunqcH7/qDp/AXriZXTyD8GkfqfbYm
	9x0UFlbUdS209B1pp3zuZplrIhwP207blEsOXS+D3+1VTwWMYt6ljB/gdXqqFkIV/g+wWorTwHo
	GeB/UwQwMUcCb/JGTVeSeo3Kg7omrOfG/J4c054rmFl0Dzu3r7S6C24BaSLTGPRvK2CJuv5XGcr
	o5lgBvHzpiYb8nPS0bVt2My7C40l7QEX2vsGwshYCZgk7JppXoAFmpJSBQy5UtIn0=
X-Received: by 2002:a05:6820:c2c9:10b0:71a:fcbf:248f with SMTP id
 006d021491bc7-71c29c19d9amr170613eaf.65.1796752091382; Tue, 08 Dec 2026
 09:48:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-mt7620-pdma-net-20261208-v1-0-870182e54926@gmail.com> <20261208-mt7620-pdma-net-20261208-v1-2-870182e54926@gmail.com>
In-Reply-To: <20261208-mt7620-pdma-net-20261208-v1-2-870182e54926@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Tue, 8 Dec 2026 09:47:34 -0800
X-Gm-Features: Aa3M54oU1QYwHMvNjqOSDi4ECmiPAMHK0IofnIleGGTLHJMC6asZIk4xFUixMIM
Message-ID: <CABOQOSW78WRzWsqFuwVrr51tuoozhN-iFRJz2JSi+2_f=MuibA@mail.gmail.com>
Subject: Re: [PATCH net 2/2] net: ethernet: mtk_eth_soc: do not unmap
 completed PDMA TX buffers twice
To: dormancygrace@gmail.com
Cc: netdev@vger.kernel.org, Felix Fietkau <nbd@nbd.name>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Stefan Roese <sr@denx.de>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_094812_840359_946D1EFC 
X-CRM114-Status: GOOD (  19.91  )
X-Spam-Score: -1.9 (-)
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

On Tue, 8 Dec 2026 at 09:46, Gleb Pesin via B4 Relay
<devnull+dormancygrace.gmail.com@kernel.org> wrote:
>
> From: Gleb Pesin <dormancygrace@gmail.com>
>
> On PDMA, mtk_tx_unmap() decides what to unmap from the lengths stored
> in the tx_buf, but only clears the flags and the data pointer when it
> is done. A buffer that has been completed by mtk_poll_tx_pdma() keeps
> its stale address and length until the slot is reused.
>
> mtk_tx_clean() walks the whole ring when the interface is closed or
> the hardware is reset, and unmaps every such buffer a second time.
>
> Clear the lengths once the buffers have been unmapped.
>
> The lengths only exist with CONFIG_NEED_DMA_MAP_STATE, so this is
> limited to configurations that keep DMA unmap state. Found by code
> inspection; not reproduced on hardware.
>
> Fixes: 296c9120752b ("net: ethernet: mediatek: Add MT7628/88 SoC support")
> Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
> ---
>  drivers/net/ethernet/mediatek/mtk_eth_soc.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> index afc92e39c5fa..1d60af957d1e 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> @@ -1432,6 +1432,7 @@ static void mtk_tx_unmap(struct mtk_eth *eth, struct mtk_tx_buf *tx_buf,
>                                                dma_unmap_addr(tx_buf, dma_addr0),
>                                                dma_unmap_len(tx_buf, dma_len0),
>                                                DMA_TO_DEVICE);
> +                       dma_unmap_len_set(tx_buf, dma_len0, 0);
>                 }
>
>                 if (dma_unmap_len(tx_buf, dma_len1)) {
> @@ -1439,6 +1440,7 @@ static void mtk_tx_unmap(struct mtk_eth *eth, struct mtk_tx_buf *tx_buf,
>                                        dma_unmap_addr(tx_buf, dma_addr1),
>                                        dma_unmap_len(tx_buf, dma_len1),
>                                        DMA_TO_DEVICE);
> +                       dma_unmap_len_set(tx_buf, dma_len1, 0);
>                 }
>         }
>
Reviewed-by: Ho Jie Feng <hjf3108@gmail.com>
> --
> 2.53.0
>
>

