Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0348606A331
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 09:17:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iwAsMuxQ;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nk/u3OBI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4oKyI7PXXuGSTTskTz4FFDqtaBu94s+qMDKNiV/mi30=; b=iwAsMuxQePGjhd
	Yxb/rm615V4ApLqEQ/l6hH4GpD9gDuZPt9E88nzHNXBbHNMJ7wfG9WKaDq5P309Dcp4HUBq1TC5rm
	m/DPxV/HGfhVNzkFyiATJpVs2MUkWCn5Ldy/AGXWtNq+TrRKklGOLAEhGOQ8scHQ2N+oQ2lqwwpEO
	Smr/MHpI2RVSUIaA+sny+KvTTTzfgVWwnXobLfZEzVoUalvpubpkjkJze9c12Tq4oy7Jx/S+s//xV
	BV0ptj+lizP+QT5VGo2rj9d7N1kUbUEQhw/LIo+Ivu8bcH5KLPnSBQYyaFdAQB8kql0S+muzzQ9Bm
	AZeegmg40EIdmUeL/dbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7cB-0000000GBUM-13Q7;
	Thu, 17 Dec 2026 09:17:32 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7c1-0000000GBQf-24iY
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 09:17:22 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4a9be758734so259109f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 01:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499040; x=1798103840; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4oKyI7PXXuGSTTskTz4FFDqtaBu94s+qMDKNiV/mi30=;
        b=nk/u3OBIvRdU+IIDZuU59Q/JUPWmUopfw5MDRBwQooCLlLLHFy5/8yNEKe85JnB6Ou
         mU2d4Rnt/ksPhIk1VvenJJ4AM5iuCbIH7Ed2rejwvZ9I785xQTSAF+C00U5CH+hlSMsI
         dhFQOm7df3tn8auhHfQeLjepmtLQde6U1vez/18Ow/yLxtNGasHc28bzPiIp3IDgleMb
         kN4XZoYq9A3KWzTcpiBni7FlG41nC9hx8340bu0nx4h2l3VbmvvGgKL6DJk1lAmr4T/T
         7tISWH11u/3clz9d4k4exCGmU6mhB6RNIqFV4vQec4jMFQxYj5clvtjvyrGOjfJ8sz8q
         y/JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499040; x=1798103840;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4oKyI7PXXuGSTTskTz4FFDqtaBu94s+qMDKNiV/mi30=;
        b=pvkqw0Dn4QjDVGFTVewMbqV+h1RGUBbEfFjUEszIjTSM3ghok3XBveYLRVziAx2+1c
         kkHiCfpMWkeyxKtPc6HmTH17aoRNAchNW1It6nTZV30W/+HGZ1aog6xBfwjhQvos4b7t
         OjL/vtGQotoTxDmRVvbJ7rtwEwHwKKdMnvck8NwZeHovtwFVZty258L86cF2cJFtb7gC
         yEDBeNwJDo6N5jXRGepbB9BzH2tV1ySntvggpPmBnx1aRSc0eIdq8O6DC+Fiv/c906YD
         QFztjt54dUGmsIXs8wK64RyFvlUADJcAMPg0GLXPS2Pc6Ixz/hFxiTtn20Q09/YpTDEC
         GciA==
X-Forwarded-Encrypted: i=1; AL+hErH27uxvyyPfiimYNReRXZCDW+iiB03Ax3pi6i+qidL4QXAPsfXmXOAViqLEm/ft/OycHCyDVHzIA//qA+3wxQII@lists.infradead.org
X-Gm-Message-State: AB4q+uETUsvuXLcpVTtsHsoXEhuHMs2+zn8bLps9Uyo+XVAXwaeQsJCz
	k7+UOqT5qB3oKYCSXa1WzQapUn54QzQQxqy17qqCvmzgxO+PavSsLaEZ6tZV/JKRqUc=
