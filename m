Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7801A606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 22:13:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VJp/5hF3;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=LqiTX9rE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4lGULea1zb0L0XUj//nymm6/WQI7biphV5x9ahDsINU=; b=VJp/5hF36+thbM
	KefXBIZ0GYEdGfAiq4dnnqZ3SCt5ZkIdK99Qp847rIJlt6N8KQCLmKGkJLg/tjsLg/X+WX5HarFJB
	mdfMlSJ/v67XIUp/DhCPUrkZEq1dsafTOwk6mWFDnOctiqUE0RciVqBdaMbvAeHLpuuAOa562j/HG
	pAryQakMe8bu4hjgqz7EFfJAj6X7yXSJLi7d9dWROvzt8HOEIZG2G4ql0sJ0J+nW3QMgqOtuKay4r
	JGPbMnifPMl7Ev8fygCXlytMMUsIc1+bm1As4fjHG1wUlZ5MXxaxhjMoWJHButLrqfoeFQ5QaXznG
	PKmUli4raPtXCJ8dOhdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJiW-00000000YNO-2ofW;
	Thu, 17 Dec 2026 22:12:52 +0000
Received: from mail-oo1-xc2e.google.com ([2607:f8b0:4864:20::c2e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJgV-00000000WkW-35oX
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 22:10:49 +0000
Received: by mail-oo1-xc2e.google.com with SMTP id 006d021491bc7-721201be263so837085eaf.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:10:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797545446; x=1798150246; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4lGULea1zb0L0XUj//nymm6/WQI7biphV5x9ahDsINU=;
        b=LqiTX9rELfcaDlyOjLjERrzXMruNa2rKoqo7ZIKqc3OYVb4ae7keqvIidcRxPIKCSU
         aEnQoiiFMvqMDbiqa6L3pmWyoPq4V7v+iUZBJPK0MIDxJ+OIxsjXIBsj71XS5wJNeajC
         ajVTVafmWFi4uYxRt7NmFlYcjuzGXUMhA13gXiuH5uLSGTpcvRpgNDwQJt40ajZSFSl+
         LBNrrTMxem7R8KJicmKj+3MTKXsX/wJMI6RB3X9OqYfu2+oXLVKfOM68Cb8+9CgdTPXw
         yRwyuG3znH8deNBnAWN6COJnxmGPT4TmeIvdgvdmBhCLOoMNXtq+PwrfZ7JRz09TldX3
         pqfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545446; x=1798150246;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4lGULea1zb0L0XUj//nymm6/WQI7biphV5x9ahDsINU=;
        b=l4+bVk2AqgnwE7svHVnHg8qI7L5i94/3OBw3sep2aiosbKBvHTQmDvMtN4wV/2AfkL
         svQ08SapzAAgao/tcMUY4Hl+/mpcoCT+SyfXHhlNyKEeaePfj3haa/3QlJm2TQ5vAkqM
         F90GcN6CW/P6ej2kT8yoeiFy13pCPjfn3q/uZ3pBcq/TL0075m4iujmbIg9i5/iAxRHO
         W0N2W2SLnHBp01lWebm6PjMTYwTtm9Y48gFX9lDW1H54b3iavNf6nEnNgP8B5N9xLRh9
         ERGwRcd/ZLxKjTQiGB5mfFrAY89y6xzXePd2CMIMl1luTBQ1ViEMyAKbQuphVDDcPSmC
         tr/w==
X-Forwarded-Encrypted: i=1; AL+hErF7lUcV2WYG7A3PXfQ70zxjAGgoQYcWjM+btP29W9zdHPeIZKqsQAqqh2DWo30j8zDqrCSywWk90do78UGKCq7h@lists.infradead.org
X-Gm-Message-State: AB4q+uGWdVRAOEurrp6pWEPjVX9WTMQswYjq3VQaese715ODbxiWZ+Za
	RF9zku9n+i6GpPEB+bGLOTHEQSw1IXpKKrONbKIYVPYj4uvCsKrS1XlhJQXgBpr/yak=
X-Gm-Gg: AZFdTZfXQV9fwoQMDxb0obxdBeCRRUVTkCiE2IxVYLcRnibqqtzepZt9WNFwc+C9URN
	ueh6UNnWF8BfIpmJbyN4PJvrXLsB4CYVNVfdxl1pRfoR1x9vFflbvM7ONeF9uGGfp3Xo0iIiead
	1Ce2DAm1FmokOsqXlgM5qgzcxUDQnYZfeBsgioOrWm0gKWFtzBrXgD3UlK4Q3N0MsC4MaXx+68v
	aB8KyxL+3xTcwcJ2zyNtRWk9OzPfN2AwjnBk/7LnqC8GWBK86y2NVtORUkswGaD7XJk81sz723C
	rYVPaB1XT707Y18hE151eG/PHMEHXF9v6nyjdOQCDAPlI3mLhHtYU6vbR33v6847nz1lPUrLcCR
	d/KGAC7HfdWzEqoBkwjp+xe6HJEOJFJNJAlzdzHs5i69p2AneKRoDgZescr7RWGmH7B7LwDo3hs
	wS15Odx+dhrWY9pVeNR652paXqW61PEqmpbHyQcuWSS36tP4QLSlBm/AUwUleoujWhATVyCOlaq
	oFwuEpRsYmoLwrTqCM6sm2UcNgFSfmLUkMLBhXzqlYnwFzYjTc+750XDgJDX2HR4VVyPkd+y9dp
	sWQC+fa875WKHxzn/5aRRWeYIUGqaDo/N/LRVddfM0TVlK+Z3Dihtw==
X-Received: by 2002:a05:6820:1353:b0:71c:68a7:a440 with SMTP id 006d021491bc7-725cc89276amr2458534eaf.13.1797545446543;
        Thu, 17 Dec 2026 14:10:46 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659614672dsm9468947a34.4.2026.12.17.14.10.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 14:10:46 -0800 (PST)
Message-ID: <184c2ee4-cc39-4584-8c75-9e7688629a54@riscstar.com>
Date: Thu, 17 Dec 2026 16:10:44 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 5/5] net: stmmac: support the TC9564 SoC
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 Daniel Thompson <daniel@riscstar.com>, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com, hkallweit1@gmail.com, linux@armlinux.org.uk,
 richardcochran@gmail.com, p.zabel@pengutronix.de, peppe.cavallaro@st.com,
 joabreu@synopsys.com, lorenzo.bianconi@oss.qualcomm.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261019030129.1470307-1-elder@riscstar.com>
 <20261019030129.1470307-6-elder@riscstar.com>
 <atXfbcsXo0d2Z7yc@oss.qualcomm.com>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <atXfbcsXo0d2Z7yc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_141047_810721_CB8576D4 
X-CRM114-Status: GOOD (  31.39  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/19/26 4:14 AM, Mohd Ayaan Anwar wrote:
> Hi Alex,
> 
> On Sun, Oct 18, 2026 at 10:01:28PM -0500, Alex Elder wrote:
>> From: Daniel Thompson <daniel@riscstar.com>
>>
>> Add support for the Ethernet XGMAC functionality present in the
>> Toshiba TC9564 SoC.
>>
>> The TC9564 is a fairly complex chip that attaches to a host via
>> the upstream port of a PCIe switch it implements.  That switch
>> has three downstream ports, and one of those has an embedded PCI
>> endpoint.  The PCI endpoint implements two PCI functions, and a
>> 10 Gbps-capable XGMAC interface is attached to each.
>>
>> The TC9564 implements additional peripherals, and access to them
>> is provided by a PCI endpoint bus associated with BAR 4 of the
>> first PCI function.  A PCI driver sets up the PCI function for
>> use, and peripherals using the bus use platform drivers, matched
>> by compatible string.
>>
>> We use the pci-ep-bus approach for the stmmac driver as well, with
>> each PCI function exposing access to its BAR 4 via an endpoint bus.
>> The XGMAC device is defined within a pci-ep-bus node, and is bound
>> to the platform driver based on its compatible string.
>>
>> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
>> Co-developed-by: Alex Elder <elder@riscstar.com>
>> Signed-off-by: Alex Elder <elder@riscstar.com>
>> ---
>> ...
>> +/* Fields and values for the EMACTL registers */
>> +#define EMAC_SP_SEL_MASK		GENMASK(3, 0)
>> +#define SP_SEL_2500BASEX		4
>> +#define SP_SEL_SGMII_1000M		5
>> +#define SP_SEL_SGMII_100M		6
>> +#define SP_SEL_SGMII_10M		7
>> +#define EMAC_PHY_INF_SEL_MASK		GENMASK(5, 4)
>> +#define PCS_CLK_PHY			1	/* Clock from PHY */
>> +#define EMAC_INV_SGM_SIG_DET		BIT(6)	/* 1 = polarity inverted */
>> +#define EMAC_LPIHWCLKEN			BIT(8)	/* 1 = low power mode */
>> +#define EMAC_INIT_DONE			BIT(21)
>> +
> 
> Nit: extra tab before BIT(8) and BIT(21).

This only shows up because the patch indents each line by
one or more columns, which affects where the tab character
aligns to.

> 
>> +
>> +#define PMA_HWT_REFCK_R_EN			0x1080
>> +#define PMA_HWT_REFCK_TERM_EN			0x1090
>> +#define PMA_HWT_REFCK_STRIDE			0x0014
>> +
>> +#define PMA_COMM_CFG_0_1			0x1888
>> +#define PMA_COMM_CFG_0_1_STRIDE			0x0008
> 
> Nit: extra tab before 0x1090 and 0x0008.

Same thing here.

> 
>> +
>> +static int tc9564_probe_config_dt(struct tc9564_data *td)
>> +{
>> +	struct platform_device *pdev = to_platform_device(td->dev);
>> +	struct device_node *np = td->dev->of_node;
>> +	struct plat_stmmacenet_data *plat;
>> +	phy_interface_t phy_interface;
>> +	struct device *dev = td->dev;
>> +	int ret;
>> +
>> +	ret = device_get_phy_mode(dev);
>> +	if (ret < 0)
>> +		return -ENODEV;
>> +	phy_interface = ret;
>> +
> 
> Nit: I think the call to devm_stmmac_probe_config_dt() will get the PHY
> mode from firmware and store it in plat_dat->phy_interface so this is
> probably redundant.

Yes, I checked that and it looks like you are correct.  After
looking up plat (in the next line), I find its phy_interface
value matches the value returned by device_get_phy_mode().

Yes, as you say, stmmac_probe_config_dt() will have looked
up the phy_mode exactly the same way, and will have assigned
the result to plat->phy_interface.  So the above lookup is
unnecessary, and the assignment that occurs later is as well.

I'll delete this code in v2.


> 
>> +	/* The platform structure is allocated with devm_kzalloc() */
>> +	plat = devm_stmmac_probe_config_dt(pdev, td->res.mac);
>> +	if (IS_ERR(plat))
>> +		return PTR_ERR(plat);
>> +
> 
> 
>> +static int tc9564_dwmac_probe(struct platform_device *pdev)
>> +{
>> +	struct device *dev = &pdev->dev;
>> +	struct tc9564_data *td;
>> +	struct device_node *np;
>> +	struct regmap *regmap;
>> +	int ret;
>> +
>> +	td = devm_kzalloc(dev, sizeof(*td), GFP_KERNEL);
>> +	if (!td)
>> +		return -ENOMEM;
>> +
>> +	td->dev = dev;
>> +
>> +	np = dev_of_node(dev);
>> +	regmap = syscon_regmap_lookup_by_phandle_args(np,
>> +						      "toshiba,config-syscon",
>> +						      1, &td->emac_ctl_offset);
>> +	if (IS_ERR(regmap))
>> +		return dev_err_probe(dev, PTR_ERR(regmap),
>> +				     "failed to get config regmap\n");
>> +	td->config_regmap = regmap;
>> +
>> +	ret = tc9564_reset_init(td);
>> +	if (ret)
>> +		return dev_err_probe(dev, ret, "failed to initialize resets\n");
>> +
>> +	ret = tc9564_clock_init(td);
>> +	if (ret)
>> +		return dev_err_probe(dev, ret, "failed to initialize clocks\n");
>> +
>> +	ret = tc9564_probe_config_dt(td);
>> +	if (ret)
>> +		return ret;
>> +
>> +	ret = stmmac_get_platform_resources(pdev, &td->res);
>> +	if (ret)
>> +		return dev_err_probe(dev, ret,
>> +				     "failed to initialize stmmac resources\n");
>> +
>> +	tc9564_mac_enable(td);
>> +
>> +	ret = stmmac_dvr_probe(dev, td->plat, &td->res);
>> +	if (ret) {
>> +		ret = dev_err_probe(dev, ret, "failed stmmac probe\n");
>> +		goto err_disable_mac;
>> +	}
> 
> Nit: Could this use devm_stmmac_pltfr_probe() and drop
> tc9564_dwmac_remove()?
> tc9564_mac_disable() could be registered as the priv->plat->exit
> callback.

I see stmmac_pltfr_remove() simply calls stmmac_dvr_remove().
And devm_stmmac_pltfr_remove(), which is set up to be called on
cleanup by devm_stmmac_pltfr_probe, just calls stmmac_pltfr_remove().
So (other than the tc9564_mac_disable() call which bulk-disables
the MAC clocks) that's the same as tc9564_dwmac_remove().

Also, stmmac_pltfr_probe() has a few checks on fields in the
plat_stmmacenet_data structure before calling stmmac_dvr_probe().
None of those checks "pass", so a call to stmmac_pltfr_probe()
is equivalent to a call to stmmac_dvr_probe().

So I would say "yes" I agree that your suggestion would work,
and the only difference is that the clocks don't get disabled.

To address that, we can change the call in tc9564_clock_init()
to devm_clk_bulk_get_all() to be devm_clk_bulk_get_all_enabled(),
and that would arrange for the clocks to all get disabled and
their reference dropped on device remove.

I like your suggestion, and I'll implement in v2 of the series.

Thanks for the review.

					-Alex

> 
>> +
>> +	return 0;
>> +
>> +err_disable_mac:
>> +	tc9564_mac_disable(td);
>> +
>> +	return ret;
>> +}
>> +
> 
> 	Ayaan


