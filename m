Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C5D8606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 14:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tIMMt4rG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M0GjlDUA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/goigR/dW/aWiAcYWRi1dKRErbqex++nqgtZe8QMzjA=; b=tIMMt4rGg4n+ft
	OWL12zhJCgFZbkd+F5/ooTH1juHttT52SDCm5MK0ZjP9nyUS2TH1w3/NpOD7YBUQweqW0JP3SxviW
	DleeXfrqz75N5srVAhyfgWPxF8RiTOTTITvELQlJ7CQsUIpdZROaw1bjS231cdZm+YLDVA8eyQNz3
	oI4jGJQew1EaMy8jaMh6oHagpWHBKNNgkXxCLCXuIoylSDTacoSJjsxDLXwevzpV9sAfpaEiXVtau
	mJsCeqzMRS0bK718nul21+KL1giTZPFKB9utMzOCw+mG24B1k5CDFIrY2s+szmGp5a1CRG8xHcoNi
	IZYYCWH8KWGfDTPFdnjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfI5J-00000006LXS-43BB;
	Sun, 20 Dec 2026 14:40:25 +0000
Received: from mail-vk1-xa2a.google.com ([2607:f8b0:4864:20::a2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfI4t-00000006LIs-0QHm
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 14:40:05 +0000
Received: by mail-vk1-xa2a.google.com with SMTP id 71dfb90a1353d-5f17c2d9918so1992517e0c.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 06:39:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797777598; x=1798382398; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/goigR/dW/aWiAcYWRi1dKRErbqex++nqgtZe8QMzjA=;
        b=M0GjlDUAu8hXTwHdUIHIpckydr1BNdOYxv25V8kPHxwMYKcyknoQp88wpsxyd+q3MB
         n07qQTlsx5GSJc0BXKlOSzRqCklEBMLENrb8T9MT4xgQiS88E1mC3Um64x3VM8sMbh01
         NxYhPi3OVAX9ZxrU+t6/Y6LVPGRJI4Xi2sRBw8k1lr5/A9QZpbChQ3+DbI+8/wGqP8r5
         E99H7jhAQvu6RZBb17AlwZeQiQtN+8lFlJHRMElHS5+59FAXiDk1XwIXQY2jb6eR2q5a
         XBvbCpXLyeV2Hw3kcy3tp7zhmiqJpINc33MlwZ8UJc0gwBcLf8k1C3DLT/wltJJXmuK9
         Iegw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777598; x=1798382398;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/goigR/dW/aWiAcYWRi1dKRErbqex++nqgtZe8QMzjA=;
        b=uOjokNxCbIqhF0RcNf8YATYq6Cipq8ZDABiZPo/V8nIf1dVprlhYuu7OzLuNHnAgED
         VokB+uEph4BISXH9qKrEFh5ZjkuYUOtc0Z0jCDGBrGUBWGoBD+TeLvVcGo1ML8JplkW4
         NPxz5yUtECJj10BYGYf44o4sSPBS9fqxrVHJvhTADDkNtWZcPHrnXa6Wr8m7T6D9MIbh
         AsJYA+njrPbQz9VSLRorp0bnBYdNL5lSwq1/xP0CnzyFsh7d2uVbUvZc43rpTrUkbLMb
         jeVNLhk4aUq5LUqdV9+fJ4EySmDuyYNMvDj+S8x5Fue3GsCb2tEZLriXoSvcVmSNrU/W
         SJ2Q==
X-Forwarded-Encrypted: i=1; AL+hErFPS7DBnaCJDGcKTN2P5O1nZxcjh8eJvclpHWH/ZmatMEuAQPphFUIerIEI7ezmRajJbnb+havaA6slMS55HXeB@lists.infradead.org
X-Gm-Message-State: AB4q+uEC2TdCUyuLVOWk4k2FOd3RRgTnEg72pZ3KJCkf+qd+Vmnm0cwp
	GY3Tyb9DGJt6lLZ1vwUPQZCQCGvV98U4GEIWbcRsLNrea/uTABVldtZH
X-Gm-Gg: AZFdTZeTb6cfAaBfKfxSQcNdpJmHH55L379rlaKjolPFDxzwmnHdjdCnV7gMlaMNy4i
	MhXC7WNZK9/vsCbiB9D8vlRPux4DcBPRkQjc/xlvKe/Yej7rNuU+wTsQ4Pk+PHBgO46yhrEF4AP
	1DoVvWoota5l8JJvjWtJCfuVWOa6cBOe0fLlHZhRWns1PtNequV8Du/qmh4lH1BoVy4SfBS67BI
	AgxGVnp2LALJ2PB0PdUvCDP+8drSMfB+nR8Zknxk5pQamvGnfjquaZAC4QI+/nvSztxpp+QTjri
	pkD42HDGxu4XJdate7hSVR3bj2p5WEzYOqslbMqV6gIdyyK9mYkR9iZp5153PBaA0bW6/YUW9qz
	FDRDnX3ei6SVWl8gLLroQuURcjj5Hic+9x8SDP7KWmO2g79VwrbR3elq2qNExcC0IDK4VfH5IvL
	Ivkt3tjRSTUfbo4d6nXgWmh/DAcPoVXJ2qJ+3Q+E/mOYFT+BahwBVO11j6SkK1WVE8dh91zNWdJ
	ZfL46u+WLGHgUtZjKYvsigLBxF50OZbcdljgmeuexDzkfhVJmnotXR2zXx5M0BRHicq0zKNTh5Z
	ZUy+VjuELE+LSHHrV9nisO4iYP0BUpqBTiWLj1G8HHv0x7ijKc2fzrok1e7iX4HJ+D60I7NxdH2
	mievWx4G4LbzLcOkMhtR9OKUMuysVXbTEcmljY77I5RtXzgs6EY2wHtPiSK/xIiREJXwJD7IUYh
	LBSN8oGWqM5QI+1L3LgF36SxE=
X-Received: by 2002:a05:6122:2c2a:b0:5f0:45ac:37df with SMTP id 71dfb90a1353d-5f1d4b38d64mr1029538e0c.4.1797777597697;
        Sun, 20 Dec 2026 06:39:57 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50f86sm1095160e0c.1.2026.12.20.06.39.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:39:57 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Russell King <linux@armlinux.org.uk>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH 4/6] ARM: imx: cpu-imx5: return early if of_iomap() fails
Date: Sun, 20 Dec 2026 14:39:24 +0000
Message-ID: <20261220143926.15706-5-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220143926.15706-1-davemadmaxxx@gmail.com>
References: <20261220143926.15706-1-davemadmaxxx@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_063959_260018_BAEC28F1 
X-CRM114-Status: GOOD (  11.43  )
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

In imx5_read_srev_reg(), if of_iomap() fails and returns NULL,
WARN_ON(!iim_base) only logs a warning and execution continues into
readl(iim_base + IIM_SREV), causing a NULL pointer dereference.

Return ~0U when of_iomap() fails so callers fall through to
IMX_CHIP_REVISION_UNKNOWN without dereferencing a NULL pointer.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-imx/cpu-imx5.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-imx/cpu-imx5.c b/arch/arm/mach-imx/cpu-imx5.c
index a67c89bf1..00b85a78f 100644
--- a/arch/arm/mach-imx/cpu-imx5.c
+++ b/arch/arm/mach-imx/cpu-imx5.c
@@ -29,7 +29,8 @@ static u32 imx5_read_srev_reg(const char *compat)
 	np = of_find_compatible_node(NULL, NULL, compat);
 	iim_base = of_iomap(np, 0);
 	of_node_put(np);
-	WARN_ON(!iim_base);
+	if (WARN_ON(!iim_base))
+		return ~0U;
 
 	srev = readl(iim_base + IIM_SREV) & 0xff;
 
-- 
2.43.0


