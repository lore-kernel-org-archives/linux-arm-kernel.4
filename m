Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A6A606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 06:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E3v4OyiF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SSQNGGI0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IMzzln1Levg/sAktRkxJQAkuuVCVOozzAHUtI4/FXTc=; b=E3v4OyiFBM5WmR
	LH4/KvGhQ09KHpN5d4Tgogm3uSgXGOLZ8w1GLq88xxYgIhTXzZ+cm1sq2FdSyHxTSsx7sIcebXTLj
	pRYxkKLF0uRSuBwwxhtC79jiGDdBL2q6WVHSqzggS/kzh8UvTBfFUNPjgfC7B6H2mWQkWOB1kieRs
	SpTwiNSKj8DGIJnxnpDrUShtiqiJu8fIR3F9QhNxE1wr5CekCPxity8p+WtA6ZtGX0B5Vv+l7JTBi
	EbQZ8uHpnqNN4x4OTWuyevKoLAszx/Dj+qqE236UZH8WDDbmf4uNn7dnGrj+bEVCpzklC6WTXbZm3
	NBrj4ioNgYfvG6ckymDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMih-0000000Gmry-06rn;
	Fri, 04 Dec 2026 06:24:35 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMic-0000000GmmX-26mN
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 06:24:33 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so1491815e9.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 22:24:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796365469; x=1796970269; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IMzzln1Levg/sAktRkxJQAkuuVCVOozzAHUtI4/FXTc=;
        b=SSQNGGI0m9aoVHfcv3Kt1+DbgYJJMQIQO55psOANbeG8+DVFIZCe77yJQQvx0aCpGo
         lcm8pKWiEVSb+ZKsMPIi3aYJVaAXWRWOvz1bvoi9jwJ6G39PaNRg6qR8yCgZaNDsfnqQ
         0EK8GW84VV0d5XYK2IhPBcMm+UUitcJZMRWuAjF9joSmAPFJ2mG/jN52Q/aid3BK4lme
         AdpsJvRa3yNSQTIUHQXwD19huds4gcZ9LQW7uRMnkXyy1hT9AfBBLTkEwSFgDlVilbHH
         2SMec+t1ktCAeB0qxiKWlF3nFHQJ7ihng4Kkt6gElmTnQfCay+BrsivbhHzMFm1qQeoZ
         MBbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365469; x=1796970269;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IMzzln1Levg/sAktRkxJQAkuuVCVOozzAHUtI4/FXTc=;
        b=HAlNgTMmpQJn45T1i+XVvTusei4VnG23y44FGwMdy1yPreTTmKTi19mf7XgQeSES8o
         FijCqLMxlUPNDrYlRrcm9lhwNbW7/142INd31uLeI+3P+g594XlKJNaeZg9Bnh2O60tr
         oj+7ljSdHNE2jukWPttnZ3ig1N85evxT+lRONIG5tRT2e/kn59bAZ7Gcg8AgAjD92ALR
         e3MXg3wMbL6wLtagdBRnwyhn5qN5edlfA+6n8I4JXJa4waKzrVQuz+YnJUhYhks5WwA5
         Oi3Ukn1qCqpYuUf/BkPWqO5sWb0rb6w+uH/fmHCAf26Y6a8yDA2rfQnkHZMH/2MkUM9S
         i0lw==
X-Forwarded-Encrypted: i=1; AL+hErFTbtEgQrUXozO8JHfKt00qnoZIkTkdyrFi85q5hbY/FPKV1dFOJVzB5athCxalH5J64DayGHqvwPX2zbYMNeGL@lists.infradead.org
X-Gm-Message-State: APuU4Z91e3Ea1OPSKcBUrKK4lsfABv9dj/WKvnAf2+n9yJ9dbbL0mdqP
	zBVdH3aBmkA6M1HAJ2ah9cEViTgCUqQn5zKCvjHVPU6hOLcD+H3nyn8=
