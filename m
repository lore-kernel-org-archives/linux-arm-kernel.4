Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8CDB606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 02:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ww+hq17+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WIEy/uqO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LqYHOUT+il1MQk2llIjcHwReU5rruv2Kn4/+51dMAIo=; b=ww+hq17+wDx7dR
	iBsGP+efdKKloyPrwdIoajCihjxavl9ztZbmjJtZcoCXH9KCPnW9tpgasLjOpjs3tdvzS5CiiMMZn
	Sv/4A6IBOe55Kh2jTD9CI8/Zn9pITfILM35UlJv/JsAC6VdRE5wfVjzjz6xOAY0H53xQcAomC88sE
	YMk/gu1Z3v4V1RSWbv7xAE1axF7XBI0MpyjU7PAxJqzfrUJ9/yqHhhdvKAbUIzGXoIw3okJw7u1Et
	3CNcWAj/sAuzHI59f3wRGFlcHFazKG897C8hL8gMwk2ICJBkTy+Si+26gBw01dJMBZ3QDRR5b5nPU
	9LbQMgcF+nCVfZSbyC/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdeQ6-0000000C4ug-2Yu7;
	Wed, 16 Dec 2026 02:07:06 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdePs-0000000C4rg-3bab
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 02:06:54 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-387486ad5abso2696787eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 18:06:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797386812; x=1797991612; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LqYHOUT+il1MQk2llIjcHwReU5rruv2Kn4/+51dMAIo=;
        b=WIEy/uqOK8+7Vr6ZwNHxkNKXk8AA0d/1hPeEx4hC0oU9SZjfWqK7k2MBY1I06zuSOC
         ErvWK1vCgVKrOn1RLFMkiLfAuEEI4xbHBXbSyxJf+y2Qqk5o07me8vKwGmL03+E5I2KG
         DxVe7vUAXmTGq32sYxqKNfjUq5zM8nYw9zqs7K9ZRmLFizykqoXsrsG71mqziEBwv/dS
         UEZ7R5pJ1Sou5PFSlwqcftZCkC/GknGz9jMF2lCv5FdSLV6CFW1aGrh3wIkLQF4kVv7a
         2JAsrd/Wjp4lBqYlWjseLyIpWOLSrJW4U7WtVeDiC9R24jgIRSaKnjh8oJ2oT6f1qTDO
         HurA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386812; x=1797991612;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LqYHOUT+il1MQk2llIjcHwReU5rruv2Kn4/+51dMAIo=;
        b=YBHqyY/Ldt30WkaGSXAHQ2q6n3GLqBbFpheQkbRWtbRmEyP8nNCKfXEWfa6kqJDUmI
         gJEYMOOomEdj4Bz77SnxTscKkwaykdbJ0MJrK+ggZLSKmuxrG5egediRjEhBr7Ab4mdr
         SPt+YeZjVTA5171WViWl63Cp0ompHr8MkxrxXKq1gA4fdOwCF4s9qLdOUREBJuPWoVY/
         a7X0uLmVGZsVDswTrgAAci/7EZCj7MIYhJl6VBIlcivamlYIbK1jh0WMqDZ4A6ObjYwf
         Q0oD5M0fN4XrMttC+QJUalTsDEhVUJ93DKPA15zHalCUpPXfkLvUa8b3r4ZGPTzl34ii
         DkZg==
X-Gm-Message-State: AB4q+uG6eTEAnEQnIHQBQrYKIg+CJEuk6fTlBcNvogy5YgmiWiL64Krc
	8+CGl3XqsUZJGhD04FFsTyXfc8N2eySqVWLMW6lbqmb5rxqquVte7mdc
X-Gm-Gg: AZFdTZeFYRtiLgX3xO8d3GLSrm+F6RpSJayG2Hm4JXHdp63DaVWeR2M0k8RUpcXvsL6
	hr+mK74Z8hjyCa/HCwemHwgPffW0V0uXrvJ4VwQUYrQVJcXrIYplYuKPf+cGPpVWoxzmKUDhkg+
	MLlYME7gx/+FN28hO53BzwLtAgMKyx2UTrVWobvKP4mXX9wBmjH0Sj7vrUFPGO3aneHT0uPfOTf
	vsjswtQKxIGCj/2qedd1wQe/UnWjPw7l1fe8iBXZPvt99qkU8GrGeYx8p3rP2OC8RyMWn056S5C
	lzEKzUs+AMnj8OyUizB6fejzMiemxEUfnjuKey7wfVuFEQuDnmTZAbx7E1z+EkMW6bAQpxVtWFt
	X7HAaSluqixoQFi8B7DSWgWmRNpgGvwNuNvd+IYtwT++EGLCehgLnA+mZWqNbssyZFjs1lVi1LA
	lL/wRNo/wcg/4wO8ihRhMut4rXPSCZ1HgOvl3obNVHInTCrl2XRJon9fGNdAclh7lYlOFwk05zK
	FHMibnHCNLzYZFmeJCLLAh4M/v1tWheHU9dZ54hJ7RdlIab6AsBxZ8R0T7Ri4UeuteECM+O0e2a
	moCYpNhXiVVDO/uHz89bKJCPAX8Q81XwLDD3ZMyT9eG1dRffiuZxapbhK6fUlwUqNiDdId+zb8t
	2TgJznse/nEoAaFG7/unoGjIZoheTrKFOXNlNDSGqFK5HYfUrqmFrv0yr7ngDWweDdReolLPOZ0
	TolFzqvHV800QdvEsuzTSg6tdGWbHjZrTP0lHdLz8+CvwWnVGZMNATQUJs76Y=
