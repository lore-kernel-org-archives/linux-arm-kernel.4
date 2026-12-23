Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EEE7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 10:15:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l/LKUIYP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmEoibVF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qs1es/VuxmKX+KS/FWyW3EitTBLS4wwSr8PWuYUw+vg=; b=l/LKUIYPYS+i4BVVCL5R1abuU/
	egL3qbacaEGkSRiFz4sFLLiZQt09R6jjc71MRs35PuwT778ZDom5qRRMnc5gsKnrbw2xNkE1+N2wt
	flwfkshO/p5PMj74zPfHwht5912+3EMwimc2YXGIyLiscd7890dk6gNBbX1RKPcZh9i1HOvF82cp7
	g2IYetBEjkkMUT2frvPPxcyhM17DrNhJjXTesvW2+329mRmabkHfLCWEJ8EgU0UAQtq4SCKlV7kcq
	St8KUGow/OA7dJ8OGyEzB6y2doK4rYVZV2+74njHyqim9NWDnzxZgIeVtlzvTBVPTyZ+JmgH3GwKQ
	CM12TCgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJNY-0000000CxUY-3Hm0;
	Wed, 23 Dec 2026 10:15:28 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJNV-0000000CxUS-0hHi
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 10:15:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2A58A60229;
	Wed, 23 Dec 2026 10:15:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0879A1F000DA;
	Wed, 23 Dec 2026 10:15:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798020923;
	bh=qs1es/VuxmKX+KS/FWyW3EitTBLS4wwSr8PWuYUw+vg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZmEoibVFUiE/PBG2VXqZLYTTCtOfS6Z54xO/m8n6sN7SVnHbtzzAGSY6B6gVIuTXH
	 h4nueb6uWKq0Udq2NtKeORjd/j3/3HMZHN7pJGJF6q08WuPtp2/Pl50bpwrkQFtbe3
	 oNtcmmz6jtKAHxgtMh2btY2xofxmhO1cdbqWIahBLdDusS31zmm7YnM8qSYC/m9HKw
	 swi6oFRVDnESKOqEEjbqcwrt+vaT1asNC3RQZyU8NGiDHMqRN8TUALeuVpdHk5suBk
	 GDrZMG/OBCrapSuBNERaVitzSKc3Do2G8Z0aW11hyHZqyfxDCTVkw0x9ow2W82MoH4
	 4nmoqaUADdrMg==
Date: Wed, 23 Dec 2026 11:15:20 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Mehmet Fide <mehmet.fide@gmail.com>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, 
	Stefan Eichenberger <stefan.eichenberger@toradex.com>, Stefan Eichenberger <eichest@gmail.com>, 
	linux-i2c@vger.kernel.org, imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, mehmet.fide@screeningeagle.com
Subject: Re: [PATCH] i2c: imx: acknowledge the count byte of an atomic block
 read
Message-ID: <ayuektpNqIPK-pIA@zenone.zhora.eu>
References: <20261116122707.1349139-1-mehmet.fide@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261116122707.1349139-1-mehmet.fide@gmail.com>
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mehmet,

On Mon, Nov 16, 2026 at 01:27:06PM +0100, Mehmet Fide wrote:
> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
> 
> i2c_smbus_xfer_emulated() sends the read message of an SMBus block read
> with a length of 1 and I2C_M_RECV_LEN. i2c_imx_prepare_read() clears
> I2CR_TXAK only for a message longer than one byte, so the atomic read
> does not acknowledge the count byte. The target stops sending, the rest
> of the block is read as 0xff and the transfer reports success.
> 
> The test for I2C_M_RECV_LEN was dropped when the read was split into
> i2c_imx_prepare_read() and its callers. Commit a5d0b9e32745 ("i2c: imx:
> fix emulated smbus block read") added it back to the interrupt driven
> read only. The DMA read never gets an I2C_M_RECV_LEN message.

I rephrased the commit log a bit. It was mainly missing an
imperative sentence describing what you actually did.

> Fixes: b460b15b3cc2 ("i2c: imx: separate atomic, dma and non-dma use case")
> Cc: stable@vger.kernel.org # v6.13+
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>

pushed to i2c/i2c.

Thanks,
Andi

