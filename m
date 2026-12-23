Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 530A1606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 11:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kdEWfHiz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWfzO8TX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OtdaxQX9QSnVAkUzMs5uH2EFqepDw+nZpnct+mtvobo=; b=kdEWfHizJ1DWUwK3NYEPtzRWu7
	hCxOhkJAJCUIC0p4L+3X9+Wj247sU1CLWJ0TvZA5MA/gn28cg/HEjB8bXd9upyeT51hRJC8NAVsUn
	LQKURYQ0fRqleMA/BmqIIHZ7OBtJdFRAc4hwMWESIyLAqbvBE6Xeato4aBjapL7oqQLlz4G+s/de0
	5yxKNRCcEJu1m5+74c7mEH7ZjbS2jPeUhrbyp3KivnFkzigbO0ezVqfDOELH95lrWQmi/uuKSyKrX
	oQRapgzA26kOihh2lT+zB6cekWPcaRTfOafgvJmfXsptHWzTeB1ZAzDVu3/tOn/MNyR7HaneOPLam
	Im9TY7LQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgKtR-0000000D5F6-2bGm;
	Wed, 23 Dec 2026 11:52:29 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgKtQ-0000000D5Ep-0gSX;
	Wed, 23 Dec 2026 11:52:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4F1BD600B9;
	Wed, 23 Dec 2026 11:52:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8B2A1F000D9;
	Wed, 23 Dec 2026 11:52:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798026747;
	bh=OtdaxQX9QSnVAkUzMs5uH2EFqepDw+nZpnct+mtvobo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AWfzO8TXKCukmppXAs2REuOHKhVBarebj/cQXNpb/k8h58N4Gvdl521AVean1kZM8
	 iT80kNVFv4wwyqGVZVkH5lSaabIXMqIXko9MjR0kNmu7FAtCM4N3qig3CSn2ibkq8N
	 xxO6S6Qn2b0R64LHD7RZFQbtCDk894s9ShNZYkfu64AketNb5MTthNI8CBqzZFhg33
	 lmtckrZTXienWy62DeN1B1ElBcyH22VV17KQD2sakT6Xk5dI5BTonKOGFe9ElB18g4
	 KjfVhrSVA+1/b1Z7RQtGXjZYTvW3zk9kQ1pkwA56csyRH1/U9pWrANstNMZrH2zRaV
	 evDZ+yFOMHc2g==
Date: Wed, 23 Dec 2026 17:22:15 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Emil Renner Berthing <kernel@esmil.dk>, 
	Hal Feng <hal.feng@starfivetech.com>, Dominique Belhachemi <db@domibel.de>, 
	Andy Yan <andyshrk@163.com>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-riscv@lists.infradead.org, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Icenowy Zheng <zhengxingda@iscas.ac.cn>, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>, Joshua Peisach <jpeisach@ubuntu.com>
Subject: Re: [PATCH v8 5/5] MAINTAINERS: Add entries for the Innosilicon and
 JH7110 HDMI PHYs
Message-ID: <ayu1m6i3u7trLgmg@debian>
References: <20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com>
 <CGME20261124095559eucas1p2b14a7a7741e5a14d56ac9262ab8a919d@eucas1p2.samsung.com>
 <20261124-jh7110-inno-hdmi-phy-v8-5-5e3008122cba@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261124-jh7110-inno-hdmi-phy-v8-5-5e3008122cba@samsung.com>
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

On Tue, Nov 24, 2026 at 10:54:02AM +0100, Michal Wilczynski wrote:

nit: Add 'PHY driver' at the end of the subject

> Add an entry for the common Innosilicon HDMI PHY library, which the
> Rockchip and StarFive Innosilicon HDMI PHY drivers share, so that
> changes to it reach the people who can test it.
> 
> Add an entry for the StarFive JH7110 HDMI PHY binding and driver, next
> to the other JH7110 PHY drivers.
> 
> Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்

