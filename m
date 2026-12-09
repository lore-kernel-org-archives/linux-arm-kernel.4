Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CD0606A338
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 13:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M3R0ciaG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cs61z25T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZAmLkRxMDwlGd/wpcRsYwnOp04+4jYpnZpK00xgSnnE=; b=M3R0ciaGddZiP6
	D3gPBngz5veVbeWfMIW3AOyTnV2tZNVVFoXtNpg8Cdo/mI8oPKeDE/hbFq7aJqK+ABctM4ODUyOOK
	BmZ8cChWLzXEDp37g9mWNAbWlPJiDvOcptcd42d/Ndy9K1KEJt6/hZLAEPZ/RXrunKl3fh5cnTtx8
	wM2TcqOACw6DOhwKRCJLCMS/3jHG+M1je0M4jm8ZNm29KF4wbu70bWPiQ6WvLms5FnRzBqrf3GfLd
	5W0nBFy0uaKaYCw9MXd0jK16ChZBRx+3XXde/5oUgyrbkoLmWubejfHaUZTCgXnPdjRnX2JfJNfuM
	B0/36MmJEbvtQi1lnkFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHx1-0000000CA9B-1Bcm;
	Wed, 09 Dec 2026 13:43:19 +0000
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHwy-0000000CA7L-1xRY
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 13:43:17 +0000
Received: by mail-pg1-x52f.google.com with SMTP id 41be03b00d2f7-cd69954c755so583850a12.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 05:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823795; x=1797428595; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZAmLkRxMDwlGd/wpcRsYwnOp04+4jYpnZpK00xgSnnE=;
        b=cs61z25TZOO8DNObGThfJrphC3KET1A462TXs+UAB+JBg7v/kV6NmBNmXeP6p8gjPW
         kgnb6XL8y4XIHqlRh/uy1kotFDbS0wkogVzH8+SjIx/THbYEG0kykd3tuB2IZP/S4XDD
         7ckUh9ez1DVkEElrmNTmXLypKz4+QAO5YJsSbjmmC/fIzSDctPx32Q17oGgv8ADcBLky
         gQK3lQCs3qv93AkVY6VjF0w7qxLClNBsyqlhAhMAuMvl0hF+xNUAIGkgHPbF9IIx9NAD
         xNiMY93Vw+UGjLvEYsNEF2WkX3ldgEkASuf3TYyKKEr9vuJVC8rJiPUAkTiJZ0HQNrcr
         bHDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823795; x=1797428595;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZAmLkRxMDwlGd/wpcRsYwnOp04+4jYpnZpK00xgSnnE=;
        b=yBFELg+wwJxVAqtshwhROOHgYXXSst8+0hFHjqo+EPYf/YtPR7J1KrTuSr8XDmBs8W
         /jzDEBJ71oj5oSU1RgHf94n1b/slXUsXfJoMD/Rp8gEFVkXHS7ClqAsEGDtxdZc4cDne
         9TnxFyK2zkgrjr0AZKXVu0l41Re11NXMo3Q83dTEeGuBVtldYEuHd77vvrhkwzILAN2H
         ie22xVxnR5GRA42fJdjnSYlVRWZaJ5FoHnxhq7NFiVqi9ZSosgFj+wdq07z7QcLzie6P
         MgdgvrKxtoQ6yS4fYpm6GHYa7TuFakkSH3Zlt/n46+gwa3DccdDxBp7mP11VinOrYbji
         iqiQ==
X-Forwarded-Encrypted: i=1; AL+hErFEorYpZhu2v6eVNsppN90QXcYKQg+H1dmrxi0gpnyvwT0uEXCKpgWeVINNiQBJix0T5TNFn0e0y3RO21lR2tS4@lists.infradead.org
X-Gm-Message-State: AB4q+uG8Z/dhdVsAe9UqIJMLWvIdSO1tkME+H9PAIYHO9mTXWA+/guK+
	k9V/jfkWSiXRRuk4kHRibpb4bR0kyYhLHxqtwP+VhR9OUWa5frsYzBdKo/WYe5GEQno=
