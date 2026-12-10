Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9148606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 19:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dxHZTnfu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oYwvMx2C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2st7xJvgiGLxP8lao1E6WqNmp47hc+AgOA+eeR6YKK0=; b=dxHZTnfuYQykXOLzGxQSSr7jB2
	147xOa9KsgorxODqRwF+M4UyBxzaSeEJ6LU0IiEoJoRhkv/ffbgMEX79HsORgmMJMwewh2uNdkq/n
	tqB9uCW4h3KMxkEjoIfWVymceXAWnSfHChUHlWzQ/m1f5qeGbLAggcv7jVKEPv+gpfPwBSYjQFkZh
	EyavtIwUEEDaFuhOiDtSIVMCCEmnJd4QdAqJ6xopAvkxadAL4SMx72Dj5YL11mODuuOx3eEnGPnEA
	eSs7vHYeFNLsRAkx8Omk3VJsFOJQr+BuUmZDfvG8UaNptkfw1WHpfslbd5WZcZLsrfbf67Qan7CTc
	LFig4Ykw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjwk-0000000GPyf-3McA;
	Thu, 10 Dec 2026 19:36:54 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjwh-0000000GPy0-3wma
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 19:36:53 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so1191385e9.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931410; x=1797536210; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2st7xJvgiGLxP8lao1E6WqNmp47hc+AgOA+eeR6YKK0=;
        b=oYwvMx2CYYAsdK//5L6gcZiDiTOD+KouuGBm5O+4FeAFWynIo9m5rKdr+B/HQ2A/0i
         jZ6wOgTAsEb2efgOpXHOGqa2mIKQZgRIB66D/NenZHyUtNRztInkRgiWhoqRlkAOiN2Y
         ar/bxvy+Dwb4hBmfhpAE9H1jWcVucN1WgsWzwOHOFL6lZExbognT5LK389ob8vgpgGMY
         wHDYRJ613eiR+e1xV2CqmQLaThyvwHjxpGRHsXv2/HP+sVWolx2rP7v77iMF45sR9EQh
         URLb0qQF1u65YOBvI8NU/QgkOhxjhgQn6ZsekeQJ74Q+YcTrpFwN3w4nVe1cp+7HVzku
         LsVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931410; x=1797536210;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2st7xJvgiGLxP8lao1E6WqNmp47hc+AgOA+eeR6YKK0=;
        b=2adIqyGBOLPmjpRBsgvFl6BoTKMT/W8O+BSaosL/I5JkIhRq/S2UOP93ki61dvdW4T
         mVy/NsECi8GYbi6OxaBQR7DT/1AGyEfJPe6c17mVEvSbw97jFTxU6pDd+LzALZOJ61js
         Zrl5I8d48rbkZOoEenepRK5VwuD+e/6l7COC0yUCx+KEbt7do2x2FSJHgvwWkISBd66W
         T8i0rr1uh8x5PpEwrSp6FI5N3An0CUjkZeqGGdI6GN3h992/8Bb75QtURvmBFr4LlZB8
         X0C8PdUvgQdzDCMhzzudMxorms+vQ59B7UMWUftvCetyuWAe63hko+uZ1zp62S3RKE1K
         SiKQ==
X-Forwarded-Encrypted: i=1; AL+hErFLZ3oaXte4yctOPL5JiCibKUGWUzhx4Cf0SNcbNgJboiEJMIIwwaeeaDHxGc/6RW4Jk7OcKiOl4nJ4SmsNMwWr@lists.infradead.org
X-Gm-Message-State: APuU4Z+W09rlJzePp4uZw/GgBklhwpYcWy9F4VnDz3fXAiH9MwCdRvxi
	7+UNXYteAiAc496DOnHecklv1j8Aagq4fKeQkgOgwJ3ofWQ7xgklfEA7
X-Gm-Gg: AZFdTZd8GVLt0TOX+0Y+RicX6UjR13UIbM45KTnmkWkncnvQbCWYwNTK351WCmhmCc5
	r1lV/B1oEHnZa8sHjL0P2DnmgJk+/1EeLYKIO4mXRIMpwlX3Ah37Vwht11vbX6se9VsICz9N64P
	CkZzSwxC/Nt61AcTTTNILr7IU1j4dInk5jDq8h/SSWz3NY+QZKtRz/JKa5FkgQd15H4KQXWWE8j
	2I892xj5CiQ7uGBHQSXcrJolv0Ihg2yX8P9pzTCTOym1Bn0hbhHRXFh71ROumljsPoNCqNNNdoR
	6Z+GMTUDtHlfliF6YShQYtIefum0x9piKvuk2Asm75zqEVYFcua5l/OK2QUFSHVw40tHSslTW+o
	hpVJCwqIpMMWjOVziBifT/Sl8m144KJUhKRoCtZy1B9X2BESjkPbz0HCbt4814RkmFZR/5VjAqK
	sxT1xkG1pIENiIotJ3Ih50k3p/c0ZBsmBFYqBaLZ4VbNHfnyAs5xiQW+tA30eCJj4AMdSoiw7L8
	YMKxYk0B8m2IkU0TSiDyu8Jq6dxdZ7WQh6lezL3KqbWlnLcs5lcCSKyFCPy3gTpjAe5TpNgzroZ
	MCNYN9Nw8XnMiDmAOnvY4CZLCU6Q8LB+0exlrH5pGV3kpYi+GYhzn00pP9KGS/OOGEHuXBuOFYl
	MDd3fP1SMKjH0x0ybRY8+E7/RwWMgkE1zWGr90iJmPWqi7U04qLo69QjDSGaZXjTGsZ6AJyrrMj
	kcVlKmZjQqhb4KfIVXJ7fRJ9++UHaRi9rXeFcpn256TxPnZ/fi/ip6fWU2k3PpqnhKTRNX2MY3e
	1s6xfW0qGz5nqONmpup7GOFIX3AKaSV+shpbOFleV1omVpmmuUDbaqONNNn25awEg==
