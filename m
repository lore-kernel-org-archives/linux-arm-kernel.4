Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D350B606A336
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 11:45:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=opDb5xKl;
	dkim=pass (2048-bit key) header.d=deq.rocks header.i=@deq.rocks header.a=rsa-sha256 header.s=securedbylima-20251205 header.b=tSb/ah4D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iQ8zeher3zLl05maOzSMuA8f9wBWDwkQFS3YduIj5+M=; b=opDb5xKlfp8XwI
	Dpbdf9A7/gS6tQPiT7j+HAItuAIqP0rG/6RDYzFOTlc3reUlFdio8fa0SEVIVH6FBvygmMUGGxkVM
	PdkD74dlaCZt3FHzbQp0x1CqQ8eN0q21LjDdBwR8eBTtYmj94huq5YsvwUeUdIi6UlHrVaTkxYS7l
	ukQlgp7jPJvraQD3DKs8C7uGlVU8JMZetA6oMcN7HZ+VwRYIEJjcZiAoHzjdwHRouQVgLOTDQBGdY
	QY34GfblOcNwTtRjEpXc2xIpOXdbFX9BTvFAdMCV8u0Tp2D8desbxszYhKGvJa+ZlAZux3Nyr5nb3
	XGvzeqaoD7kVJQ1CGzRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatdk-00000008seE-1D0Q;
	Tue, 08 Dec 2026 11:45:48 +0000
Received: from mx5.mail-out.lima-city.de ([91.216.248.207])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatdf-00000008scQ-2JaX
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 11:45:44 +0000
From: Andre Eikmeyer <dev@deq.rocks>
X-Lima-ML-UUID: 9f6412b2-0d52-4b20-813c-39018453bff2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=deq.rocks;
	s=securedbylima-20251205; t=1796730341;
	bh=i9xLAOpPWAc3k2oEEoHwLw3gstoWLW4r6od4Znu6kF4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=tSb/ah4DLJCC/7eIf4tBzNvIUOiuIvPayS2MWT5sxXCccrW4sT9QoKgVQJ/Seu22Y
	 NZIs1FTtTfmcqWRTuiabKHlbyOiIgITInB1twokh6tkCZeWlUBQZwjacj68TtdBO/o
	 rZF63BvIM+Mabfw0I3Jrm+pd9w0qCD7n9UKIkBT7sBiSfnW9Pc/o+HXgf+IBG6/SDm
	 mb6qsjCyu5RvnRWlwpYZ6wFz2n5bG7KyCzkXSe9ogynhvsCtBvf9q/JILpww1xiu4i
	 NmdXkO8r/1tleU4fKMgi3gvo5gT7IW47Axxu1Zl8xdhHkEHe+evNqIJMqlY8npEMpS
	 C/EE2G0d468tA==
To: sven@kernel.org,
	marcel@holtmann.org,
	luiz.dentz@gmail.com
Cc: j@jannau.net,
	neal@gompa.dev,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Raymond Berger <ray.berger@archive.org>
Subject: [PATCH v4 1/3] Bluetooth: hci_bcm4377: check hci_register_dev() for a negative return
Date: Tue,  8 Dec 2026 12:45:35 +0100
Message-ID: <20261208114537.148960-2-dev@deq.rocks>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208114537.148960-1-dev@deq.rocks>
References: <20261208114537.148960-1-dev@deq.rocks>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_034543_759193_68604A92 
X-CRM114-Status: GOOD (  11.41  )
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If another controller already holds hci0, a USB Bluetooth dongle for
example, the BCM4377 is registered as hci1 and probe returns 1. The PCI
core takes that as success, but the devm action that unregisters the
controller is not added, so it stays registered after unbind while
its driver data is freed.

hci_register_dev() returns the index of the new controller on success.
Check for a negative return, as the other drivers do.

Fixes: 8a06127602de ("Bluetooth: hci_bcm4377: Add new driver for BCM4377 PCIe boards")
Reviewed-by: Sven Peter <sven@kernel.org>
Tested-by: Raymond Berger <ray.berger@archive.org>
Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
---
 drivers/bluetooth/hci_bcm4377.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/bluetooth/hci_bcm4377.c b/drivers/bluetooth/hci_bcm4377.c
index 72a9f269e8b..8c9833d625e 100644
--- a/drivers/bluetooth/hci_bcm4377.c
+++ b/drivers/bluetooth/hci_bcm4377.c
@@ -2410,7 +2410,7 @@ static int bcm4377_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 		return ret;
 
 	ret = hci_register_dev(hdev);
-	if (ret)
+	if (ret < 0)
 		return ret;
 	return devm_add_action_or_reset(&pdev->dev, bcm4377_hci_unregister_dev,
 					hdev);
-- 
2.56.1


