Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E50606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 02:07:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NagKn0ZE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSfySMBQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XiCR7sDZPed+WJdhyepDnQs4DNEnVF1wGzzxO6kbYSw=; b=NagKn0ZEu16cET
	1ahdJK2lOqYqPTxWrBXIkkfblxe/tcGmt84v8PFN+CHnvH/1zxh5BTgokKN7fpR7V1coWRxmFeRcj
	ZK6M201EUXuM3mMXHheb6EC9Da3LHpfjNjVETkMXUfRJzqlCWv8fOPmiAw1IAM2Ka4tRPEzwuxuUv
	WVdarYSq2L9UnheMSlj6oN5+3moM38I7VooYtbYTqsfQt5XiZboaFLMTP50QGljTOT5237smGHxyJ
	AmeF5ajCSC1kP2w2i+nyZoU2VdGMDeuGvLIFJIUKJt94aF2nnFGOGK7qhM/X3I7YdjMMYHGDsh4S/
	6fraUuar9xsjaOI+lBNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdePu-0000000C4sD-2700;
	Wed, 16 Dec 2026 02:06:54 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdePr-0000000C4rC-38Te
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 02:06:53 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso3358057eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 18:06:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797386811; x=1797991611; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XiCR7sDZPed+WJdhyepDnQs4DNEnVF1wGzzxO6kbYSw=;
        b=xSfySMBQu06XFeSo0CjpMywDOcSz4cx3oqDtywrEEA7DBZPHs9SzyjrzMC/cYQFQrq
         4Kpb9EHzJq2g/4fvVMoYYG+sEnSF4eCULhm7xJwhICtYxhjb1//PhAR5aI/2RK3HZSvq
         XuzVSXYqB9r2kt8qStYohyZBgCKgiK+Ma/oMyZKw1kILefAoLf9TdIAvygg0r1sKcSG9
         gOmwRuNf6F7ql6MF7M0LtBx9k5EyqdXZZ5WgJNmzNUkhjTBlCcd3bGT85ovqY2Ap4pPW
         vUbXIne4PJT9yXFYZpRaf69wlSwZznj6+3FcYZQho1ysWGa6rOfru7E4P/edOlpBbzNv
         Rimw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386811; x=1797991611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XiCR7sDZPed+WJdhyepDnQs4DNEnVF1wGzzxO6kbYSw=;
        b=vEEzqH6S2kFHmR4ihpKkQYG20ngM2GUAR6bm1x0FugIW/cjvhlSKnNRgOiJz/E9Ar5
         uyrjtGOYenxW05RceMB2xCjKeePsqPba9SY6S783XokwoKLL8Qy58r3s4yFdVpsOrEs0
         DLm6PUHKPOkKp/W1gzTM2InxZfh0df7WjYT/oUA3frId0bPPQzvCJMM0d2b938CkydRL
         4NMHKFBwo53nNhiBr1okzJqDGaU0OgoV4q2qYdUOgp9+BEIAkhFFaHikYH/sce41yZnh
         2pdQK5iUg3KaRW/jdqJnpgNmpbKaxnR/yG+tYqpQm7iZJdOS9sRV36VPH2XvPeGnP7zB
         0vCQ==
X-Gm-Message-State: AB4q+uHFfdsOkUeXtA6iEnHzRC9amRQyuZrwjrvg0t+MyAjEsWw1+lq/
	GT7nX8YCsK9yQzZ4RT2BIyOBe0WsBhCkzQOAfs2KcbrmHRhfXiFAomUr
