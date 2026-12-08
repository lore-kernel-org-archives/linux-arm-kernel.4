Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47BD3606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 12:53:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rn3mjvMI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NIdlvR1h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nEXqQpswP4cY/p+k72fDJYsXCNzTqy485jJ/FB8V5dA=; b=Rn3mjvMIOmwuyc
	M1kOHk9CsKCk9ntg9KCGb8izfrZeCElMR5nxhkjUwf4yk9o+ojO7sQevmJ2icygcc6qb2QRG7fe8B
	e5y6FlE3LlaTZjh1iaT3EPEtYOfJeSZ7D2WRRw6T94fKPV+uoMhSRQpWej/muf8kBDF7R07XfibGt
	xbl/mE8rIOWzlZLWu0bBn4nFghloc5oMiLDfz13s1IEk3LsH84AhMqSAnQeAXPw89rbQ0xghBuXbi
	TN28HPYs/iz0otB8h6GfnomtPKqmYllKuKtZQ4I1/B3ZCEu0zyy4mK1EYEEblmyx8ChhFIWAKeyfU
	dFrH5XTOzpAeMDnKgfOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauhQ-000000091Ej-3c7z;
	Tue, 08 Dec 2026 12:53:40 +0000
Received: from mail-dl1-x1230.google.com ([2607:f8b0:4864:20::1230])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaugw-0000000917R-0y4L
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 12:53:27 +0000
Received: by mail-dl1-x1230.google.com with SMTP id a92af1059eb24-15ea896ddc8so5832430c88.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 04:53:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796734389; x=1797339189; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nEXqQpswP4cY/p+k72fDJYsXCNzTqy485jJ/FB8V5dA=;
        b=NIdlvR1htzlcnJPrsWx5PAgcq5M1nHJVoAZWix1jOG+eUWfAQ54QQway7AjDtkxqHY
         TGIYLHLmVSLXgeHSaCNtfag6YTYL67C/BQy9GgCMh5IZzdTOK+e/80vv+jRgsHNUHnwY
         PZgcjJPa+u6hq/3xB2jh2d0mGbY5DLXsuVs4kfpkas1/OFk6XGCVNMlMpDnuXoSqDEE1
         uDOdWBpKxtm+odyb2iu0KPOUR9aY1MWqzKeUx1Tj90bA/6o/H+bBMLXpJxtabHAJnhto
         KglnB21p9c+DAd2lOPKzoqVegFAxjltDTRMpYtURCoFCyFTtFUtuR8AsfLh5N61A7tk3
         xbAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734389; x=1797339189;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nEXqQpswP4cY/p+k72fDJYsXCNzTqy485jJ/FB8V5dA=;
        b=jRHmVCPKe4V0qzmayT+ST0PRVUkR2CTv4ODh0As6joOQo/KftlSmO5Fi24kDitolpQ
         T29pOUluoCYcI7Oe29gj1b+s96BOKydccgueoWHgholYv+lTa8tzOP/Sax+oA6HZNAkr
         hrBQCYdG6hFVTUZsYxCr1xerOYcxKPEDqqowv854GLDz7dNPqesTMf0xSXEai3p7iaJ7
         358Kjwq099ey1kyTUNse52Wimu6f5XtmINOpP6ov6/6O9Z7ulw1X4QITrYpBHb1THWJs
         s0GRdqcRR9PMkxUivxTfzt10WeTYV+QJP3uxRHuE5lOmf/XwfSJPRPm2f0+ynitfyEIk
         8UXA==
X-Forwarded-Encrypted: i=1; AL+hErG5VcYTO78B9b/rtaZWIcbOf2grH2lOepYicXCRuTvoPaHSEXbQE4GO/3vqULpuf4xZ06//fIi5GtqEkB6Wj9IS@lists.infradead.org
X-Gm-Message-State: APuU4Z8XRxs/OfY+fpAq3sujEQMvFHz3hm4n6XZCyuwua+OtWQUHBdsr
	b4TSYeAX2k/CfEoD+8n+4C4q9al+2pxWwBXDj7xOaShR7qCZCECf41ca