X-Gm-Gg: AZFdTZdkkWxqy9I1uRM2fi/ozw/dj8CIYBUunLWsnsfgzHbpE+DXoP1Ck/plBb3KrIa
	cI4CXpCyxvqqWKM9zmlCUnHeleWuUY3jJF5cybCk4EwXuiHW3R4a+quzaOz5MLjeHUUcu5T+z9p
	T2zh3swZBotQZl9dvVT7OyI/B5WWH7M2pJEqPNGH+n1Rj+JTwH7xFFE2BBpNBeB0QzeUD64Gz8E
	LP2SMYgR5oGiCRZ+2EoR64Zt/ZaMh3EvPhYTIfapIX6FvBhneFvJ8/5RMh1U4GN/92+VLSaFKnO
	VwXng/uj7bX5fuNl/0em0vnfG13LU0e0qQ5Yt2St5j4QxcW9mL6GNR7sCKaYw7Kjn6go/ChOj6y
	qBT+HSMAaSopZ4wGfpR/yUwbHOLdhNIa/LN3n4LYvHOEDo3UMaTc9BO/YSJWhz2Tdi7g297i0ic
	qS3sqXJvntVQaj3CpfR6RQ+T/Al11wDcacNH+OK+gtDNbIxE1v65GuhHvufoJPTTEPfQuC9pgum
	NxUrtlhFcfSpS83iaizD7aNsyaaxXSh4xvkIlTt0BKa2kyoLgbrgPbjF3tUtJc6g3e6pKT9fCt5
	oXOoymqMumVm5owM2FDgvArUOhi188faBkAFuXK18BjueiwifOxme/Z9PFeEXBHMt9OPocMQ6lM
	u+vNDpjzjZyXBh56CYkmX3lMFwd/ygZ7/Sdjy1on/aWA=
X-Received: by 2002:a17:90b:1a82:b0:3a8:59d3:5317 with SMTP id 98e67ed59e1d1-3b86f38735amr3308747a91.32.1796823795371;
        Wed, 09 Dec 2026 05:43:15 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-7932-5069-162a-9c7d-6588.dynamic-ip6.hinet.net. [2001:b011:2005:7932:5069:162a:9c7d:6588])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8846513efsm2252415a91.11.2026.12.09.05.43.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:43:14 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	linux-spi@vger.kernel.org,
	linux-pm@vger.kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH 2/3] spi: Use pm_runtime_resume_and_get() to simplify error handling
Date: Wed,  9 Dec 2026 21:42:48 +0800
Message-Id: <20261209134249.28957-3-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209134249.28957-1-s921975628@gmail.com>
References: <20261209134249.28957-1-s921975628@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_054316_508286_814C5BED 
X-CRM114-Status: GOOD (  12.68  )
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

pm_runtime_resume_and_get() drops the usage counter itself when the
resume fails. Use it instead of pm_runtime_get_sync() followed by
pm_runtime_put_noidle() on the error path.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
 drivers/spi/spi-rockchip-sfc.c | 12 ++++--------
 drivers/spi/spi.c              |  3 +--
 2 files changed, 5 insertions(+), 10 deletions(-)

diff --git a/drivers/spi/spi-rockchip-sfc.c b/drivers/spi/spi-rockchip-sfc.c
index decec541d47cf..67f10668e48e8 100644
--- a/drivers/spi/spi-rockchip-sfc.c
+++ b/drivers/spi/spi-rockchip-sfc.c
@@ -529,11 +529,9 @@ static int rockchip_sfc_exec_mem_op(struct spi_mem *mem, const struct spi_mem_op
 	int ret;
 	u8 cs = spi_get_chipselect(mem->spi, 0);
 
-	ret = pm_runtime_get_sync(sfc->dev);
-	if (ret < 0) {
-		pm_runtime_put_noidle(sfc->dev);
+	ret = pm_runtime_resume_and_get(sfc->dev);
+	if (ret < 0)
 		return ret;
-	}
 
 	if (unlikely(op->max_freq != sfc->speed[cs]) &&
 	    !has_acpi_companion(sfc->dev)) {
@@ -803,11 +801,9 @@ static int rockchip_sfc_resume(struct device *dev)
 
 	pinctrl_pm_select_default_state(dev);
 
-	ret = pm_runtime_get_sync(dev);
-	if (ret < 0) {
-		pm_runtime_put_noidle(dev);
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0)
 		return ret;
-	}
 
 	rockchip_sfc_init(sfc);
 
diff --git a/drivers/spi/spi.c b/drivers/spi/spi.c
index 439ba043bcbf7..f23f0be2b999c 100644
--- a/drivers/spi/spi.c
+++ b/drivers/spi/spi.c
@@ -4346,9 +4346,8 @@ static int spi_set_cs_timing(struct spi_device *spi)
 
 	if (spi->controller->set_cs_timing && !spi_get_csgpiod(spi, 0)) {
 		if (spi->controller->auto_runtime_pm) {
-			status = pm_runtime_get_sync(parent);
+			status = pm_runtime_resume_and_get(parent);
 			if (status < 0) {
-				pm_runtime_put_noidle(parent);
 				dev_err(&spi->controller->dev, "Failed to power device: %d\n",
 					status);
 				return status;
-- 
2.34.1


