Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D63606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 20:23:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DFtzuPIN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fRobsCEL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tax5pNAVOCg2FBYPuhpdT8b76W8hF/Xc89I9AdMbaGM=; b=DFtzuPINFwXL0c
	hV/bg8QLanLtLQRi1P935LZufj5MNs8Ev0OTEjBSoOjq7ZpeIB310mnG2tfEVxbVnhx28/KG6OkEv
	tpPTtii7MA497z1GqKOCEAHcF/s24vjn8yFKjKpppmWt8uwBCkNEougb8VHuY/HS0PigWAYibedfm
	zI5T58iVAdUX6GlKbp2MqwsLtOdrkJjPxW+PiPZPne/BRTXL+y6mdELgyXjA1wFJTUS61R4XlGP8c
	NLSyu6B6NNssnNtZ7NnD1pZKX7C4iung4/KgdP7u1C9j0T5zov7fpdC5RT3leZyFsX62Awv2sXkql
	WOjsn1fnu7QK/Ew9jcYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYqqw-0000000CiX9-1EJj;
	Wed, 02 Dec 2026 20:22:58 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYqqv-0000000CiVZ-179k
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 20:22:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8BC9041E5E;
	Wed,  2 Dec 2026 20:22:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 018F51F00896;
	Wed,  2 Dec 2026 20:22:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796242976;
	bh=tax5pNAVOCg2FBYPuhpdT8b76W8hF/Xc89I9AdMbaGM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fRobsCELz9Xk6NoGn5diBr52hU1Mor+yq7ueqspf/cK6YRCSHdfDdyAmqjmEqcJv2
	 K0m2tLxqhQyvnYVG6D7Ldc3lL8rjN05nzP/IfmO6C5DUXmNtxc78EHay3leiwcHf6/
	 G1ECcmJkNRIcU0jzpT33on5ctixSOOP6prm5q+IHta3vIRamzmioUxBSRO7oGXZjrV
	 deWDN2yhizcfs6Anxw6kiLXo5LxN9wUUMrl8QPA8s3Z7EhlcL9HkZhz7BYD9/qWjaa
	 uZBy7jGnsCc5KbNgipxbOBEl12RU8K0hJ2tjo8yEzpKyaE9UH9Gcq6RDWmG92kivKw
	 cK17+01whAxTg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Jacky Huang <ychuang3@nuvoton.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-rtc@vger.kernel.org,
	Ming-Jen Chen <mjchen@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Subject: [PATCH v2 03/10] rtc: ma35d1: allocate RTC device before requesting interrupt
Date: Wed,  2 Dec 2026 20:22:32 +0000
Message-ID: <452e1316eff30ac08eefb3f92950f1e3f9d3e950.1796242916.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796242916.git.lee@kernel.org>
References: <cover.1796242916.git.lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ma35d1_rtc_probe() registers ma35d1_rtc_interrupt() via
devm_request_irq() before allocating rtc->rtcdev via
devm_rtc_allocate_device().  During driver unbind or if
devm_rtc_register_device() fails, devres unwinds in reverse order and
frees struct rtc_device in devm_rtc_release_device() before
devm_irq_release() unregisters the interrupt handler.  An RTC interrupt
arriving in that teardown window passes a dangling rtc->rtcdev pointer
to rtc_update_irq(), dereferencing freed memory and scheduling a freed
work_struct.

Allocate and initialise rtc->rtcdev before requesting the IRQ so that
devres frees the interrupt handler before releasing the RTC device.

Fixes: dc0684adf3b6 ("rtc: Add driver for Nuvoton ma35d1 rtc controller")
Closes: https://sashiko.dev/#/bug/linux-26674087-baed-4ef2-83a0-78888ea8d16a
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - No changes

Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Jacky Huang <ychuang3@nuvoton.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-rtc@vger.kernel.org
Cc: Ming-Jen Chen <mjchen@nuvoton.com>
Cc: Shan-Chun Hung <schung@nuvoton.com>

 drivers/rtc/rtc-ma35d1.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/rtc/rtc-ma35d1.c b/drivers/rtc/rtc-ma35d1.c
index cfcfc28060f6..f0a2e041b3a2 100644
--- a/drivers/rtc/rtc-ma35d1.c
+++ b/drivers/rtc/rtc-ma35d1.c
@@ -235,13 +235,6 @@ static int ma35d1_rtc_probe(struct platform_device *pdev)
 			return dev_err_probe(&pdev->dev, ret, "rtc init failed\n");
 	}
 
-	rtc->irq_num = platform_get_irq(pdev, 0);
-
-	ret = devm_request_irq(&pdev->dev, rtc->irq_num, ma35d1_rtc_interrupt,
-			       IRQF_NO_SUSPEND, "ma35d1rtc", rtc);
-	if (ret)
-		return dev_err_probe(&pdev->dev, ret, "Failed to request rtc irq\n");
-
 	platform_set_drvdata(pdev, rtc);
 
 	device_init_wakeup(&pdev->dev, true);
@@ -254,6 +247,13 @@ static int ma35d1_rtc_probe(struct platform_device *pdev)
 	rtc->rtcdev->range_min = RTC_TIMESTAMP_BEGIN_2000;
 	rtc->rtcdev->range_max = RTC_TIMESTAMP_END_2099;
 
+	rtc->irq_num = platform_get_irq(pdev, 0);
+
+	ret = devm_request_irq(&pdev->dev, rtc->irq_num, ma35d1_rtc_interrupt,
+			       IRQF_NO_SUSPEND, "ma35d1rtc", rtc);
+	if (ret)
+		return dev_err_probe(&pdev->dev, ret, "Failed to request rtc irq\n");
+
 	ret = devm_rtc_register_device(rtc->rtcdev);
 	if (ret)
 		return dev_err_probe(&pdev->dev, ret, "Failed to register rtc device\n");
-- 
2.56.1.911.g883d8bcb20-goog


