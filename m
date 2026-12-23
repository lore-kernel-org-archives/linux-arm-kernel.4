Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D771606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 16:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=okr0qrNV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3P8Aq++
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3e4R8NAnqZP4iQ2Cdns0f48TX1dRV8z4gMjaZuRRHQI=; b=okr0qrNVkrV9NBszBEt0ZzOI/y
	y2taxDIhlyNDW+2yQ8g3pMJ0bIgcHVO5gP+y88tet6K7gG9dAMMWSuSAa0QgQ6nOm9Y5haB/Wp+CW
	jfJew7b7YSn32ZQd9hYChpBI87gDBQKyGoiUgrLO+207+GjIbFB1EVNc3aSKCtHkUwfpdEvU4Gfzq
	NlKNIFA9WOR/3Eh4QJjNzLHOdA2K2+o72JhC40+dZfizoPQ2mpjeeTSg1bXkX+LKRxl1od4PAU3+p
	H3SNrfmeaSP1B09DQvKwMb0V/BC1xJfxMGbUWSb/RBsMRZ5Mj4gY6eSuB2I1nfB9WL9MAEH64M7EH
	cJIZeGlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPML-0000000Dpl5-2N6c;
	Wed, 23 Dec 2026 16:38:37 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPMG-0000000DpkM-2jFK;
	Wed, 23 Dec 2026 16:38:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EB181601CF;
	Wed, 23 Dec 2026 16:38:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA4131F000D9;
	Wed, 23 Dec 2026 16:38:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798043911;
	bh=3e4R8NAnqZP4iQ2Cdns0f48TX1dRV8z4gMjaZuRRHQI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=o3P8Aq++rLYQH+p+frzA8l6+4e2wqZX5g0tPfJHJvr+ZPpuULFeuQsA0Ug7F1MWug
	 L3I46zuFBJ/V5NKWBSaTxs4ani6/4YKkAK5zxebGZIgo2mRU7Z9B6z06x24Y5/yVa+
	 lpU6KQ91rGaEMsEx7RnmthMOvDOFf5kfzAWLj1eEPc+Y8uhEO24efuSU/VtKxdUVlJ
	 Jg2LKqh56jlkhGpk7EoOX+ueaPvfmeA5P290jGNrxUrGJFru+lHcBJZy1co+XktsoP
	 B/XtH1SfT9R8ykT0HHuHk1eXRwMuXgJr6Fgnv5LS1pcmFqzOljK2ry5pVw8pyEJrQT
	 4OSNPrSBEk5WA==
Date: Wed, 23 Dec 2026 22:08:21 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jason Yang <jason98166@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Guochun Huang <hero.huang@rock-chips.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Michael Riesch <michael.riesch@collabora.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
	Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 07/10] phy: rockchip-samsung-dcphy: Name the
 transmitter helpers and ops
Message-ID: <ayv4xSf5o0aATY60@debian>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-7-fad1cfe7f536@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204-dcphy-rx-v1-v9-7-fad1cfe7f536@gmail.com>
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

On Fri, Dec 04, 2026 at 11:18:57AM +0800, Jason Yang wrote:
> The block is a combo PHY: it exposes a transmitter and a receiver, and a
> later change registers one struct phy for each. Prepare for that. Give
> every helper that programs the master lanes a tx_ prefix, and move the
> phy pointer, the lane count, the master reset and the PLL state, which
> only the transmitter uses, into a struct samsung_mipi_phy that the
> receiver can have one of too.
> 
> Name the phy_ops and its callbacks after the transmitter as well, so
> that the receiver can bring its own rather than share these.
> 
> No functional change intended.
> 
> Signed-off-by: Jason Yang <jason98166@gmail.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்