X-Received: by 2002:a05:7300:bc10:b0:389:ad60:9c8e with SMTP id 5a478bee46e88-38a540bcd96mr1752994eec.9.1797386811760;
        Tue, 15 Dec 2026 18:06:51 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm9500603eec.8.2026.12.15.18.06.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:06:51 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2 2/2] pinctrl: armada-xp: restore the MPP configuration in the noirq phase
Date: Tue, 15 Dec 2026 18:06:41 -0800
Message-ID: <20261216020641.12973-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216020641.12973-1-rosenp@gmail.com>
References: <20261216020641.12973-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_180653_118297_EDFCF7E7 
X-CRM114-Status: GOOD (  18.03  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MPP registers are restored by the legacy platform .resume callback,
which runs in dpm_resume().  By then dpm_resume_noirq() has already
called resume_device_irqs(), which unmasks the GPIO interrupts, and the
drivers with noirq callbacks have restored their state, all with the
pins still muxed as the reset or the bootloader left them.

Move the save and restore to noirq callbacks through dev_pm_ops, as
commit f4f1b0746912 ("pinctrl: armada-37xx: change suspend/resume time")
did for Armada 37xx.

Within the noirq phase, devices resume in dpm_list order and suspend
in reverse, and dpm_list follows device registration order.
of_platform_populate() registers the devices in device tree order, and
in every Armada XP device tree pin-ctrl@18000 comes before the
gpio@18100, gpio@18140 and gpio@18180 nodes.  So the pin controller
resumes before the GPIO controllers and suspends after them.  Nothing
else enforces this: the GPIO nodes have no gpio-ranges, so fw_devlink
creates no link between them.  A deferred probe moves a device to the
end of dpm_list, but only a GPIO controller can defer here, and that
keeps it after the pin controller.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/pinctrl/mvebu/pinctrl-armada-xp.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/drivers/pinctrl/mvebu/pinctrl-armada-xp.c b/drivers/pinctrl/mvebu/pinctrl-armada-xp.c
index ee2d8c54ed89..59255ac26da8 100644
--- a/drivers/pinctrl/mvebu/pinctrl-armada-xp.c
+++ b/drivers/pinctrl/mvebu/pinctrl-armada-xp.c
@@ -536,10 +536,9 @@ static struct pinctrl_gpio_range mv98dx3236_mpp_gpio_ranges[] = {
 	MPP_GPIO_RANGE(0, 0, 0, 32),
 };
 
-static int armada_xp_pinctrl_suspend(struct platform_device *pdev,
-				     pm_message_t state)
+static int armada_xp_pinctrl_suspend(struct device *dev)
 {
-	struct mvebu_pinctrl_soc_info *soc = dev_get_platdata(&pdev->dev);
+	struct mvebu_pinctrl_soc_info *soc = dev_get_platdata(dev);
 	int i, nregs;
 
 	nregs = DIV_ROUND_UP(soc->nmodes, MVEBU_MPPS_PER_REG);
@@ -550,9 +549,9 @@ static int armada_xp_pinctrl_suspend(struct platform_device *pdev,
 	return 0;
 }
 
-static int armada_xp_pinctrl_resume(struct platform_device *pdev)
+static int armada_xp_pinctrl_resume(struct device *dev)
 {
-	struct mvebu_pinctrl_soc_info *soc = dev_get_platdata(&pdev->dev);
+	struct mvebu_pinctrl_soc_info *soc = dev_get_platdata(dev);
 	int i, nregs;
 
 	nregs = DIV_ROUND_UP(soc->nmodes, MVEBU_MPPS_PER_REG);
@@ -628,13 +627,23 @@ static int armada_xp_pinctrl_probe(struct platform_device *pdev)
 	return mvebu_pinctrl_simple_mmio_probe(pdev);
 }
 
+/*
+ * Restore the MPP configuration in the noirq phase, before
+ * resume_device_irqs() unmasks the GPIO interrupts and before the GPIO
+ * controllers and other IO drivers restore their state in the noirq
+ * phase.
+ */
+static const struct dev_pm_ops armada_xp_pinctrl_pm_ops = {
+	NOIRQ_SYSTEM_SLEEP_PM_OPS(armada_xp_pinctrl_suspend,
+				  armada_xp_pinctrl_resume)
+};
+
 static struct platform_driver armada_xp_pinctrl_driver = {
 	.driver = {
 		.name = "armada-xp-pinctrl",
 		.of_match_table = armada_xp_pinctrl_of_match,
+		.pm = pm_sleep_ptr(&armada_xp_pinctrl_pm_ops),
 	},
 	.probe = armada_xp_pinctrl_probe,
-	.suspend = armada_xp_pinctrl_suspend,
-	.resume = armada_xp_pinctrl_resume,
 };
 builtin_platform_driver(armada_xp_pinctrl_driver);
-- 
2.56.1


