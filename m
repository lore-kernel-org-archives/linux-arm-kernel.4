Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 668CD606A323
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 07:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qft27FvV;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=XEe+AE84
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Date:Subject:Cc:To:From:Message-ID:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Gbp3LWZGC40CqoFynxeakcvagdw0q4Ski9XSwlpLUyw=; b=qft27FvVyqsQ7U
	NPdxaGAAG4rhB2zKFgkclyo5/2xZdKps8Ps7hh1+KzTk4qLknwElU77q1pB4IEd6G3yDthZO7nRN7
	rTC/NVtNeZuue1aT0LclqInY8ok8U8pod4m8832+NCtphep2UsoO26D0PApudsyCaTzUruZ7+jS5O
	BxP+CAd3Ia7k0GwKfijkD2ogrKZoy87J+Bk4PFQRZU/ynyCkGtFxgGv8rUk+PZs0EC5ZBXcV+KICI
	fnIQR5TdfXLEocrTcMRmp+iq/lZblE2/eZxFGw/pFAdtx41hxsVMVpMbENFAWxYvDGUiT7x1FWS3e
	UThQwjmzqgf5dQ0eeQ3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXZ74-00000001dgZ-32Qm;
	Sun, 29 Nov 2026 07:14:18 +0000
Received: from xmbghk7.mail.qq.com ([43.163.128.47])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXZ71-00000001dfW-3OQx;
	Sun, 29 Nov 2026 07:14:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795936453; bh=Gbp3LWZGC40CqoFynxeakcvagdw0q4Ski9XSwlpLUyw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XEe+AE84/p2Mq0UptQR7WbRDzXVMk9fQ9fkh5+N6asnRpjMvgu5KW3GNDkXsA+YjU
	 mATMJjcekjxD4ypsOPPQ4fFrZofyOv49B2snpnbB0FLuWiOKUpwpC4Yy8zYRTSu30i
	 2ZNMXpaULn8xRUWWIDszF4A+3dmfY78Q0UGb0BVk=
Received: from radxa-dragon-q8b.lan ([2409:8a7c:822e:e151:387e:72f8:fd6d:7686])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 3839D4C8; Sun, 29 Nov 2026 15:14:03 +0800
X-QQ-mid: xmsmtpt1795936449t3uqnlnop
Message-ID: <tencent_17B4819AEC459370F0ED840B6B3CA378D206@qq.com>
X-QQ-XMAILINFO: MRMtjO3A6C9X3GDSrfgDjA1Q+MjWELmHfE3XaObN13P1Yii78r0iCIIk65HvDX
	 AxusP3F1nPrf3c8qFLgK0SCKR+lLDSl23CThqJTYDcpnX7VitNuXkKZfmuv68AdiuJxJFzMcSFWw
	 Kp00tdhYppmxfvVkoSQg/fVe/7UzYWwbwxZyKnM8AaKBYnEQ/y2lQnZRF0D03APHo/3YvBpAw0RV
	 lEHF58nf2JK6UnSF9eZh7IdrHbudw5VRSB4WBb9GjRUWps4MQEDcaRaZYqND27EdPZVubmKIJVCL
	 37BRCwtEubGJE4LEkKVdlxvVwKLg3qL0ARF5q68zw4UKFkAJNWQxHkHVqh6Jj2va8eeNHqllpdMv
	 PNlQFXjZyzE/62vWA3U+B0W5x3+YpSqkCgKPulaw2e4V8rWTdM8w9zxwuKD2NtRKmYzGqG4vunGW
	 k0c9i5XMgHeF99J/yIu6pBcGSSiw2T0fAKhZQjjocQuGT+rpQvZQizbApKM48iHbvzksszcHZlBd
	 Ay1nV45rBrsrVrD/xRjo+9D9UtmEKr0aCxzYZOZp04jreSc4RGv2HrIjkcjlaEomDcwNLg7t0eID
	 re5mEHxEIa4cYznfX/itHch1xtEUvj0ke3Y14Jc5jJ3KnGfEdXZYDW11Zxv4QLvWdt9g1UgKP5X6
	 kPZNKLcgB9UN05JgOFXLjLpZUO+0U4mMKEHB++fIWxC2HwJT7pFk4zOJGeSCWIlw7710qz6mgNDB
	 xESk1uI3XEQcYnkcSzH39moq0hc3Q8iFLAF9T04TZmB66gzrf84oypxCWDkwUJjvEKg7bCUKBIaP
	 A8FuV+6OplhXVbVhFrUIf/4kJIFXZsomw/yu8Ue051EPyy1FswQrGqAZkkdGDvVWhHpkLi+pcKK0
	 taiBUfAVJ7rZ1XZRWsszgmLDb21pri7qiXKLfdGmCqyTFtk19BPtlvK3eEd9M/8qLBj09/yMaFFw
	 vBWAno/7R+Yk6uoMrpOUDk2gqy9MFzzxqxw6OUe282oD8NJAS/e/+xWq7QLhcQQjqChbh/waSC5n
	 nOeOQ4xJTdPIeV2PjRBOxuiWF5PKEp6xCFRCDuBe9T+cCw0Ya5gM8CXy4P5g924aFsh+eUX+SAQV
	 tFMlkU
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Abduwaris Nurmemet <daabu@qq.com>
To: linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] pinctrl: rockchip: program RK3308 I/O domains before SDIO probes
Date: Sun, 29 Nov 2026 15:14:02 +0800
X-OQ-MSGID: <20261129071403.4890-3-daabu@qq.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129071403.4890-1-daabu@qq.com>
References: <20261129071403.4890-1-daabu@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_231416_202754_A51BB298 
X-CRM114-Status: GOOD (  16.15  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RK3308 SDIO controller is only reliable at 50 MHz when the I/O
domain feeding its pins is switched to 1.8V.  The generic io-domain
driver probes after the MMC controllers, which is too late: the SDIO
card is already being enumerated, so the bus either fails with
-84 or stays at a very low clock.

Program the domain selection from the pinctrl driver instead, which
probes before the MMC host.  Boards opt in with an io-1v8-domains
bitmask property on the pinctrl node, where each set bit marks an I/O
domain that runs at 1.8V.

This follows the approach used for the Rock Pi-S by Brent Roman.

Signed-off-by: Abduwaris Nurmemet <daabu@qq.com>
---
 drivers/pinctrl/pinctrl-rockchip.c | 37 ++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/drivers/pinctrl/pinctrl-rockchip.c b/drivers/pinctrl/pinctrl-rockchip.c
index ba47b6f..c9c888b 100644
--- a/drivers/pinctrl/pinctrl-rockchip.c
+++ b/drivers/pinctrl/pinctrl-rockchip.c
@@ -4761,6 +4761,40 @@ static int rk3308_soc_data_init(struct rockchip_pinctrl *info)
 	return 0;
 }
 
