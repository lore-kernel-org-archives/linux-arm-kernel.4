Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE527606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 14:47:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eFuwqWfi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e2mbBkoX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nERZNyOtd4TAgwOjupDuBPmOEVt7HHn4Y/rplsbC8/w=; b=eFuwqWfiDTkjQn
	nkg/3okXI32ryo9zbEexqa+CwP0WQZwgTl6iz5QASA4joOgzBWu7FWme8Zv+i6mv1uRTq3BopR/jG
	BC8qnW4U90JUsJGijQE1nkEJtlCvm1VMcYAhMfU2Imw6IJ4Diq7+w/kq76z1xBbBpCxq5gEFU4Z9X
	kre/AWyJHAyqTLwyfg5v2EdNyayuYImx+xp9oFe6ROp9zIl+PiAcLtR8KBwksGzq7TdKrQQrPHFKH
	rEUvEhL36wGu/tqNydDp2UIQUcJN4eZ8O/n8mu2Kh7o4jn+oWluETPNeZhZS8Kf9gIWGS9jvPjqI4
	/q7cKY0tKkoi3U5s0dpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ85t-0000000Ezd7-0WXv;
	Thu, 03 Dec 2026 14:47:33 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ85p-0000000Ezc9-17gs
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 14:47:31 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so119046755e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 06:47:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309247; x=1796914047; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nERZNyOtd4TAgwOjupDuBPmOEVt7HHn4Y/rplsbC8/w=;
        b=e2mbBkoXyHCCVa2jy822vEw43E06s3UNA9Ui3kdxzL5/d//RIA9U1MuPQb5Y1f/0JE
         8dWHt1zVhSVenMIVZIzOCp0750I6XsdbuSttJUzD1UX/+W4KYDhkLAPBFMCmPi5pA3id
         NL3Jd3sAkQj5Zh4e//r/PhDiLr1PWKcEHScIdW+seQI40mfOPJABpwEcuQicMHM5JBRb
         yxsHm/tyn7QbC590udcPUtp79/odvf32iZMrxlC4eRN+W1roi8fnpwoFyVQfbM1q2Ph6
         n7A28Sx60By4FIKhkNhP/2RkXgMnDou0RJaQv9yraJOq5zT0YxWYMYkT7GzIYwmwIrpR
         YnSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309247; x=1796914047;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nERZNyOtd4TAgwOjupDuBPmOEVt7HHn4Y/rplsbC8/w=;
        b=RjaJbooQYKyhH9t1lfaojXk+suefEndYzxoVIy3b0t1PWcB787+THqYPtyRo41XjdP
         paFEh/jK7BP1bHqlTMNqUq+cF6hdVGkefNCVm3ial9/n0o5fcUZH4/UBmO6aTDcmWhiJ
         EL+ccDaPlbD4TUn2UEGJu2qfZGJ/AwBmK0Qy0XL6c+exLRXL3kZ9ApUsMpqvC7lEAA/2
         6G4tHkMq3WIVqqYyuxAJEjEzK7tuI4Y4VtFs9f0UCRKURuR4yqC35MwX27aYuHrnAtMG
         +kelY26E5K/kWoBTGikfghUzdfvuQZO9ZMr0UPE6BE20B8ncX0knfKe01mtOMKQmPNJw
         o4JA==
X-Forwarded-Encrypted: i=1; AL+hErH8A+emmGeUJzILX3jwTpt9AXIdeFyCi+U2D9P6ANvfMido7q1TFPe0PMuma/XFMEefRUFccBAFgde05wFzPT1k@lists.infradead.org
X-Gm-Message-State: APuU4Z+3xvxre2o2cTxWoxkDUY8NZ8sIxRrmpYrdRAc4vzSGBa5toB/1
	Z/G+W6r+byamek65Kx8Ykt4+/ALPbtrRAoDLm1/FYYU2rsrWQjGFHQk=
