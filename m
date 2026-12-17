Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9086F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 21:10:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oldYujAX;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M2Vfx5DD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=el3zbVP+xkezE4QqzC0/UTfGDipLwWjAxpA+XvzHbHs=; b=oldYujAX7xmgT3qZ4kSJUDgyyN
	ocRTiq+FK8ivcTj5jsZngKUXDaqYg7xi2bbZUi89eQPzmtaJwBaKOBdGKaCsexKXrIGikLQ2VwFgm
	PbXo061moRTYYmQB9nH/1Hz7xVtYNkkcUQYxVt48WApYtMbEHDV55Ezleag5ilOT+YPFSxAjKy4kE
	8z+zDsqe36EotmjEabD/Kc5YgpNDU4num0YoOP2hGKKd2ftf6ZnpOX0lJdG9F2vChIKCUfQVcsEas
	sBMn0T6Pnuw2Z8+I7y9cjAXp/peUHHkSQK9kdXLBPCU0ISDjq+NDr8QJLPezZcpSbxlCZcx41yJXh
	0hxEY04w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeIkM-00000000QGI-3UJz;
	Thu, 17 Dec 2026 21:10:42 +0000
Received: from mail-qt1-x846.google.com ([2607:f8b0:4864:20::846])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeIkK-00000000QFr-1Zip
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 21:10:42 +0000
Received: by mail-qt1-x846.google.com with SMTP id d75a77b69052e-5602a8d7ca4so21832501cf.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 13:10:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797541838; x=1798146638; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=el3zbVP+xkezE4QqzC0/UTfGDipLwWjAxpA+XvzHbHs=;
        b=M2Vfx5DDTsbo7FYi2sCTNcioqyBvDTyUjzX/dt0YV1R68aHi3eEFJB2ZhlxrTie0mz
         UtenaX2kuoMICEaGVJ77HCqKgBLKCyrqY1M6Y+lQIVUEHp/xlpiIqHeWOjKkyg7EDqM4
         rUeb9otHNXJtx1d3Q75puwxgDli7xuRrLOowWV1mFXg2bj8MIt9jiQzvH12FH5BcByvY
         qjbMmxuXHOBIa2nNHi/eyI+mH35VQX/kN/Joh1r8gO9zjSRBy/HrObeP/O+9soUFQe2U
         /UKdlJYz6YFeu6uW3d8MoJzinDz7c6rLR6eGj7BC+11QLYwdj32KLGBY3uCiSErX9ttS
         sj8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541838; x=1798146638;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=el3zbVP+xkezE4QqzC0/UTfGDipLwWjAxpA+XvzHbHs=;
        b=P3e7ciWFTLyWL8JnJXwvn3p/i9OL3zwVo+KYa9m0EFH3LeiJI/5uxht97C/G7iO/78
         uHV/mB+Djk366MLF+S0/foYhRyXz/qtC0deZhxVUNYm7R1YXqMUVLIg1psLGmV3nPiw6
         Trq8QEUPHQqnUFyOlxDvov1xu/Eb3dP8exxMoO/ZyaQCWir1CviT02SmvDUlNcQi5E7/
         4hBtaajJzAD/o1UGDeuSyULF69YZzwuqvvLkawcUsi8MqpYRLZ9med39Mxwpe2+N2eue
         qU+6o08L447LZy+YPyJSXCqHATQCHf4IiYk0cehE9l3uJ2Ore6gGQLRIE02HkU7+IDob
         jLkg==
X-Forwarded-Encrypted: i=1; AL+hErF4maYcec0oMIeEctGdUbOQiM7T0L0aM8X1dBuHzU5KJWtWRlrEtLUXKg4yISnuEiNuLelRNoZYqHGqzJ84adXG@lists.infradead.org
X-Gm-Message-State: AB4q+uEnNd4g1of2DGqD9UxuvccDE2F6x9MIwkW+8PEHyESr98yYjYzf
	2K/98e+Rdc/pHn3ChmxjtedtngLrgcI/m80NUHgX4kbz8BqC91JMs2cIIVWMe78wpxGwYiR0MPG
	CkazdYvuFWA==
X-Received: from qvsi2.prod.google.com ([2002:a0c:fd22:0:b0:91f:1004:2b9c])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622b:1d2:20b0:55f:117d:9994
 with SMTP id d75a77b69052e-56050b511d7mr42529071cf.75.1797541837796; Thu, 17
 Dec 2026 13:10:37 -0800 (PST)
