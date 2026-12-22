Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92895606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 15:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qLMDND+n;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SE39HVHE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=m7rao81lVSAjsTaTLGtRqCGoWIYBZ99+YpjqlWhcgVI=; b=qLMDND+nl+NgKS
	pURreMqjzdFaSVqN/H5mbdenCka9msB1d6YZ/w+T0hSl0+1+3tTSQkpH6XNrMryHGywaY5kc+RhTa
	9fv4HuFdx9t4Z703VS1noHXJLiA6Mg3/y4opAkS3yzkk6+aKi+vArm1Gp0wiZezukQw8VFSbWYWCa
	yi+eLwlVo+e9CiihCAeQmBH9M5w6wq98bOnPM8daNlXGWKt0EihbFG8zoThErPcFf//myXPqiDg/2
	aiXESHD0KOhgpJKie75mPFY/UT42OKtdwujKBpN+ysatIGBypn9Gutyvm5mi6UH2LtjCcpCPr5fwv
	WCTjyDJfhgxhwOjZnPBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1vs-0000000Ax6S-20Bi;
	Tue, 22 Dec 2026 15:37:44 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1vb-0000000Awy1-3FKV
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 15:37:28 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so4986995e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 07:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797953846; x=1798558646; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m7rao81lVSAjsTaTLGtRqCGoWIYBZ99+YpjqlWhcgVI=;
        b=SE39HVHENAjcOZ3olCvuAcIt5A8/9GfCKz/i7VHK3JPVx2E9VHOoQVv65MZusnXOMs
         I9AuZXCJXji/OzLiRJ5btUxogaK+vk3JC2k058DvHxIEs14jLVBCHIgyJ6smVTfzicni
         TH6fNXZss47yJQGjjV/uHSbQkXthYGzPrlV40V5gGXkZBf+nd/QN0rxCq4WYgZbgXooS
         Ndw/LOwmx3msle0RHOBSSlxTDfAZo5iVmo0NtLMf7a5r+6oFQ9PrjWnbOLnK9VAnS1ju
         jLMQBBIzZpZaZXfFvvTgJu0weyqJYeiNM2bvVkmvEws68tvJWbgcdPJiVzv81uczwLEx
         gDdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953846; x=1798558646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m7rao81lVSAjsTaTLGtRqCGoWIYBZ99+YpjqlWhcgVI=;
        b=S2v6paEJOSHVL3Qtcz1lvj/FVh3akU0oimYV7yoaf4anVE7yunfXAlaJTZhSr1EN3q
         WpX4JDHYy+IxLyGjmljC51/HR/S/7vm0bDwrLdCuYNbYZ9yUjqaybENrMgC3N4xTeNYv
         YVtQ3eyRj5XppteX6AoSBdh/agqsX1p17QOlmQLDIFuie42hFWapUklYjGriahQd1kjZ
         1g87pLtuVNersAqRwvyrNRZ78CHCZjmR9y+yzvWiM8rQQpxucqPeuhsnaUG2cjnpkb+W
         RoL7Fu4bW/dpDaKLxApmEupRq70JyzyQ8+TMSCe+lc7+zX237yja///Yr7GqQ/OQqkaU
         9R3Q==
X-Forwarded-Encrypted: i=1; AL+hErENWyuG3dGWKvUL2jnZBOMtMfPL8T61Yo9TgZSwixsUBn8438GvJ0hud3iiiUllevjOd4WS5yB0zkejoarVTeqQ@lists.infradead.org
X-Gm-Message-State: AB4q+uFRuJdS4YwPJ+Wi5A3Fv2Xcgkdxio+NWz7C96olXGx6qHPTDj/p
	Rvg2m3/5SZA24TtG+RdM7Ni5PsAVG3+W2TyWU6dngiUe3k2yny3XkS8+UIk3jvzF