X-Gm-Gg: AZFdTZeYjAdz91kuHb1esQvuYjfzI9PANIDkwRnizcrVhC/0BqbSiqJWVrCdXzFgTHD
	KefPxjg5bEsKeAmmFl4NpGEbrdyxpHTCgY0NH+KaX6SiizSnnnHF1V2rO5mWrAC7zSlVJaBu/6L
	daoFKoBRq4ViVBVv6ylCQWmU1h5LhLC2uTNd0J5KMm1pGvSGiPRri7yeXFq7I/M4yy3Jp6SnO+U
	hzM0HivZGUvA/hk63HDwNEJ/RHsrBOzWdysZF/5IgsKGgLi06NH/669mP7OsdL2M22kz3Hu5ebT
	NdVvyi+XyEZOmw6xzd+8bPsiWT/RkVmLgiou7HitM/NVa+OgJ9xF4aBPbrJRMu5rWdp7/xpMbBG
	f7NgrwXz7jaF5VyyaZCA3L5Y365myTbXJ4TDt8TraXXrRpv8XDSgCotDAB2k7ndI85rXAT9lsmy
	iC2ZSg8U57ODOmVeLTp3SSs5DE9jGVAX3zRo+4jgYRXPGLhEtIMGRZR6++bJtve8nlIepqOdd04
	h0GOzK9vLq+tb+0TAreJDFCYDgVopllJrnUHBxWDT702Q3799wQBOEY4eADwIleJ0pgguhuOvSc
	ah07TVCI/sFM7X/R9rqXOVM1yrLH03nMqcherSzgnAEgIGS1JdOuYqtztsBmUAGghyli7JJxQ5x
	7JGakeIF5e+JphbCJxMU8vsgO5fjmP2Ikzegm65c4/BjyGHQhycvPfTigd37LOD31E11OKaoDAm
	ovjYToCrfDASDO7P1NeVybZwpswYbtaDHK2qIgqNJQuTkwoD9XT9p1aMMxd1s=
X-Received: by 2002:a05:7300:6da4:b0:376:6530:248f with SMTP id 5a478bee46e88-38a577d0d00mr659399eec.24.1797386810699;
        Tue, 15 Dec 2026 18:06:50 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm9500603eec.8.2026.12.15.18.06.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:06:50 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2 1/2] pinctrl: armada-xp: fix the soc info lookup in suspend/resume
Date: Tue, 15 Dec 2026 18:06:40 -0800
Message-ID: <20261216020641.12973-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216020641.12973-1-rosenp@gmail.com>
References: <20261216020641.12973-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_180651_785961_35F5C2CA 
X-CRM114-Status: GOOD (  14.28  )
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

mvebu_pinctrl_probe() sets the driver_data of the device to the struct
mvebu_pinctrl it allocates.  armada_xp_pinctrl_suspend() and
armada_xp_pinctrl_resume() retrieve that driver_data and use it as a
struct mvebu_pinctrl_soc_info pointer.  The soc info is not stored
there: armada_xp_pinctrl_probe() passes it as platform_data, before it
calls mvebu_pinctrl_simple_mmio_probe().

On 32-bit ARM, soc->nmodes then reads the pctlops pointer of the
pinctrl_desc embedded in struct mvebu_pinctrl.  With the usual 3G/1G or
2G/2G split that pointer is negative as an int, nregs is negative, and
the loops never run: the MPP registers are neither saved nor restored.
With a 1G/3G split, nmodes is positive and the loops dereference the
first bytes of the device name as an MMIO address.

Use dev_get_platdata() instead.

Fixes: 12149a20b863 ("pinctrl: mvebu: add suspend/resume support to Armada XP pinctrl driver")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/pinctrl/mvebu/pinctrl-armada-xp.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/pinctrl/mvebu/pinctrl-armada-xp.c b/drivers/pinctrl/mvebu/pinctrl-armada-xp.c
index 8bf51bee221b..ee2d8c54ed89 100644
--- a/drivers/pinctrl/mvebu/pinctrl-armada-xp.c
+++ b/drivers/pinctrl/mvebu/pinctrl-armada-xp.c
@@ -539,8 +539,7 @@ static struct pinctrl_gpio_range mv98dx3236_mpp_gpio_ranges[] = {
 static int armada_xp_pinctrl_suspend(struct platform_device *pdev,
 				     pm_message_t state)
 {
-	struct mvebu_pinctrl_soc_info *soc =
-		platform_get_drvdata(pdev);
+	struct mvebu_pinctrl_soc_info *soc = dev_get_platdata(&pdev->dev);
 	int i, nregs;
 
 	nregs = DIV_ROUND_UP(soc->nmodes, MVEBU_MPPS_PER_REG);
@@ -553,8 +552,7 @@ static int armada_xp_pinctrl_suspend(struct platform_device *pdev,
 
 static int armada_xp_pinctrl_resume(struct platform_device *pdev)
 {
-	struct mvebu_pinctrl_soc_info *soc =
-		platform_get_drvdata(pdev);
+	struct mvebu_pinctrl_soc_info *soc = dev_get_platdata(&pdev->dev);
 	int i, nregs;
 
 	nregs = DIV_ROUND_UP(soc->nmodes, MVEBU_MPPS_PER_REG);
-- 
2.56.1


