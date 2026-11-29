Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 641A4606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 09:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rMcICVfe;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Zuk8drQj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cu8pdr35kDHfaMboU1631Az+j3KTFAHUF7Dr4IulVZg=; b=rMcICVfe/CHiNz/AFnaD9eYSWf
	i0oWV93Y8Zi8ygDqGxPt1JJ+VUSh1us+DvyZFFTm3uS5WIsfRvhhJqZiXtks/lveFbQ/g67BU0aiK
	w6qJ+wN9GGFNi2kWiXEgiZtrcmSliifTTIpzNY/xBObV2yLIqVKAU6SSGNqiqjvm9CeDcQKGSjw0W
	Hopfjrn7ajs0lczt3DBPtxqwApoYIe55EteToCo0JH8aaTmdy9hgkgWtj9iQ6+irMmITn/NsDdUcH
	xF8qloIVuDowLnbaDzKMuV4TB5fMFE/qoy5to0820L3HXC1GkO60l7UJXf8i3gwftyYbFuX3QWyfG
	PqyFdYqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbVa-00000001mbN-2Y8v;
	Sun, 29 Nov 2026 09:47:46 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbVW-00000001maV-0ZOu
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 09:47:45 +0000
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 566121f94;
	Sun, 29 Nov 2026 17:47:38 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: patrice.chotard@foss.st.com,
	linusw@kernel.org,
	srini@kernel.org,
	broonie@linaro.org
Cc: linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	liguangshuo@mail.sdu.edu.cn
Subject: [PATCH] pinctrl: st: Remove the GPIO banks on teardown
Date: Sun, 29 Nov 2026 17:47:38 +0800
Message-Id: <20261129094738.1691730-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa226b3fa2e03a2kunm7a8e056f3ff263
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTUhIVkIeGhpMShpMTxkfSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=Zuk8drQj1sM/a5FXw8juNxemLZYT2Vw4xJhoBwAy5Uyg+QnjIMgOyPb10aX96vl5+P7M0+A5FchJv6HOxdBN58MA4F6kmy9kKzA5zB9j3oe7cN4BRZhKiOI7kqbc+/5L4TsicrZrbhXk26FQ1WdQHSFQxSBTbGYsDxDXt5GDA70=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=cu8pdr35kDHfaMboU1631Az+j3KTFAHUF7Dr4IulVZg=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_014742_962374_CA6D2B39 
X-CRM114-Status: UNSURE (   8.69  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FROM_LOCAL_DIGITS,
	FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Each bank publishes a GPIO chip backed by managed storage. A later
probe failure or driver removal frees that storage with the chip
still registered. Manage each GPIO registration with the device.

This issue was found by our static analysis tool under development.

Fixes: 701016c0cba5 ("pinctrl: st: Add pinctrl and pinconf support.")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/pinctrl/pinctrl-st.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/pinctrl-st.c b/drivers/pinctrl/pinctrl-st.c
index dc23599764e2..6886fcb37977 100644
--- a/drivers/pinctrl/pinctrl-st.c
+++ b/drivers/pinctrl/pinctrl-st.c
@@ -1565,7 +1565,7 @@ static int st_gpiolib_register_bank(struct st_pinctrl *info,
 	}
 
 skip_irq:
-	err  = gpiochip_add_data(&bank->gpio_chip, bank);
+	err = devm_gpiochip_add_data(dev, &bank->gpio_chip, bank);
 	if (err)
 		return dev_err_probe(dev, err, "Failed to add gpiochip(%d)!\n", bank_num);
 	dev_info(dev, "%s bank added.\n", range->name);

base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
-- 
2.43.0


