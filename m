Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2CA7606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 22:13:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iKMf/f0O;
	dkim=pass (2048-bit key, unprotected) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=fSzUJC3/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=os5kNroNBMiiWtqfN0Zqey06ETSNFAVQno1r2F12dYk=; b=iKMf/f0OzKwobe
	+TQmY+EkyXoVkHiIERXkF2DglxjDgif8sUGkokneeWz4hE7kj/kykJ9++x07vxP7gP2s43aBgsBHD
	aWcfb0M4LZYX3aqUnVoF45LrsEXrJ5w3rGWBvfbC+in953BNgMA2u3G7tetNxkv243bWlAU0L3SEw
	H3nBgVPeZcmxkPm55mcil3Kap5Ih+KA6LexyV4xl8pLa1Do4c2zkjEa6QxuCs3a35xHrHzzY42LHK
	Y5/YcWuvRl5RSytAebuL/ojdrghBT3Ces0XeA5tzq5MD9DjWxY8moRN/XUuQOfJs47NrovztkAMUC
	VqThVTupIMcbxxwRFFWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEIC-000000091oj-2z9l;
	Mon, 14 Dec 2026 22:13:12 +0000
Received: from mx3.molgen.mpg.de ([141.14.17.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEI9-000000091no-0hYu
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 22:13:11 +0000
Received: from [192.168.0.21] (ip-095-090-243-030.vkd79.pools.vodafone-ip.de [95.90.243.30])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 5ECCB4C5E4F565;
	Mon, 14 Dec 2026 23:12:56 +0100 (CET)
Message-ID: <9d7ecfe9-c436-4b6f-ba50-b8d80a7b628a@molgen.mpg.de>
Date: Mon, 14 Dec 2026 23:12:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/2] Add USB support for Exynos7885 and enable USB and
 FG on gta3xllte
To: Umer Uddin <umer.uddin@mentallysanemainliners.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Peter Griffin
 <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org,
 Henri Ommer <henri@ommer.net>, David Virag <virag.david003@gmail.com>
References: <20261125-gta3xllte-usb-battery-v3-0-2ef962bf5423@mentallysanemainliners.org>
Content-Language: en-US
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <20261125-gta3xllte-usb-battery-v3-0-2ef962bf5423@mentallysanemainliners.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1797286377; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=os5kNroNBMiiWtqfN0Zqey06ETSNFAVQno1r2F12dYk=; 
	b=fSzUJC3/W4r9pwRFEmU99Zi78iPLK0pcMx8FRRhhmD/r7PT+7aCuDh8eh7UIwPCQcSjbe3fnYw3j
	LnEpyiq4qqP1xP2avUaJkFCgxTFFyWN2YKr/vWe4ctEbxm6UEGZwxlJIHW74FKIl0e92dZ4UD/WxK8
	nOK10KRubagbMIiuKZRDVCmyH/vQH4nbMLiPbzO4gpDvuSKfdE1ScU9L57MOvYzY5RX5wTHBX/QcCb
	YyXXXwmoeM/dwTaduiSPSFiQuUjCMkF0uem2NpESaSC8ifwaDTMPDGLq7CCcto72K2PBkYeg52v/VA
	45JfGcW2u3KH8hnGfffH/PV034s4kh2w==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_141309_662570_1F50C6EF 
X-CRM114-Status: GOOD (  18.28  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dear Umer,


Thank you for the series.

Am 25.11.26 um 17:12 schrieb Umer Uddin via B4 Relay:
> Hi guys, this patch series enables USB and FG on gta3xllte. All is tested.

I do not have the SM-T515, but its Wi-Fi sibling, the SM-T510 
(gta3xlwifi), which has the same SoC, S2MU005 and battery. I booted 
exynos7885-gta3xllte.dtb with both patches on it (next-20261202 with 
David’s USB v3 [1] and the .n_phy_cfg fix from my reply there, through 
uniLoader; the only additions to the device tree are the bootargs, with 
clk_ignore_unused and pd_ignore_unused, two reserved-memory regions for 
the bootloader’s log buffers, and a test log console):

- USB: the gadget enumerates high-speed on a host as an ACM + NCM 
composite, and an SSH session and a TCP transfer of 256 MiB (275 Mbit/s) 
work over it.
- Fuel gauge: s2mu005-fuel-gauge probes on 13830000.i2c and reports 
Charging, 4259 mV, 560 mA and 93 %. LineageOS on the same tablet, two 
minutes later, logs a raw state of charge of 93.0 % (shown as 96 %, 
scaled with capacity_max 960).

For both patches:

Tested-by: Paul Menzel <pmenzel@molgen.mpg.de> # SM-T510 (gta3xlwifi)

Our gta3xlwifi DTS carries the same nodes, so a common 
exynos7885-gta3xl.dtsi seems natural; I’ll write about that separately.


Kind regards,

Paul


> DT changes were tested with make dtbs_check W=1, and the dt styling check
> scripts with --mode strict flags, both of which returned no warnings.
> 
> Please note this patch now depends on David Virag's changes for USB[1].
> 
> Best regards,
> Umer
> 
> [1] https://lore.kernel.org/linux-samsung-soc/20261125145458.2594179-1-virag.david003@gmail.com/T/#t
> 
> Signed-off-by: Umer Uddin <umer.uddin@mentallysanemainliners.org>
> ---
> Changes in v2:
> - Drop patches that are being picked up updated and corrected by David
> - Link to v1: https://patch.msgid.link/20261119-gta3xllte-usb-battery-v1-0-0cf5f763522e@mentallysanemainliners.org
> 
> Changes in v3:
> - Change dependency link
> - Move define maximum-speed on board
> - Link to v2: https://lore.kernel.org/linux-samsung-soc/20261124-gta3xllte-usb-battery-v2-0-80bdcb1753bb@mentallysanemainliners.org/T/#t
> 
> To: Rob Herring <robh@kernel.org>
> To: Krzysztof Kozlowski <krzk+dt@kernel.org>
> To: Conor Dooley <conor+dt@kernel.org>
> To: Peter Griffin <peter.griffin@linaro.org>
> To: Alim Akhtar <alim.akhtar@samsung.com>
> Cc: devicetree@vger.kernel.org
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-samsung-soc@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: Henri Ommer <henri@ommer.net>
> Cc: David Virag <virag.david003@gmail.com>
> 
> ---
> Umer Uddin (2):
>        arm64: dts: exynos: exynos7885-gta3xllte: Enable USB support
>        arm64: dts: exynos: exynos7885-gta3xllte: Enable FuelGauge support
> 
>   .../arm64/boot/dts/exynos/exynos7885-gta3xllte.dts | 56 ++++++++++++++++++++++
>   1 file changed, 56 insertions(+)
> ---
> base-commit: 7ed7d0761cca220e521c66f87b48def6c5a8edf7
> change-id: 20261125-gta3xllte-usb-battery-a87417f69267
> 
> Best regards,
> --
> Umer Uddin <umer.uddin@mentallysanemainliners.org>
> 


