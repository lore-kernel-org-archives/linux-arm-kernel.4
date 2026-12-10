Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F126A606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 00:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JsPaiXYa;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sblGyeM4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YJeq2gfO3zQB62oEsUH7pfJF/igeB8XO4q0/ywOtH+A=; b=JsPaiXYahJeIg6
	Q0t7vHpw05872SdB3b5URkbE9VqodEIRGu/WgdOpFR1Ifma+xOzKQy4QCiQ1xpNgSt3aDtcLYix0Z
	8VRwDU+rp8NljB9gvSWA7nFpX6LJdKEu875dL1ct4Ce+9LrllF17k4Iyu/VDo2Bk+D0lQaBJ4sxKo
	mVe8HYz9LbY52fYgbqVkLnNbUH5UuLF85+otCrWBQFSh9aOiNAEPmDVZvohBZY/yQKTWZtqJBly8C
	aXmQSV9I5h4YTPyDSQ35gRJ1bQUTwkt5WqGcbRgaeusJPf6sMGhV5tEk1jXzoz8q3fR+7WPE0cQ/X
	THIt79mvL6F88AcJ7RIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRqS-0000000DVB2-2xON;
	Thu, 10 Dec 2026 00:17:12 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRq7-0000000DUmQ-27fP
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 00:16:52 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-38692f62b22so3123192eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 16:16:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861811; x=1797466611; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YJeq2gfO3zQB62oEsUH7pfJF/igeB8XO4q0/ywOtH+A=;
        b=sblGyeM4uymPYdecimJzGqGzbyzowNgLNLic3bD8lbij1ndepbA56IAmdNSkBRFCk6
         Qy8oA+Ap2bxeglHmWvktaxn59oSnw+F066ZvnWtuCHixDx3WtbTGMICMya/tchyHJSUo
         v7bEsgHUB0PDx/V/Lp/CGDIk4DZkqw0i0QWs1q4YIheA91CCAwSOzf8nIaoQdsYeKT15
         Nfs6kcrpJhjj9D7Tm4nZzRv7hfv1/HwIFzNNE78+zaEkI7VsdJffYXkLooFz6Xut6PCN
         kIsgGlnVKBPkd3a08Ug9qHGESeAqPYNcOLAv/HFdMno+6reVZsr1x92VsDMVPI4c474A
         Jkkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861811; x=1797466611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YJeq2gfO3zQB62oEsUH7pfJF/igeB8XO4q0/ywOtH+A=;
        b=XOp13NGYxN4LJLih7JsLgN2p1TXUYE3kvduFgBpSEFtINqoDD+JXZkn7gFcD3v2vEv
         V5IZ7/0ohex32kNx3ZDs5uRIX6tqlJn9Gfly3VgQRTb/pxiODmRwoA6GTkZuD5fTeODW
         oD9y3pHm8uL77T+iXxPIu8ipAjaX004fcjHDD8ni8awqKwrhbYAZMFcaS0VM2KH/xg+k
         fndU75ctPWrGkJMR6qe7PvgbR7H5lMffmA92IVPI2uv35paU4QzlgQPzfEfNNFI+mS38
         iOCnJnNkojjOj0mdjE6dfkd5Dn4Sk+5MvOJzwbWHQbk90xFiqj5lr5Pg13OdVQEK1e6v
         pCLQ==
X-Forwarded-Encrypted: i=1; AL+hErHywdoX/h0Dj2c/AcvznsizZv5i27zLvM4rlveYhZKxdykqGRQ0FyNSpRz6QobM2B6/48FygETEGTf9buap6EzD@lists.infradead.org
X-Gm-Message-State: AB4q+uFWVXUm9SYzt2H5WzcbxPXRwBxXxefU5guUASzQ6s0qK+rp96vW
	fltxCLGFf8qwqMYt5oIUbJbTD2Qp5yKS6vIuRSX1ZlV2tnl27GGZ1OGt
