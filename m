Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49396606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 11:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jJxodzok;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NZkmBvap
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=456ChJeCMVz9kkw/cTy8SurIDU8luN+oBSy9OrVhj6U=; b=jJxodzoka6EJNxpE6omVW5XFXf
	3o/exjSygdd5NoX7nHVqra83mQvQRIgVwN98aaAlOIqrE8ERx/FToet3m3h1PjtmHwjrPbhYeeOCX
	RyOL8aayGQZF7mN5fTcP8H17GPwiRGZOmpzboPKnY3Rxc+ousD4pQBePpaOLB0G1IOXHEmgekE1GP
	d53+iIaDQC2btQuYz5ca+/dE1hMPjBee7rAmRwENUeA5O97Zj+gAmYdzPoRcBp45Lnoi6kn7rntGL
	hOxwTd2LkFe8c7yePRdX7xAD/akaHqZRc3h/Gbaa7RmXTFevVU/ZlbCF+Gy/FB7/Pheh4Z8gqBpG+
	LRjwhBPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRBz-000000005aR-1naj;
	Fri, 04 Dec 2026 11:11:07 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRBu-000000005Yl-3EkL
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 11:11:04 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-3874cf36e63so1056984eec.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 03:11:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796382662; x=1796987462; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=456ChJeCMVz9kkw/cTy8SurIDU8luN+oBSy9OrVhj6U=;
        b=NZkmBvap8572iXkFJLCb7bihcVWFeHmdathlnJn4ChA7hbe5XNTKxvhtWoM9xQbKCh
         3r32abbxdRvycG6rnpNDZ+sfOUdsyJ2S9SHYqdQlzB9wurD0B06eqyUrkEsFley4j1rs
         juOy7Fg2YL/+8XQp/xvsv4uVM61mcILLesPcuYLGMjW0NEmYNqw/41zdGMrfrHJBVrjp
         CuPlzuVtSvzDBersv7IiJltIKun2JxSOo9SR3b9xg6YOBKlCjv0x2ehQsQwPMY/juyfi
         JIVX/+7XXqQ3E8re/3K8ktgzYH+JQ8uJDpzwZPzvAxE7JfYY/zxKUZzlKKOBCTQ9jMKy
         /CkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382662; x=1796987462;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=456ChJeCMVz9kkw/cTy8SurIDU8luN+oBSy9OrVhj6U=;
        b=gj/VIlXXoWCcXmAHOKwBmpG17bYxxdxF+pQHQFNV/J/Oz5CUR2HAfZvrn8B+7ukqSD
         moW3g2wHujcKb0Wounu5SO5NJ+GD/i24k88LDhu8gGY8/RA1F2QqeZjYy77ZAr4p+QZY
         3Scctrdmpx+GwWjW48SVgFwXmVfTR++hOtYLXMclXV1+V3o+ZGYJ4Kx4RkleEZ1EVe2f
         s+DSvonHwp2i8L8a/4/ckcZGNbr9cO4ncvB5eQOzWG8U0ZLU96fbNA1QEf/BhYZtJgaN
         iJguUYrQHuMsnQPcAJqGD6kvKoJMFuViOwmBMys3Rzeb/S3UI2r+lk6rS4LEO+R96s4o
         hMHg==
X-Forwarded-Encrypted: i=1; AL+hErEN/xpzbSdApwz5ZXY3asjJDa+pE0s6X1ykdmeItHPBq05VIbmyAdjvXZ3/sCYDteuMrhyDR7QB2AVwCMOqop8Z@lists.infradead.org
X-Gm-Message-State: APuU4Z8M3mDpFgmJscNuMPhmBEUluo0FivWkV6P8NQBO+QOYZkBDFR/5
	FO13bx9/Fa1DDkGB1FtDlKhbIGz8qdl7W6scVgyNdw0QOqPFjnqrgHoS
