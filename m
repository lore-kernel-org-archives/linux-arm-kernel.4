Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1993606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 06:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oku4pbRs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=deMgeZme
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hynRMyAvSB/WbCNcTm5HV3MyILBle6f+o8mKSDifsYE=; b=oku4pbRsN6/tZZeI6g61KXJNsC
	Kwa6lDxL9IiV2+bVc3pPrbUwN3A+5XBcElcspG/t/tpAFHRMFy4jaYVDO2m9uVHO19OX0ost59FGr
	b3AY9GxrYB/MkqBTDcMpwsw4VxjWJ+iH3oFCafS758Mgo+N89s2eNRCbZPwVgq1R0U4HBjHyLtDhb
	nckXoWX1m1HEVSREcH3b/6hIhWnAf6GlZhrn8f0/KDnNnxH2xOue3GBHsGQJya3xyUpwyFWKUM/5y
	ySWLxn1NKxukQv09pux0OLn+i79X3T1wRp2CfcsAA/lIC4ZkGFUyvvXsQEJrKsV7UIfDoXDTs2+tL
	L5Vkub/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRUk-00000001L1X-2vmL;
	Fri, 18 Dec 2026 06:31:10 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRUi-00000001L12-2HEB;
	Fri, 18 Dec 2026 06:31:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A314E60051;
	Fri, 18 Dec 2026 06:31:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94C161F000D9;
	Fri, 18 Dec 2026 06:31:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797575467;
	bh=hynRMyAvSB/WbCNcTm5HV3MyILBle6f+o8mKSDifsYE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=deMgeZmeDdZ3d2qxeC/yipKvcSiMY3AFxag2Iiz+FteepRnPS3AjaHifczCiFZPvF
	 AbbwUPQjXl/XlrGQrSu1x6iCKoNGnWRd9kWrV/aoOTPUwJ2j955Wz2v2O7sfK1UErG
	 KrsH4pTAUH9+/V/JmnV8b2TpLGoiNPo+mA0EayHyl2pyJmCxyOxrz6DTVGO9H2Y2tI
	 RbvIwrL4MazV4lvWSeqKRKO4FmTB5nfuTKKHjCL5HMSIfORjK2mpSYsyM54GrAxv2B
	 fpIxJ5hautL5rzeiFhE/VjiMOxfncLIytND1xFeMHPE3hatspWXts1QN2AjKMg45d2
	 zVqo/VicbtgKQ==
Date: Fri, 18 Dec 2026 07:31:04 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Cc: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Stanimir Varbanov <svarbanov@suse.de>, 
	Andrea della Porta <andrea.porta@suse.com>, Stefan Wahren <wahrenst@gmx.net>, 
	Phil Elwell <phil@raspberrypi.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com
Subject: Re: [PATCH v3 1/4] dt-bindings: hwmon: Add Raspberry Pi RP1 ADC
Message-ID: <20261218-truthful-infallible-bustard-0afbb7@quoll>
References: <20261214165301.24998-1-cheng-yang.chou@linux.dev>
 <20261214165301.24998-2-cheng-yang.chou@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214165301.24998-2-cheng-yang.chou@linux.dev>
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 12:52:52AM +0800, Cheng-Yang Chou wrote:
> From: Stanimir Varbanov <svarbanov@suse.de>
> 
> Add a binding for the ADC in the Raspberry Pi RP1 I/O controller, a
> 12-bit SAR ADC with four external inputs and an internal temperature
> sensor. The binding also describes the ADC interrupt and DMA request,
> which a polling driver does not need.
> 
> What the external inputs connect to depends on the board, so the
> binding includes #io-channel-cells, which lets a board describe devices
> that consume them. The hwmon driver added next does not provide these
> channels to other drivers, but an IIO driver could, without a change to
> the binding.
> 
> Signed-off-by: Stanimir Varbanov <svarbanov@suse.de>
> Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
> ---
>  .../bindings/hwmon/raspberrypi,rp1-adc.yaml   | 66 +++++++++++++++++++
>  MAINTAINERS                                   |  7 ++
>  2 files changed, 73 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


