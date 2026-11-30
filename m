Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A81A606A325
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 13:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1cqIcG2x;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IT0D54hS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=L2aTWh/yZ9amG3aMB25AMGmbah+D53mJCPXE7NntLT4=; b=1cqIcG2xGxULOlxxwxBjPeSuCm
	a2iPKZYTaEIzMkm4uspp8sHLSNgrC5XEM0cycVm/V4VaaWEB8FVK6JIKVbGRSeeut3MIjpENOW1EG
	KH8RXBNmF4kOQXN8XlkPIJKwI/MliNuSyFee287Nhm4rYLM56TJzO7KDV1+83XhwW1bnYpceTUzvc
	sp/sj1dFC62c3obWUWlG/hRUghIDelMWOKupxZ0sFgfphOV0Q+RvSaQ9y/L2GR3B7AxXg6AAAgf+o
	iocvC657Ct6WQJa1pjkslIlJsOaFekPtl4zy5uDm+rNbCn9vkIBRfVS/5qzTPhWCddR7PAc0KJ45V
	+eKVAr2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1Qa-00000004i4s-3cuJ;
	Mon, 30 Nov 2026 13:28:21 +0000
Received: from m16.mail.163.com ([117.135.210.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1QT-00000004i2J-3tAw
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 13:28:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=L2
	aTWh/yZ9amG3aMB25AMGmbah+D53mJCPXE7NntLT4=; b=IT0D54hSrKtJ5+jr4/
	uzgK8p4dSbsUToLgfeXTtDGJRXximOnivfhn8OZqB7rEsBbKvd3AScN/k9XK5TB7
	0yzIrbEhfc78pp/Me80fHpWSZQgFyqZR29KXm2SLjmFBd4Op/WkJDkmsoH/9O9Zm
	LZzEub9Pnp0QBQOd8qd7dBVFk=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDnf33OeQ1rL8gSLg--.21796S2;
	Mon, 30 Nov 2026 21:27:43 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: rafael@kernel.org
Cc: daniel.lezcano@kernel.org,
	rui.zhang@intel.com,
	lukasz.luba@arm.com,
	anarsoul@gmail.com,
	tiny.windzz@gmail.com,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] thermal: sun8i: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:27:41 +0800
Message-ID: <20261130132741.84221-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDnf33OeQ1rL8gSLg--.21796S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Gr4rtw45CF48trWrJw15twb_yoWkuwbE9a
	9Yvr17Ja18ury2kF17ZFW8uwn2yan5ZF1fAa18t3s3A347ZF92gr4DuFyFq3y7Ja1UGF1q
	qrn3KF4Ivw17XjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7VUUY0P5UUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7RCweWsNedBQdwAA3c
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_052814_378489_2988B1B8 
X-CRM114-Status: UNSURE (   8.96  )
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

sun8i_thermal.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but SUN8I_THERMAL does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: dccc5c3b6f30 ("thermal/drivers/sun8i: Add thermal driver for H6/H5/H3/A64/A83T/R40")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/thermal/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/thermal/Kconfig b/drivers/thermal/Kconfig
index 810eecc..10c9d70 100644
--- a/drivers/thermal/Kconfig
+++ b/drivers/thermal/Kconfig
@@ -362,6 +362,7 @@ config SUN8I_THERMAL
 	depends on NVMEM
 	depends on OF
 	depends on RESET_CONTROLLER
+	select REGMAP_MMIO
 	help
 	  Support for the sun8i thermal sensor driver into the Linux thermal
 	  framework.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244


