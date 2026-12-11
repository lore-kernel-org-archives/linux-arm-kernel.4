Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F609606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 01:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hhenl+dn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M/9bf2e2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6Ll7PCbDGIkcDXbXWm0QKWyugkTM9/ew8hhqXCq4T9Y=; b=hhenl+dngGmch5NxfsTei8C2D5
	ePQ7GkmIKHY7fctq+FqZxC032hEkiROkcgAl7az3cpQfgvzaMkrInuQkV/on9yRTqvFRGlHQCF4vD
	NEre5mS6qBHrDEymUNsyeCbR+VDqaLqHwGl2Fqhzg6as058nOnZiKUFBTaaxdGR1+9IXB9i7K3Nys
	2s6JayScuW7UnHAXJHsTxMHpcLySnOqoT0vEv1YfAds+DMHxGeH1z5CDeMacFEmJhajN2De1sEiK9
	+BT/RIq1Ste8JeU6CpOiGoz65fGqJJbLK7BVzODgvtZX554XFid4oJYjyBa3jE7AmBLxPZwk/vaYs
	h2rodWCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpSR-0000000H0NK-3lC8;
	Fri, 11 Dec 2026 01:29:59 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpSR-0000000H0NA-0zhJ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 01:29:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C79D0434A0;
	Fri, 11 Dec 2026 01:29:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A1141F0092B;
	Fri, 11 Dec 2026 01:29:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796952598;
	bh=6Ll7PCbDGIkcDXbXWm0QKWyugkTM9/ew8hhqXCq4T9Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=M/9bf2e2mrfuAFNt/ss3VxgEwG9qCWSVvpqcetUbkwD9M5+fdkQI4tCg3aLRGXP5h
	 d5m9pXLWktSY4VM5VW7b183sMdWfBzy+ofOl/UiCc9aaum3Xu5U1GTQTYLvb2nGDpI
	 vk/6vzRZyveRuS8tm2OEWUrKiU8jSJeEEkCwcE1p1DYjTJOtWNPJR7+HjmR+RFSb/D
	 wE4jqTTepOzMV1JNHxkY1B6ThrmlU8mYlyBZjEf39G3CLemR2USa1KwHFtP8qYiXZK
	 tz8bciiXL1+VvLnfr+YxvWWSNyDa5Lj7dYOka6ZHkWfcFta0kQEJ+YI97qpqZbuduW
	 eATq7ZPYGdUhQ==
Subject: Re: [PATCH net 2/2] net: stmmac: align BUF_SIZE_8KiB to 16 bytes
 within 13-bit descriptor field
From: netdev-bot+sashiko@kernel.org
To: wens@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 aiyengar1990@gmail.com, james.hilliard1@gmail.com,
 lorenzo.bianconi@oss.qualcomm.com
Date: Fri, 11 Dec 2026 01:29:57 +0000
Message-ID: <179695259757.3148.4726490611016151098@kernel.org>
In-Reply-To: <20261208145335.2357050-3-wens@kernel.org>
References: <20261208145335.2357050-3-wens@kernel.org>
X-sashiko-severity: High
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Chain mode with enhanced descriptors: for MTU 8151..8162 this
  patch now gives a 16KiB RX buffer size that the descriptors cannot…

--

net: stmmac: align BUF_SIZE_8KiB to 16 bytes within 13-bit descriptor field

This commit changes BUF_SIZE_8KiB from 8188 to 8176. The goal is an RX
buffer size that is a multiple of 16 bytes, as 64-bit and 128-bit
DesignWare MAC DMA buses require, while still fitting in the 13-bit
enhanced descriptor RBS1/RBS2 field.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
> index aa0f6c1f4bfb8..b534a7da9e02c 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> @@ -521,7 +521,7 @@ struct dma_features {
>  
>  /* RX Buffer size must be multiple of 4/8/16 bytes */
>  #define BUF_SIZE_16KiB 16368
> -#define BUF_SIZE_8KiB 8188
> +#define BUF_SIZE_8KiB 8176

[Severity: High]
BUF_SIZE_8KiB is also the 8KiB/16KiB cut-off in stmmac_set_bfsize().
Does lowering it give a 16KiB dma_buf_sz in chain mode with enhanced
descriptors, which the descriptors cannot hold?

stmmac_setup_dma_desc() uses len = mtu + 26. chain_mode_ops has no
set_16kib_bfsize callback, so stmmac_set_16kib_bfsize() returns -EINVAL
and the size comes from stmmac_set_bfsize():

stmmac_set_bfsize() {
	if (len > BUF_SIZE_8KiB)
		ret = BUF_SIZE_16KiB;
	...
}

With this change, MTUs 8151..8162 (len 8177..8188) now get
dma_buf_sz = 16368. Before the patch they got 8188.

enh_desc_init_rx_desc() still caps the hardware buffer at 8176. In chain
mode it only sets the chained bit, because des3 holds the next-descriptor
pointer and there is no buffer 2:

	bfsize1 = min(bfsize, BUF_SIZE_8KiB);
	p->des1 |= cpu_to_le32(bfsize1 & ERDES1_BUFFER1_SIZE_MASK);

	if (descriptor_mode == STMMAC_CHAIN_MODE)
		ehn_desc_rx_set_on_chain(p);

A received frame longer than 8176 bytes then spans two descriptors.
stmmac_rx_buf1_len() reports dma_buf_sz on the first one:

	if (status & rx_not_ls)
		return priv->dma_conf.dma_buf_sz;

So stmmac_rx() calls skb_put(skb, 16368), but the hardware only wrote
8176 bytes.

On the last descriptor, len (16368) is greater than plen. The
subtraction in stmmac_rx_buf1_len() wraps, and it returns 16368 again:

	return min_t(unsigned int, priv->dma_conf.dma_buf_sz, plen - len);

stmmac_rx_buf2_len() has a plen > len guard, but this path does not.
skb_add_rx_frag() then attaches another 16368 bytes.

The skb ends up about 32KiB long. Roughly 8KiB of never-written
page_pool memory sits between the two real halves of the frame.

With RX checksum offload, stmmac_rx() still sets CHECKSUM_UNNECESSARY
from the hardware status. Could this deliver corrupted payload and stale
page_pool or kernel memory to sockets and AF_PACKET, or forward it out
of the host, without detection?

Chain mode with enhanced descriptors and MTU > 8162 (for example 9000)
already appears to be broken the same way. This patch adds the
8151..8162 window, where dma_buf_sz and RBS1 used to match at 8188.

The commit message only discusses the buffer size value. It does not
mention that the 8KiB/16KiB cut-off moves.

Would it make sense to cap bfsize at BUF_SIZE_8KiB in
stmmac_setup_dma_desc() for chain mode with enhanced descriptors? Another
option is for stmmac_rx_buf1_len() to use the per-descriptor hardware
buffer size and to guard plen - len the way stmmac_rx_buf2_len() does.

>  #define BUF_SIZE_4KiB 4096
>  #define BUF_SIZE_2KiB 2032

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208145335.2357050-1-wens%40kernel.org