+#define RK3308_SOC_CON0			0x300
+#define RK3308_SOC_CON0_DOMAINS		GENMASK(5, 0)
+
+/*
+ * The RK3308 SDIO controller is only reliable at high clock rates when the
+ * I/O domain feeding its pins is configured for 1.8V. That setup has to
+ * happen before the SDIO controller probes, so do it here from the pinctrl
+ * driver rather than from the (later probing) io-domain driver.
+ *
+ * Boards opt in with an "io-1v8-domains" bitmask property on the pinctrl
+ * node, where each set bit marks an I/O domain that runs at 1.8V.
+ */
+static void rk3308_io_voltage_domains(struct rockchip_pinctrl *info)
+{
+	struct device *dev = info->dev;
+	u32 io_volt_select;
+	int ret;
+
+	if (device_property_read_u32(dev, "io-1v8-domains", &io_volt_select))
+		return;
+
+	if (io_volt_select & ~RK3308_SOC_CON0_DOMAINS) {
+		dev_warn(dev, "ignored invalid io-1v8-domains\n");
+		return;
+	}
+
+	ret = regmap_write(info->regmap_base, RK3308_SOC_CON0,
+			   io_volt_select | (RK3308_SOC_CON0_DOMAINS << 16));
+	if (ret < 0)
+		dev_warn(dev, "Couldn't update 1.8V I/O domains\n");
+	else
+		dev_info(dev, "1.8V I/O domains assigned 0x%03x\n", io_volt_select);
+}
+
 static int rockchip_pinctrl_probe(struct platform_device *pdev)
 {
 	struct rockchip_pinctrl *info;
@@ -4824,6 +4858,9 @@ static int rockchip_pinctrl_probe(struct platform_device *pdev)
 	/* try to find the optional reference to the ioc1 syscon */
 	info->regmap_ioc1 = syscon_regmap_lookup_by_phandle_optional(np, "rockchip,ioc1");
 
+	if (ctrl->type == RK3308)
+		rk3308_io_voltage_domains(info);
+
 	if (ctrl->type == RK3308) {
 		ret = rk3308_soc_data_init(info);
 		if (ret)
-- 
2.47.3


