Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF26E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 14:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vPS61tVo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hh4fEHE2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4bG7Sx+f5phOlbT4NyuJCM18xu1QKooicEDsodL8hro=; b=vPS61tVo3wSlA0pHjzgX9TQ/z2
	TB/uQWrqUcXhTu2uipItOWX7ERelfY1ZnDs3v7Uvr282zNGh1aT2sDBqVHlP7sIRETgzI51Q1BNpi
	BwuvCmjbcO/OGELeb45kjHdsR88bhCbvOZ9kioUZi0sxZzjVERAh6NgPTgD7ensa28TWars6Z8kQL
	5pmqF0VWRMSBDCaQtfGnAa/JLA9OPOfQ2At+dUaFUheX1MWmdElEo/pMCVaQUy6AJKVQ+eafvpq8H
	kEqB1IKGvHjgS/n0eYBuWOjmCtuNH8dsxq4AZDkmDzw+Hdkzzv+bC/D7GGR3Esl9iNM1bIrUEV7Ms
	r24OnAvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNIU-0000000DdK3-2O6B;
	Wed, 23 Dec 2026 14:26:31 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNHk-0000000DdFq-40i3;
	Wed, 23 Dec 2026 14:25:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 58CE740828;
	Wed, 23 Dec 2026 14:25:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 976EC1F000D9;
	Wed, 23 Dec 2026 14:25:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798035944;
	bh=4bG7Sx+f5phOlbT4NyuJCM18xu1QKooicEDsodL8hro=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Hh4fEHE2TZwDguswF+yRP/7/yJP8+MfXvUvIdZALYepPt32caQn02jvMut15UQ/qD
	 jcXzzFWVYaUE+yGbGY377dK+6yO4wwerN0g+m65lIPIox5adQNOe5DANZIs8OXkXay
	 aVnBc8xF9SQKOvlPwFbEfusvBUvW3Bzp/daqQBNbu3RTwRIzsJlXvRKbBinIcOXrBr
	 P5V8b48IrklBvV2fH7GSQSn7ns5U+FxlIzR9IJYZ/bSanmhnfnhiBwiXh0qEp+9c6j
	 HpRy5itJwl6gXvJxQ13T5OIqotFM8e88eXEsC4VhPxwtZw7NphwyF78hGPo1+fnNAl
	 uEKWiiAkqgs4Q==
Date: Wed, 23 Dec 2026 19:55:34 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Joey Lu <a0987203069@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>, Catalin Marinas <catalin.marinas@arm.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
	Hui-Ping Chen <hpchen0nvt@gmail.com>, Joey Lu <yclu4@nuvoton.com>, linux-phy@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v10 4/4] phy: nuvoton: phy-ma35d1-usb2: extend to
 dual-port with OTG support
Message-ID: <ayvZ13ZoRXRjclVd@debian>
References: <20261202014001.424366-1-a0987203069@gmail.com>
 <20261202014001.424366-5-a0987203069@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261202014001.424366-5-a0987203069@gmail.com>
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

On Wed, Dec 02, 2026 at 09:40:01AM +0800, Joey Lu wrote:
> PHY0 and PHY1 use the same power-on/reset sequence in USBPMISCR, with
> PHY1 control bits shifted 16 positions relative to PHY0.  A separate
> driver for PHY1 would duplicate this logic, so the existing driver is
> extended to manage both ports.
> 
> The original driver polled only DEVCKSTB after releasing PHY0 from
> reset.  When USB0 operates in host mode (USB ID pin floating or tied
> high) only HSTCKSTB and CK12MSTB assert; DEVCKSTB never sets.  Polling
> exclusively for DEVCKSTB in host mode causes a 1 ms timeout on every
> phy_init() call from the EHCI driver.  The init callback is changed to
> accept either host-mode or device-mode clock stability, whichever
> asserts first.
> 
> The init callback handles PHY reset and clock-stable polling.  The
> power_on and power_off callbacks only gate the HUSBH0_GATE clock shared
> by both ports, so it stays off when neither port is in use.  If a PHY
> already in operation mode does not report stable clocks, it is reset
> before failing.
> 
> A read-only USB role switch is registered for PHY0 to expose the USB0
> role to userspace via the standard role-switch sysfs interface.  The
> .set callback returns -EOPNOTSUPP because the hardware mux is fully
> automatic with no software override path.  When CONFIG_USB_ROLE_SWITCH
> is not enabled, the registration returns -ENODEV and the driver skips
> the role switch gracefully without failing probe.
> 
> Two new optional device-tree properties are implemented:
>   - nuvoton,rcalcode: writes per-port 4-bit resistor calibration trim
>     codes to the RCALCODE field in USBPMISCR.
>   - nuvoton,oc-active-high: sets the UHOVRCURH bit in MISCFCR0 to treat
>     the over-current detect input as active-high.  When absent, the bit
>     is cleared (active-low) regardless of the bootloader setting.
> 
> Signed-off-by: Joey Lu <a0987203069@gmail.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்