X-Gm-Gg: AZFdTZc6kC8VpxPWkYLjNBPhZvsoCWOhKjtVPS0yk1rxf+XOlDKfxlTPI5oWQImMp7S
	dqCmU7blwnz3UKzkm07uDhbChlEofx7yn+vt2Z/yUUMbsMmw4KeFge6EMZdZZUBE2ABXLpwEAg+
	+RIKXzIJaSnWe+H7HDdvkhxSG1r++aiSxrXlOK3pTWlAuiTo1gYei1mTHVj7IxdWsARniVBYckS
	MIMQc0ga5X3chssqyv34o2ej/X3+98IMJkP8uMl2/+24812hPOTstTtDkemHEFhdNAMO7PXbs0C
	VsQpIjhhHybon4EAEa6oJNZtfdc2JvifPubMc875hDdoXQEnbgLNiU0TQvL6SDjJugtCv9Xl96d
	gGP7JgBT6+TmrS9NcXSqyyFVcIV3lzFAo3vN3HYEIYBy8qSoRtJsxAc7c/OrIoTCW0/5qugE0p8
	1tJu1qT4xvl5fZV9P1hfv6/Ay/auSTRjUct5ipVzyix06HFrvTRhuj2KyGpC8X8BntUpjhxk3+H
	asgFBuNZtuAtksCqkgpLdCaNRBMcHyMdoRZ70RKfngffcd90LD2mWSVEsEbNc7dh6v4fau+lyaa
	uliCmA089rtg76ubL2ITCVJHBSBlLHCxfZia1r1RoD9mYOvmekG+OexAmKmGpdAlK7Lb09puo5A
	TxI/Pzhf048UQ9TJXx9sA0rA72zBj5IPniWV6EAtKzBQbMWAZeVMDwFvbAiXHLTdl
X-Received: by 2002:a05:600c:3b2a:b0:4bc:9068:fc5b with SMTP id 5b1f17b1804b1-4bdcf8bfc8amr46833865e9.17.1797953845894;
        Tue, 22 Dec 2026 07:37:25 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (ip157-104-231-195.pool-bba.aruba.it. [195.231.104.157])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm251430705e9.9.2026.12.22.07.37.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:37:25 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH net-next v3 2/2] net: airoha: npu: attach passive devfreq scaling
Date: Tue, 22 Dec 2026 16:37:09 +0100
Message-ID: <20261222153711.369425-3-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222153711.369425-1-ansuelsmth@gmail.com>
References: <20261222153711.369425-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_073727_838230_6B16998E 
X-CRM114-Status: GOOD (  19.88  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The NPU can scale to different operating state from idle to normal to
turbo. Attach a passive devfreq that will scale the NPU frequency with the
CPU with the use of OPP table and opp-required properties.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/ethernet/airoha/airoha_npu.c | 116 +++++++++++++++++++++++
 1 file changed, 116 insertions(+)

diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
index 4d3195eb00f7..b6ca13d05b96 100644
--- a/drivers/net/ethernet/airoha/airoha_npu.c
+++ b/drivers/net/ethernet/airoha/airoha_npu.c
@@ -5,6 +5,7 @@
  */
 
 #include <linux/devcoredump.h>
+#include <linux/devfreq.h>
 #include <linux/devm-helpers.h>
 #include <linux/firmware.h>
 #include <linux/platform_device.h>
@@ -12,6 +13,8 @@
 #include <linux/of_platform.h>
 #include <linux/of_reserved_mem.h>
 #include <linux/regmap.h>
+#include <linux/pm_opp.h>
+#include <linux/clk.h>
 
 #include "airoha_eth.h"
 
@@ -118,6 +121,12 @@ struct airoha_npu_soc_data {
 	struct airoha_npu_fw fw_data;
 };
 
+struct airoha_npu_devfreq {
+	struct clk *clk;
+	struct devfreq_dev_profile profile;
+	struct devfreq_passive_data gov_data;
+};
+
 #define MBOX_MSG_FUNC_ID	GENMASK(14, 11)
 #define MBOX_MSG_STATIC_BUF	BIT(5)
 #define MBOX_MSG_STATUS		GENMASK(4, 2)
@@ -656,6 +665,104 @@ void airoha_npu_put(struct airoha_npu *npu)
 }
 EXPORT_SYMBOL_GPL(airoha_npu_put);
 
