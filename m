Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C3B1606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 17:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=llmm6ntQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oByaLB+W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=91Yt8vKprflJsAHI5yKk1Lnm5+x2P2e+omzRPm2hfAY=; b=llmm6ntQKWdP1dHPq02zFkasZF
	/4hYag+Bcmrc82LANMkKSso0CctreQfKSSN8jsrEauQr6O/bVDh9H+GWBZOi5AeaicYUx0Gp17a2+
	MHe74Z/2/zMUOqvYEF5bBo9P36BIpOL7m/S0MbKKQ5j1l25LylIhXTVjsk4h6YhhCiya0OfnVtiU2
	96f5hV9hQVApz49xnY5lSTzPSprH1XyydZNow3GTo7a7yLtopQ5Gdp8o+06iU5+IDKjAAFRZYGj+8
	X3aDP5ywaEam3bTZ0vUZdKBAB3FA4vm3258/lCAkY3YPioMB81v++H7D9+0iHiLoTuS11oD5ZRDNf
	NrN49e8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPlM-0000000Ds8Q-1W88;
	Wed, 23 Dec 2026 17:04:28 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPlL-0000000Ds8F-0RBN;
	Wed, 23 Dec 2026 17:04:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 92A2C406C6;
	Wed, 23 Dec 2026 17:04:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D47A91F000DA;
	Wed, 23 Dec 2026 17:04:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045466;
	bh=91Yt8vKprflJsAHI5yKk1Lnm5+x2P2e+omzRPm2hfAY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oByaLB+WeHt4euhDs0ZbZnmHNFef2AqdSJhPGS1czIzHxSJbqv9rBulFnZ1Ho9SXG
	 hvTBj+aBIAxQvuFDlY1GQvvpIWuRy2OqNkG/YZOyCjYvuYHnEo/6Mey/bImAEC2q+M
	 SmQ5SUTn3tLdpFqbJpHeqOFSXLZ0rFJC2vocmrzO+KicjZfXBAhz3mEvtYtJhwyX2t
	 St9k+aFY10icGOsMJOWO8s21NQm/164HOrvjZk9qU5Y4NHcLHJPmWOeHcm7KjLDc09
	 f6JUM7nFSnkeJJJDsPpVilc8qB1LzTRspVCSEwgF7tBRp2KbX7Yi3QbpiUdB4ajMza
	 JOM1ogt7RuqSw==
Date: Wed, 23 Dec 2026 22:34:18 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: sun4i-usb: don't touch PHY0 from the detect work
 after phy_exit()
Message-ID: <ayv-85146MRaysYs@debian>
References: <20261208135332.2032644-1-vinicius.eduardo.pedrosa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261208135332.2032644-1-vinicius.eduardo.pedrosa@gmail.com>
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

On Tue, Dec 08, 2026 at 10:53:32AM -0300, Vinicius Pedrosa wrote:
> sun4i_usb_phy0_id_vbus_det_scan() drops the PHY0 mutex before it
> forces the session end, sets the PMU passby bits and re-routes PHY0,
> and doesn't check phy0_init again. phy_exit() takes the same mutex and
> can finish in that window: the work then writes PMU and OTG routing
> registers of a PHY that was already shut down, and sets the passby bits
> sun4i_usb_phy_exit() has just cleared.
> 
> Do those accesses under the mutex and only while phy0_init is still
> set. The extcon notifications stay outside the lock as before. A
> work that was already running when PHY0 is exited and initialised
> again may still apply one sample taken before the exit, as it did
> before. The run that init queues samples again and corrects it.
> 
> This race was found by code inspection while reviewing the PHY0
> clock lifetime. It has not been reproduced on hardware. The change
> was checked with an interleaving model and a W=1 build.
> 
> Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>

As Sashiko mentioned, this needs a Fixes tag.

- Mani

-- 
மணிவண்ணன் சதாசிவம்