X-Gm-Gg: AZFdTZfPabd5zdrMpT39qK6nafW7QbuYvkrZ27cE7tGlvkFCrb3E+CmLmZR92l7LLo1
	Z9GfaRsSSPpX9zVehuaQCdtKCANxyMcu0pUVbjJyVIatcDgzJ9URKS7ld3X80GEcpXwvCzmYcWt
	8Y7BZXt2OQ4hFiOZOec6HuRHiwvFAd3VZMCauelGrXm/pjer7W4TBcp0w2vTGZphgLl/LCKYBuc
	pAB843YNt9z01r64riXVLZQ9rJQpnpb+CKvKm9NG4CFgyDxbfHRL9La8ib8b4SxGk2iMH7E1xDh
	7qSu/EPU75XQp7jR23oB8cC3WFlLHn6Oxdp94+vMJAEkaEKDoLxmofqW/FDuK9nXZTI50lq5q5S
	fnzdluQ9dcDNB4ju4cv7C6poTV/D739ukWdfj0gp5/8h5j4ucxVgE1GIGD5gA+b6tlGhQ9l+fS1
	zOTdVY/rBiJPKXxPo3RN/MGs6K+G2CSLOYoXpy7nxEOIrHOU0a1F5ddRof89wd4Qo4eAsfNdeDu
	+/QqH4IaSIfLT6Cgt3e/EqR68wPcxCNgw6m3mKIZxzzLC5vj3ZOwBYyUd6+rCN19lDh8acxGGvc
	KmggJPm9mu6JULsFHural4yYTR27iWkT1M+EZB0gXOLnMddwNUrQd++M
X-Received: by 2002:a05:7301:4e45:b0:386:b494:8642 with SMTP id 5a478bee46e88-387520ebe2emr1527915eec.13.1796382661426;
        Fri, 04 Dec 2026 03:11:01 -0800 (PST)
Received: from LAPTOP-LJ15R92N.localdomain ([152.56.181.33])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752211137sm7187808eec.23.2026.12.04.03.10.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:11:01 -0800 (PST)
From: Akshat Rawat <akshatrawat095@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	Nuno Sa <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-iio@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Akshat Rawat <akshatrawat095@gmail.com>
Subject: [PATCH] iio: adc: rockchip_saradc: disable vref on resume failure
Date: Fri,  4 Dec 2026 11:12:37 +0000
Message-ID: <20261204111238.425-1-akshatrawat095@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_031102_813059_FA040596 
X-CRM114-Status: GOOD (  11.89  )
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

In rockchip_saradc_resume(), info->vref is enabled before preparing and
enabling info->pclk and info->clk. If enabling either clock fails, the
error paths return without disabling info->vref, leaving its enable
count unbalanced.

Add an error unwind path to disable info->pclk (when enabling info->clk
fails) and info->vref, matching rockchip_saradc_suspend().

Fixes: 44d6f2ef94f9 ("iio: adc: add driver for Rockchip saradc")
Signed-off-by: Akshat Rawat <akshatrawat095@gmail.com>
---

Compile-tested (x86_64 gcc 15.2.0, W=1, CONFIG_WERROR=y) with
CONFIG_PM_SLEEP=y and CONFIG_PM=n; not tested on hardware.

 drivers/iio/adc/rockchip_saradc.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/rockchip_saradc.c b/drivers/iio/adc/rockchip_saradc.c
index 5c45fae11890..f2f901017359 100644
--- a/drivers/iio/adc/rockchip_saradc.c
+++ b/drivers/iio/adc/rockchip_saradc.c
@@ -613,12 +613,18 @@ static int rockchip_saradc_resume(struct device *dev)
 
 	ret = clk_prepare_enable(info->pclk);
 	if (ret)
-		return ret;
+		goto err_disable_vref;
 
 	ret = clk_prepare_enable(info->clk);
 	if (ret)
-		clk_disable_unprepare(info->pclk);
+		goto err_disable_pclk;
+
+	return 0;
 
+err_disable_pclk:
+	clk_disable_unprepare(info->pclk);
+err_disable_vref:
+	regulator_disable(info->vref);
 	return ret;
 }
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.windows.2


