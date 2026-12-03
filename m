Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86D8D606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 03:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hsK6IlgQ;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZT+XfPgJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jTjy2cKKRL7JYj1do7S4DOgL+jh9ziFlEtKQ2zi7Mio=; b=hsK6IlgQ/VRvyueWW5C1veI9yc
	DuIMwqkMxuTE49Zny2cNIoRtWX3cns4ywFZ93K8Oa1A5V0gLhXRQkOT9sT+++9eBID/OW7KtJPUn+
	xnbmgoKOj89aeWEPjxYsfidB+fqoQAg1IMJdSAf+vSMqQKYkHaBS+TtrP4iDcb8I32raopeEv2kJ3
	06xfawfpcw4qQn09LXabged33GdkiEPzMMOL0Xg+fW8xkenwkXc6MyDyc51kp+QdI4uYzpvIe6/HX
	byCugQXUuQJifJkp3I7we1cCkUFqdeLCRp1L9JJYqyzo0zOjPHEaZapAI7PvyGtpDMmTslMGH/pAo
	ucDjAbBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxb9-0000000DOI1-2JB2;
	Thu, 03 Dec 2026 03:35:07 +0000
Received: from m16.mail.163.com ([117.135.210.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxb3-0000000DOFr-1eB6;
	Thu, 03 Dec 2026 03:35:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=jTjy2cKKRL7JYj1do7S4DOgL+jh9ziFlEtKQ2zi7Mio=;
	b=ZT+XfPgJX6EddFkGhwPSsJ2Y4dRL8iWH2KvzVkTmbUpKFFevA9aRWFVPiVAozC
	n2wldAP+swgSVNV+BFhkaRR5T+Nd0CdJk4EdAfeaTNkBFo8paCJoLSwD+zDI4IJY
	VJG3f5ZVFvHAgIEUHnRSSuQM4Fof/oa0LY2NkZdOzcxso=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDXf6ZJ4xBrcgpAJg--.16247S2;
	Thu, 03 Dec 2026 11:34:34 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: neil.armstrong@linaro.org
Cc: Pengpeng Hou <hppiscas@163.com>,
	mchehab@kernel.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	linux-media@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] media: meson-ge2d: select REGMAP_MMIO
Date: Thu,  3 Dec 2026 11:34:31 +0800
Message-ID: <20261203033431.58268-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: QCgvCgDXf6ZJ4xBrcgpAJg--.16247S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZF4kGFW7uw4xArWDCF4Durg_yoW8Xw1UpF
	WxKa47Ary7Xw48Kw4Yva43WFWrAwn3tFW7Gryruw1Ivr98ZFnrCrWjkayagr98Ars7Aaya
	qFWFg3yavFWYvFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRME_ZUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QrpsmsQ40qXQAAA35
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_193501_848741_71548303 
X-CRM114-Status: UNSURE (   8.30  )
X-CRM114-Notice: Please train this message.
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

The GE2D driver maps its registers with devm_regmap_init_mmio(). Select
the MMIO regmap backend when enabling GE2D so that it does not depend on
an unrelated driver to supply it.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 59a635327ca7 ("media: meson: Add M2M driver for the Amlogic GE2D Accelerator Unit")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
Changes since v1:
Rebase on the media fixes branch.
Previous version: https://lore.kernel.org/r/20261130133037.84849-1-hppiscas@163.com

Codex assisted with patch preparation and the changelog.
Current review: Codex (Assisted-by: gpt 5).
Static review only; this revision was not built.

 drivers/media/platform/amlogic/meson-ge2d/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/amlogic/meson-ge2d/Kconfig b/drivers/media/platform/amlogic/meson-ge2d/Kconfig
index 312c4169e3c23dadcfbdb71a707b610abf4196ed..ba51bd679194d106e1875fca8372a70441e327e3 100644
--- a/drivers/media/platform/amlogic/meson-ge2d/Kconfig
+++ b/drivers/media/platform/amlogic/meson-ge2d/Kconfig
@@ -5,6 +5,7 @@ config VIDEO_MESON_GE2D
 	depends on ARCH_MESON || COMPILE_TEST
 	select VIDEOBUF2_DMA_CONTIG
 	select V4L2_MEM2MEM_DEV
+	select REGMAP_MMIO
 	help
 	  This is a v4l2 driver for Amlogic GE2D 2D graphics accelerator.
 	  GE2D is a standalone 2D graphic acceleration unit, with color converter,

base-commit: 37760be5a04b538bbd25099000e37d3208c27efe