X-Gm-Gg: AZFdTZdKDAhrc7NAtT2dhB3eqN9pXaonIwhkTLIDKHsqLnkQMq7gMzqacSo0l5Ecybi
	UFDMZBa0uH3fcGqpZAKvcvqYiBjVFwtFCZiNseL9NtVt7LEc6h+VPusO26reu8yyZWhL+fsZSyi
	Xjyu4czRIZLZOUNnKbKC7NHPFgjfxQ2O9GcH4hIWD2tQraUj03+fgaH+6ZNQ5SfFChaI1Vc6UaC
	+/5YOZt1FO08e4AsNcJtjZKr/Eyr+fn9S7ZgtILwQiXVSAX3SvzXe7+ZNyOzT9G7qIPMaJxOKqi
	mz1UOFiGIgcWYgJrCRfzOLvUvhgU8JvSFv1uXADXgBZrsggzzG0lqcGVFDauE1s/opE8C0uFfAj
	YQJ7Rgy0eKDaxfUuBZMIjRJ4jViEeET7nABoeL9yt1AhPS/2osDHNohIZUzy83KAXrEfPXnK9cu
	wrp5AVqcfuPvSNNoAMPMY0fbOKOTybrXIVx/jGJXpQSwnPatHZFhTjO523zc1Rl+QMhqNOZHgCg
	qqg1GAZP/aN2UAldIAiccysQRa7nMEiqfy/v59fhpwcoAxQdmzJKdR23RSltcv2R9vc1PpNEe3H
	ZYX5UjLbWFquQaVSs52vEZGHFrjXksjIqjSbRcbKzoxiRsRq0PJNFRQ1LJoNc3hDqW6WURnXL8N
	2RBun9l5P8PH/BmVPwo1luZVMKWFekqRrK/wOLq3VJZdfRCUgpXRrImNdWx9RXCXtyhHTzqQkFd
	gOWegH+FjuQ3pCLY1oBaKLuyR0
X-Received: by 2002:a05:7300:e5c2:b0:358:3426:d601 with SMTP id 5a478bee46e88-389bc408b77mr4081342eec.2.1796861810698;
        Wed, 09 Dec 2026 16:16:50 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:50 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v1 8/9] wifi: mt76: mt76x2u, mt76x0u: reset the device when resume fails
Date: Wed,  9 Dec 2026 16:16:18 -0800
Message-ID: <20261210001619.110708-9-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210001619.110708-1-rosenp@gmail.com>
References: <20261210001619.110708-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_161651_558604_59FB0C12 
X-CRM114-Status: GOOD (  12.79  )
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the hardware init fails on resume, mt76x2u and mt76x0u free their
USB queues with mt76u_queues_deinit(). The device stays registered with
mac80211 though, which resumes it next and transmits, and the tx worker
then dereferences the freed URB pointers:

  mt76x2u 3-10:1.0: error: MCU resp evt:9 seq:1-0
  Oops: general protection fault, kernel NULL pointer dereference 0x88
  RIP: 0010:mt76u_tx_queue_skb+0xbe/0x1f0 [mt76_usb]
   mt76_txq_schedule_pending_wcid+0x207/0x2c0 [mt76]
   mt76_txq_schedule_pending+0x146/0x1c0 [mt76]
   mt76_tx_worker+0x27/0x180 [mt76]

Keep the queues and queue a USB reset instead. The reset unbinds the
driver, which frees them while unregistering, and probes the device
again.

Tested on an MT7612U by making the init fail during a pm_test=devices
suspend cycle: the device was reset, probed again and reassociated, with
no oops. mt76x0u is not tested.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Fixes: ff69c75ee539 ("mt76x0: usb files")
Link: https://github.com/openwrt/mt76/issues/1121
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x0/usb.c | 9 ++++++++-
 drivers/net/wireless/mediatek/mt76/mt76x2/usb.c | 9 ++++++++-
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c b/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
index e4df8f1716d7..b9f20b6a6fd1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
@@ -334,7 +334,14 @@ static int __maybe_unused mt76x0_resume(struct usb_interface *usb_intf)
 
 	return 0;
 err:
-	mt76x0u_cleanup(dev);
+	/* The device stays registered with mac80211, which resumes it
+	 * next and sends frames, so the queues must not be freed here.
+	 * Reset the device instead: that unbinds the driver, which frees
+	 * them, and probes it again.
+	 */
+	dev_err(dev->mt76.dev, "resume failed (%d), resetting the device\n",
+		ret);
+	usb_queue_reset_device(usb_intf);
 	return ret;
 }
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
index 2809dbf18faa..f3f679c048fe 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
@@ -152,7 +152,14 @@ static int __maybe_unused mt76x2u_resume(struct usb_interface *intf)
 	return 0;
 
 err:
-	mt76x2u_cleanup(dev);
+	/* The device stays registered with mac80211, which resumes it
+	 * next and sends frames, so the queues must not be freed here.
+	 * Reset the device instead: that unbinds the driver, which frees
+	 * them, and probes it again.
+	 */
+	dev_err(dev->mt76.dev, "resume failed (%d), resetting the device\n",
+		err);
+	usb_queue_reset_device(intf);
 	return err;
 }
 
-- 
2.56.1


