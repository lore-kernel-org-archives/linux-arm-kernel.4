Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F65606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y9lFBZzo;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tDyy3G9I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=; b=y9lFBZzohr67+X9O8R14PHAduZ
	EEsVedLG5ypvOGl3grdcRD38KfnQAaaDWJ5iYSy+VTbPAYAnnDYuWW9/28L75Sw+Ed0Xmr//SPgl1
	681nWRh1SJNAZgItUw8LYSAG3I6oFrt9zyIE3Jkcrv6voPsYcKbyGfLqSRQaYj/cHnOsWrPf7vuZW
	6ScJN0LOyFZAArZD2PBJFl2sd0eQOfVw/l1TflC9O/Sscu5WIwG82MqjMWBuv0FsgJNJ6z862QA/Z
	lfjxHSl7/FiIbf99Fqg7SnCP2Mquu58SxMwWK/VMKZbulJKt23N+56j9IRHcCWrNJUSagvnNZn+UH
	NFGOPwUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdljG-0000000DF9F-0Z1a;
	Wed, 16 Dec 2026 09:55:23 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlhm-0000000DDPn-2OGE
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:53:57 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so12780595e9.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:53:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414829; x=1798019629; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=tDyy3G9IaUhLi+BGWaa68jbInooUEr/pJPVa8oan6YQoSBO45BSoEhouW4Twv8VXQR
         XuZVZu5ih6oDk8kcPJv41YfkUZIuyyhj5ChCgTUqHzZWK/MWQPC/bWpqQZ1wJPRqgywA
         ndkCt4r4V9KSHZvH/pvzSM+S5ui/jvThZm81gNJoFkDIUnRjwZmJT3qxs3Cs2KTGaWSP
         6ur175xQuvmeLvRAL1IqWOXj+D93+9M8G0NKVdl0WDxkxillABxwcYHJQt8i6OkxT2bK
         shOegbttjGJfQsalyj8kGmSsZjSX13IMiOIiDlQSw61vfsbMcw/j8OtyFWM7nk51uGF+
         Jr2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414829; x=1798019629;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=qQZPPDO5wznxKImbN/VmPT9EcoERqvdmMjPXQXC+5MOlcLJmXwbOfx9C0Hzs0kBhVT
         +cOPSAujfaxusqRu6vRkS1j7eQRBd2aZYxJxxjKc4IgqrADB67ifJweX+OEVXxecDLWx
         Zz1Ob4oRC5IVRb1qF1/xLlQ5fz7Bs3+GCcyBO2Vwf+lNiLfL4719yYKAN/I7lqVf3jXY
         9IqHd9X5tpSwse3UYne0/0G0RI1V/6hXL1+ojIGwonKUCCPReyYehvlYTcBy72IQTelk
         peqnn9AGX/iXzwPPgwytBU0b1po0WnuiaZxEXtVyp8sciTT9QcL31+uwaukFgqG9L6zn
         kxJw==
X-Forwarded-Encrypted: i=1; AL+hErGZbgkSdszknAOG0g5ExrLP3F5NdAXRTgtS6qdJI3CqxwKoLbgx7x3BgQ+feWerAJKmjhI8kMknHZziMSBrdkHI@lists.infradead.org
X-Gm-Message-State: AB4q+uGNvCSpsF7MNOxG1KxV8cqeZqUsUghiKaegleA0L9kLm5wBB+G/
	Xw/nD+G8lySAIXWmYR4uy8ti9sIuyq4BAfmYw8Ph6kqowMcopaTtnrNR
X-Gm-Gg: AZFdTZdjzJglWd3xu57Zx7RGgJ3aw3/b58dJbn2dovvvJrmxS8tj27gJbd4SkbRN4z8
	CM18duSeq84EU/UPAnnB7XN9tNXHHBUL05hv8AGr+b2j7sjnG8V7i6uXws42wzOe5WuUdkFPIad
	m7Y/uYZx4bnpkenIDgt479Cqf9mzynNiIQ32SImLzKnICCkl0ovReuz0KfzZpz3vUYU8XYUxgEm
	WwKkUjIsVciFSGulUM7JZysEqJPGTEFGBbPSPHoTzLFQ4ifhtmc4E9ecJji4OTd2CW9J1Y9JPHV
	iKUHaOH9gPf1CYeXglTLfKLgHFDWWTickOdFiSJgnM9m9eJ2xnry9KIN2awNKLIgmxTb4Xm0lrp
	7D1p2sEPC1PVcjPfnZ96EfXdW+vXX5Q6ra1tUrpij22/QcRyIIcH0oZSc9BHdMlmWgvo6DTd/fr
	MKkNiGNhhAdlppS8uqGeqvedm+QE+u0FLesqkpUWXstpRDUoeNhYUv/qTWA+wqUwnFvF1ZZwlje
	FpnEL95ltQqqmxicja7NDO92oYgQXG5fVXxHs+BqX4pNgj75f7+fJSJtgraV+vT+VBRjLiZ0LXv
	W47DmqVRI473kt+p4NrhZ3D/BNWnHsK74ySWqR/TAX2aq72E2lPE4ELEv3u4+00XgYjC2Gv4ZHU
	nGuiEx2v0YPHuPiUQ26xRDw==
X-Received: by 2002:a05:600d:8401:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bd936cfba0mr26651075e9.34.1797414828630;
        Wed, 16 Dec 2026 01:53:48 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:48 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 07/13] accel: rocket: Add RK3568 SoC support
Date: Wed, 16 Dec 2026 10:53:37 +0100
Message-Id: <20261216095343.2504526-8-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_015350_792352_092954E5 
X-CRM114-Status: GOOD (  14.45  )
X-Spam-Score: -1.9 (-)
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

The RK3568 has a single core of the same NVDLA-derived NPU IP as the
RK3588, with a 32-bit AXI master.  Add rk3568_soc_data and its
compatible.

Unlike the RK3588, the RK3568 NPU's compute clock is a PVTPLL managed by
TF-A via SCMI; leave its rate to the device tree (assigned-clocks) and
later to devfreq with an OPP table, as on the other SoCs, instead of
changing it at probe time.  The NPU works correctly at the 200 MHz
assigned in the device tree, with the power domain doing the power-up
and NoC de-idle, so no driver-side clock kick is needed.

Powering on and de-idling the NPU NoC are left to the power domain
(genpd), which performs them when the IOMMU supplier is resumed, so the
driver does not poke the PMU directly.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index c2de13f6f..ac38dcde7 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -253,12 +253,18 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+static const struct rocket_soc_data rk3568_soc_data = {
+	.num_cores = 1,
+	.dma_bits = 32,
+};
+
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
 };
 
 static const struct of_device_id dt_match[] = {
+	{ .compatible = "rockchip,rk3568-rknn-core", .data = &rk3568_soc_data },
 	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
-- 
2.39.5


