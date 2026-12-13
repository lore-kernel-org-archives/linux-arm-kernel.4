Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A3CC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CrWcmG/9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fNbVtGqD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9pSkLcOk8I/ZQG0hfZ1wWIa/KGQZ5CNH6YuwcWhiY+M=; b=CrWcmG/9qmSfk9ubpkNhS4KJgm
	kh/cc6KbBohsnDy9cX98GA+JtmpZ26KRlnk1txvtl7tCufb6hvwJ6PYEwLP60r2U+iGCQ+MbFjS9t
	KZQqRDCk+6h41piJPOKLpveWKtBP4/npO6kCU6Dsptf1SPz9bYTbntdgRlYcElM+6b+urOa3k/zkx
	izFzA5Z/pEhiZ8JUqQ1pXMV8P04GSarD4PTOJR0QGVYGnkap3XCdyiUh83RuD/DDCsePLkwEaklqB
	53K+yUUCmzSlUJ0muJwYYjLWTAHaIve2Rnbvh5keO3AzML+FBOMDMqcvBolQdlXazUudLkIaifWFn
	Nzt6wa/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcpnX-00000005dIB-0xXl;
	Sun, 13 Dec 2026 20:03:55 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcpnN-00000005dH8-26nF
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:03:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EC11443DB4;
	Sun, 13 Dec 2026 20:03:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 149411F00936;
	Sun, 13 Dec 2026 20:03:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192224;
	bh=9pSkLcOk8I/ZQG0hfZ1wWIa/KGQZ5CNH6YuwcWhiY+M=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fNbVtGqD8BjweGfh+r1HHLS5b3NdKitXnefD39jVKk+UzuS9q8HCeC6aRtA55IGNY
	 BUnr6KAUoKGyYy971EY/lBvpFULyvItkK1j3HrpPzLlelHXFX2R5KcfoA1XECIeBBM
	 cCkD0/UUfVLqQInGsRrSoG65JXE/rdJS+PqIHtmdiXTPUlrQLoFXqItqtb/7T838di
	 wkJL+BYE1zLeLsw1mY7H7LI4DM9OWVxQnXREmUczBOXh505u18jny5PeKbS/DNaS1Z
	 fGuPeLkE3qnXvv8JBGpQ5T9AKiMYrPwZsxXH4Bn+Qe8lpLH5Z0AybaW90JX35lryy8
	 wR85iADJRLccQ==
Subject: Re: [PATCH net 3/4] net: xilinx: axienet: Unwind reset state on
 ndo_open failure
From: netdev-bot+sashiko@kernel.org
To: suraj.gupta2@amd.com
Cc: netdev@vger.kernel.org, kuba@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
 radhey.shyam.pandey@amd.com, michal.simek@amd.com, linux@armlinux.org.uk,
 linux-arm-kernel@lists.infradead.org, shubhrajyoti.datta@amd.com,
 daniel@iogearbox.net, andybnac@gmail.com, git@amd.com
Date: Sun, 13 Dec 2026 20:03:43 +0000
Message-ID: <179719222366.3136.4310379565420130807@kernel.org>
In-Reply-To: <20261209174554.547951-4-suraj.gupta2@amd.com>
References: <20261209174554.547951-4-suraj.gupta2@amd.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] On the non-dmaengine (legacy AXI DMA) path, the new err_reset
  unwind in axienet_open() does not leave the MAC transmitter and…

--

net: xilinx: axienet: Unwind reset state on ndo_open failure

This patch adds an err_reset label to axienet_open(). The label undoes
axienet_device_reset() when phylink_fwnode_phy_connect() or the DMA init
fails. It disables the MAC transmitter, receiver and interrupts, and on
the non-dmaengine path it also stops the DMA and releases the descriptor
rings.

> diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
> index e43bbfd2b0fb5..d3924ff22707a 100644
> --- a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
> +++ b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c

[ ... ]

> @@ -1784,6 +1784,14 @@ static int axienet_open(struct net_device *ndev)
>  	cancel_delayed_work_sync(&lp->stats_work);
>  	phylink_stop(lp->phylink);
>  	phylink_disconnect_phy(lp->phylink);
> +err_reset:
> +	axienet_setoptions(ndev, lp->options &
> +			   ~(XAE_OPTION_TXEN | XAE_OPTION_RXEN));
> +	axienet_iow(lp, XAE_IE_OFFSET, 0);
> +	if (!lp->use_dmaengine) {
> +		axienet_dma_stop(lp);
> +		axienet_dma_bd_release(ndev);
> +	}

[Severity: Medium]
On the non-dmaengine path, does the MAC really stay disabled after this
unwind?

The TXEN/RXEN clear and the XAE_IE_OFFSET write happen before
axienet_dma_stop(). axienet_dma_stop() then ends with a full reset:

axienet_dma_stop() {
    ...
	/* Do a reset to ensure DMA is really stopped */
	axienet_lock_mii(lp);
	__axienet_device_reset(lp);
	axienet_unlock_mii(lp);
}

The comment in __axienet_device_reset() says:

	/* Reset Axi DMA. This would reset Axi Ethernet core as well. ...

If the core reset puts RCW1 and TC back to their hardware defaults, the
TX/RX disable written just above is lost.

The driver suggests that the receiver comes out of reset enabled.
Both axienet_device_reset() and axienet_dma_err_handler() clear the RX
enable right after the core reset:

	axienet_status = axienet_ior(lp, XAE_RCW1_OFFSET);
	axienet_status &= ~XAE_RCW1_RX_MASK;
	axienet_iow(lp, XAE_RCW1_OFFSET, axienet_status);

xilinx_axienet.h also documents XAE_OPTION_TXEN and XAE_OPTION_RXEN as
"Default: enabled (set)".

The commit message says:

    On both paths, axienet_device_reset() also enables the MAC transmitter
    and receiver and, when the core has an interrupt, its error interrupt.
    No error path disables them again, so after a failed open the MAC keeps
    receiving with nothing to service it.

On the legacy DMA path, the MAC would still be receiving after
phylink_fwnode_phy_connect() or axienet_init_legacy_dma() fails. Only
the dmaengine path, which does no core reset here, would end with the MAC
disabled.

axienet_stop() clears TXEN/RXEN before axienet_dma_stop() in the same
way, so this order seems to have been copied from there.

Would it work to do the axienet_setoptions() and XAE_IE_OFFSET writes
after axienet_dma_stop()? Another option is to clear XAE_RCW1_RX_MASK
and the TC transmit enable after the reset, as axienet_device_reset()
does.

>  	return ret;
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209174554.547951-1-suraj.gupta2%40amd.com

