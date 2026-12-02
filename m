Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC6A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 17:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N6cSnYOy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTzvWdgj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pYUVs/Du88F4RvpjlFJR1YyLhB2EIfSuHcYVmBx+NiU=; b=N6cSnYOypIRBBL3u7w+XSgmpfC
	76morYGj0q2ZWvuaBqjxkT8PCGZrwMQVNUW3NpKnIKe0LxM1XNSa8xUb/8Kp9n1PDyLPm4fBIHzVK
	Y7BfXeAi1tiJuD296kmq6g0hf8qxxDbv17HIA1MsC9apt50YFr8FY8uAPgZiK+SoKYbz+Pri8QERl
	tfWixPQhb87P5bt9nW1pycq2vR6G6E2mJlkFbUD23LFvhtGAY9vVa/Ry24Wit0JaN8ggbuMrBOD7L
	0BiHJsgyA9pJ/gHjg+yMpzUY2eQ0aK55Y31MZxbbwFoXLF7PQ6qPUzqbJqkUTUoxBNqArCAzFvgct
	7tRJxXpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnsL-0000000CK52-3a1p;
	Wed, 02 Dec 2026 17:12:13 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnsK-0000000CK4q-2Pqa;
	Wed, 02 Dec 2026 17:12:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 200A34044E;
	Wed,  2 Dec 2026 17:12:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 859B91F00897;
	Wed,  2 Dec 2026 17:12:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796231532;
	bh=pYUVs/Du88F4RvpjlFJR1YyLhB2EIfSuHcYVmBx+NiU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JTzvWdgjHWfDKeRQrHTkEMZiRD0B/ddfW8ugC5gw4BEa4QscdL/RuVVgDPRms5BnD
	 wIJdOYmEzmVItQb32PAGmuilqrd+VwnHFxLJrDlL+UaFurp+dfeGHw4XcFNnIQuBhp
	 O4qQ0//kX9O4FMN1jK6Yp6tl0jYEihUuuNp/W/upfRyVVYqJax9vXHiVN6eDuc5czg
	 CqQa0VOV6DGTnH4Apc7ohC51zRVsOQkHVUJelf5LAH1b8RLq9tb9VwddkrA+SqpbfS
	 56W12YPOKxPA/kNKJLDVC7AyP0hqEpw5jQl/tQavNcGUFFXLNm2d37Mqc/h3G+bmZD
	 741OVN4dSXNeQ==
Date: Wed, 2 Dec 2026 17:12:05 +0000
From: Lee Jones <lee@kernel.org>
To: Stefan =?iso-8859-1?Q?D=F6singer?= <stefandoesinger@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Ulf Hansson <ulfh@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>,
	Navid Ghahremani <ghahramani.navid@gmail.com>,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-phy@lists.infradead.org
Subject: Re: [PATCH 2/6] mfd: zx297520v3: Add socsys to the mfd host driver
Message-ID: <20261202171205.GB98551@kernel.org>
References: <20261120-zx29usb-v1-0-b0433258e51b@gmail.com>
 <20261120-zx29usb-v1-2-b0433258e51b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261120-zx29usb-v1-2-b0433258e51b@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 20 Nov 2026, Stefan Dösinger wrote:

> This patch adds the parts of the zx297520v3 socsys controller, that can
> be exposed via established driver APIs to the MFD host driver, so that
> drivers in the respective subsystems can consume them. For now these are
> a reset controller for Ethernet and maybe more, and a power domain
> controller for USB, GSM and possibly a cryptographic engine.
> 
> Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>
> 
> ---
> 
> This series does not contain a driver for the reset child, as
> implementing Ethernet is beyond the scope of the series and needs other
> prerequisites (namely pincontrol).
> ---
>  drivers/mfd/zte-zx297520v3-crm.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/drivers/mfd/zte-zx297520v3-crm.c b/drivers/mfd/zte-zx297520v3-crm.c
> index 7c29a860be3f..3d542e3dd7b8 100644
> --- a/drivers/mfd/zte-zx297520v3-crm.c
> +++ b/drivers/mfd/zte-zx297520v3-crm.c
> @@ -23,6 +23,7 @@ enum zx_device_type {
>  	TYPE_TOPCRM,
>  	TYPE_MATRIXCRM,
>  	TYPE_LSPCRM,
> +	TYPE_SOCSYS,
>  };
>  
>  static const struct mfd_cell zx297520v3_topcrm_cells[] = {
> @@ -42,6 +43,11 @@ static const struct mfd_cell zx297520v3_lspcrm_cells[] = {
>  	MFD_CELL_NAME("zx297520v3-lspreset"),
>  };
>  
> +static const struct mfd_cell zx297520v3_socsys_cells[] = {
> +	MFD_CELL_NAME("zx297520v3-socsys-reset"),
> +	MFD_CELL_NAME("zx297520v3-socsys-power"),
> +};

Where are the drivers for these?

>  static int zx297520v3_crm_probe(struct platform_device *pdev)
>  {
>  	struct device *dev = &pdev->dev;
> @@ -77,6 +83,11 @@ static int zx297520v3_crm_probe(struct platform_device *pdev)
>  					     "Failed to deassert reset control\n");
>  		break;
>  
> +	case TYPE_SOCSYS:
> +		cells = zx297520v3_socsys_cells;
> +		num_cells = ARRAY_SIZE(zx297520v3_socsys_cells);
> +		break;
> +
>  	default:
>  		return -ENODEV;
>  	}
> @@ -88,6 +99,7 @@ static const struct of_device_id of_match_zx297520v3_crm[] = {
>  	{ .compatible = "zte,zx297520v3-topcrm", .data = (void *)TYPE_TOPCRM },
>  	{ .compatible = "zte,zx297520v3-matrixcrm", .data = (void *)TYPE_MATRIXCRM },
>  	{ .compatible = "zte,zx297520v3-lspcrm", .data = (void *)TYPE_LSPCRM },
> +	{ .compatible = "zte,zx297520v3-socsys", .data = (void *)TYPE_SOCSYS },
>  	{ }
>  };
>  MODULE_DEVICE_TABLE(of, of_match_zx297520v3_crm);
> 
> -- 
> 2.56.1
> 

-- 
Lee Jones