X-Gm-Gg: AZFdTZdlVKuSxMyQWHhSuiz2BPW+2vSGPtG+IFFhjg8iPO1e+JHirUmx1+MSGiFTkjt
	AXhK28Q+ojXv60ahsm1RoelEP/84qiC+5fpojEkjxYojIVMdgq3MrlSKOCcp94pkK7DETo94Xr+
	aGhkKEwwS3E2oEoFKeBY3nGh3u4fgNHm6fk5qpmzK8c2b2Ch06C8Jz2HiWwfSl0plz6SY1U1bWl
	NkzDDsDMknAczkLWHF1hDexPfiVLIEC68ygdlYW3f6oeS/4BzgCLpLygmuYrlrH5oAR59enAztu
	3J9dAd1DbFFlEaaJDF4JsBnTyfvQO+BpRHGyeuKXNU9C7SMqNgYVBASo2E+7npuaUOaO6phLCju
	FXrrIILlMApguQcO7TUUB5p6S8UKyrJfYP++oiuA7t0QTuV1LdHN/Rer+ZVB4XChVoSYRMcH/JF
	/vywnRNXURFEk0oz5yNqd7YCpV9lCQXinSiSQ6sisD7c2XHBnQ+WtqMJ3u4s/BE35ha8gfB6C+N
	sQGETz4+eAfLf/0RRzeYow9Rb2aOYipllJ/ka3Q4UjH/mYD8+J0lVRqoa6dwwpcX1mECmIsbFTN
	FiU0eA+hq0JGNQ9CYHu/KxmzwZCJ5Ydf4cpCb8VKYfcYwFynYErXzBeVbDg5uGAa0Kj+qy2i1KM
	JbfuyrVmj9hoLvDQQopjARu+C79ngnTqTqRSUlBsYVwciSR5Yd/HhbHVFB2eiyNskOrUGTw==
X-Received: by 2002:a05:7022:f50c:b0:1b2:42db:8a1d with SMTP id a92af1059eb24-1b5e09740d4mr9291515c88.29.1796734389098;
        Tue, 08 Dec 2026 04:53:09 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:414c:837c:494c:f447])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm44886874c88.4.2026.12.08.04.53.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:53:08 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 06/14] phy: allwinner: Add Allwinner A733 USB 2.0 PHY driver
Date: Tue,  8 Dec 2026 09:52:50 -0300
Message-ID: <20261208125251.2004506-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130053428.253765-7-alastair@d-silva.org>
References: <20261130053428.253765-1-alastair@d-silva.org> <20261130053428.253765-7-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_045316_422915_4C778566 
X-CRM114-Status: GOOD (  12.88  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alastair,

On Mon, Nov 30, 2026 at 04:34:01PM +1100, Alastair D'Silva wrote:
> +	val = readl(u2phy->base + PHY_USB2_PHYCTL);
> +	val |= OTGDISABLE | VBUSVLDEXT;
> +	val &= ~SIDDQ;
> +	writel(val, u2phy->base + PHY_USB2_PHYCTL);

I found a possible reset ordering issue here. In v2,
sun60i_combophy_usb3_bgr_enable() releases USB3P1_USB2P0_PHY_RSTN
during the combophy probe, before sun60i_u2phy_init() clears SIDDQ.

On one of my Cubie A7Z boards, my local driver with the same ordering
consistently fails the DWC3 soft reset. I replayed the relevant v2
register sequence through /dev/mem on my 7.3-rc6 lab kernel, including
SERDES_USB3P1_BGR = 0x00330033, usb2-u3-utmi enabled and the
phy_calibrate() handover after the probe. In 3/3 runs, DWC3 probed
without -110, but the high-speed hub appeared as a full-speed device,
failed enumeration, and xHCI died shortly afterwards:

    usb 3-1: new full-speed USB device number 2 using xhci-hcd
    xhci-hcd xhci-hcd.3.auto: xHCI host not responding to stop endpoint command
    xhci-hcd xhci-hcd.3.auto: xHCI host controller not responding, assume dead

With the same sequence plus a 100 us pulse on
USB3P1_USB2P0_PHY_RSTN after clearing SIDDQ, 3/3 runs enumerated
the hub at high speed, along with the FT232R and USB touchscreen
(222a:0001). This was a register replay on my kernel, not a test of
your series.

I have access to two Cubie A7Z boards, both revision v1.11, running
the same kernel and DT. One consistently fails without the reset
pulse, while the other works without it. I haven't established the
underlying mechanism.

Could the USB2 PHY reset be released after clearing SIDDQ, or pulsed
at the end of sun60i_u2phy_init()? I'm using J4 for a USB touchscreen
and can test your v3 on the affected board and provide a Tested-by.

Thanks,
Vinicius

