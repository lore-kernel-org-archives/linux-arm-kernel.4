Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B58B8606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 16:36:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Iyv1DIwq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMIUoqYS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qzF7Ok9go71s8uOkh0Oyk/6ZmGjqv0nWrofZbiMFLhE=; b=Iyv1DIwqbh80Ex/KR1qrHiKg9d
	QUJe9QsDaUrHSXSw/8DH1wBnfuxgGFkyIzKeC2Px+L+r/PQDacHjSuT768JzuxRbYkcfHWbIcW7PK
	z0pBFHU1i6q5SCcXJElA7ATGPyb/5NcdY7S2hqi/pPiGX8M8ZUteAe/UdqghXCaeL67JfVNq1pF4v
	CL9jOl/TpG7wKiYa6mo4B4iu72mYIp5PuDQQ0NUGmvnj6FADuALX6T6TAUtnMKO68mVmIJiNsNW9r
	JUjoZT5sC23IIPexlMDAwD2gC94CrUy5pPmpKlt9Ly9BG7+VSE5inqyhj2sxA2TCVqHVlHzTVShWI
	cfASrKpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPK2-0000000DpDI-3rOB;
	Wed, 23 Dec 2026 16:36:15 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPK0-0000000DpD4-1GUD;
	Wed, 23 Dec 2026 16:36:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C365D43687;
	Wed, 23 Dec 2026 16:36:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D5691F000D9;
	Wed, 23 Dec 2026 16:36:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798043771;
	bh=qzF7Ok9go71s8uOkh0Oyk/6ZmGjqv0nWrofZbiMFLhE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lMIUoqYSQREXNJjFAUSz2koMh3ylEIGs+Jk0vBV3pn1wgK6MMElYnlQk+MPCBe/qZ
	 UznFPxFh/uF3e2iVXKNQmRt4pycxFE0to58fqp8krFwY7XkSkG2fEcQed9sHnt8V0A
	 TdGPqHwjJ5GtvODTpni9pujWgHbnOzClKGW9wnTWYH8mOGQgf0iSBwnTxKHHTxRiqG
	 EorKk/K8nAl0jIP2GitMUHh+vZYqJFIqKNmSd1f5iOZyhX7FpAE+f6bk/HrMcpcZVo
	 EnX2qUvOV09uhY5hUk2xcnTpklS1spNSpqpB5zmfVzKzoL2oHaLWqfwK2XVV9x9Ukz
	 qJ2eEfTjynP3Q==
Date: Wed, 23 Dec 2026 22:06:01 +0530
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
Subject: Re: [PATCH v9 04/10] phy: rockchip-samsung-dcphy: Always write the
 rate-dependent registers
Message-ID: <ayv4JCcGhThoD6Zk@debian>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-4-fad1cfe7f536@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204-dcphy-rx-v1-v9-4-fad1cfe7f536@gmail.com>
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

On Fri, Dec 04, 2026 at 11:18:54AM +0800, Jason Yang wrote:
> The lane timing init functions write DPHY_MC_ANA_CON1, the four data
> lane ANA_CON1 registers and DPHY_MC_DESKEW_CON0 only above a data
> rate threshold, and the registers have to be zero below it [1].
> 
> Today the APB reset at the start of every power_on provides the zero.
> 
> A later change moves that reset to runtime resume, so a power_on at a
> lower rate after a higher one would keep the old values.
> 
> Write the registers on every power_on, with zero below the threshold.
> 
> [1] RK3588 TRM: sections 22.4.2 (reset values) and 22.4.3
>     (DPHY_MC_ANA_CON1, DPHY_MC_DESKEW_CON0)
> 
> Signed-off-by: Jason Yang <jason98166@gmail.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்