+static void airoha_npu_devfreq_release(struct device *dev, void *res)
+{
+	dev_pm_opp_of_remove_table(dev);
+}
+
+static int airoha_npu_devfreq_get_cur_freq(struct device *dev, unsigned long *freq)
+{
+	struct airoha_npu_devfreq *ctx;
+
+	ctx = devres_find(dev, airoha_npu_devfreq_release, NULL, NULL);
+	*freq = ctx ? clk_get_rate(ctx->clk) : 0;
+
+	return ctx ? 0 : -ENODEV;
+}
+
+static int airoha_npu_devfreq_target(struct device *dev, unsigned long *freq,
+				     u32 flags)
+{
+	struct airoha_npu_devfreq *ctx;
+	unsigned long rate = *freq;
+	struct dev_pm_opp *opp;
+	long rounded_rate;
+	int ret;
+
+	ctx = devres_find(dev, airoha_npu_devfreq_release, NULL, NULL);
+	if (!ctx)
+		return -ENODEV;
+
+	opp = devfreq_recommended_opp(dev, &rate, flags);
+	if (IS_ERR(opp))
+		return PTR_ERR(opp);
+	dev_pm_opp_put(opp);
+
+	rounded_rate = clk_round_rate(ctx->clk, rate);
+	if (rounded_rate < 0)
+		return rounded_rate;
+	if (rounded_rate != rate)
+		return -EINVAL;
+
+	ret = clk_set_rate(ctx->clk, rate);
+	if (ret)
+		return ret;
+
+	*freq = clk_get_rate(ctx->clk);
+	return *freq == rate ? 0 : -EIO;
+}
+
+static int airoha_npu_devfreq_get_dev_status(struct device *dev,
+					     struct devfreq_dev_status *stat)
+{
+	stat->busy_time = 0;
+	stat->total_time = 0;
+
+	return airoha_npu_devfreq_get_cur_freq(dev, &stat->current_frequency);
+}
+
+static const struct devfreq_dev_profile airoha_npu_devfreq_profile = {
+	.target = airoha_npu_devfreq_target,
+	.get_dev_status = airoha_npu_devfreq_get_dev_status,
+	.get_cur_freq = airoha_npu_devfreq_get_cur_freq,
+};
+
+static int airoha_npu_devfreq_probe(struct device *dev, struct clk *clk)
+{
+	struct airoha_npu_devfreq *ctx;
+	struct devfreq *devfreq;
+	int ret;
+
+	if (!clk || !IS_ENABLED(CONFIG_DEVFREQ_GOV_PASSIVE) ||
+	    !IS_ENABLED(CONFIG_CPU_FREQ))
+		return 0;
+
+	ctx = devres_alloc(airoha_npu_devfreq_release, sizeof(*ctx), GFP_KERNEL);
+	if (!ctx)
+		return -ENOMEM;
+
+	ret = dev_pm_opp_of_add_table(dev);
+	if (ret) {
+		devres_free(ctx);
+		if (ret == -ENODEV)
+			return 0;
+		return dev_err_probe(dev, ret, "failed to parse NPU freq thresholds\n");
+	}
+
+	ctx->clk = clk;
+	ctx->profile = airoha_npu_devfreq_profile;
+	ctx->profile.initial_freq = clk_get_rate(clk);
+	ctx->gov_data.parent_type = CPUFREQ_PARENT_DEV;
+	/* The governor can invoke the callbacks during registration. */
+	devres_add(dev, ctx);
+	devfreq = devm_devfreq_add_device(dev, &ctx->profile, DEVFREQ_GOV_PASSIVE,
+					  &ctx->gov_data);
+	if (IS_ERR(devfreq))
+		return dev_err_probe(dev, PTR_ERR(devfreq), "failed to add devfreq\n");
+
+	return 0;
+}
+
 static const struct airoha_npu_soc_data en7581_npu_soc_data = {
 	.fw_rv32 = {
 		.name = NPU_EN7581_FIRMWARE_RV32,
@@ -699,6 +806,7 @@ static int airoha_npu_probe(struct platform_device *pdev)
 	struct airoha_npu *npu;
 	struct resource res;
 	void __iomem *base;
+	struct clk *clk;
 	int i, irq, err;
 	u32 val;
 
@@ -711,6 +819,10 @@ static int airoha_npu_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	npu->dev = dev;
+	clk = devm_clk_get_optional_enabled(dev, NULL);
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk), "failed to get clk\n");
+
 	npu->ops.ppe_init = airoha_npu_ppe_init;
 	npu->ops.ppe_deinit = airoha_npu_ppe_deinit;
 	npu->ops.ppe_init_stats = airoha_npu_ppe_stats_setup;
@@ -776,6 +888,10 @@ static int airoha_npu_probe(struct platform_device *pdev)
 	if (err)
 		return err;
 
+	err = airoha_npu_devfreq_probe(dev, clk);
+	if (err)
+		return err;
+
 	err = airoha_npu_run_firmware(dev, base, &res);
 	if (err)
 		return err;
-- 
2.55.0


