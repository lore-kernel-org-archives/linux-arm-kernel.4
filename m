Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C5C606A68B
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 00:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2sDc0N62;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ctxatelv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=urFkYvqDVs6UceteNaQFXyaQNFtlz+NYZHi+3wZHri8=; b=2sDc0N62lw+7EdAfnEBuRUICyI
	k9YZB1If7ktC2DsDWgsIUDUU/uRSRRkOZQT0vz6f1DkgGlKy5matendlJ9LeU4CFOSYteHujWIpZq
	EpPgOT1W8SRBu6tzTllPuATXzVdbxth8jO6lwFoBDBgVl9bsOyBL4lBgz2V4y6+AfaG58Sgbq+rSZ
	8xm1Ak/OjRbMKzCKOKpU1Mx+6u2whwl3SWNgQP8GZY5dyco8VgA1r2kueXaVJR1kZJIbc48EvEXx9
	5+w8NU8nAmeOTW2g7XEK2CzjikesoP+YFvcEoiikhNa6XoKIavBQ8C2nQNLsBkl772nxqszj4N+zB
	ikUG1SbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5Dj-00000005W1J-2ui1;
	Sun, 20 Dec 2026 00:56:15 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5DF-00000005VnW-101Q
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 00:55:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 004C640193;
	Sun, 20 Dec 2026 00:55:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1277B1F000DA;
	Sun, 20 Dec 2026 00:55:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728144;
	bh=urFkYvqDVs6UceteNaQFXyaQNFtlz+NYZHi+3wZHri8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ctxatelv8Et/rO9l7xAZ0lZZxNUDjYeyWiGvNBfMYq5j8ttNIhtBKfMuMKKp51Lva
	 fKXGN2IrRkUC2nhUeqRqkPsZkEegvfN9gGke5AXnySFWvr8Z+DYbe3jpuceqeiqGKX
	 QnMng1/bixnd52UDMd1uztwZFLqmqMOqzW30hsdt3VInvvKDKEDKmrV59SeCR63Ke5
	 FHcs5P78U70LdNjH8fvSxIVyiy10SD5uwwLBPgs1QXn0jVV0x6JUx91ye0ooYQkjqT
	 kAyFM/0Jid5uFFHbvu47q0vgaH1etyhBlEyZ5aLJM2pnFx0esqHJekxg4ZrxuRejbu
	 pYfPFRNeH3GWQ==
Subject: Re: [PATCH net-next v16 3/5] net: xdp: add xdp_buff_shrink_tail() helper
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
Date: Sun, 20 Dec 2026 00:55:42 +0000
Message-ID: <179772814261.3147.568774575783939206@kernel.org>
In-Reply-To: <20261218-stmmac-rx-mb-v16-3-7b4c8bcc18c3@oss.qualcomm.com>
References: <20261218-stmmac-rx-mb-v16-3-7b4c8bcc18c3@oss.qualcomm.com>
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

- [Low] The concern is that the new exported xdp_buff_shrink_tail() does
  not document that it may free whole trailing frags through…
- [Low] The new exported xdp_buff_shrink_tail(struct xdp_buff *xdp, int
  offset), declared at include/net/xdp.h:404 and defined at…

--

net: xdp: add xdp_buff_shrink_tail() helper

This moves the XDP tail-shrink logic out of bpf_xdp_adjust_tail() into
net/core/xdp.c and renames the frag helpers. It also adds an exported
xdp_buff_shrink_tail(). The helper takes a positive number of bytes to
remove and handles linear buffers too, so stmmac can use it to strip the
FCS from multi-descriptor frames.

> diff --git a/include/net/xdp.h b/include/net/xdp.h
> index d0269a995b16e..f01fd13e547dc 100644
> --- a/include/net/xdp.h
> +++ b/include/net/xdp.h
> @@ -401,6 +401,9 @@ struct sk_buff *__xdp_build_skb_from_frame(struct xdp_frame *xdpf,
>  struct sk_buff *xdp_build_skb_from_frame(struct xdp_frame *xdpf,
>  					 struct net_device *dev);
>  struct xdp_frame *xdpf_clone(struct xdp_frame *xdpf);
> +int xdp_buff_shrink_tail(struct xdp_buff *xdp, int offset);
> +bool xdp_buff_shrink_data(struct xdp_buff *xdp, skb_frag_t *frag,
> +			  int shrink, bool tail);

[Severity: Low]
This is a documentation question rather than a bug. xdp_buff_shrink_tail()
is now exported for drivers. Should it say somewhere that it can free
whole trailing frags?

The release happens along this path:

  xdp_buff_shrink_tail()
    xdp_frags_shrink_tail()
      xdp_buff_shrink_data()
        __xdp_return()

The free method comes from xdp->rxq->mem.type. A driver that still tracks
one of those pages could free it a second time.

bpf_xdp_adjust_tail() already releases frags the same way. The stmmac
caller later in the series also clears buf->page and buf->sec_page after
handing pages to the xdp_buff. So there doesn't seem to be an in-tree
problem.

Separately, xdp_buff_shrink_data() is declared in this public header but
is not exported. The header already does the same for xdpf_clone() and
__xdp_return(), and a modular user would get a modpost error rather than
fail at runtime.

Is xdp_buff_shrink_data() meant to be called from outside net/core?

[ ... ]

> diff --git a/net/core/xdp.c b/net/core/xdp.c
> index 33a6740b411f3..7f9f4cb7dbd30 100644
> --- a/net/core/xdp.c
> +++ b/net/core/xdp.c
> @@ -673,6 +673,95 @@ struct sk_buff *xdp_build_skb_from_buff(const struct xdp_buff *xdp)

[ ... ]

> +int xdp_buff_shrink_tail(struct xdp_buff *xdp, int offset)
> +{
> +	if (unlikely(offset < 0))
> +		return -EINVAL;

[Severity: Low]
This isn't a bug, but could this exported helper have a kernel-doc block?
Could the parameter also have a name other than offset?

In bpf_xdp_adjust_tail(), offset is a signed delta and a negative value
means shrink. Here it is a positive number of bytes to remove, and a
negative value returns -EINVAL. Because of this, bpf_xdp_adjust_tail() has
to negate it:

	if (offset < 0)
		return xdp_buff_shrink_tail(xdp, -offset);

Only the commit message describes this. Neither the header nor the source
mentions the sign convention or the rule that at least ETH_HLEN bytes must
remain.

Recent driver-facing helpers in net/core/xdp.c, such as
xdp_build_skb_from_buff() and xdp_return_frag(), have kernel-doc.

Would renaming the parameter to len or shrink, and documenting it, help
driver authors avoid passing a negative value?

> +
> +	if (unlikely(xdp_buff_has_frags(xdp))) /* non-linear xdp buff */
> +		return xdp_frags_shrink_tail(xdp, offset);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3%40oss.qualcomm.com

