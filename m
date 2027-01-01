Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0604D606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 00:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GgNs6LKX;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=enCI8NZx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0kaEYghkmeXdb5yBB/0Qzk1KMxdyucrPRvECfQ+xErY=; b=GgNs6LKXs9DwApZXlOQC40MOmA
	Li8lO3H4xCZFE2/DahcmxCWKelPBUNFSQyq3SFRnNwunkG1GKfJuh4NEhHvN8RvE1x75xjdqJI63f
	4/8S8HiZUVGKsiYUJiW1yWaHx66wq/JhxTBWCBCTpIIGIqNwdyEAHKwzrAFhLzgFcLqMd2Lrpj0gD
	AA1iOdq1C+S1FfT3ziz3Mxe/He/Xsa97ET6Sj+eJGrjw6epB5A5dlcsaWXg17hLVEMPY/0aSTvEjp
	Wou1r5hibtirvViMbThLWoh/ITduecqgAUnqa9CsDWceu44wAcs1ayBRqMjBqwI+U5700aVeawMrj
	O4YZmZzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQcS-00000000keC-3lK4;
	Fri, 01 Jan 2027 00:35:44 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQc6-00000000kdS-03Tp;
	Fri, 01 Jan 2027 00:35:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:
	Subject:Cc:To:From:Reply-To:Content-Type:In-Reply-To:References;
	bh=0kaEYghkmeXdb5yBB/0Qzk1KMxdyucrPRvECfQ+xErY=; b=enCI8NZx7mQaUBIJkAY34YkSVI
	8AgnEnMwC2jDIvl4KgAdgfpaqNTEi5c9fnGthho/7+38W68n3FGI3DxaZcQHQVhMdKxYVAim0xL6t
	uwSGDF6LNYFsgkcAOV6NnvmwcaY0EjqNS36wIY8teQk+vT9KfGsVny4boDmUh0L+XgBS2GvmTumkG
	d4SsQa+8196I6GfIofLpo1O9Xygae3mClNIDd+mQRFe4USVQyVwe1Bwqmzcr+0YnS3ra7AscjTmPc
	Rt3mcJFzzNataBsXnr77EG/+p9FM/NQSIHQSfpXUQCnwegv550NY4XN+1cwTG87baJ2bHh8qbIp3d
	/NphJ31A==;
From: Heiko Stuebner <heiko@sntech.de>
To: lee@kernel.org
Cc: heiko@sntech.de,
	linux-rockchip@lists.infradead.org,
	ejona86@gmail.com,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	sallysocial-int@yahoo.com,
	diederik@cknow-tech.com,
	sebastian.reichel@collabora.com,
	stable@vger.kernel.org,
	regressions@lists.linux.dev
Subject: [PATCH v2] mfd: rk8xx: Move the poweroff handler before efi_power_off
Date: Fri,  1 Jan 2027 01:35:06 +0100
Message-ID: <20270101003506.929992-1-heiko@sntech.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_163522_053038_56559526 
X-CRM114-Status: GOOD (  16.06  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RK8xx PMICs are specific to Rockchip platform designs and Rockchip
platforms released so far do not provide firmware-based poweroff
functionality in trusted-firmware-a or any other firmware-parts.

On ARM64 platforms the EFI driver will always register its power-off
handler if firmware simply reports that efi_runtime_services are
available. Having basic EFI support i.e. from U-Boot helps of course
for things like booting generic images.

So with the current status, if EFI is enabled in U-Boot, efi_power_off
will run before the rk8xx-based power-off, preventing actual power-off
spinning in the final empty psci_power_off call to TF-A.

In commit d40908f2621e ("efi: Fix efi_power_off() not being run before
acpi_power_off() when necessary") the EFI firmware-driver already solved
a similar problem with acpi-power-off and simply set the EFI poweroff
handler to SYS_OFF_PRIO_FIRMWARE + 1 .

The somewhat new psci_hibernate_init() uses SYS_OFF_PRIO_FIRMWARE + 2,
but as the commit adding it explains "This will allow hosting environments
to determine that a guest is hibernated rather than just powered off".

As we're talking about real hardware here instead, this does not create
issues now or in the future.

So while not the most classy solution, use the same mechanism to move
in front of efi_power_off, by setting the rk8xx priority to
SYS_OFF_PRIO_FIRMWARE + 3, to be in any case be before any PSCI calls.

The rk8xx poweroff handler is conditional on the system-power-controller
property and if set we can be very certain that "we" are supposed to be
in control of the system power-off.

If future firmware variants want to do power-off-handling themself, we
should simply expect that the devicetree handed to the kernel does not
contain the system-power-controller property.

Fixes: 128115b520c6 ("mfd: rk8xx: Register poweroff handler in atomic phase")
Cc: stable@vger.kernel.org
Cc: regressions@lists.linux.dev
Closes: https://lore.kernel.org/regressions/065715c1d0a40709680e50b84bb62803a34da4fb.camel@yahoo.com/
Tested-by: Sally Haj <sallysocial-int@yahoo.com>
Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Signed-off-by: Heiko Stuebner <heiko@sntech.de>
---
changes in v2:
- add received tags
- move to +3
- explain how we don't conflict with the virtualization-specific
  psci_hibernate_init

 drivers/mfd/rk8xx-core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mfd/rk8xx-core.c b/drivers/mfd/rk8xx-core.c
index 058cd4ed671a..a0d76cf1b7db 100644
--- a/drivers/mfd/rk8xx-core.c
+++ b/drivers/mfd/rk8xx-core.c
@@ -875,7 +875,7 @@ int rk8xx_probe(struct device *dev, int variant, unsigned int irq, struct regmap
 	if (device_property_read_bool(dev, "system-power-controller") ||
 	    device_property_read_bool(dev, "rockchip,system-power-controller")) {
 		ret = devm_register_sys_off_handler(dev,
-				    SYS_OFF_MODE_POWER_OFF, SYS_OFF_PRIO_HIGH,
+				    SYS_OFF_MODE_POWER_OFF, SYS_OFF_PRIO_FIRMWARE + 3,
 				    &rk808_power_off, rk808);
 		if (ret)
 			return dev_err_probe(dev, ret,
-- 
2.53.0


