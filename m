Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C080C606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 17:21:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f4lwQWlB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A7m2UWLA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3Z+RdTkXhyWKu11CFeHSPrKcxtEJlqTl+a17ze2Gj4U=; b=f4lwQWlBpgF6Mlvp7QievPATct
	vfTmgpPQdh2vsht96A9rDVRWEkeWBUKdGw0bHFZcX/YiIx4JWWiIYX3bhUs02lwd7XYfwYU+JMx1/
	MJrrVF/hhfhgMaXEpSy9uaZbk3gktCFDnUQ780ZamCLHVpe+MXfEYfFPOLwXdoU5rcLmMIBoJS2lJ
	4zI6eT4/frUvHt6y4tdTdLDVCbyUm2/rwLp+gdsnbCxmxEGo1BDjVZ4t7CCdIQVEnNNrLajf8e7Nt
	O+F1ug6KRQBRoaLk8KzSTB4s1erMKKAFzd+8khMuEv6glnkhef33PkC4h7wkPAHajy/m58RpOP5Qw
	zF/phqGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9jL-00000008Maw-3oDd;
	Mon, 14 Dec 2026 17:20:55 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9jK-00000008Map-2eJL
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 17:20:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 60BB8410C8;
	Mon, 14 Dec 2026 17:20:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7918F1F00936;
	Mon, 14 Dec 2026 17:20:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268854;
	bh=3Z+RdTkXhyWKu11CFeHSPrKcxtEJlqTl+a17ze2Gj4U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=A7m2UWLAHI7JKKd19ggobSwVuW06dVTwdY/0GPRUTg1P6DXsDwHiKTgRZkcgYiBID
	 QNYssLiq2pDYevLNzilL4NIXuzk22Nb8D7ZgrLf0G3/AQj5iqE/1LOrXDZ0iLgR2nC
	 MtLX1JJrjz8f1hghkWMp6TmWeDmqd/NOVk4qPV/HPhfO75Ks5TDc84M/9B/pbOVvLx
	 fTHZuB0tYEdoBdc9n4Qzy9S1R8e+6juMUQLSVv6YQKerYBNgnOtvCLzn1m3N4R8JWY
	 DxNQQtzTVOfHRMHXET+FoFARONeXEPFnpSKZWNe+OhcuD4ud1fNEpn60ScZy2pRb7F
	 teXZtyRcJZppQ==
Date: Mon, 14 Dec 2026 18:20:47 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Swark Yang <syang@axiado.com>
Cc: Michal Simek <michal.simek@amd.com>, Wolfram Sang <wsa@kernel.org>, 
	Chirag Parekh <chirag.parekh@xilinx.com>, Radu Pirea <radu_nicolae.pirea@upb.ro>, 
	linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org, openbmc@lists.ozlabs.org
Subject: Re: [PATCH] i2c: cadence: Preserve control register settings when
 clearing slave FIFO
Message-ID: <ayAlIyDlsVhU7Pit@zenone.zhora.eu>
References: <20261207-cadence-slave-fifo-fix-v1-1-6b111a1cc8b6@axiado.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-cadence-slave-fifo-fix-v1-1-6b111a1cc8b6@axiado.com>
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Swark,

On Mon, Dec 07, 2026 at 06:10:31PM -0800, Swark Yang wrote:
> When the slave interrupt handler sees a NACK or a FIFO overflow or
> underflow, it clears the FIFO by writing CDNS_I2C_CR_CLR_FIFO to the
> control register. That write replaces the whole register, so it also
> clears the DIV_A and DIV_B fields that cdns_i2c_set_mode() programmed
> when it enabled slave mode. The controller then keeps operating as a
> slave with both clock divisors at zero until the next mode switch.
> 
> CLR_FIFO clears itself one clock after it is set, so a read-modify-write
> of the control register is enough to flush the FIFO and the transfer
> size register while keeping the divisor settings.
> 
> Fixes: 1a351b10b967 ("i2c: cadence: Added slave support")
> Signed-off-by: Swark Yang <syang@axiado.com>

pushed to i2c/i2c-fixes.

Thanks,
Andi

