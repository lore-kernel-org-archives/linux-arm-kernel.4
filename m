Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEBD5606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 02:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=scf0p02q;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=V3nRZxQO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jkSFcOcPeHzc26HjoWEcPBn+078YgCmZdXzsn3XiU+g=; b=scf0p02qOE+Gl+
	LFXYxmNi+bbNdcspnbuvjuSb1PRhVmsL9VHpljzdudOUay+lFywac+Z1E4hyPRb4fl7lH4JljXzx0
	b6hIOvskAFoSUJ0NqonRD55vxxbUhQ1tFJ8sf00/tVXAEJHTTm7kGgCzkcj2HQsQGFy5ZSUvlBsH9
	AG58aXlghOnNn+MKy4Blxu1BiXKhUHd9fnao+Vu4HuQXZYEs0AbTM2jdth5Fz2evSGuoh7JhbzgT7
	B2r02pWAgYVhf+YJUCdqpjjN+L2N/zRN41JT24O37N971QeIW0uczL2Qwty3dyTzydFpcDQMS2/io
	qnCkJ1TXTrViZD1Np4vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeO6W-000000013qD-3Iaq;
	Fri, 18 Dec 2026 02:53:56 +0000
Received: from mail-ot1-x332.google.com ([2607:f8b0:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeO6U-000000013pn-1NwJ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 02:53:55 +0000
Received: by mail-ot1-x332.google.com with SMTP id 46e09a7af769-8654b652497so913256a34.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 18:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797562433; x=1798167233; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jkSFcOcPeHzc26HjoWEcPBn+078YgCmZdXzsn3XiU+g=;
        b=V3nRZxQO071qT5Dg+2vCHAMqPnahkifGRQimZSLb+qmbQ7TaoUwi2DE1VnG8IWF3kE
         rx83ZJOK3dcX/peIvewQuLUsDhBz5XO+pVAWYzywCWLaSE8d0j2iX4XzhGw75mrm+1HV
         KcUmB8EMV25rkPRS+MUhzIv9cPRbHoglWk0HgscHGAzU0FuKWCkIAr9UY9lh6RfFOLDw
         uhTwmKxP1dNBZquxNhjwjA5cZAD1B43grB3hX1KcQa7bD+t/Cclugx6Hdu9fK+VR4VBf
         u+HhCzPtLn8r+C2fQ/s9YL23w8cvt5zagK4M/I8yNZx2Py1r1b3ysbF0j2IH2JWJaFhm
         TVjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797562433; x=1798167233;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jkSFcOcPeHzc26HjoWEcPBn+078YgCmZdXzsn3XiU+g=;
        b=i1vRWk5wPJlBw3sDh5gkovIYKp+e33U2MSVLP4cvSZFbJUNzEXXU4x6EQjfprAaQhP
         UiPpHqrFM/rpOpwu3vvMQWsr0avvfp1THW9qbTdpTImpg7RRUaIUZsqMDo2nm9kpR/8L
         Pehf/z46LcQxZGtN9he3H9cfnVndABQQ8aLSWmZrWFoGR81ig0Wig15LutQBnt7cQ7w7
         gmOzGRQkFxnW3TsMl0YQHjqKgpsHjjTpekTtxdar+IfVakDEC62e6tLZSrrjkTYsAXrM
         mN/fXy9+4ZfJBSov73ugHCPz//dFBD3eaf9g+hC/3DunsNktauw6JoAJ6Rdk+8CVxe2K
         tdzQ==
X-Forwarded-Encrypted: i=1; AL+hErH8lElBx5nU9w9CHvrvenTJO2A3Pp4fdPr0PqhnUAYpCVuAeu2+M/uAmQ5IdJ5ilqPfwXfCFK/65N08z9/fPDMp@lists.infradead.org
X-Gm-Message-State: AB4q+uEgk3lC4FUunnW1/4EIRx7n2/ZreibySA4XPXpDGa7n6FkmCtIW
	euwWvGf+krLmkoJAO7eF4lYccOs+4yTYAzqoDZUAyWyt6MMendaX7FGERW24HQYm6r8=
X-Gm-Gg: AZFdTZfEAsg3NtTB1YG7YyAQoFKpwr9FMf5qNCxJH6iWKYGWYVPbTqNDdgAuZvMqQhw
	7OO4a9JOK/7WLNh86VC7K2MDIPohSUhfcLUmrGxLbRFmzO9N1Sq0n1JeFILmTbahqYTzmy9ZDGL
	AiJNmm0IZP4jfk4/jE1rj6xR48FM5iY9bmLMi8SdXy0qp+Y2KKLc4X9kYCNiBKoyxcf0K1CE0Jm
	TkEK1gyWq7txiIxQjykwUpohaE203C4Rah8NyWd2aHT4Al54lQGHWQ1nysrbtNTK1HV+NOUosP8
	4x9RjKzNSQf77MjiDBHRU/K5nRZuRfCnVrfvMFqax3nCq0RTBVbA3oekjSwech0WcF/vw2FHvUT
	V110X0AoBe2bysy+0SMBVv7AJq9mnN9cRJwbq+sxJzrsvbCOhPHc7vXfwajm8tLBYPAs21OjkKm
	PiWMZu7rSn5Q00iB1oBWm2fjvFJQFGBXGnlqKCtoh1seELz14nq96+RsrA+EStD+8B4DNhAzw+b
	GvHPn3u/iO+Ij0DFnXa8PGZHgW0yGBZ7z2yBMniB6l+I3TcxUudmvEKQeclX/a0xBTIQU6/CfLa
	LczLYNFr/ZllfNeTCNFO8YlwFMvtQz/vB3WRLhva710e5i2ABvjLkA==
X-Received: by 2002:a05:6830:4c0c:b0:864:3d56:9f4c with SMTP id 46e09a7af769-8663e9cb188mr522790a34.1.1797562433322;
        Thu, 17 Dec 2026 18:53:53 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e0fadsm10772354a34.22.2026.12.17.18.53.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 18:53:52 -0800 (PST)
Message-ID: <d6c2a362-6a43-4936-99d0-cda284d89157@riscstar.com>
Date: Thu, 17 Dec 2026 20:53:51 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 5/5] net: stmmac: support the TC9564 SoC
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: Daniel Thompson <daniel@riscstar.com>, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com, hkallweit1@gmail.com, linux@armlinux.org.uk,
 richardcochran@gmail.com, p.zabel@pengutronix.de, peppe.cavallaro@st.com,
 joabreu@synopsys.com, mohd.anwar@oss.qualcomm.com,
 lorenzo.bianconi@oss.qualcomm.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261019030129.1470307-1-elder@riscstar.com>
 <20261019030129.1470307-6-elder@riscstar.com>
 <3d0b17c6-3b94-4e36-b7bc-700211c83273@bootlin.com>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <3d0b17c6-3b94-4e36-b7bc-700211c83273@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_185354_418325_C83B81B6 
X-CRM114-Status: GOOD (  31.41  )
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/19/26 2:52 AM, Maxime Chevallier wrote:
> Hi Alex,
> 
> On 10/19/26 05:01, Alex Elder wrote:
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
>>   MAINTAINERS                                   |   1 +
>>   drivers/net/ethernet/stmicro/stmmac/Kconfig   |  11 +
>>   drivers/net/ethernet/stmicro/stmmac/Makefile  |   1 +
>>   .../ethernet/stmicro/stmmac/dwmac-tc9564.c    | 590 ++++++++++++++++++
>>   4 files changed, 603 insertions(+)
>>   create mode 100644 drivers/net/ethernet/stmicro/stmmac/dwmac-tc9564.c

. . .

>> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-tc9564.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-tc9564.c
>> new file mode 100644
>> index 0000000000000..21098f91e3bbf
>> --- /dev/null
>> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-tc9564.c

. . .

>> +/**
>> + * tc9564_pma_init() - Initialize PMA
>> + * @td:	bsp_priv pointer
>> + *
>> + * Initialize (or re-initialize) the PMA, configure the clocks and wait for the
>> + * eMAC to be ready.
>> + */
>> +static void tc9564_pma_init(struct tc9564_data *td)
>> +{
>> +	struct reset_control *rstc = td->resets[RESET_ID_PMA].rstc;
>> +	struct regmap *regmap = td->config_regmap;
>> +	void __iomem *pmatop;
>> +	u32 val;
>> +	int ret;
>> +	u32 i;
>> +
>> +	/*
>> +	 * When we re-initialize the PMA then the reset will already have
>> +	 * been deasserted. We must make sure the PMA reset is asserted
>> +	 * before we change the clock settings.
>> +	 */
>> +	WARN_ON(reset_control_assert(rstc));
>> +
>> +	pmatop = td->res.addr + DWMAC_PMATOP_OFFSET;
>> +
>> +	/* Power on CML buffer (0 = normal mode, 1 = power down) */
>> +	writel(0, pmatop + PMA_CML_GL_PM_CFG0);
>> +
>> +	/* This value switches clock from C0_REFCK to CLK_REF_I */
>> +	val = u32_encode_bits(WRITE_MASK_VALUE, COMM_CFG_WRITE_MASK_MASK);
>> +	val |= COMM_CFG_ENABLE;
>> +	val |= u32_encode_bits(WRITE_DATA_VALUE, COMM_CFG_WRITE_DATA_MASK);
>> +
>> +	for (i = 0; i < PMA_REG_COUNT; i++) {
>> +		u32 offset =  i * PMA_HWT_REFCK_STRIDE;
>> +
>> +		/* Disable C0_REFCK and 100 ohm termination */
>> +		writel(0, pmatop + PMA_HWT_REFCK_R_EN + offset);
>> +		writel(0, pmatop + PMA_HWT_REFCK_TERM_EN + offset);
>> +
>> +		/* Switch clock from C0_REFCK to CLK_REF_I */
>> +		offset =  i * PMA_COMM_CFG_0_1_STRIDE;
>> +		writel(val, pmatop + PMA_COMM_CFG_0_1 + offset);
>> +	}
>> +
>> +	WARN_ON(reset_control_deassert(rstc));
>> +
>> +	ret = regmap_read_poll_timeout(regmap, td->emac_ctl_offset,
>> +				       val, val & EMAC_INIT_DONE, 50, 1000000);
>> +	WARN(ret, "timeout waiting for MAC init done\n");
> 
> This is too many WARN_ON / WARN, there's 3 just in this function. At least use
> WARN_ON_ONCE, or maybe better 	print a log with pr_warn / dev_warn ?

OK.  I'll evaluate each of these again and if any seem "very
bad" I'll use some form of WARN(), but will use dev_warn()
otherwise.  We could actually have this function return
an error too, but either way, I'll review and update this.

> 
>> +}
>> +
>> +static int tc9564_mac_speed_select(struct tc9564_data *td,
>> +				   phy_interface_t interface, int speed)
>> +{
>> +	int i;
>> +
>> +	for (i = 0; i < ARRAY_SIZE(mac_speed); i++) {
>> +		if (mac_speed[i].phy_interface != interface)
>> +			continue;
>> +
>> +		if (speed == mac_speed[i].speed || speed == SPEED_UNKNOWN)
>> +			return mac_speed[i].sp_sel;
>> +	}
>> +	dev_err(td->dev, "%s/%d unsupported\n", phy_modes(interface), speed);
> 
> Is that "mac_speed" lookup table actually needed ? maybe a simpler switch/case
> based on the speed alone would be enough, or do we really need to validate
> the phy_interface_t each time ?

There are only four entries in that table, and I agree that
a switch statement would do the trick pretty cleanly, so I'll
rework this.  When we add 10 Gbps support (soon) we can
reconsider whether the table works better, but I suspect not.

> 
>> +
>> +	return -EOPNOTSUPP;
>> +}
>> +
>> +static void tc9564_mac_configure(struct tc9564_data *td,
>> +				 phy_interface_t interface, int speed)
>> +{
>> +	struct regmap *regmap = td->config_regmap;
>> +	u32 offset = td->emac_ctl_offset;
>> +	int sp_sel;
>> +	u32 val;
>> +
>> +	sp_sel = tc9564_mac_speed_select(td, interface, speed);
>> +	if (sp_sel < 0)
>> +		return;
>> +
>> +	/* No error checking needed for MMIO regmap */
>> +	regmap_read(regmap, offset, &val);
>> +	val |= EMAC_LPIHWCLKEN;
>> +	val &= ~EMAC_INV_SGM_SIG_DET;
>> +	val = u32_replace_bits(val, PCS_CLK_PHY, EMAC_PHY_INF_SEL_MASK);
>> +	val = u32_replace_bits(val, sp_sel, EMAC_SP_SEL_MASK);
>> +	regmap_write(regmap, offset, val);
>> +}
>> +
>> +static void tc9564_mac_enable(struct tc9564_data *td)
>> +{
>> +	WARN_ON(clk_bulk_prepare_enable(td->clock_count, td->clocks));
>> +
>> +	WARN_ON(reset_control_deassert(td->resets[RESET_ID_MAC].rstc));
>> +
>> +	tc9564_mac_configure(td, td->plat->phy_interface, SPEED_UNKNOWN);
>> +	tc9564_pma_init(td);
>> +
>> +	WARN_ON(reset_control_deassert(td->resets[RESET_ID_XPCS].rstc));
> 
> Too many warns :)

I'll address this throughout the file.

>> +}
>> +
>> +static void tc9564_mac_disable(struct tc9564_data *td)
>> +{
>> +	WARN_ON(reset_control_bulk_assert(ARRAY_SIZE(td->resets), td->resets));
> 
> same

Thank you for the review.  I'll update these things for version 2,
which I'll begin preparing tomorrow.

					-Alex
> 
> Maxime


