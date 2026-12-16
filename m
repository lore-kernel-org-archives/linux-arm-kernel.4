Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4986A606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jlr/Y+Op;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E0xjDMm0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Cds43oze4SwCK5e/PNaZWjSivYMyehB3Zo8i75HVqxk=; b=Jlr/Y+OpG2WItM
	Z05YOssySeiX4xkwv/dlwZz4zu3o96Uxvr1S65qmWWDjs6dP6MLb75h4KOdgoXmhey4Fwu27DMY8y
	J2+iQ0kYhib2WB13lFZi5z61nQttQfvEr744gXTlVSzYACvgPvU0hgeRq8hPmXXog6bau3rMl26D9
	ocQkf+P/wYbWc2qV4FyAoT3j6k58gtruQ8awQKVzlE/nVgMuL4KteIyIdOjtFEYn6AmLRtEi5ohFt
	yzOnYVRN3nuM16XFDRhQOp76osbIUxR4DmwbkkLau2eh9CcJ/k/CGzY0X+lzpy7WDu8Nma+XvLl7v
	4P98AYgyZApII80E9Oog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk7G-0000000CuAa-3At9;
	Wed, 16 Dec 2026 08:12:02 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk76-0000000Cttl-3AeE
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:11:54 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4ea2128ddc9so535546f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 00:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408711; x=1798013511; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cds43oze4SwCK5e/PNaZWjSivYMyehB3Zo8i75HVqxk=;
        b=E0xjDMm0+IsVYXScG+lZzCHUQD/9kNwcT/g2ortYXZvXguK3u6/J9hRLYt9r+mAFUN
         CTRQdz2HRSnmPqYIlwPahMRw/0j4pqeB4N6jG+qgnlYEJ3tGBn4+v2GmRn+nUDxmaUou
         EuP39vY/7qi4OHJ96BGD9TRfKyCI1DVHCcrXFGiu+ATvb7nJgelOOxDvxDUOQrfCzuj0
         INUo2ApRSlTu+4gp50328WjkXe3eQWafwrvSYgalvKQA5UJoeWcnFFZbfrXIgZKcuvU8
         SyDRTJCztSJQc2lqOdZKpWyRST9kIVRxwnvAlmf8Jw3PFFuTPDbYh4u7nW8l1QjgtmlA
         2lrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408711; x=1798013511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cds43oze4SwCK5e/PNaZWjSivYMyehB3Zo8i75HVqxk=;
        b=wmGGnryKUSXBHqY+SVBbGR6J671MwwmuXl1Qbccb/wCB0kbaC2F49Gv5G2/XCYci8C
         GKSQVgyFGH+JPK9627uFcgjpdM+ugcKfnGJidTn10AZunn+8gFiLX3Z5DOEnpl2R7Qs6
         3aja0uD37UElwwF5RTiWE8NOo1s48Kmo7hw48z9qSkPCMGG/9mELgd3MU7ny/kvX/1Al
         ScI971grnrX6ABz54Lxfwfhqk3LD2fo4F4ADCD9JYZyz0XXe8SiiwADiHUM/B6wSDkyu
         adfNsVENdNcDaDhjCB3GoXM+xMvqC4clPtXCtRIjDH3s6DUl4SBf9xWoVOJao8AiqYwQ
         6XGw==
X-Forwarded-Encrypted: i=1; AL+hErF2WCc/NUJXvBY0YfMrZy8xz7noq3GBW0FS6gzNGHOnII7wIr8DzBBQm3+mUhTsNHtW9x4nORcLrHDgzaPqdVmn@lists.infradead.org
X-Gm-Message-State: AB4q+uG5RKzAod3ujDekgjBL9CVVL6D9K1FBGzGt3woX6leKZh7ofjqc
	Dj4klYg+U62RQT3LJglrEUDGxlmu0IiiEVQ5Sl0QIKg0Ewfcq3w9D7sy
X-Gm-Gg: AZFdTZeuyQjgJYEZjn76eOYe2TDcG6gI4iRcCdmr8dtyqKIlNwk7wTwvsGLhy2SbkBI
	e/WzPulPI1pgbdyVj55XuVGqo5k8GAfdPxpU86wfnX5OMCEkWayMWP+eGsiNNqAChd738e2QIwG
	W+OAB/MNcn7IIi2mvm7O6lcsy9gpI87q8Z5LBA44urUAxkurKsP+CMudMV2Us3EWd2DOr3ii7qH
	XOTmLZLyOJQy9tpZmMYQeDrQdthTwPL+qBIas497PG677HcXWNVBK8ePeeafBf+TD+T4Hc7iZbM
	srhJ9PU6IwAvt6Xn89lknBy44aL8XHseRyOmEDuW8QMM9v5UyzkArX7ePU4eloIAkdmuohaMI/+
	tV6b4ZiZLUWhX7qKMwfQ2gDfj7YnyZMoZ8cZwV38of5qyKDbYiXJK7C6/OmBBd4/XbLb9lT/dIw
	N6D3B7BgnjiAmDuYn9zgmgjAr1HROrbiU8XiBAMUVZNN2caQmQ9N40eGEziZNpmqphBs2mlmURb
	Igyxocwy49NaPm0hZS34cX74A7LViVsQOjkQBQwP4mJnC9iV8GiTakooVjTxtEaolff9Rgbih+l
	s9gYfFeWYWVQgr0w9EPi9lPc5rO3QSPsVJktdHbSP3QSJJgG2r/bIR4ejQx6mxucdifq/q99QvP
	gLgcfTpgVeYl0XEOt46Ys
X-Received: by 2002:a5d:5d81:0:b0:4dd:cb63:db6b with SMTP id ffacd0b85a97d-4ea7f94e40dmr2828026f8f.42.1797408711070;
        Wed, 16 Dec 2026 00:11:51 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:50 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 07/13] accel: rocket: Add RK3568 SoC support
Date: Wed, 16 Dec 2026 09:11:37 +0100
Message-Id: <20261216081143.2332759-9-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_001152_845838_65451314 
X-CRM114-Status: GOOD (  14.70  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Midgy BALON <midgy971@gmail.com>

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


