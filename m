Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA255606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 19:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=azKh7HKN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=QSefHbfp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UOwB042ma2epJkvDsnNvLE0bLydY99Njnk+cMeHOPAM=; b=azKh7HKNZY8FxqzlR1D8E0XDMN
	/UmkKXct490OCdpGGqmjPBRx7++x+muSMSYy21iga1S/UxAG0XW4h3WDyzwPaIxdssboVUVecgd42
	o2dko9SD8PJu9vdstaPMZheEkg2O1OU+Q/5STrJ5uJsfexBXIIhC7iNmYeivpJ0ZccqQognjbsXmr
	LG4m5SvHYMYd3FIAHaPB0pMdXuhMhPy+IOxY7yh5k/+yXBszIQTIiHfXC/c7elr1qJq2GsVcTLAKa
	VTunRV5cMATThgw4j40Egc9YnYhv6CNrrhKaqYMUcg/Z1WDFea7GV43wEjnrEdKMAHMJFTKf8IlBg
	tweSe20Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHT4-00000000J43-0jOY;
	Thu, 17 Dec 2026 19:48:46 +0000
Received: from vps0.lunn.ch ([156.67.10.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHT2-00000000J3f-0JWN
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 19:48:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=UOwB042ma2epJkvDsnNvLE0bLydY99Njnk+cMeHOPAM=; b=QSefHbfpGlQaYW1oAaelYiI7fp
	88Y11FXW2noRCivKbEGDcCpYh5Tuf6sTiT4fYExDkNhgyNfJXbY4FAx/R27VWWAYmeI+WnGwwThi0
	o689OqYX0O+k52U+KRgpXPjMp6X1Qq5xDkzMDMt0gJDxBZC1BO7LceCBuONlZCXJ+3kE=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeHSv-005kYW-R9; Thu, 17 Dec 2026 20:48:37 +0100
Date: Thu, 17 Dec 2026 20:48:37 +0100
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
Subject: Re: [PATCH net v2 2/3] net: xilinx: axienet: Check device reset
 result in ndo_open
Message-ID: <acda4968-1d5e-4924-bfc8-a4bf7de2cf38@lunn.ch>
References: <20261217122704.3807004-1-suraj.gupta2@amd.com>
 <20261217122704.3807004-3-suraj.gupta2@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217122704.3807004-3-suraj.gupta2@amd.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_114844_114428_51FEFFEB 
X-CRM114-Status: GOOD (  10.34  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 05:57:03PM +0530, Suraj Gupta wrote:
> axienet_open() stores the axienet_device_reset() return value in ret and
> then overwrites it with the phylink_fwnode_phy_connect() result without
> checking it. On the non-dmaengine path, a DMA reset or PhyRstCmplt
> timeout, or a failed descriptor ring allocation, goes unnoticed. The
> rings are then NULL, but open carries on and the first transmit
> dereferences the NULL TX ring.
> 
> The check was dropped together with the MDIO re-enable in commit
> 253761a0e61b ("net: xilinx: axiethernet: Enable dynamic MDIO MDC").
> Restore it. axienet_device_reset() releases the rings itself when their
> allocation fails, so there is nothing to unwind.
> 
> Fixes: 253761a0e61b ("net: xilinx: axiethernet: Enable dynamic MDIO MDC")
> Cc: stable@vger.kernel.org
> Signed-off-by: Suraj Gupta <suraj.gupta2@amd.com>

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew

