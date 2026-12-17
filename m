Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED568606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 21:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pggt4mC3;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RwBC/y66
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y5gs4FgTktiCy1zN5CCcD9aJ36BEeVnGEmffw+9iZss=; b=pggt4mC3WoYA4q23Jh+2yN50Fi
	sFpvGRbEpiyCtO3NAo89/DtA4x6exTvx1RLgfOSfyWYjI5Z2JvRKBYKW/rsRMNsIujzY6KGm0MwOW
	9+FnijQNJC4TG/cAfjPnDTrEKQF5Z55iscY6HtxxQU8f0x2qD7LyF7yGGj04AC21r//ylVRn9LbI7
	+Y2urFkm1qQWA2JF7jIH39yae3aundjuC+6v0es0NVWeutQP6n0ZQNqJlb0KZiE3FgAC4Q1Xm4s5b
	WvffWWMt1bZtwJ5IfgHDsQNkzoW0ZdUrA/lZOBL5+SrrcaiT3V5hXUhr8bmyeLPUih5tJL0KAiMl2
	tAO5TALA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeIhA-00000000Q0X-0uWK;
	Thu, 17 Dec 2026 21:07:24 +0000
Received: from mail-qk1-x745.google.com ([2607:f8b0:4864:20::745])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeIh8-00000000PzB-1JjL
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 21:07:23 +0000
Received: by mail-qk1-x745.google.com with SMTP id af79cd13be357-94960131b4eso237883285a.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 13:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797541640; x=1798146440; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y5gs4FgTktiCy1zN5CCcD9aJ36BEeVnGEmffw+9iZss=;
        b=RwBC/y6661hfo+Mg8QNHLk027QvE3Id01vX9fz00YgPit78WYWx9hm4m3rvrCB48ep
         0ODjQ4wBGFnAohQoJABkYGg9+G0l0EzDsGllLzY1fLPYtuiMJsDI3rsFN4JLxPY33hc7
         eF6FpC/ocA02o4S55DYurCqOgIwSxq+X8BFlDRaTNVvqRzOL+oGYjsE0WVv378UyB/Fw
         IbRJg4/gyziLoumIKNBp3pENKr2i+grFM3Fc6wcO3YPKY+q1NdHmknkEcIOFDq3OfOu9
         7JhdLZtQpMCzj++6eZZBJ/j7TO1MPiI3+YMvX8J6oGbr3pXl/V+5YWfnjRvI3UMsn2Za
         fWQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541640; x=1798146440;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y5gs4FgTktiCy1zN5CCcD9aJ36BEeVnGEmffw+9iZss=;
        b=Y3MEltohg9xdPLaapUE0S6oSFibkihyqOcXjIlFMfdDFKVJ+7vU3wLanijmjWmm/DO
         IuDCeRjSpAnmqngMxbuknylU9taWbHdhXXmGCR9Gh2L8BkiwuJYX9PtMjrVIUMz+qzgB
         VZR9g0u40vNv66d3/JVGWVVU55Oj1G1DyF1LU7ffuBiy8bF65SiE2DixLvyXjxfQvARq
         OehepA+qI3U1GjMRinHPqGW4hEuLWDSHtCJppA4hYHc//aOlIgWkUKI0be1A5pMK3k6w
         mfdMhaNCiTEyxDwlgsAViLeERpBFi+EBmS5rsNlyJ3e0blVzjWXL8DjcnQk1T+KFfyMq
         l2pw==
X-Forwarded-Encrypted: i=1; AL+hErG3aJOuMTzKVB4YFKcZTxH5HGXnZFNQ74VzJ15IylvAA1uro08iXLhrHeHRM8D7/HgQa8+hjoGMZGBx499hCCiM@lists.infradead.org
X-Gm-Message-State: AB4q+uGO89IX7xuBDKMWXSNxrolCQu5IYMibsmT3YQIvykQxRQt0SeSo
	IzJbpeZpEDqVUsyB/KPlxUpYb7m/Hs5iuFJXyHAmImIlLaq94+YOVRC5ie98I8Zgd5PPrwQV4p9
	CxHMjIl8i0A==
X-Received: from qkbm27.prod.google.com ([2002:a05:620a:6b9b:b0:93f:3e52:b5ba])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:2a0f:b0:949:6ece:8ae8
 with SMTP id af79cd13be357-94f135607b7mr587258485a.71.1797541638739; Thu, 17
 Dec 2026 13:07:18 -0800 (PST)
