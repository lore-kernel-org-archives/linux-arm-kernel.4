Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB9AA606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 14:29:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Agj0G83b;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mJ28AHDO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kisvvAv8zfPr62eimfH6MmxtDD16HcUqaMThIhns2f0=; b=Agj0G83biPcQ2P7mLPLaQSnIy5
	/QOqi9d3Q6jb/CqsXnMnjHJa/EP/0ZJ0/YVxi6sZsWzavccwGb7+i6Ov25IrBQ8SXJTWDCnWO3+oa
	XjxbE56BGcGfU1Kk7/Bb26gho2jgdc+pqtUId/QqNe/RV4vs0yatUo8tfhZdOOMyuBXKoDuxZz/SR
	FpI4P7kmRRz8/FkbMG3wrMBoq3T9nqi2ZsqNkexH7FTaaxs2tgPelqbKPDH9m41J6PpS2wJXb1l/l
	slIwQQkGGZii8Kn2V4M3o3P6fh1WevPhh4Kuz4Mrlsnh8YNz+vP64Pk0laTblc1Po3Pd+Zi3kEGyE
	LVZC4L0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1V4-00000004j4r-3coS;
	Mon, 30 Nov 2026 13:32:58 +0000
Received: from m16.mail.163.com ([220.197.31.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1V2-00000004j3g-1yAN
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 13:32:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ki
	svvAv8zfPr62eimfH6MmxtDD16HcUqaMThIhns2f0=; b=mJ28AHDO7p4E/Y32PZ
	9CuziDfl8vQTEev1ICAlvfDJ9qlZxOTgHUSCDM70RWRTiPoIOxAjHCTB+/nYZLJD
	8vR/x+78JUeQ6qGrRGOmVr4g+mwJ0iO6Lk5jp0Ddjguk7vhh18/rNk8d2gOoPVDD
	//Nuh3BWGk9lf5YnOVAKJNDhk=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDXXyvkeg1rVDubLQ--.38796S2;
	Mon, 30 Nov 2026 21:32:21 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: cw00.choi@samsung.com
Cc: myungjoo.ham@samsung.com,
	kyungmin.park@samsung.com,
	krzk@kernel.org,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] PM / devfreq: exynos-ppmu: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:32:18 +0800
Message-ID: <20261130133218.85221-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDXXyvkeg1rVDubLQ--.38796S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CryUZr4UXF47ArWUXFy7Wrg_yoW8GF1xpF
	42ka4Fyr97G3yjv3WUZFWxZFy5Awn29rWjkF1xuws09F95ZF9xWa4ktFWUWasIyr4kJr1U
	t34q9as3AFyUArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JU5HUhUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gX1vmsNeuVSugAA3x
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_053256_946987_B92FEBE3 
X-CRM114-Status: GOOD (  10.27  )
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
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

exynos-ppmu.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but DEVFREQ_EVENT_EXYNOS_PPMU does not
select REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 2a3ea6478912 ("PM / devfreq: exynos-ppmu: Use the regmap interface to handle the registers")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/devfreq/event/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/devfreq/event/Kconfig b/drivers/devfreq/event/Kconfig
index 8788253..1d7c05d 100644
--- a/drivers/devfreq/event/Kconfig
+++ b/drivers/devfreq/event/Kconfig
@@ -27,6 +27,7 @@ config DEVFREQ_EVENT_EXYNOS_PPMU
 	tristate "Exynos PPMU (Platform Performance Monitoring Unit) DEVFREQ event Driver"
 	depends on ARCH_EXYNOS || COMPILE_TEST
 	select PM_OPP
+	select REGMAP_MMIO
 	help
 	  This add the devfreq-event driver for Exynos SoC. It provides PPMU
 	  (Platform Performance Monitoring Unit) counters to estimate the

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244


