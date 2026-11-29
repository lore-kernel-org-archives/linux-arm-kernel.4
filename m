Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52FF6606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 09:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I5Z+UUkN;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=LAOJp3TZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ioRIzOjQ6yeKou8qGmWnrYdkAqUH9GSicG+bO/SIoZg=; b=I5Z+UUkNIwrhKWWnadKZEIMQJk
	smhN3SxkZcvd0npcDzAwnPLvcl2XU1esBM+AQhk2ggs9pt2DPiCIlvpxqaR5t1S3t/j7LEsFpKweo
	Pv66Op10ZHril0yztYw4CwHPJCiSFES+AJVXlCMUXs8a5yvI5104ZFSI9sYfmT02hJeyRUFecgH12
	/rNEPlCdShSZturEh+L6AcZfsPqcQJcpdTcftVQsY8b4Af7UzHZFNCqJaRFbz+vqmQtiQIEnzLorA
	9Th0JKw83HaKJclkkspTWT9RLXtrUQ4kmTAw7EdLr2iASix0bGsEgV1dokT+vM3BVH4e8RCl1GBK0
	njjXk6hQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbVs-00000001mgs-3zag;
	Sun, 29 Nov 2026 09:48:04 +0000
Received: from [101.71.155.101] (helo=mail-m155101.qiye.163.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbVX-00000001maU-1gcQ;
	Sun, 29 Nov 2026 09:47:46 +0000
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 566121f93;
	Sun, 29 Nov 2026 17:47:37 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: linusw@kernel.org,
	afaerber@suse.de,
	mani@kernel.org,
	andy.shevchenko@gmail.com
Cc: linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-actions@lists.infradead.org,
	liguangshuo@mail.sdu.edu.cn
Subject: [PATCH] pinctrl: actions: Unregister the GPIO chip on unbind
Date: Sun, 29 Nov 2026 17:47:36 +0800
Message-Id: <20261129094736.1691718-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa226b3f41f03a2kunm29d95a773ff262
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTE5CVk0eGUJDSE5KHRpITFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=LAOJp3TZwOo2fevjLY1htIxr3JpByczshzUOmsc8aacqxJG52BT2yW29nI4Z3lZku6bxEVNhiWx5AOxxTHnhU9qo9vGTm+nIeWmhIIYyt9P/+7UZ2QlekyVlSLOqoHn1gzi9GCJ9Ghqf9+aQ006CoGDEEbvNhUFGwG0ZmxWKxSs=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=ioRIzOjQ6yeKou8qGmWnrYdkAqUH9GSicG+bO/SIoZg=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_014743_682860_D54AAA5F 
X-CRM114-Status: UNSURE (   8.30  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.3 (-)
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FROM_LOCAL_DIGITS,
	FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

The Owl GPIO chip is embedded in the device-managed pinctrl data.
Register it with devres so gpiolib drops the chip before that data
is released on unbind.

This issue was found by our static analysis tool under development.

Fixes: 33257f860a13 ("pinctrl: actions: Add gpio support for Actions S900 SoC")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/pinctrl/actions/pinctrl-owl.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/actions/pinctrl-owl.c b/drivers/pinctrl/actions/pinctrl-owl.c
index c6d99af6b8ee..e3cef137506c 100644
--- a/drivers/pinctrl/actions/pinctrl-owl.c
+++ b/drivers/pinctrl/actions/pinctrl-owl.c
@@ -917,7 +917,7 @@ static int owl_gpio_init(struct owl_pinctrl *pctrl)
 		offset += port->pins;
 	}
 
-	ret = gpiochip_add_data(&pctrl->chip, pctrl);
+	ret = devm_gpiochip_add_data(pctrl->dev, &pctrl->chip, pctrl);
 	if (ret) {
 		dev_err(pctrl->dev, "failed to register gpiochip\n");
 		return ret;

base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
-- 
2.43.0