X-Gm-Gg: AZFdTZe6h7w1Py3g2dKNa3oZpbOznq+EHIjVXfG26wLh1NUb7t6LvibJkzo6R5It7Vh
	l/1zuUbBFzFEN9YJGMWqY2giysT+uX3Q6aLlTIuO1zPwMo9MOGH/smRVrKcF08iqG75binQjP61
	7is5UDwRlhm5Dmwjrxys4E5hBvpxqnNl+DBZ6VIwmtwJuwzfBTiD4sPiY8KmwSsFNgxgxukasfI
	qedKHglg8gXEzinA8G+pmdBQ16fQlsOZBoCO/HY3Uxw5AkxRqnY389G0MT3/LqC8BQAn5BkpWZo
	YqjHDdvuuJUmLCB60+InSk+KfEfzUvsEZpPSPI9r6Mon40+Zin0LpQGIVbh/lMN+5tR0q76dK+S
	ygysuAoLJ5unqPyG1xOYTjh1vBSBTJsGgmkvbUCZDrxBemX0Ds6+OgjEc3cRj7b2yVh2SLa+7B4
	6C9OapUMI1GZ8TtZtgqdiimgtN8uQcZa6ygVDn/m4RGt3Px9pfOZcHvOpApaZVjmI3JV/W0WJZ4
	Nhhby1gK4+tymiidD+C0YUYqxlxRlLRxFfy9nIERlsKJWPbdCRGqzL3PDAj+SFhF7LVP8QWWRyU
	ZTvfVA/s9txxKQJuUkNWOfQR4eEdIdl97x3+krhKxjsJ+l8tnFOYk5wn7fRlijvkHG9yOfk02wA
	skaRtFJ6/+Hs=
X-Received: by 2002:a05:600c:8b48:b0:4a1:dbdf:17a8 with SMTP id 5b1f17b1804b1-4bbeb6ee379mr16481705e9.2.1796365468544;
        Thu, 03 Dec 2026 22:24:28 -0800 (PST)
Received: from localhost.localdomain ([151.43.68.108])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm3271445f8f.54.2026.12.03.22.24.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 22:24:28 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Sandy Huang <hjc@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Damon Ding <damon.ding@rock-chips.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	iommu@lists.linux.dev,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [RFC PATCH 1/3] iommu/rockchip: Report the reserved regions from the devicetree
Date: Fri,  4 Dec 2026 07:24:08 +0100
Message-ID: <172d332977751cca112c89e91aaff8f3ab71c1a0.1796334467.git.pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796334467.git.pavone.lawyer@gmail.com>
References: <cover.1796334467.git.pavone.lawyer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_222430_709208_ED4A3AFA 
X-CRM114-Status: GOOD (  18.49  )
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

The driver has no .get_resv_regions callback, so a reserved-memory node
that lists a device in "iommu-addresses" is ignored: the region is
neither kept out of the IOVA allocator nor mapped 1:1 in the default
domain.

This matters for the VOP when the bootloader leaves a window scanning
out of its own framebuffer. On RK3588 the default DMA domain is
installed on the VOP MMU as soon as the MMU is resumed, with an empty
page table, and the running scanout faults. On a ROCK 5B+ started from
EDK2 this shows as

  rk_iommu fdd97e00.iommu: Enable stall request timed out, status: 0x00001d
  rk_iommu fdd97e00.iommu: Enable stall request timed out, status: 0x00030b

Use of_iommu_get_resv_regions() as the callback, so that the core maps
such a region before the MMU is enabled: the probe does not touch the
hardware, and the page table is first loaded from the runtime resume.

The driver is devicetree only, and calling the OF helper directly,
instead of going through iommu_dma_get_resv_regions(), lets a consumer
read the regions on 32-bit ARM too, where IOMMU_DMA is not available.
The default domain is not a DMA domain there, so the core maps nothing
and this patch alone changes nothing on 32-bit ARM.

The IOVA space of the driver is 32 bits wide, so a region above 4 GiB
cannot be mapped 1:1. Nothing checks for that here.
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b142ad..757532a86975c 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -20,6 +20,7 @@
 #include <linux/mm.h>
 #include <linux/init.h>
 #include <linux/of.h>
+#include <linux/of_iommu.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -1204,6 +1205,7 @@ static const struct iommu_ops rk_iommu_ops = {
 	.probe_device = rk_iommu_probe_device,
 	.release_device = rk_iommu_release_device,
 	.device_group = generic_single_device_group,
+	.get_resv_regions = of_iommu_get_resv_regions,
 	.of_xlate = rk_iommu_of_xlate,
 	.default_domain_ops = &(const struct iommu_domain_ops) {
 		.attach_dev	= rk_iommu_attach_device,
-- 
2.54.0