X-Gm-Gg: AZFdTZdxHsGXNKZSGGahyq1ymooQ/VEocSGd6v4hyPF9yWUi0uByB8ax9DfRip6DYex
	J4wZVJUV9boAUOqnNl2mB5og4Mx6yiXIl0b6fTIgkCTxyKvVK7KD09RhtZrgSBSYF1fdALvPbpO
	FD9wHjFtOJUKJcN5CFefSPO6ilOja6Aa9RXxFlA7XsGdk1078Pz6nddUhwTGYFJAKvq8GvNXE1l
	YTxR/73P3Ea0f1iEQvHqygni1ab/07eYDOvsO0w+FsHuVVEYStApyKUnUFnIcXoch/Em0n6TkK3
	d6NZjwMVd0w5y8s3gOUNHH5xaq7mS1Og6BHnLchIlNWzvYqrHq0UzGLR83jg69nT+6DoZqfgeeS
	DR55fbqWudaKqGizBjpD9NX1ydfbtCd088z2NKh/HMukAlCqVnffsLb2FbcTHINDcnojp1ueR6X
	RQkBPUy0TV33y3aiotkcovoqeGfVZxxRpRsZQETDlq9QHCHAbdrb2lGQo7ok7FxJlCLg5nPo5k4
	460fl5SZQ7EdCj7gY+LFI6XUfHYKz/7z+XL6Z1B7dKu30YZz+Kq/BFltBP9d4+NsY4P+APKCbHh
	bQYCLcl+bjVV92y8puS1m/M3dU/HteNe2uzCSpXlP5UoxsHQpPf15z4s5lno4xC7D0tCDgXPfUg
	Vy3iJ3w==
X-Received: by 2002:a05:600c:46cb:b0:4bb:e7b4:31e5 with SMTP id 5b1f17b1804b1-4bbe7b432cfmr5832695e9.9.1796309247173;
        Thu, 03 Dec 2026 06:47:27 -0800 (PST)
Received: from gm-5411.seco.it ([94.32.53.128])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm122984675e9.11.2026.12.03.06.47.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:47:25 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: chaoyi.chen@rock-chips.com
Cc: Laurent.pinchart@ideasonboard.com,
	airlied@gmail.com,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	gianfranco.mariotti94@gmail.com,
	heiko@sntech.de,
	hero.huang@rock-chips.com,
	jernej.skrabec@gmail.com,
	krzk+dt@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	luca.ceresoli@bootlin.com,
	lumag@kernel.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	neil.armstrong@linaro.org,
	rfoss@kernel.org,
	robh@kernel.org,
	simona@ffwll.ch,
	tzimmermann@suse.de,
	zhibin.huang@rock-chips.com
Subject: Re: [PATCH 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge driver
Date: Thu,  3 Dec 2026 15:46:40 +0100
Message-Id: <20261203144640.22758-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <438f9a5e-b962-44d4-9618-349c5933bc49@rock-chips.com>
References: <20261203013324.30650-1-gianfranco.mariotti94@gmail.com> <20261203013324.30650-3-gianfranco.mariotti94@gmail.com> <438f9a5e-b962-44d4-9618-349c5933bc49@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_064729_364504_6C5518D7 
X-CRM114-Status: GOOD (  21.61  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chaoyi,

Thanks for the review.

On Thu, Dec 03, 2026 at 04:17:52PM +0800, Chaoyi Chen wrote:
> > +	regmap_write(rk628->regmap, CRU_GPLL_CON0, 0xffff701d);
> > +	usleep_range(1000, 1500);
> > +	regmap_write(rk628->regmap, CRU_MODE_CON00, 0xffff0004);
> > +	usleep_range(1000, 1500);
> > +	regmap_write(rk628->regmap, CRU_CLKSEL_CON00, 0x00ff0080);
> > +	regmap_write(rk628->regmap, CRU_CLKSEL_CON00, 0x00ff0083);
> > +	regmap_write(rk628->regmap, CRU_CPLL_CON0, 0xffff3063);
> > +	usleep_range(1000, 1500);
> > +	regmap_write(rk628->regmap, CRU_MODE_CON00, 0xffff0005);
> > +	regmap_write(rk628->regmap, CRU_CLKSEL_CON00, 0x00ff0003);
> > +	regmap_write(rk628->regmap, CRU_CLKSEL_CON00, 0x00ff000b);
> > +	regmap_write(rk628->regmap, CRU_GPLL_CON0, 0xffff1028);
> > +	usleep_range(1000, 1500);
> > +	regmap_write(rk628->regmap, CRU_CLKSEL_CON00, 0x00ff008b);
> > +	regmap_write(rk628->regmap, CRU_CPLL_CON0, 0xffff1063);
> > +	usleep_range(1000, 1500);
> > +	regmap_write(rk628->regmap, CRU_CLKSEL_CON00, 0x00ff000b);
> > +}
>
> Add some comment for these config?
>
> https://github.com/rockchip-linux/kernel/blob/develop-6.12/drivers/misc/rk628/rk628_cru.c

Will do in v2, thank you for the develop-6.12 pointer, I will document
the glitch-free GPLL/CPLL/pclk_logic ramp sequence (and add the 1 ms
settle delay after switching CPLL to normal mode).

> > +	regmap_read_poll_timeout(rk628->regmap, CRU_CPLL_CON1, val,
> > +				 val & PLL_LOCK, 200, 10000);
> > +}
>
> It would be better to check this return value and print a message if
> it fails.

