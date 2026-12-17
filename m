Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B368606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 16:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D4bRvro5;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FL6VDdPs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/sZsKjPVXz3QjCCPrR53PEYl/HvVAHyPN0oUStESqAU=; b=D4bRvro5kpPztcg3SBJVRaMJkD
	UNxY4IVLnAG5LHqBgf/W/OVdn4V1OV5KepAMnWa2MNIfHYLJfrfPoHMVhs7YO5fyu/S6BPXEg2w9i
	hmE7J1D8I58w9Bb5hl/y8MbCzoguyGWLVBp5+EbO47vR7cuyYOuJz9lVxQ58HhWgW+t0R9aFNdaNh
	7qm9wiw/tNm70kJz1TkgZZHC/E9ZK+QjFQ1SheBB42tGFYKZaZZ/Vpd/LUBsylbJlf8roilIFhQKz
	GHnap/xBGQbDLk3dLpVsWRhuppV66Ove/PeAy29tKXg0loat0vyUks1dwYJef++63KElleHcEZPV/
	FzKuO3Tw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEUo-0000000HOyX-0aKU;
	Thu, 17 Dec 2026 16:38:22 +0000
Received: from out-20.mta0.migadu.com ([2001:41d0:1004:224b::14] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEUj-0000000HOxJ-2zmZ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 16:38:20 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=BNj+i5vfuZCJeBMKly+GJdf9zLAwEsanH+PpkYw0Pe4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797525492; v=1; x=1798130292;
 b=FL6VDdPsGYxcErgtbyaRn6fvqF0KWnGmLrmsr4IlYbgvJL1ej/vvq51JRGWIhaX/to4+xYhC
 AZdYnL/4Hpy5As2sILCfnomUejUpY8/f/8iicnpVc1tIpE6Lvu1A8E4P2l5Iysq+dA0e+dXNHw+
 UvMt3AAn0GMaOup4ULwqgcrc=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 76f853a3ded021e9;
	Thu, 17 Dec 2026 16:38:11 +0000
X-Mizu-Trace-ID: 76f853a3ded021e9
X-Migadu-Flow: FLOW_OUT
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	yphbchou0911@gmail.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Subject: [PATCH] firmware: raspberrypi: Fix unbind use-after-free
Date: Fri, 18 Dec 2026 00:37:27 +0800
Message-ID: <20261217163752.27095-1-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_083818_550356_EAB85816 
X-CRM114-Status: GOOD (  10.45  )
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
X-Spam-Status: No, score=-25.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rpi_firmware_remove() drops the probe reference before the devres
actions run. If no other consumer holds a reference, struct rpi_firmware
is freed and devm_reboot_mode_release() then unregisters the reboot
mode embedded in it. Unbinding the driver on a Raspberry Pi 5 with
KASAN shows:

  BUG: KASAN: slab-use-after-free in blocking_notifier_chain_unregister
  Call trace:
   blocking_notifier_chain_unregister
   unregister_reboot_notifier
   reboot_mode_unregister
   devm_reboot_mode_release
  ...
  Freed by task 211:
   kfree
   rpi_firmware_remove

Drop the reference from a devres action registered before the reboot
mode instead, as the posted patch [1] did, so that devres drops it last.

Fixes: 8baa5912e76a ("firmware: raspberrypi: Add reboot mode support")
Link: https://lore.kernel.org/r/20261110-rpi-tryboot-v6-3-56f680ef4734@linutronix.de # [1]
Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
Based on https://github.com/Broadcom/stblinux/tree/drivers/next , commit
a2227d. I think this came from a merge conflict, but not sure.

 drivers/firmware/raspberrypi.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/firmware/raspberrypi.c b/drivers/firmware/raspberrypi.c
index 96bca4aaaa10..73f0462f32cf 100644
--- a/drivers/firmware/raspberrypi.c
+++ b/drivers/firmware/raspberrypi.c
@@ -391,6 +391,10 @@ static int rpi_firmware_probe(struct platform_device *pdev)
 	init_completion(&fw->c);
 	kref_init(&fw->consumers);
 
+	ret = devm_add_action_or_reset(dev, devm_rpi_firmware_put, fw);
+	if (ret)
+		return ret;
+
 	platform_set_drvdata(pdev, fw);
 
 	rpi_firmware_print_firmware_revision(fw);
@@ -425,8 +429,6 @@ static void rpi_firmware_remove(struct platform_device *pdev)
 	fw->pmic_dev = NULL;
 	platform_device_unregister(fw->rtc_dev);
 	fw->rtc_dev = NULL;
-
-	rpi_firmware_put(fw);
 }
 
 static const struct of_device_id rpi_firmware_of_match[] = {

base-commit: a2227d693bb80e4aed6e5f9293e4a8722db7ca8f
-- 
2.56.0


