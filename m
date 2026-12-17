Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24652606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 21:37:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hSys5Eb5;
	dkim=pass (2048-bit key) header.d=rondom.de header.i=@rondom.de header.a=rsa-sha256 header.s=dkim header.b=cbCB2hlR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3TWhUFvmCAivhqDBERKCtFj+UdPs3r+x6z2QPswSBbQ=; b=hSys5Eb5xTAVBe
	2Xh29qmDBReCBlJByMCY/hwwG6rFf1miomOgblcPUB6aN0GWB4bdhkFCG29hO/aaThm7ev+blcaY6
	2am5rOGwcdk6pWMKp00ew2ewtlneoWkdoMBhP6oiDm/dht3zutJZRs4Y2+us+QPayu7TZ/hvQPn57
	oePu3zXke4jMN0ocK+EJFuWB+2x82IcNKf8ZFi2MaNLO5TSQDC4l5y+wrcHv22oj+jcqSzhI0E4Tl
	df0SrQouG3KhZoLXfKdsWNwL1j0X+shFCkMep6V2bqGk/DFNUDwiLLJv0R92yVrgrknsCEV+12lI2
	gCg1PoofcAupnEcvPkDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJA5-00000000RSL-42UI;
	Thu, 17 Dec 2026 21:37:17 +0000
Received: from non.nonmodosedetiam.net ([49.12.200.44])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJA3-00000000RRz-2fTE
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 21:37:17 +0000
Message-ID: <02ae1a4c-5414-40d1-a134-50c2a30782e6@rondom.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rondom.de; s=dkim;
	t=1797543429;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3TWhUFvmCAivhqDBERKCtFj+UdPs3r+x6z2QPswSBbQ=;
	b=cbCB2hlRcM+xPr2w+PVcNk+yzvUiqX0WfHE0PCvexS1uvbTFitzMP6xe0v3Gdc2GvhJ3mT
	/bCDjeaqjU2/pbhYEAvmHku+bvdi4yk8zeyAjqU7Raznw6Q9HOz91+Hsq0pBordairisoW
	EdH/u9lovxOU7a+iGNlGkXIdRP31b2tl5HY5QcTetN/2JEs8ZXLZhd4sGiCwL3+Ykp+b9J
	HNMc+eSDdB/pSq11Q5Lp+leJk/UnUZkui6K5FtOL19xzQU8N/kMOnsubGlVhLwkY62ioW1
	f3CJaNJvQjgKTcakUblAnK6eD77Ju1O0W2ceA8aobDk07PsnLLiG/xPXKDuZ9w==
Authentication-Results: non.nonmodosedetiam.net;
	auth=pass smtp.mailfrom=rondom@rondom.de
Date: Thu, 17 Dec 2026 22:37:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v4 3/3] ARM: dts: broadcom: Add ASUS RT-AX56U
To: Wadim Mueller <wafgo01@gmail.com>, linux-arm-kernel@lists.infradead.org,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 William Zhang <william.zhang@broadcom.com>,
 Anand Gore <anand.gore@broadcom.com>, Kursad Oney
 <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>, Jie Feng <hjf3108@gmail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
 Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>,
 Russell King <linux@armlinux.org.uk>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261212125311.1494299-1-wafgo01@gmail.com>
 <20261212125311.1494299-4-wafgo01@gmail.com>
Content-Language: en-US
From: Andreas Gnau <rondom@rondom.de>
In-Reply-To: <20261212125311.1494299-4-wafgo01@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spamd-Bar: -
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_133715_881433_C63D4575 
X-CRM114-Status: GOOD (  14.31  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/2026 13:53, Wadim Mueller wrote:
> BCM6755, 512 MiB RAM, 256 MiB NAND, CFE bootloader.
> 
> Working: serial, 4 CPUs, watchdog, reboot and NAND (read-only, stock
> layout). The base MAC address in the CFE NVRAM is described as an NVMEM
> cell for the Ethernet controller, which will be added together with its
> binding.
> 
> CFE loads and starts the PMC firmware at 0x4000000, so this memory is
> reserved.
> 
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
> <snip>
> diff --git a/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
> new file mode 100644
> index 000000000000..329b79bbcb1c
> --- /dev/null
> +++ b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
> @@ -0,0 +1,150 @@
> +// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
> +/*
> + * ASUS RT-AX56U (BCM6755, BCM47622 family)
> + *
> + * Author: Wadim Mueller <wafgo01@gmail.com>
> + *
> + * Stock CFE has no PSCI, so the SoC uses brcm,bca-smp for the secondary CPUs.
> + */
> +
> +/dts-v1/;
> +
> +#include "bcm47622.dtsi"
> +
> +/ {
> +	model = "ASUS RT-AX56U";
> +	compatible = "asus,rt-ax56u", "brcm,bcm6755", "brcm,bcmbca";
> +
Not sure what others think, but given that you followed Williams 
suggestion, wouldn't the following compatible represent things more 
accurately:

     "asus,rt-ax56u", "brcm,bcm6755", "brcm,bcm47622", "brcm,bcmbca"
?

 > <snip>

