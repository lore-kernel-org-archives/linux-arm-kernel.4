Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36F4A606A68D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 16:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4j759cyj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NB0VzFBu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dN3vliOQiRV+X0uSP1qsFQCFzrEY1Xc0aM0dz6xP11o=; b=4j759cyjwoCCYz
	6I/GaPB0oPipRT/e0Rd30V/P71rFcGTe1/DI1F2B+JWKzGB/s/QUdwpEbARdf6vpb1tj1pybJYs2Z
	6uAOYDJc3acfsLHAdS6kadZpCV3cZN9lIge92Wr925DTd966PajHIO8IwP0tngkZl0DmS11XVn3Ec
	AXeLUcBfGyi3NqJ2NXT3q6VCkoUj0fzOyD7h4sSWzrJdLkcOLWiTO0RAUQo3MbvjIxNxjhygRh1Jx
	UDU++y/gzpXQw3NyGLl/cL9naO900mOgCB0C8oFG1XBlY02hv4r4jIe4QPURmEnu8sJcRVipIA0vJ
	qnNY/y4O+VvbgieS8hRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhLk-0000000G2n5-17zY;
	Thu, 10 Dec 2026 16:50:32 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhLh-0000000G2mx-3Xwy
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 16:50:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 49D7D43919;
	Thu, 10 Dec 2026 16:50:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D6591F0092B;
	Thu, 10 Dec 2026 16:50:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921429;
	bh=dN3vliOQiRV+X0uSP1qsFQCFzrEY1Xc0aM0dz6xP11o=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=NB0VzFBuVNEH2pgORTAr8XxSu82+wNdT/sxhPrm4277tWYi8Me0Gmbpg6lSCALa1W
	 T27k+ONFjDgcx7Xd6/aPT9Lgk4YVmCLBCoAZUwb4uEi3w2KEJOrb9c776iOxsZQS0D
	 rSC6E0Wa3q2utVgnQEjh4/1fGrotXWtyHcl1pfTr1UfEO89Fh6RP3RnxjuKFmro3cB
	 zginMToi0g2bCVRj2lbNJ3863QMScclsI/ffviSlAbFQ+ZJQkD0yeOtVK+ttgGb5YW
	 9QnXzijVdeuW84IYqGSreOmqJczofyRzAgzwlksksOEgX2moThXS+YfIxpsRNLZuus
	 A7/yLIkOYD8BA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/3] spi: ma35d1-qspi: reschedule during long PIO
 transfers
From: Mark Brown <broonie@kernel.org>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 Mark Brown <broonie@kernel.org>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-2-e5066ad2efe3@bootlin.com>
References: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-0-e5066ad2efe3@bootlin.com>
 <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-2-e5066ad2efe3@bootlin.com>
Date: Thu, 10 Dec 2026 16:50:24 +0000
Message-Id: <179692142444.176092.15328537165369399840.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1540; i=broonie@kernel.org;
 h=from:subject:message-id; bh=KLofQRgOw1XT27QCzdGU2d8pA7WckjutvzWa5T+zHTU=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKlbgTmiW2ezKk644eB8bYnPVsVojZt/9vpvdd/c1ibX
 KiVfsWejlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEzkxlyG/7lLXt36o7BZ4f2e
 gp9y6hWTZBx3V5xZ/rvDZKbUcuVnejsZGf43O6aezlxw4kHLziXGxT+W/1O+19jUXTD/7Qmnpt9
 pumwA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The driver performs every transfer byte by byte in PIO mode, polling the
> FIFO status between each byte. Since spi-mem operations can span over an
> entire block (128 or 256 kiB), the CPU may be kept in this loop for a
> long time.
> 
> The spi-mem ->exec_op() path does not go through __spi_pump_messages(),
> which is where the SPI core adds a cond_resched() after a transfer. On
> kernels without involuntary preemption (unlikely on embedded systems
> with this controller, but still), nothing would yield in between. To
> avoid keeping the CPU for ourselves for too long in these cases, add a
> cond_resched() point every 4 KiB in the data loop.
> 
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
> ---
>  drivers/spi/spi-ma35d1-qspi.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/drivers/spi/spi-ma35d1-qspi.c b/drivers/spi/spi-ma35d1-qspi.c
> index 1ec631afa403..65dbad6f63c7 100644
> --- a/drivers/spi/spi-ma35d1-qspi.c
> +++ b/drivers/spi/spi-ma35d1-qspi.c
> @@ -328,6 +328,9 @@ static int nuvoton_qspi_txrx(struct nuvoton_qspi *qspi, const void *txbuf,
>  		val = nuvoton_qspi_read(qspi, NUVOTON_QSPI_RX_OFFSET);
>  		if (rxbuf)
>  			nuvoton_qspi_rx_byte(rxbuf, i, val);
> +
> +		if (i && !(i % NUVOTON_QSPI_MAX_TRANSFER_SIZE))
> +			cond_resched();

This won't trigger for NUVOTON_QSPI_MAX_TRANSFER_SIZE or smaller
transfers but the driver asks the core to split the message into chunks
of that size so it should never trigger.

-- 
Mark Brown <broonie@kernel.org>

