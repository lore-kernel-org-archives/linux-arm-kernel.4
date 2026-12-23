Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5689B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 16:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Uol3cW0s;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g/hTduJn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oD7BOkfihRWTHvYwo2u4Nnkjegj/Gjlvjvz1cFm/o2I=; b=Uol3cW0sCfpR/8dIaXb3TV2JhP
	mgMjtAROWJPc08E8pQrHLj4k0JgDcxLDNCEhGHsYWsXVUsSEdjvYHxh+wItLzRRsifTR8P7jHprVg
	O7VuyXc92iAY78WoVqEaU3ThBtNwFiUIISgZ/Zj2uhlDf6mmlJoM8mnPOzhFu8ecUWp5xEoiNxm8+
	9EqhfGoSktx1tUTtR+w2211Z39IOPpIMOkR82q6I9MKU+TxlS5zWs8FtrtA39j4mF0OcL1ddRKGrb
	MdeX/fuQZcA7wIpWbVl2HOYTcFLle5XxOOjVn/TcV1jBMSDvaYq1e5mNYxY9wUGv4+C4jC83H64/Z
	QoxAjznQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPWS-0000000Dr3x-08MR;
	Wed, 23 Dec 2026 16:49:04 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPWQ-0000000Dr3l-4ADo;
	Wed, 23 Dec 2026 16:49:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 609B3418E1;
	Wed, 23 Dec 2026 16:49:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 114591F000D9;
	Wed, 23 Dec 2026 16:48:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044542;
	bh=oD7BOkfihRWTHvYwo2u4Nnkjegj/Gjlvjvz1cFm/o2I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=g/hTduJnfFonwfSn+m7bJK2jYCASVB6l/oybH6N5udIf4lf4QYwxoFZmENIcTo32i
	 dLbyAEAEldJVb6k2uSRrRdIi/jjI7wK1x7DcpkwdLqj6JPoSsZcsrIFZ43gbldJ0OK
	 jAN2dh9Cmw7uOXzG/QlZiGDUpkAe2ynR6MotybX9B4nCRtmbOGE3L7bcWvkZwlsMvJ
	 nhT1KTPLrLMgYv+q7hx9b+9opakbfWtuxBpW5QnDzz3Rr6igPoBDt8ymRcVvZFydMa
	 pE476aS/q4XcQUeCbSvMUORneEPHh/u1Z/6Ns+m/dp9SWr8Y0uvNC3Ks/eIKq2dUef
	 hVWJKiIq2l1+g==
Date: Wed, 23 Dec 2026 22:18:52 +0530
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
Subject: Re: [PATCH v9 08/10] phy: rockchip-samsung-dcphy: Support the new
 phy-type and direction binding
Message-ID: <ayv7V6zJ4fMbToWq@debian>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-8-fad1cfe7f536@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204-dcphy-rx-v1-v9-8-fad1cfe7f536@gmail.com>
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 11:18:58AM +0800, Jason Yang wrote:
> The binding now selects the PHY with the cell and the mode of the block
> with the phy-type property of the provider. Read phy-type in probe,
> D-PHY by default.
> 
> of_xlate() returns the transmitter for PHY_DIRECTION_TX. The deprecated
> PHY_TYPE_DPHY and PHY_TYPE_CPHY select the transmitter as today, so
> existing DTs are unaffected.
> 
> A phy-type other than D-PHY or C-PHY fails probe. A deprecated cell
> value that does not match phy-type gets a warning, and the transmitter
> then refuses to power on, as in C-PHY mode today.
> 
> Signed-off-by: Jason Yang <jason98166@gmail.com>
> Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
> Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
> ---
>  drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 32 ++++++++++++++++++-----
>  1 file changed, 25 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
> index 7517cf4d4068..ee1c8f5219ae 100644
> --- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
> +++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
> @@ -309,6 +309,7 @@ struct samsung_mipi_dcphy {
>  	struct reset_control *grf_apb_rst;
>  	struct samsung_mipi_phy tx;
>  	u8 type;
> +	bool legacy_mismatch;

How about 'type_mismatch' or something more descriptive?

- Mani

-- 
மணிவண்ணன் சதாசிவம்

