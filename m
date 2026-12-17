Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E596606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 20:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hDajtRHO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=hylTtQuh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lai5zTdy+D07OtBnWr+EdtzI/IhntYR9uCDrs8rUxs4=; b=hDajtRHOYD26BYkxiwmKaf5/lY
	7qLQBw83Ko9t+wP3MY7prWIzXexXV53qJL5Ho3J2yRSxlNkN+rOccCwwfx07e88ppc7H/2eCxpkOe
	jphTi6XXehzeICHitPq6j+4tO7nRCchmRv+EI4zGtlMJ9GCyd12Ma+oS4G5zxn1IR8CW9Q4fmsj5H
	i0g1IOuFPgV+v0L0c5465TfxjSabh7qOUUrMYsIWiM4WEDURSw9D8+isahW23yiiCRchN4ZqpsjUx
	lDiN3FBjBmWUWJimgCMvtLtNBT0qyiGhp6I3h2YIfb2TsweYAFF3f7l/G++pEhbQkJJaRbPAFRinE
	UNcWAo+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHfj-00000000KBu-2pTj;
	Thu, 17 Dec 2026 20:01:51 +0000
Received: from vps0.lunn.ch ([156.67.10.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHfh-00000000KBX-2pWh
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 20:01:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=lai5zTdy+D07OtBnWr+EdtzI/IhntYR9uCDrs8rUxs4=; b=hylTtQuh//kCeNPR75NZHxztZ+
	ggmlahvUzg1HtRlO5akJgG2vCiYwHWVms3K58amML+eluqqbQCYlEBHoAtc9gE6MVEJOnB2+DiVcG
	OJdFKwWWwfb9i39brO4PF4W64c0GjnddnqqtlpzO9FjRENqIKTtYijEKe/ZMiXMzzo6w=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeHfa-005kdV-E9; Thu, 17 Dec 2026 21:01:42 +0100
Date: Thu, 17 Dec 2026 21:01:42 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Suraj Gupta <suraj.gupta2@amd.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Michal Simek <michal.simek@amd.com>,
	Russell King <linux@armlinux.org.uk>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Daniel Borkmann <daniel@iogearbox.net>, netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, git@amd.com,
	stable@vger.kernel.org
Subject: Re: [PATCH net v2 3/3] net: xilinx: axienet: Unwind reset state on
 ndo_open failure
Message-ID: <ac8e4627-fe0b-4976-b999-6c12f8d96252@lunn.ch>
References: <20261217122704.3807004-1-suraj.gupta2@amd.com>
 <20261217122704.3807004-4-suraj.gupta2@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217122704.3807004-4-suraj.gupta2@amd.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_120149_713798_F8ED4A89 
X-CRM114-Status: UNSURE (   7.91  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> +err_reset:
> +	/* The core reset in axienet_dma_stop() re-enables the MAC TX and RX */
> +	if (!lp->use_dmaengine) {
> +		axienet_dma_stop(lp);
> +		axienet_dma_bd_release(ndev);
> +	}
> +	axienet_setoptions(ndev, lp->options &
> +			   ~(XAE_OPTION_TXEN | XAE_OPTION_RXEN));
> +	axienet_iow(lp, XAE_IE_OFFSET, 0);
>  	return ret;

I compared this to axienet_stop():

	axienet_setoptions(ndev, lp->options &
			   ~(XAE_OPTION_TXEN | XAE_OPTION_RXEN));

	if (!lp->use_dmaengine) {
		axienet_dma_stop(lp);
		cancel_work_sync(&lp->dma_err_task);
		free_irq(lp->tx_irq, ndev);
		free_irq(lp->rx_irq, ndev);
		axienet_dma_bd_release(ndev);

The ordering is different. Does this matter? Cleanup on error and stop
should be similar.

    Andrew

