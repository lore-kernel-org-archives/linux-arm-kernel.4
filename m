Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45AB6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 16:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hN/0AW4W;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAFJ3b1e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oTMHUbHayro+3Je8tZXNxMro+Xq2rWbaUs1trK/tYGw=; b=hN/0AW4WrTZn86QCOD/PIKkO1S
	RT9twSgAm/7nyH2sYqCtI/NbawtiaEM7hBa5/Yc0XsQAFP6Is7c7NMevteJYULd8sNHfwyhhQVEk2
	ieZbcMucbN23Fa+hU2323hu5WlNp1JT5tz/KZijWx4IWJsnoTq1s3jUslRbFvhgWDSLDSjMy32/qZ
	ovyGfTLLv/bI7yk2GxGhdffvysvbROjEa4NgS/TkL0mdqzpsrcvHurWo0RUuu9cvIwDoJ/uVZSwF+
	eTw5/++jtXjN5uV/H7ITByme/I8V7Z3oyNYSiqmirEAI1sLIch1LsmzD1f8xJXKe0/JMg+Gg2CXkR
	m60xMHDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPXq-0000000DrHy-0XOe;
	Wed, 23 Dec 2026 16:50:30 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPXo-0000000DrHk-2SdQ;
	Wed, 23 Dec 2026 16:50:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D669A60E42;
	Wed, 23 Dec 2026 16:50:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D00931F000D9;
	Wed, 23 Dec 2026 16:50:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044627;
	bh=oTMHUbHayro+3Je8tZXNxMro+Xq2rWbaUs1trK/tYGw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OAFJ3b1eOTe2c1vOynxEmX+V1/kEJjMm9Rbr4dIgqHXBAVnw8sSQdQNAWn6mXIrnQ
	 HyYoP+qZ8tGsetU1d9a8DzNlOg5+dmPZZIJyLZ1U1wc5Hhn7IUi5JzGPGSL9aP8BoY
	 c0KRWXoFsre1Xi/EpnZ6lPofysMQUD6/zIYSgtVr0FhLlnYgHbK7IvyYJa3dwOEw7t
	 J7En0E1ZXJV9/nsAkfb5lAG337dvVtgW8Cf7aXwwTUuZSHJDzcGjv0B5rv0087zcJL
	 U8rp0diuqKO+4NGkhEYzdqE/zAp9d8Qj0MZDcDQwLTiNxp3gSIgaYMdyxH0DIsFH0T
	 eCNCk9vO1cDfA==
Date: Wed, 23 Dec 2026 22:20:17 +0530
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
Subject: Re: [PATCH v9 09/10] phy: rockchip-samsung-dcphy: Add MIPI D-PHY
 receiver support
Message-ID: <ayv7j9snrsM7qTbE@debian>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-9-fad1cfe7f536@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204-dcphy-rx-v1-v9-9-fad1cfe7f536@gmail.com>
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

On Fri, Dec 04, 2026 at 11:18:59AM +0800, Jason Yang wrote:
> Add the receiver half of the block, so a MIPI CSI-2 camera can use the
> same PHY that already drives a MIPI DSI output on RK3588. It follows the
> receiver start-up sequence in the RK3588 TRM [1]. The HS-RX settle values
> come from the RK3588 vendor kernel.
> 
> The initial deskew calibration that the D-PHY specification asks for
> above 1.5 Gbps is not implemented; the vendor kernel programs it from
> RK3576 onwards only. Data rates above 4.5 Gbps, the end of the settle
> table, are rejected at configure time.
> 
> Tested on RK3588 with an IMX219 on the receiver and a DSI panel on the
> transmitter of the same PHY.
> 
> [1] RK3588 TRM: sections 22.6.3 (start-up sequence, step 3 for
>     slave-only use) and 22.6.4.3 (worked receiver example)
> 
> Signed-off-by: Jason Yang <jason98166@gmail.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்