Date: Thu, 17 Dec 2026 16:10:37 -0500
In-Reply-To: <20261211-stmmac-rx-mb-v15-5-ab1c157583c7@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-stmmac-rx-mb-v15-0-ab1c157583c7@oss.qualcomm.com> <20261211-stmmac-rx-mb-v15-5-ab1c157583c7@oss.qualcomm.com>
Message-ID: <willemb.fc4534897a03@google.com>
Subject: Re: [PATCH net-next v15 5/5] net: stmmac: rework stmmac_rx to support
 XDP rx multi-buff
From: Willem de Bruijn <willemb@google.com>
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>, 
	Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Jose Abreu <Jose.Abreu@synopsys.com>, 
	Ong Boon Leong <boon.leong.ong@intel.com>, Simon Horman <horms@kernel.org>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Matthew Gerlach <matthew.gerlach@altera.com>, Boon Khai Ng <boon.khai.ng@altera.com>, 
	Russell King <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	bpf@vger.kernel.org, Nicolai Buchwitz <nb@tipi-net.de>, 
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_131040_469184_6EA41279 
X-CRM114-Status: GOOD (  42.11  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-24.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lorenzo Bianconi wrote:
> An earlier commit dropped frames split across multiple descriptors, or
> using a second buffer, while XDP was enabled. This prevented the
> per-descriptor XDP path from re-parsing frame tails and from applying FCS
> handling to truncated buffers.
> 
> Rework stmmac_rx() to accumulate all the descriptors that make up a frame
> in an xdp_buff, so the XDP program runs on the full (possibly fragmented)
> packet instead of just the first buffer. Frames split across descriptors
> or buffers are now passed to programs loaded with BPF_F_XDP_HAS_FRAGS;
> programs without that capability continue to drop fragmented frames. When
> the frame is not consumed by the program, assemble the skb from the head
> buffer and the collected fragments with xdp_build_skb_from_buff().
> 
> Note that XDP still rejects an MTU larger than ETH_DATA_LEN
> (stmmac_xdp_set_prog(), stmmac_change_mtu()) and disables SPH, so an
> ordinary frame fits in a single buffer. This path is therefore exercised
> by frames that do span several descriptors (for example jumbo frames the
> MAC admits through its jumbo-enable bit) and is groundwork for extending
> XDP to jumbo/SPH; it does not enable XDP jumbo support by itself.
> 
> For the same reason, NETDEV_XDP_ACT_RX_SG is not advertised yet, so
> userspace does not attempt multi-buffer XDP setups that the MTU and
> program checks above would reject.
> 
> To do so, store the in-progress xdp_buff in rx_q->state instead of the
> partially built skb, so the accumulated head and fragments survive a NAPI
> poll boundary (mid-frame dma_own or dirty_rx break). The state is saved
> only while a frame is in progress and cleared once it completes, leaving
> it untouched when the poll does not process anything (e.g. netpoll invoked
> with a zero budget).
> 
> In addition:
> - register the xdp_rxq with the fragment allocation size, so
>   bpf_xdp_adjust_tail() can grow the tail of fragmented frames;
> - build the skb with xdp_build_skb_from_buff(), which passes
>   xdp->frame_sz to napi_build_skb(), so skb_shinfo() lands on the same
>   shared_info the fragments were accumulated into. xdp->frame_sz is the
>   page_pool order-N allocation size (PAGE_SIZE << order, with
>   order_base_2() rounding num_pages up), so the head truesize grows from
>   num_pages * PAGE_SIZE: on 4K pages 12K -> 16K for an 8K buffer and
>   20K -> 32K for a 16K buffer. This is more accurate but also affects
>   non-XDP traffic and reduces the effective socket receive buffer for
>   jumbo MTU users;
> - carry the XDP metadata written with bpf_xdp_adjust_meta() into the skb
>   from the accumulated xdp_buff via skb_metadata_set(), preserving the
>   existing linear PASS path behavior and extending it to fragmented frames,
>   so TC/BPF programs can read it through data_meta;
> - attach fragments with xdp_buff_add_frag(), which initializes all the
>   shared_info fields and takes care of the pfmemalloc bit;
> - charge fragments the whole page_pool page size (xdp->frame_sz) as
>   truesize instead of the old dma_buf_sz; with SPH/buf2 most frames carry
>   a fragment, so skb->truesize grows by roughly 1.5x on 4K pages and 2x on
>   64K pages, which reduces the effective socket receive buffer. The new
>   value is more accurate now that a fragment is a full page_pool page, but
>   it is a behavior change;
> - release the buffers collected in the xdp_buff with __xdp_return_buff()
>   when a frame is dropped on RX errors, instead of relying on
>   dev_kfree_skb() recycling the skb frags; the latter no longer applies
>   now that the head and fragments live in an xdp_buff rather than a
>   partially built skb;
> - drop the whole frame when it would exceed MAX_SKB_FRAGS, where the
>   previous skb_add_rx_frag() calls were unbounded;
> - strip the Ethernet FCS from the accumulated xdp_buff with the common
>   xdp_buff_shrink_tail() helper for both linear and fragmented frames,
>   instead of trimming the skb or the first descriptor length.
> 
> Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>
> Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> ---
>  drivers/net/ethernet/stmicro/stmmac/stmmac.h      |   3 +-
>  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 230 ++++++++++------------
>  2 files changed, 108 insertions(+), 125 deletions(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> index fa9ef4212982..d77e442249ab 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> @@ -133,7 +133,8 @@ struct stmmac_rx_queue {
>  	dma_addr_t dma_rx_phy;
>  	unsigned int state_saved;
>  	struct {
> -		struct sk_buff *skb;
> +		struct xdp_buff xdp;
> +		unsigned int n_descs;
>  		unsigned int len;
>  		unsigned int error;
>  	} state;
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 69eb78a7fcc7..d6c9bfa25338 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -2197,8 +2197,10 @@ static void __free_dma_rx_desc_resources(struct stmmac_priv *priv,
>  	else
>  		dma_free_rx_skbufs(priv, dma_conf, queue);
>  
> -	dev_kfree_skb_any(rx_q->state.skb);
> -	rx_q->state.skb = NULL;
> +	if (rx_q->state.n_descs && !rx_q->xsk_pool) {
> +		__xdp_return_buff(&rx_q->state.xdp, false);
> +		rx_q->state.n_descs = 0;
> +	}
>  	rx_q->state_saved = false;
>  	rx_q->buf_alloc_num = 0;
>  	rx_q->xsk_pool = NULL;
> @@ -2318,10 +2320,6 @@ static int __alloc_dma_rx_desc_resources(struct stmmac_priv *priv,
>  			 SKB_DATA_ALIGN(sizeof(struct skb_shared_info));
>  	num_pages = DIV_ROUND_UP(dma_buf_sz_pad, PAGE_SIZE);
>  
> -	rx_q->queue_index = queue;
> -	rx_q->priv_data = priv;
> -	rx_q->napi_skb_frag_size = num_pages * PAGE_SIZE;
> -
>  	pp_params.flags = PP_FLAG_DMA_MAP | PP_FLAG_DMA_SYNC_DEV;
>  	pp_params.pool_size = dma_conf->dma_rx_size;
>  	pp_params.order = order_base_2(num_pages);
> @@ -2353,6 +2351,10 @@ static int __alloc_dma_rx_desc_resources(struct stmmac_priv *priv,
>  		goto err_free_buf_pool;
>  	}
>  
> +	rx_q->queue_index = queue;
> +	rx_q->priv_data = priv;
> +	rx_q->napi_skb_frag_size = PAGE_SIZE << pp_params.order;
> +
>  	if (priv->extend_desc)
>  		rx_q->dma_erx = addr;
>  	else
> @@ -2364,7 +2366,8 @@ static int __alloc_dma_rx_desc_resources(struct stmmac_priv *priv,
>  	else
>  		napi_id = ch->rx_napi.napi_id;
>  
> -	ret = xdp_rxq_info_reg(&rx_q->xdp_rxq, priv->dev, queue, napi_id);
> +	ret = __xdp_rxq_info_reg(&rx_q->xdp_rxq, priv->dev, queue, napi_id,
> +				 rx_q->napi_skb_frag_size);
>  	if (ret) {
>  		netdev_err(priv->dev, "Failed to register xdp rxq info\n");
>  		goto err_free_dma;
> @@ -5546,8 +5549,8 @@ static int __stmmac_xdp_run_prog(struct stmmac_priv *priv,
>  static struct sk_buff *stmmac_xdp_run_prog(struct stmmac_priv *priv,
>  					   struct xdp_buff *xdp)
>  {
> +	int res = STMMAC_XDP_CONSUMED;
>  	struct bpf_prog *prog;
> -	int res;
>  
>  	prog = READ_ONCE(priv->xdp_prog);
>  	if (!prog) {
> @@ -5555,7 +5558,8 @@ static struct sk_buff *stmmac_xdp_run_prog(struct stmmac_priv *priv,
>  		goto out;
>  	}
>  
> -	res = __stmmac_xdp_run_prog(priv, prog, xdp);
> +	if (likely(!xdp_buff_has_frags(xdp) || prog->aux->xdp_has_frags))
> +		res = __stmmac_xdp_run_prog(priv, prog, xdp);
>  out:
>  	return ERR_PTR(-res);
>  }
> @@ -5885,6 +5889,25 @@ static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
>  	return failure ? limit : (int)count;
>  }
>  
> +static bool stmmac_build_xdp_frags(struct stmmac_priv *priv,
> +				   struct stmmac_rx_queue *rx_q,
> +				   unsigned int len, struct page *page,
> +				   unsigned int offset,
> +				   enum dma_data_direction dma_dir,
> +				   struct xdp_buff *xdp)
> +{
> +	dma_addr_t dma_addr = page_pool_get_dma_addr(page) + offset;
> +
> +	dma_sync_single_for_cpu(priv->device, dma_addr, len, dma_dir);
> +	if (!xdp_buff_add_frag(xdp, page_to_netmem(page), offset, len,
> +			       xdp->frame_sz)) {
> +		page_pool_put_full_page(rx_q->page_pool, page, true);
> +		return false;
> +	}

Two more LLM points to consider:

[severity: medium, confidence: high]
Every stmmac fragment comes from rx_q->page_pool with uniform size
`xdp->frame_sz`. Passing `xdp->frame_sz` here populates
`sinfo->xdp_frags_truesize`, which `xdp_buff_shrink_tail()` (Patch 3/5)
does not decrement when FCS stripping frees a trailing 1..4 byte
fragment on a frame with `nr_frags >= 2`. As a result,
`xdp_build_skb_from_buff()` charges the freed page's `xdp->frame_sz`
(4 KiB to 64 KiB) to `skb->truesize`.

Passing `0` for `truesize` here lets `xdp_build_skb_from_buff()` use
its `nr_frags * xdp->frame_sz` fallback, which stays exact even after
`xdp_buff_shrink_tail()`, `bpf_xdp_adjust_tail()`, or
`bpf_xdp_pull_data()` releases fragments (unless Patch 3/5 updates
`xdp_frags_truesize` itself).

> +
> +	return true;
> +}
> +
> @@ -6144,21 +6116,28 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
>  		if (!stmmac_get_rx_hash(priv, p, &hash, &hash_type))
>  			skb_set_hash(skb, hash, hash_type);
>  
> -		skb_record_rx_queue(skb, queue);
>  		napi_gro_receive(&ch->rx_napi, skb);
>  		rx_packets++;
>  		rx_bytes += len;
>  next:
>  		in_progress = false;
> -		skb = NULL;
> +		n_descs = 0;
> +		count++;
> +		continue;
> +error_free_frag:
> +		if (n_descs)
> +			__xdp_return_buff(&ctx.xdp, true);
> +		in_progress = false;
> +		n_descs = 0;
>  		count++;
>  	}
>  
> -	if (in_progress || skb) {
> -		rx_q->state_saved = true;
> -		rx_q->state.skb = skb;
> +	if (in_progress || n_descs) {
> +		rx_q->state.xdp = ctx.xdp;
> +		rx_q->state.n_descs = n_descs;
>  		rx_q->state.error = error;
>  		rx_q->state.len = len;
> +		rx_q->state_saved = true;
>  	}

And this one:

[severity: medium, confidence: high]
`ctx` is an uninitialized local struct (`struct stmmac_xdp_buff ctx;`,
with only `ctx.priv = priv;` set at entry). If the first descriptor of a
multi-descriptor frame reports `discard_frame | rx_not_ls` -- which
happens on every multi-descriptor frame on dwmac100/dwmac1000 via
ndesc_get_rx_status() and enh_desc_get_rx_status(), or on an
extend_desc error -- `in_progress` is true, `error` is 1, and `n_descs`
is still 0 when execution jumps to `read_again`.

If the subsequent descriptor breaks out of the loop on `dma_own` or
`next_entry == rx_q->dirty_rx`, `rx_q->state.xdp = ctx.xdp;` copies
uninitialized stack memory into `rx_q->state.xdp` (and the next poll
copies those uninitialized bytes back into `ctx.xdp`). Although
`n_descs == 0` guards every dereference, copying an uninitialized
struct is undefined behavior and triggers KMSAN. Guarding the struct
copy with `if (n_descs)` on save and `if (rx_q->state.n_descs)` on
restore avoids it cleanly.

>  
>  	stmmac_finalize_xdp_rx(priv, xdp_status);
> @@ -8539,9 +8518,12 @@ static void stmmac_reset_rx_queue(struct stmmac_priv *priv, u32 queue)
>  {
>  	struct stmmac_rx_queue *rx_q = &priv->dma_conf.rx_queue[queue];
>  
> -	dev_kfree_skb_any(rx_q->state.skb);
> -	rx_q->state.skb = NULL;
> +	if (rx_q->state.n_descs && !rx_q->xsk_pool) {
> +		__xdp_return_buff(&rx_q->state.xdp, false);
> +		rx_q->state.n_descs = 0;
> +	}
>  	rx_q->state_saved = false;
> +
>  	rx_q->cur_rx = 0;
>  	rx_q->dirty_rx = 0;
>  }
> 
> -- 
> 2.56.1
> 



