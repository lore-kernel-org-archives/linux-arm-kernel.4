Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC9C606A689
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 08:29:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TMirLQSJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BaypxDx0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SvmFomuUNs5cZE1yvlWskDvVkmxKIDPFqbsTgEL4PHU=; b=TMirLQSJHrANNh0qEfI4ykyycR
	qB2gwoINn19h72goujBqIQP6BS4EdLlrq+f2zbpJ20N0XQQamtOSe9DrI+vVxwvgWDtT+9LkwU/rW
	QGBfcFYF3ASImZWuRDnZiEvNaAAp3gSqEdd37aqw/EMN/9p1H6ShraOBbjb4woST6fDOovyPxD1vt
	zSnlnSa1Evkh7rNU3p3TnZhjr3EPcJfu0plU2eO4AmQkkGksIgUDTz6DoQt9EyD4ssOOHN8eFnaqv
	PHvt4kcgOhJHvKO3bZ9Vd8MKrVC6v7zIFa8Dv/IXMxIz3dD4Nbq4dRfbq4vDUIAI6NEBiEZ+Gz5Oq
	opCIpc9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgeCL-0000000EgLM-45jh;
	Thu, 24 Dec 2026 08:29:17 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgeCL-0000000EgL4-0xdr;
	Thu, 24 Dec 2026 08:29:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 637FD61937;
	Thu, 24 Dec 2026 08:29:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D3B31F000D9;
	Thu, 24 Dec 2026 08:29:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798100956;
	bh=SvmFomuUNs5cZE1yvlWskDvVkmxKIDPFqbsTgEL4PHU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BaypxDx0I0nhjTijnItH5bFcSygLz7YElp49sbV+kZLPyBLhTYDSJbguJO+9PX5DU
	 KICbHpF8483tP8zRcgtM/g0cEfNWwZUeDlPG/1PDbp9OTRw7mJ29JMzCGRmD2XBs4a
	 ePUVY1w6P82AbRgL3V+qnDUgaK7x71YRGE8x6NcF3EK/qH0+K/ubktyoKN9W06aunx
	 nxCza7jEcg48Vu5YI6XvAUdErRA1VgbZEZwBxWEIiVueCgF+OvtJJ2RzknNvmE/Prl
	 Y0hZULNerJoNndkHK5rN5PCyhyXGwm1RuHKFH8lftsQJo4Zsb9Ysi+f4Xs9lsW2eBP
	 mID77cRLDQv3Q==
Date: Thu, 24 Dec 2026 13:59:05 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: =?utf-8?B?5qWK5pm65oiQ?= <jason98166@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Guochun Huang <hero.huang@rock-chips.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Michael Riesch <michael.riesch@collabora.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
	Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 08/10] phy: rockchip-samsung-dcphy: Support the new
 phy-type and direction binding
Message-ID: <ayzXPgvd-Vvy4P5V@debian>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-8-fad1cfe7f536@gmail.com>
 <ayv7V6zJ4fMbToWq@debian>
 <CAPwA33+ejvFMgDmzwk3+4hZELTry6SxqTePT=4GWQeYn_if15g@mail.gmail.com>
 <ayzJz1ROTuDeNhDG@debian>
 <CAPwA33Lvf=1S_5r6J0fa5XBi6oZDsbcxmUd8REcJnMk_2Wt12w@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAPwA33Lvf=1S_5r6J0fa5XBi6oZDsbcxmUd8REcJnMk_2Wt12w@mail.gmail.com>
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 04:02:23PM +0800, 楊智成 wrote:
> Hi Mani,
> 
> On Thu, Dec 24, 2026 at 01:00:44PM +0530, Manivannan Sadhasivam wrote:
> > 'legacy' doesn't give context about 'legacy DT'. So use 'legacy_dt_phy_type'
> > maybe?
> 
> But the flag is only set when the legacy cell does not match phy-type.

Ah, I read it otherwise.

> The existing DTs with the legacy cell PHY_TYPE_DPHY do not set it, so
> "mismatch" seems worth keeping?
> 

But 'mismatch' doesn't convey why the mismatch has occured. How about
'legacy_phys_mismatch' or 'legacy_dt_phys_mismatch'? Here, 'phys' represents the
DT 'phys' property.

- Mani

-- 
மணிவண்ணன் சதாசிவம்