Date: Thu, 17 Dec 2026 16:07:18 -0500
In-Reply-To: <20261211-stmmac-rx-mb-v15-3-ab1c157583c7@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-stmmac-rx-mb-v15-0-ab1c157583c7@oss.qualcomm.com> <20261211-stmmac-rx-mb-v15-3-ab1c157583c7@oss.qualcomm.com>
Message-ID: <willemb.b2881ccb1f6b@google.com>
Subject: Re: [PATCH net-next v15 3/5] net: xdp: add xdp_buff_shrink_tail() helper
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
	bpf@vger.kernel.org, Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_130722_415083_794685C0 
X-CRM114-Status: GOOD (  33.08  )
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
> Move the XDP tail-shrink logic out of bpf_xdp_adjust_tail() into
> net/core/xdp.c so it can be shared with drivers. The frag helpers
> (bpf_xdp_shrink_data_zc(), bpf_xdp_shrink_data() and
> bpf_xdp_frags_shrink_tail()) move along with it and are renamed to
> xdp_buff_shrink_data_zc(), xdp_buff_shrink_data() and
> xdp_frags_shrink_tail().
> 
> Add xdp_buff_shrink_tail(), which handles the linear case too and is
> exported with EXPORT_SYMBOL_GPL() for driver use. Unlike
> bpf_xdp_adjust_tail(), it takes the number of bytes to remove as a
> positive value; bpf_xdp_adjust_tail() keeps its signed offset ABI and
> passes -offset for the shrink case. Negative offsets are rejected.
> 
> bpf_xdp_pull_data() keeps using the frag helper under its new name.
> Behavior for valid offsets is unchanged.
> 
> This lets stmmac use the common helper to strip the Ethernet FCS from
> the xdp_buff it accumulates for a multi-descriptor frame.
> 
> Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> ---
>  include/net/xdp.h |  3 ++
>  net/core/filter.c | 80 +++----------------------------------------------
>  net/core/xdp.c    | 89 +++++++++++++++++++++++++++++++++++++++++++++++++++++++
>  3 files changed, 96 insertions(+), 76 deletions(-)
> 
> diff --git a/include/net/xdp.h b/include/net/xdp.h
> index 07231adfb5f8..02289028044c 100644
> --- a/include/net/xdp.h
> +++ b/include/net/xdp.h
> @@ -388,6 +388,9 @@ struct sk_buff *__xdp_build_skb_from_frame(struct xdp_frame *xdpf,
>  struct sk_buff *xdp_build_skb_from_frame(struct xdp_frame *xdpf,
>  					 struct net_device *dev);
>  struct xdp_frame *xdpf_clone(struct xdp_frame *xdpf);
> +int xdp_buff_shrink_tail(struct xdp_buff *xdp, int offset);
> +bool xdp_buff_shrink_data(struct xdp_buff *xdp, skb_frag_t *frag,
> +			  int shrink, bool tail);
>  
>  static inline
>  void xdp_convert_frame_to_buff(const struct xdp_frame *frame,
> diff --git a/net/core/filter.c b/net/core/filter.c
> index 88b8604133da..979a6b452fd2 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c
> @@ -4439,88 +4439,16 @@ static int bpf_xdp_frags_increase_tail(struct xdp_buff *xdp, int offset)
>  	return 0;
>  }
>  
> -static struct xdp_buff *bpf_xdp_shrink_data_zc(struct xdp_buff *xdp, int shrink,
> -					       bool tail, bool release)
> -{
> -	struct xdp_buff *zc_frag = tail ? xsk_buff_get_tail(xdp) :
> -					  xsk_buff_get_head(xdp);
> -
> -	if (release) {
> -		xsk_buff_del_frag(zc_frag);
> -	} else {
> -		if (tail)
> -			zc_frag->data_end -= shrink;
> -		else
> -			zc_frag->data += shrink;
> -	}
> -
> -	return zc_frag;
> -}
> -
> -static bool bpf_xdp_shrink_data(struct xdp_buff *xdp, skb_frag_t *frag,
> -				int shrink, bool tail)
> -{
> -	enum xdp_mem_type mem_type = xdp->rxq->mem.type;
> -	bool release = skb_frag_size(frag) == shrink;
> -	netmem_ref netmem = skb_frag_netmem(frag);
> -	struct xdp_buff *zc_frag = NULL;
> -
> -	if (mem_type == MEM_TYPE_XSK_BUFF_POOL) {
> -		netmem = 0;
> -		zc_frag = bpf_xdp_shrink_data_zc(xdp, shrink, tail, release);
> -	}
> -
> -	if (release) {
> -		__xdp_return(netmem, mem_type, false, zc_frag);
> -	} else {
> -		if (!tail)
> -			skb_frag_off_add(frag, shrink);
> -		skb_frag_size_sub(frag, shrink);
> -	}
> -
> -	return release;
> -}
> -
> -static int bpf_xdp_frags_shrink_tail(struct xdp_buff *xdp, int offset)
> -{
> -	struct skb_shared_info *sinfo = xdp_get_shared_info_from_buff(xdp);
> -	int i, n_frags_free = 0, len_free = 0;
> -
> -	if (unlikely(offset > (int)xdp_get_buff_len(xdp) - ETH_HLEN))
> -		return -EINVAL;
> -
> -	for (i = sinfo->nr_frags - 1; i >= 0 && offset > 0; i--) {
> -		skb_frag_t *frag = &sinfo->frags[i];
> -		int shrink = min_t(int, offset, skb_frag_size(frag));
> -
> -		len_free += shrink;
> -		offset -= shrink;
> -		if (bpf_xdp_shrink_data(xdp, frag, shrink, true))
> -			n_frags_free++;
> -	}
> -	sinfo->nr_frags -= n_frags_free;
> -	sinfo->xdp_frags_size -= len_free;
> -
> -	if (unlikely(!sinfo->nr_frags)) {
> -		xdp_buff_clear_frags_flag(xdp);
> -		xdp_buff_clear_frag_pfmemalloc(xdp);
> -		xdp->data_end -= offset;
> -	}

Can you take a look at this LLM observation?

[severity: medium, confidence: high]
When n_frags_free > 0 and sinfo->nr_frags remains non-zero,
sinfo->xdp_frags_truesize is left stale (still including the truesize of
the freed tail fragment(s)).

In xdp_build_skb_from_buff() (net/core/xdp.c:666), tsize is computed as
`sinfo->xdp_frags_truesize ? : nr_frags * xdp->frame_sz`. Any driver
that attaches fragments via xdp_buff_add_frag(..., truesize > 0) -- now
including stmmac on every normal RX packet in Patch 5/5 -- will
overcharge skb->truesize by the freed page(s) whenever a multi-frag
frame ends with 1..4 FCS bytes in its last fragment (or when BPF shrinks
past a fragment boundary).

Because skb_frag_t does not store per-fragment truesize and drivers like
fbnic/libeth pass variable per-frag truesize (not always equal to
rxq->frag_size), blindly subtracting n_frags_free * rxq->frag_size here
could underflow. Either document the contract clearly (and have
uniform-page drivers like stmmac pass truesize = 0 to
xdp_buff_add_frag() so xdp_build_skb_from_buff() derives the exact
post-shrink `nr_frags * xdp->frame_sz`), or handle xdp_frags_truesize
adjustment explicitly.

> -
> -	return 0;
> -}
> -
>  BPF_CALL_2(bpf_xdp_adjust_tail, struct xdp_buff *, xdp, int, offset)
>  {
>  	void *data_hard_end = xdp_data_hard_end(xdp); /* use xdp->frame_sz */
>  	void *data_end = xdp->data_end + offset;
>  
> -	if (unlikely(xdp_buff_has_frags(xdp))) { /* non-linear xdp buff */
> -		if (offset < 0)
> -			return bpf_xdp_frags_shrink_tail(xdp, -offset);
> +	if (offset < 0)
> +		return xdp_buff_shrink_tail(xdp, -offset);
>  
> +	if (unlikely(xdp_buff_has_frags(xdp))) /* non-linear xdp buff */
>  		return bpf_xdp_frags_increase_tail(xdp, offset);
> -	}
>  
>  	/* Notice that xdp_data_hard_end have reserved some tailroom */
>  	if (unlikely(data_end > data_hard_end))
> @@ -12851,7 +12779,7 @@ __bpf_kfunc int bpf_xdp_pull_data(struct xdp_md *x, u32 len)
>  		xdp->data_end += shrink;
>  		sinfo->xdp_frags_size -= shrink;
>  		delta -= shrink;
> -		if (bpf_xdp_shrink_data(xdp, frag, shrink, false))
> +		if (xdp_buff_shrink_data(xdp, frag, shrink, false))
>  			n_frags_free++;
>  	}
>  
> diff --git a/net/core/xdp.c b/net/core/xdp.c
> index 1d679e8fd649..055931263413 100644
> --- a/net/core/xdp.c
> +++ b/net/core/xdp.c
> @@ -673,6 +673,95 @@ struct sk_buff *xdp_build_skb_from_buff(const struct xdp_buff *xdp)
>  }
>  EXPORT_SYMBOL_GPL(xdp_build_skb_from_buff);
>  
> +static struct xdp_buff *xdp_buff_shrink_data_zc(struct xdp_buff *xdp,
> +						int shrink, bool tail,
> +						bool release)
> +{
> +	struct xdp_buff *zc_frag = tail ? xsk_buff_get_tail(xdp) :
> +					  xsk_buff_get_head(xdp);
> +
> +	if (release) {
> +		xsk_buff_del_frag(zc_frag);
> +	} else {
> +		if (tail)
> +			zc_frag->data_end -= shrink;
> +		else
> +			zc_frag->data += shrink;
> +	}
> +
> +	return zc_frag;
> +}
> +
> +bool xdp_buff_shrink_data(struct xdp_buff *xdp, skb_frag_t *frag,
> +			  int shrink, bool tail)
> +{
> +	enum xdp_mem_type mem_type = xdp->rxq->mem.type;
> +	bool release = skb_frag_size(frag) == shrink;
> +	netmem_ref netmem = skb_frag_netmem(frag);
> +	struct xdp_buff *zc_frag = NULL;
> +
> +	if (mem_type == MEM_TYPE_XSK_BUFF_POOL) {
> +		netmem = 0;
> +		zc_frag = xdp_buff_shrink_data_zc(xdp, shrink, tail, release);
> +	}
> +
> +	if (release) {
> +		__xdp_return(netmem, mem_type, false, zc_frag);
> +	} else {
> +		if (!tail)
> +			skb_frag_off_add(frag, shrink);
> +		skb_frag_size_sub(frag, shrink);
> +	}
> +
> +	return release;
> +}
> +
> +static int xdp_frags_shrink_tail(struct xdp_buff *xdp, int offset)
> +{
> +	struct skb_shared_info *sinfo = xdp_get_shared_info_from_buff(xdp);
> +	int i, n_frags_free = 0, len_free = 0;
> +
> +	if (unlikely(offset > (int)xdp_get_buff_len(xdp) - ETH_HLEN))
> +		return -EINVAL;
> +
> +	for (i = sinfo->nr_frags - 1; i >= 0 && offset > 0; i--) {
> +		skb_frag_t *frag = &sinfo->frags[i];
> +		int shrink = min_t(int, offset, skb_frag_size(frag));
> +
> +		len_free += shrink;
> +		offset -= shrink;
> +		if (xdp_buff_shrink_data(xdp, frag, shrink, true))
> +			n_frags_free++;
> +	}
> +	sinfo->nr_frags -= n_frags_free;
> +	sinfo->xdp_frags_size -= len_free;
> +
> +	if (unlikely(!sinfo->nr_frags)) {
> +		xdp_buff_clear_frags_flag(xdp);
> +		xdp_buff_clear_frag_pfmemalloc(xdp);
> +		xdp->data_end -= offset;
> +	}
> +
> +	return 0;
> +}
> +
> +int xdp_buff_shrink_tail(struct xdp_buff *xdp, int offset)
> +{
> +	if (unlikely(offset < 0))
> +		return -EINVAL;
> +
> +	if (unlikely(xdp_buff_has_frags(xdp))) /* non-linear xdp buff */
> +		return xdp_frags_shrink_tail(xdp, offset);
> +
> +	if (unlikely(offset > xdp->data_end - xdp->data - ETH_HLEN))
> +		return -EINVAL;
> +
> +	xdp->data_end = xdp->data_end - offset;
> +
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(xdp_buff_shrink_tail);
> +
>  /**
>   * xdp_copy_frags_from_zc - copy frags from XSk buff to skb
>   * @skb: skb to copy frags to
> 
> -- 
> 2.56.1
> 