X-Received: by 2002:a05:600c:8715:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bc27a152f5mr7136875e9.16.1796931409916;
        Thu, 10 Dec 2026 11:36:49 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27f2b355sm5177855e9.9.2026.12.10.11.36.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:36:49 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Krzysztof =?UTF-8?B?V2lsY3p5xYRza2k=?= <kwilczynski@kernel.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
 Vinod Koul <vkoul@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Lee Jones <lee@kernel.org>,
 Alastair D'Silva <alastair@d-silva.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Enzo Adriano <enzo.adriano.code@gmail.com>, devicetree@vger.kernel.org,
 linux-pci@vger.kernel.org, linux-phy@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org,
 Alastair D'Silva <alastair@d-silva.org>
Subject: Re: [PATCH v2 4/9] PCI: sunxi: Add Allwinner A733 DesignWare PCIe host
 controller driver
Date: Thu, 10 Dec 2026 20:36:48 +0100
Message-ID: <nXbeYcJ3QgSiJr27JuaJKg@gmail.com>
In-Reply-To: <20261130052450.177136-5-alastair@d-silva.org>
References: <20261130052450.177136-1-alastair@d-silva.org>
 <20261130052450.177136-5-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_113652_009764_DB650142 
X-CRM114-Status: GOOD (  22.21  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alastair,

On Mon, Nov 30, 2026 at 04:24:45PM +1100, Alastair D'Silva wrote:
> Add a DesignWare PCIe Root Complex glue driver for Allwinner A733
> (sun60i) SoCs using dw_pcie_host_init().

a few comments on top of what Bjorn and Rob already said. With the
SerDes node from my reply to 2/9, the syscon goes away from this driver
too.

> +config PCIE_SUNXI
> +	tristate "Allwinner A733 (sun60i) PCIe host controller"

The driver provides an INTx irqchip, which can't be safely removed.
Other DWC drivers with one (pcie-dw-rockchip, pcie-uniphier) are bool
and use builtin_platform_driver() without .remove.

> +#define SERDES_PCIE_ITS_TAGT_DEFAULT	0x00000345

This is the reset value, and MSIs work without writing it, so it can
go.

> +#define PCIE_APP_CLK_CTRL		0x0800

The BSP never writes this register. Where do these bits come from?

> +#define PCIE_DEVICE_TYPE_RC		BIT(6)

I'd write the whole register in the init callback, with the device
type set to Root Port and LTSSM disabled, so the link can't start
training before the host is set up.

> +enum sunxi_pcie_clk_id {
> +	CLK_ID_AUX,
> +	CLK_ID_SLV,
> +	CLK_ID_MSTR,

These are the ITS clock and reset. They are needed: without the clock,
every read an endpoint does times out. The DWC binding doesn't allow
"its" as a name, so I used "pcie_inbound_axi" for the clock (like
i.MX6SX) and "mstr" for the reset.

> +static void sunxi_pcie_app_irq_handler(struct irq_desc *desc)

The INTx bits in SII_INT_STAS0 latch the Assert_INTx and Deassert_INTx
messages, they don't show whether the INTx is still asserted. If it
stays asserted, no new message comes and the interrupt is lost. The
driver has to track the level from both messages and retrigger the
interrupt on unmask while the INTx is still asserted.

The Root Port's own events (AER, PME, link bandwidth) come on the same
interrupt. The Root Port has no MSI capability with the DWC MSI
controller, so the port services use INTA, and these events need to be
handled as INTA too.

> +	irq_set_chained_handler_and_data(irq, sunxi_pcie_app_irq_handler,
> +					 sunxi);

Please install the handler in .init and remove it in .deinit.

The BSP DT also lists the eDMA interrupts (SPI 136-143). Without them
dw_pcie_host_init() prints "Invalid eDMA IRQs found", so please add them
to the binding as "dma0" to "dma7".

> +	/* Enable AXI completion timeout response and clear coherency regs */

The BSP doesn't do this. If it's needed, please explain why in the
commit message.

The Root Port also has a VPD capability with nothing behind it, so
"lspci -vv" makes the kernel print "VPD access failed". Calling
dw_pcie_remove_capability(pci, PCI_CAP_ID_VPD) in .init fixes that.

> +static bool sunxi_pcie_link_up(struct dw_pcie *pci)

The manual marks these bits as write 1 to clear, so they probably stay
set after the link goes down. The default dw_pcie_link_up() is fine,
please drop this.

> +static int sunxi_pcie_start_link(struct dw_pcie *pci)
[...]
> +		gpiod_set_value_cansleep(sunxi->rst_gpio, 0);
> +		msleep(PCIE_RESET_CONFIG_WAIT_MS);

PERST# doesn't belong in .start_link(), and dw_pcie_wait_for_link()
already waits PCIE_RESET_CONFIG_WAIT_MS.

As Rob said, PERST#, the PHY and the slot supply belong in the Root
Port node. I'd move the whole power up sequence (supply, clocks,
resets, PHY, PERST#) into .init and the power down into .deinit. Then
the core handles the error paths, and suspend/resume only needs
dw_pcie_suspend_noirq() and dw_pcie_resume_noirq(). Note that the PHY
needs the power-up reset deasserted and the aux clock on before
phy_power_on().

> +	dma-ranges = <0x03000000 0x0 0x40000000 0x0 0x40000000 0x3 0xc0000000>;

(from 5/9) The BSP has no dma-ranges here. Where does this come from?
My version runs fine without it.

Best regards,
Jernej




