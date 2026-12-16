Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C8B7606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 18:26:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bPNFORi2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L0hr2Is5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=I8ULbywhkdLrBvpzIpqYgsc4Xvylr+y7wP+7o1AQLh4=; b=bPNFORi2yR8kcJxw51qfvuLHEK
	lv1wn16ZR0z9m167aN9a8bphxZ7rBM24nSlbO6RUWCUYsdWuhfzoL0BLQ4rDm4m0o4zhlH+MVZQ/v
	xDDkccU+RqFkKcCcZTRcMpYUsYnG8NSyQg8NeXmHCN3LCds/FPu5SuJmGrjSC2Ya1kN2EaFkPHipY
	xUPW86zwVFh12fuebQJAO6raGrb4+vAYst0Qcxh+RrvHHL6f9PDCts/QhDLhwAEcvNUEc12V7nYj/
	LBNtKwdS2MSUeAD480YI+bCOR6P8vGjMSyJ9UxyGK8PWV/tdrpttE+4n52D+X6hsTL5mRkh3vh+K8
	+3nhbWRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtiG-0000000EkXk-01FN;
	Wed, 16 Dec 2026 18:26:52 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtiE-0000000EkXB-0Y8s
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 18:26:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 417A462E16;
	Wed, 16 Dec 2026 18:26:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51F1A1F00936;
	Wed, 16 Dec 2026 18:26:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797445609;
	bh=I8ULbywhkdLrBvpzIpqYgsc4Xvylr+y7wP+7o1AQLh4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=L0hr2Is5laB349/OyBn8gT6ZSyG5+NsR0YgAMANf41kUuQUVzsRxJzE6ee285e1H7
	 ArCPVrOj/QvbnSigaofyQ8gZNuoJn+EwN2uoE3m042lFU3VFONwT5+VbpkBam2XOPq
	 ggAlH7iQze8CLSWCt/wzsJn5PbsJ1fqokXbxK0l18YGbJqp95jiMP67zXGHg7NeSCD
	 f6crC6moKspYDFh8WACMZSVS+Lnh7ojzt2MZM1PLRnQW67r8a7p38foZa+8DwhxYa8
	 0FmHd53+6Bsz+XiNrkcHh2m4UaGFeIk9k2d0HMikw0H1U5Wcr7a/5REtGx3p8tNvNf
	 auVMxfQDNAy/w==
Subject: Re: [PATCH net v2 1/2] net: stmmac: align BUF_SIZE_2KiB to 16 bytes
 within 11-bit descriptor field
From: netdev-bot+sashiko@kernel.org
To: wens@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 aiyengar1990@gmail.com, david.laight.linux@gmail.com,
 james.hilliard1@gmail.com, lorenzo.bianconi@oss.qualcomm.com
Date: Wed, 16 Dec 2026 18:26:47 +0000
Message-ID: <179744560788.3136.5042029879660244897@kernel.org>
In-Reply-To: <20261213112607.477267-2-wens@kernel.org>
References: <20261213112607.477267-2-wens@kernel.org>
X-sashiko-severity: Medium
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] For normal descriptors, the patch hard-caps the RX buffer at
  2032 bytes but leaves the MTU limits as they were.
- [Low] Lowering the shared BUF_SIZE_2KiB constant from 2048 to 2032
  (common.h:526) also changes RX buffer sizing on enhanced-descriptor,…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch
  edits the affected function and leaves it broken.

--

net: stmmac: align BUF_SIZE_2KiB to 16 bytes within 11-bit descriptor field

