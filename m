Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79ADC60A2609
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 13:01:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gnjBQC28;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fBogrRkZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=UlvhDW/aFN9YkoqOLXmMX6Rw7yr+ly8cyALtsOO2bKk=; b=gnjBQC28MdTf637pKV1keNWUxq
	OFDcmEeoW2rxTW+JCaFQ/Cesf2CbATbEzn9pqLmtc4FFS67l/DwoJQag4wuubl3OkjRL5axSBcyxN
	EENvSnCUpi+mo49tP+mGOGjwsE4KaPFRXXlUkHcMTxZSZho+FQezLQrlgmX+PNEiaWwoHTWKaFcFj
	caPKRxnUaS/zsx0gKHAXjH1/Jxu1gIoFr3cpEuG9cSNzqSJtqei8REtRfYm9xYKvdjXqv9clkGls5
	wNkEOYmpEjItdMs+Z06uVMkOpkng8sN3D76YKpQjNYYPC6eO1hNvPM4Eq6aimleqWPHgOnEQvhfI0
	jIBINEoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXa5-00000002UYd-3gVl;
	Fri, 18 Dec 2026 13:01:08 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXa1-00000002UWq-00Zt
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 13:01:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7B4F34581D;
	Fri, 18 Dec 2026 13:01:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5864B1F000E8;
	Fri, 18 Dec 2026 13:00:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598860;
	bh=UlvhDW/aFN9YkoqOLXmMX6Rw7yr+ly8cyALtsOO2bKk=;
	h=From:To:Cc:Subject:Date;
	b=fBogrRkZfzHw3MEhRftCx58QZVGm3a8W10MGxuBh8BQyEmpttqn5MjSfrbtgKhY5a
	 FUCaC93J0D2Nj74TttN5eS+kP+lTy/7zbZzWP0T1GDeXluAyTmGxh757GeQYBJSUWY
	 dMUU3FvXnB6ju2OdS1n0Ik6Q+IuSbR5QnQJo7GKYZtfOnle9g7yuH/F2eHb3YxyvOK
	 PKwsqzUufwodXacGlrvz2kpaZZ6s8FBBLdh7iDQlFnLY32XnJXTdOu8l3ue4APR1Oc
	 ag0qyP9+JhMN/ibrxNj5gCpmaekRrnBiwRxYFnhB+Mc4Xfmh2Y0BtN3mkU89YAxFQh
	 cUdywb33UtZUw==
From: Sasha Levin <sashal@kernel.org>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shenwei Wang <shenwei.wang@nxp.com>,
	linux-gpio@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2] gpio: imx-scu: mark the chip as sleeping
Date: Fri, 18 Dec 2026 08:00:58 -0500
Message-ID: <20261218130058.2898738-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

imx_scu_gpio_get() and imx_scu_gpio_set() take a mutex and call
imx_sc_misc_get_control() and imx_sc_misc_set_control(), which take
another mutex in imx_scu_call_rpc() and wait for the firmware's reply.
The chip does not set can_sleep, so gpiolib treats it as safe to use in
atomic context.

Set can_sleep so gpiolib knows the chip sleeps.

Found while looking for other instances of a report from slockdep.

Fixes: 0bd459ddf9e4 ("gpio: imx-scu: add imx-scu GPIO driver")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
v2: shorter commit message, no code change.
v1: https://lore.kernel.org/all/20261218011013.1668682-1-sashal@kernel.org/

 drivers/gpio/gpio-imx-scu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpio/gpio-imx-scu.c b/drivers/gpio/gpio-imx-scu.c
index fee133c6812bf..ec65a21909259 100644
--- a/drivers/gpio/gpio-imx-scu.c
+++ b/drivers/gpio/gpio-imx-scu.c
@@ -101,6 +101,7 @@ static int imx_scu_gpio_probe(struct platform_device *pdev)
 	gc->parent = dev;
 	gc->ngpio = ARRAY_SIZE(scu_rsrc_arr);
 	gc->label = dev_name(dev);
+	gc->can_sleep = true;
 	gc->get = imx_scu_gpio_get;
 	gc->set = imx_scu_gpio_set;
 	gc->get_direction = imx_scu_gpio_get_direction;
-- 
2.53.0


