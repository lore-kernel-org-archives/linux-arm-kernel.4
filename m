Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02176606A696
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 00:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0+xxAfr3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmrSnnaS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FFTkfKtgSAtZmx86Pw3zjMN5di4bIVg2Z/lILrn8He8=; b=0+xxAfr39v/IwfFlYf0rJeqKdB
	tkb9ayLmZFR8svlXWsURYMP/T9UZXmz6aKj11ZjWaKr+8hmqqSbLKkzpopH6dsTTeXDMoXBnigyyv
	johv2d45e+ikpgvFSdq/607HdlN/tIfzjiTbZs2YLMSCUOc6y+zuA0JFYgCDAMNbSAfU00iCSvvL6
	Ya5Sfxv9NKFcNBfMcevRikUrmX5ETlCloXgcYcUphXrY5xFqiq6tiWqoGS0F2vvQExwTmmdxFmm15
	TsEWdKvDSUgAb2uP7v8EThcfkeXq7bJTsUA4CwHJgXrRTDdWnu3oTIOucwngZxozdzyG8kS48kyMA
	doTzPSVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5Dj-00000005W1a-3fWc;
	Sun, 20 Dec 2026 00:56:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5DH-00000005VpG-2djO
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 00:55:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6248C42297;
	Sun, 20 Dec 2026 00:55:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ABF91F000D9;
	Sun, 20 Dec 2026 00:55:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728147;
	bh=FFTkfKtgSAtZmx86Pw3zjMN5di4bIVg2Z/lILrn8He8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DmrSnnaSDLWwaAq+98MZwS9sZnShVhYTFY9vcV3kf8ml7xPfIYAFA6pEWgXCZJoAY
	 WyOz1lZVSZI9IScSSXEsqYwnwPRD9jzKMWgnutBRiV8aSUjMgv9pNR3Pk7CudPeJjL
	 QD2CnszXBQ2hcSYDEKJWieV/YvxaxLYu+DFfvSoGX967ndK+KHRDwWZxs5tdanfFIU
	 JCibfc1kT7O+zljFuzhYonMzRSPxRsTFUfG3BQ4+fm7t78VG960mEaFKwohC9EVmZm
	 wBaczRecl9RltMJuzLeTaIXuZ4gtFwKDiloVzz6rxyEf5fv7n/AkmDGc+YXkj78w9G
	 MHFvxvFEDRkjw==
Subject: Re: [PATCH net-next v16 4/5] net: xdp: add __xdp_return_buff() helper
From: netdev-bot+sashiko@kernel.org
To: lorenzo.bianconi@oss.qualcomm.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, Jose.Abreu@synopsys.com, boon.leong.ong@intel.com,
 horms@kernel.org, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 matthew.gerlach@altera.com, boon.khai.ng@altera.com, linux@armlinux.org.uk,
 willemb@google.com, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org, nb@tipi-net.de
Date: Sun, 20 Dec 2026 00:55:45 +0000
Message-ID: <179772814504.3147.1767002209634323491@kernel.org>
In-Reply-To: <20261218-stmmac-rx-mb-v16-4-7b4c8bcc18c3@oss.qualcomm.com>
References: <20261218-stmmac-rx-mb-v16-4-7b4c8bcc18c3@oss.qualcomm.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] This finding is a false positive and is kept only because
  requires_validation=true; the baseline decision is false.

--

net: xdp: add __xdp_return_buff() helper

This splits xdp_return_buff() into an exported __xdp_return_buff() that
takes a napi_direct argument. xdp_return_buff() stays as a static inline
wrapper that passes true, so existing callers behave as before. The stated
goal is to let stmmac release an xdp_buff with napi_direct = false on its
queue teardown and reset paths.

> diff --git a/net/core/xdp.c b/net/core/xdp.c
> index 7f9f4cb7dbd30..8b4cf859658ae 100644
> --- a/net/core/xdp.c
> +++ b/net/core/xdp.c
> @@ -546,7 +546,7 @@ void xdp_return_frag(netmem_ref netmem, const struct xdp_buff *xdp)
>  }
>  EXPORT_SYMBOL_GPL(xdp_return_frag);
>  
> -void xdp_return_buff(struct xdp_buff *xdp)
> +void __xdp_return_buff(struct xdp_buff *xdp, bool napi_direct)
>  {
>  	struct skb_shared_info *sinfo;
>  

[ ... ]

>  out:
> -	__xdp_return(virt_to_netmem(xdp->data), xdp->rxq->mem.type, true, xdp);
> +	__xdp_return(virt_to_netmem(xdp->data), xdp->rxq->mem.type,
> +		     napi_direct, xdp);
>  }
> -EXPORT_SYMBOL_GPL(xdp_return_buff);
> +EXPORT_SYMBOL_GPL(__xdp_return_buff);

[Severity: Low]
This isn't a bug, but at this commit nothing calls __xdp_return_buff()
with napi_direct = false. The commit message says:

    This lets stmmac use the common helper with napi_direct = false on the
    teardown paths.

The first caller that uses napi_direct = false shows up later in the
series, in "net: stmmac: rework stmmac_rx to support XDP rx multi-buff".
That patch adds:

    __xdp_return_buff(&rx_q->state.xdp, false);

in both __free_dma_rx_desc_resources() and stmmac_reset_rx_queue(). It
also calls __xdp_return_buff(&ctx.xdp, true) in the NAPI rx path.

All in-tree callers still go through the inline xdp_return_buff() wrapper,
which passes true, so runtime behaviour does not change here. Adding the
helper first and its user later is a normal way to split a series.

Would it help to say in the commit message that the stmmac user comes in a
later patch of this series?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3%40oss.qualcomm.com