This patch lowers BUF_SIZE_2KiB from 2048 to 2032 so it fits the 11-bit
normal descriptor size field and is aligned to the DMA bus width. It drops
the "- 1" workaround and the RBS2 programming for normal RX descriptors, and
caps dma_buf_sz at BUF_SIZE_2KiB for normal descriptors. The normal
descriptor TX ring split stays at 2047.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
> index a972bee66504b..aa0f6c1f4bfb8 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> @@ -523,7 +523,7 @@ struct dma_features {
>  #define BUF_SIZE_16KiB 16368
>  #define BUF_SIZE_8KiB 8188
>  #define BUF_SIZE_4KiB 4096
> -#define BUF_SIZE_2KiB 2048
> +#define BUF_SIZE_2KiB 2032

[Severity: Low]
Does lowering the shared constant also change RX buffer sizing on enhanced
descriptor, GMAC4 and XGMAC cores?

Those cores still go through stmmac_set_bfsize() in the else branch of
stmmac_setup_dma_desc():

	else if (len > BUF_SIZE_2KiB)
		ret = BUF_SIZE_4KiB;
	else if (len > DEFAULT_BUFSIZE)
		ret = BUF_SIZE_2KiB;

For len 2033..2048 (MTU 2007..2022), they now get dma_buf_sz = 4096 instead
of 2048. Then __alloc_dma_rx_desc_resources() computes:

	dma_buf_sz_pad = stmmac_rx_offset(priv) + dma_conf->dma_buf_sz +
			 SKB_DATA_ALIGN(sizeof(struct skb_shared_info));
	num_pages = DIV_ROUND_UP(dma_buf_sz_pad, PAGE_SIZE);

With 4K pages that goes from one page to two, and the page_pool switches to
order-1 allocations.

2048 is already a multiple of 4, 8 and 16, and it fits the enhanced, GMAC4
and XGMAC size fields. The commit message says:

  Because stmmac_set_bfsize() is shared across all cores (including 64-
  and 128-bit DMA cores), BUF_SIZE_2KiB must be 16-byte aligned just like
  DEFAULT_BUFSIZE (1536), BUF_SIZE_4KiB (4096), and BUF_SIZE_16KiB
  (16368).

but 2048 already meets that requirement. Only the 11-bit normal descriptor
field needs a smaller value.

The patch already adds a normal-descriptor-only branch in
stmmac_setup_dma_desc() and a cap in ndesc_init_rx_desc(). Could the 2032
limit stay local to normal descriptors? If not, could the commit message
mention the change for the other cores?

> diff --git a/drivers/net/ethernet/stmicro/stmmac/descs_com.h b/drivers/net/ethernet/stmicro/stmmac/descs_com.h
> index 9d1a94a4fa49c..9ac37f53d556f 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/descs_com.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/descs_com.h

[ ... ]

> @@ -80,7 +72,7 @@ static inline void ndesc_end_tx_desc_on_ring(struct dma_desc *p, int end)
>  /* The maximum buffer 1 size is 2KiB - 1, limited by the mask width */
>  static inline void norm_set_tx_desc_len_on_ring(struct dma_desc *p, int len)
>  {
> -	unsigned int buffer1_max_length = BUF_SIZE_2KiB - 1;
> +	unsigned int buffer1_max_length = FIELD_MAX(TDES1_BUFFER1_SIZE_MASK);
>  
>  	if (unlikely(len > buffer1_max_length)) {
>  		p->des1 |= cpu_to_le32(FIELD_PREP(TDES1_BUFFER2_SIZE_MASK,

[Severity: High]
This isn't a bug introduced by this patch, but this function is being
modified here. Can a normal descriptor TX buffer longer than 2047 bytes
reach this split without a valid TDES3?

stmmac_xmit() only checks for jumbo frames on enhanced descriptors:

	if (enh_desc)
		is_jumbo = stmmac_is_jumbo_frm(priv, skb->len, enh_desc);

So the normal descriptor jumbo handling in chain_mode.c and ring_mode.c is
never reached, even though it holds the TX-side BUF_SIZE_2KiB users. The
non-jumbo head and fragment paths only set des2 with
stmmac_set_desc_addr(). They then pass nopaged_len or the fragment size,
which can be above 2047, to stmmac_prepare_tx_desc().

In ring mode, ndesc_prepare_tx_desc()->norm_set_tx_desc_len_on_ring()
programs TBS1 = 2047 and TBS2 = len - 2047. ndesc_ops has no
set_sec_addr(), and ring_mode.c jumbo_frm() is the only TX writer of des3.
TDES3 therefore stays 0, or whatever clean_desc3() left there.

Would the MAC then fetch len - 2047 bytes from a bus address the driver never
mapped and send them on the wire? With an IOMMU, would it fault instead?

In chain mode, norm_set_tx_desc_len_on_chain() does:

	p->des1 |= cpu_to_le32(len & TDES1_BUFFER1_SIZE_MASK);

A 2048 byte buffer is therefore programmed as 0 bytes, and 2049..4095 bytes
wrap modulo 2048.

The MTU path does not seem to prevent this. Normal descriptor cores get
max_mtu = SKB_MAX_HEAD(NET_SKB_PAD + NET_IP_ALIGN), around 3.7K with 4K
pages. stmmac_change_mtu() only checks txfifosz and BUF_SIZE_16KiB. With an
MTU above about 2033, an ordinary UDP send can build a linear skb head
larger than 2047 bytes.

This looks like the TX counterpart of the RBS2-without-RDES3 problem that
this patch removes from ndesc_rx_set_on_ring(). The v2 changelog also
mentions TX spilling into an uninitialized TDES3.

Would one of these options work?

- program TDES3 = des2 + 2047 in ring mode
- send normal descriptor TX through a working split path
- cap max_mtu for normal descriptors so TX buffers cannot exceed 2047 bytes

The follow-up commit "net: stmmac: align BUF_SIZE_8KiB to 16 bytes within
13-bit descriptor field" does not change this, so it is still present after
that commit.

[ ... ]

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 39a65e9753ab9..82b15f1c673e3 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -4125,13 +4125,22 @@ stmmac_setup_dma_desc(struct stmmac_priv *priv, unsigned int mtu)
>  
>  	len = mtu + ETH_HLEN + 2 * VLAN_HLEN + ETH_FCS_LEN;
>  
> -	/* Returns 0 or BUF_SIZE_16KiB if len > 8KiB and dwmac4 or ring mode */
> -	bfsize = stmmac_set_16kib_bfsize(priv, len);
> -	if (bfsize < 0)
> -		bfsize = 0;
> +	if (!dwmac_is_xmac(priv->plat->core_type) && !priv->plat->enh_desc) {
> +		/* Normal descriptors have an 11-bit buffer size field and RX
> +		 * DMA requires a bus-width multiple. Cap dma_buf_sz to a
> +		 * single aligned buffer1 (BUF_SIZE_2KiB) since normal
> +		 * descriptors do not program a buffer2 address.
> +		 */
> +		bfsize = min(stmmac_set_bfsize(len), BUF_SIZE_2KiB);

[Severity: Medium]
With dma_buf_sz capped at BUF_SIZE_2KiB here, and ndesc_init_rx_desc() no
longer programming RBS2, a normal descriptor RX buffer holds at most 2032
bytes. The MTU limits for these cores are unchanged, though. max_mtu is
still SKB_MAX_HEAD(NET_SKB_PAD + NET_IP_ALIGN), and stmmac_change_mtu() only
does:

	if ((txfifosz < new_mtu) || (new_mtu > BUF_SIZE_16KiB))
		return -EINVAL;

So MTUs above about 2014 (about 2006 with the double VLAN allowance) are
still accepted. Won't every received frame over 2032 bytes then spill into a
second descriptor and be dropped by ndesc_get_rx_status()?

	if (unlikely(!(rdes0 & RDES0_LAST_DESCRIPTOR))) {
		x->rx_length++;
		return discard_frame | rx_not_ls;
	}

The only visible sign is the rx_length counter. Chain mode devices such as
sun8i used RBS1 = 2047 and received 2033..2044 byte frames in a single
descriptor. Those frames are now always dropped.

The commit message documents this trade-off. Could max_mtu for normal
descriptors, or the check in stmmac_change_mtu(), be lowered to match the new
single buffer limit? That would reject the configuration instead of losing
traffic silently. This is still present at the end of the series.

> +	} else {
> +		/* Returns 0 or BUF_SIZE_16KiB if len > 8KiB and dwmac4 or ring mode */
> +		bfsize = stmmac_set_16kib_bfsize(priv, len);
> +		if (bfsize < 0)
> +			bfsize = 0;
>  
> -	if (bfsize < BUF_SIZE_16KiB)
> -		bfsize = stmmac_set_bfsize(len);
> +		if (bfsize < BUF_SIZE_16KiB)
> +			bfsize = stmmac_set_bfsize(len);
> +	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213112607.477267-1-wens%40kernel.org