X-Gm-Gg: AZFdTZffCoSunjYjn6b034kwBXB6/MFRU1GdaHe6mQt7J4gw8m8GKCBHXvHtB4adrzo
	GQPVtqanDOYyiaIowGox1Q2oXH8GhhkMGlkMXd00LX+rlJl7Zy7EuZf0yk/izawuivPTi38bkGn
	ZonXP9F1XutwVRpeOvZ8Pwz3nB4tMznHX/lEtDRebMA4mg92K8d7+dd4+I9DqpyfCa2iTfTG+4K
	jMGKKMoIy1ILZJ2pIzkw77voAFURkPO2iQIySZ0GiGIevafxW+8eYIpPNNuIvfThMsi3I9Cb064
	72tDupoSYNDfe0lGfL1wnYWZmdzvRVitkIA5UwgT7Kw75Y9ZV6mhcv8ngm5XzpXewqJg7n8LFaG
	6eP7I86Van2Cm4w083PntuplabvyPpZcwAmwVboauTFGS8aWF9GspNeKNrriLBG7VtXDlq7vuGE
	TVAbB0IGJdrIzPHJaGRmPsxLsLf3wBPR+ioX96DXfziEZUQ/f8qtsxZw0cTvuFlr8JMRZFcYmns
	lL6f2M+gltUf38+l0lAZy2yiA80OsfcaMgaOsw/s6NPVlQH7c82O3CUuveg6F2LSMk/U5jkEvDL
	+8x8GBl0ZS0YCUUKzOINC8NqltXrC2ruobv/DAXZN41L8yVBD+FikGp/CCF4JiE=
X-Received: by 2002:a05:6000:1869:b0:4e6:ec77:668c with SMTP id ffacd0b85a97d-4ec1e8fb166mr2259236f8f.48.1797499039797;
        Thu, 17 Dec 2026 01:17:19 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:43a9:ca72:f45c:1602])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm11072681f8f.48.2026.12.17.01.17.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:17:18 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Thu, 17 Dec 2026 10:16:22 +0100
Subject: [PATCH v2 1/3] clocksource/drivers/arm_arch_timer_mmio: Register
 driver earlier
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-arm-arch-timer-mmio-early-v2-1-2e3365a99012@linaro.org>
References: <20261217-arm-arch-timer-mmio-early-v2-0-2e3365a99012@linaro.org>
In-Reply-To: <20261217-arm-arch-timer-mmio-early-v2-0-2e3365a99012@linaro.org>
To: Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, Jack Matthews <jack@jackmatthe.ws>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_011721_555827_8655A28B 
X-CRM114-Status: GOOD (  14.70  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Qualcomm MDM9607 the CP15 counter can measure elapsed time, but due to a
hardware limitation the memory-mapped architected timer must be used for
timer interrupts to advance the jiffies counter and wake timed waits.

With the current setup, registering the MMIO driver at device_initcall()
can cause earlier initcalls and built-in drivers to run before a timer is
available. For example, on MDM9607 this causes the USB driver to hang in
ci_hdrc_msm_probe() -> usleep_range() between asserting and releasing
reset. The same setup boots with registration at core_initcall().

Register the platform driver at core_initcall() so the MMIO timer can probe
early before most other drivers.

This also helps for MDM9625, which has only the MMIO timer available (and
no CP15 counter), although booting with lpj= on the kernel command line is
required in this case.

Link: https://lore.kernel.org/r/akKN8EKAOT7GTzdV@linaro.org/
Link: https://lore.kernel.org/r/46A20F89-E208-4091-8B6E-B5C38BF82B42@jackmatthe.ws/
Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 drivers/clocksource/arm_arch_timer_mmio.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/arm_arch_timer_mmio.c b/drivers/clocksource/arm_arch_timer_mmio.c
index 975c31ff5cfd..cf5f1c861a45 100644
--- a/drivers/clocksource/arm_arch_timer_mmio.c
+++ b/drivers/clocksource/arm_arch_timer_mmio.c
@@ -428,7 +428,12 @@ static struct platform_driver arch_timer_mmio_drv = {
 	},
 	.probe	= arch_timer_mmio_probe,
 };
-builtin_platform_driver(arch_timer_mmio_drv);
+
+static int __init arch_timer_mmio_init(void)
+{
+	return platform_driver_register(&arch_timer_mmio_drv);
+}
+core_initcall(arch_timer_mmio_init);
 
 static struct platform_driver arch_timer_mmio_acpi_drv = {
 	.driver	= {

-- 
2.54.0