Agreed, I will check the return value and log an error via dev_err() on
timeout in v2.

> > +static void rk628_post_process_csc(struct rk628 *rk628)
> > +{
> > +	/* BT.709 limited-range YCbCr -> full-range RGB (10-bit fixed point) */
> > +	static const s16 y2r_bt709[3][3] = {
> > +		{ 1196,    0, 1841 },
> > +		{ 1196, -219, -547 },
> > +		{ 1196, 2169,    0 },
> > +	};
>
> Isn't 13-bit used here?
>
> https://github.com/rockchip-linux/kernel/blob/develop-6.12/drivers/misc/rk628/rk628_post_process.c#L1556

Fair point, the comment was referring to the 10 fractional bits (1.0 =
1024), whereas the RK628F CSC coefficients themselves are 13-bit signed
Q3.10 (CSC_13BIT_DEPTH / CSC_BT709L_13BIT). Re-checking
rockchip_calc_post_csc() also caught a small rounding difference in the
DC offset vector ({ -995, 308, -1159 }); I will update both the comment
and y2r_bt709_dc[] in v2.

> > +	ep = of_graph_get_endpoint_by_regs(dev->of_node, 3, -1);
> > +	if (ep) {
> > +		of_node_put(ep);
> > +		return dev_err_probe(dev, -EOPNOTSUPP,
> > +				     "HDMI TX output on port@3 is not supported\n");
> > +	}
>
> Missing of_node_put(ep) here.
>
> > +
> > +	ep = of_graph_get_endpoint_by_regs(dev->of_node, 4, -1);
> > +	if (ep) {
> > +		of_node_put(ep);
> > +		return dev_err_probe(dev, -EOPNOTSUPP,
> > +				     "parallel RGB/BT.1120 on port@4 is not supported\n");
> > +	}
> > +
>
> Ditto.
>
> > +	ep = of_graph_get_endpoint_by_regs(dev->of_node, 1, -1);
> > +	if (ep) {
> > +		bool has_data_lanes = of_property_present(ep, "data-lanes");
> > +
> > +		of_node_put(ep);
> > +		if (has_data_lanes)
> > +			return dev_err_probe(dev, -EOPNOTSUPP,
> > +					     "only LVDS output is supported on port@1\n");
> > +	}
>
> Ditto.
>
> > +
> > +	ep = of_graph_get_endpoint_by_regs(dev->of_node, 2, -1);
> > +	if (ep) {
> > +		bool has_data_lanes = of_property_present(ep, "data-lanes");
> > +
> > +		of_node_put(ep);
> > +		if (has_data_lanes)
> > +			return dev_err_probe(dev, -EOPNOTSUPP,
> > +					     "only LVDS output is supported on port@2\n");
> > +	}
> > +
>
> Ditto.

In those four blocks of_node_put(ep) was already called inside the
if (ep) branch (so when execution continues past the brace, ep is either
NULL or already released), unlike port@0 above which used if (!ep). To
make this much cleaner and less error-prone to read, I will switch
rk628_parse_dt() to scoped __free(device_node) cleanup in v2.

Best regards,
Gianfranco

