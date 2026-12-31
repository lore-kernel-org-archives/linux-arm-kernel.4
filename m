Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 205E5606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 13:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XokDYUJe;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=UziuZBye
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZQEqN87lJBFBxQPjXVcY0mPo0mzAglJSXyKLgUr/RIM=; b=XokDYUJeM2WXpGp9k+5ZxA4NiW
	fyRrqyISrsxSH+J00nHf/zVNP4hauAStmpve1OHQ7Fool0zYpjtfvdHiJqYiZQz3klcJzpa1U4+j1
	6lmR+RYbeq9t4ARl2v2Z9eTpt8tlJM16xm1DBh1z4cvmF/tgDzoANIMiHUYo8kj4Yb6Hgr4JI7nI6
	lsqWsyEkrJTpMS6OaI1vBkK2vKvwOXsTZWEe7TjMIZYLqIgRo/NGUUELfqROH18NKTqRfu4+x3jkA
	c/aBT8wEmtoQabdMc67R/ZH7fodw/gG7/IsxLUvAUof/8Ck7RnnBQsfWIHlk7ah1mCNcL7q5iXswb
	jLwlc7uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjGgO-000000009c2-3Fr0;
	Thu, 31 Dec 2026 13:59:08 +0000
Received: from [213.167.242.64] (helo=perceval.ideasonboard.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjGgM-000000009be-0UXM
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 13:59:07 +0000
Received: from killaraus.ideasonboard.com (81-175-209-152.bb.dnainternet.fi [81.175.209.152])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id E180F2072;
	Thu, 31 Dec 2026 14:55:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1798725354;
	bh=EXIcXnyrOadcd+YdMbmbLvJ0WefozSVesNFLvMZ3/sk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=UziuZByeGjubpnnMrHn305gjOaim8HhR5aZu+I/5ETkbuBos05YZrRMuhBLSOea5+
	 rW62l2uUsi0Wv3Ttw723n8PAy+nRgY5onFEEl4/iuXEIplFHBCtAezWOm04/6bt3ra
	 6tiLnV87D3HLtSysFyU1dR81ZQgonDlFK7djlVHI=
Date: Thu, 31 Dec 2026 15:58:53 +0200
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
Cc: Frank Li <Frank.Li@nxp.com>, Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	linux-media@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v7 3/6] media: imx8-isi: Select MSB-aligned RAW input
 from pixel link on i.MX95
Message-ID: <20261231135853.GD1950581@killaraus.ideasonboard.com>
References: <20261218-isi_imx952_v6-v7-0-f745c3c4864d@oss.nxp.com>
 <20261218-isi_imx952_v6-v7-3-f745c3c4864d@oss.nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261218-isi_imx952_v6-v7-3-f745c3c4864d@oss.nxp.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_055906_307848_A901E654 
X-CRM114-Status: GOOD (  24.74  )
X-Spam-Score: -1.3 (-)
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 10:00:49AM +0800, Guoniu Zhou wrote:
> The ISI receives RAW data from the Pixel Link, whose alignment is
> determined by the SoC integration. Before i.MX93, the Pixel Link
> provides LSB-aligned RAW data to the ISI. Starting with i.MX93, both
> LSB and MSB alignment are supported and can be selected via
> CHNL_CTRL_RAW_IN_MSB_ALIGN, with the default keeping LSB alignment
> for backward compatibility.

As far as I understand, the CHNL_CTRL_RAW_IN_MSB_ALIGN bit informs the
ISI about the input alignment. It doesn't change how the source of the
data aligns it. Is that right ? If so, the above text is a bit
misleading, as setting CHNL_CTRL_RAW_IN_MSB_ALIGN then just wouldn't
work on i.MX93.

I can't test the ISI on i.MX93 as I don't have access to a test
platform.

> From i.MX95 onwards, the CSI formatter
> replaces the gasket and only provides MSB-aligned RAW data.
> 
> Set CHNL_CTRL_RAW_IN_MSB_ALIGN on i.MX95 so the ISI selects RAW
> samples from the high bits of the Pixel Link bus.
> 
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Signed-off-by: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
> ---
> Changes in v6:
> - Move this patch after the i.MX95 RAW format exclusion patch (Laurent).
> - Drop the isi_raw_in_msb() helper and inline the platform check (Laurent).
> - Shorten the code comment (Laurent).
> 
> Changes in v4:
> - New patch
> ---
>  drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c   | 8 ++++++++
>  drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h | 1 +
>  2 files changed, 9 insertions(+)
> 
> diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
> index 8a4f980124cf..ddaf9b452663 100644
> --- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
> +++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
> @@ -357,6 +357,14 @@ static void mxc_isi_channel_set_control(struct mxc_isi_pipe *pipe,
>  			val |= CHNL_CTRL_VC_ID_1(vc >> 2);
>  	}
>  
> +	/*
> +	 * Starting on i.MX95, the ISI gasket is replaced by a Pixel Formatter
> +	 * that unconditionally aligns data to the MSB. Configure the ISI to
> +	 * select MSB-aligned data.
> +	 */
> +	if (pipe->isi->pdata->model == MXC_ISI_IMX95)
> +		val |= CHNL_CTRL_RAW_IN_MSB_ALIGN;
> +
>  	mxc_isi_write(pipe, CHNL_CTRL, val);
>  
>  	mutex_unlock(&pipe->lock);
> diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h b/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h
> index 08a70147cd47..17a7cc108f95 100644
> --- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h
> +++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h
> @@ -20,6 +20,7 @@
>  #define CHNL_CTRL_CHAIN_BUF_NO_CHAIN				0
>  #define CHNL_CTRL_CHAIN_BUF_2_CHAIN				1
>  #define CHNL_CTRL_SW_RST					BIT(24)
> +#define CHNL_CTRL_RAW_IN_MSB_ALIGN				BIT(22)	/* i.MX{91,93,95} */
>  /*
>   * CHNL_CTRL_BLANK_PXL: i.MX8{QM,QXP} only
>   * CHNL_CTRL_VC_ID_1, CHNL_CTRL_VC_ID_1_MASK: i.MX95 only

-- 
Regards,

Laurent Pinchart

