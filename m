Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E73606A334
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 01:52:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uuVZ9MZl;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R1LuJ8h1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2/pI6CW9KHIrMn18e1qa65WaA9usFohTxTN0SSUUKnc=; b=uuVZ9MZlMKKRSRUqOvakji0ORR
	9axZ0eL0oVa739YDifHnQnqKelRWhfsJtJGrHSRxrh3EMUxnB91ZSL0Mzslj/LRwXhzZwf83oNv8D
	JZpaBw8whZ82iPH9X1wRtdqKnSg2hC5NlRDaY5/Yp5tYciqQqIYbvGAuLzAmJbkAvk3WBeaf5B+L2
	tRyQRi4IAqA2kSzLU160YTu8MEcggvpQK5Npt8E2nQbzDgSR1yoGEkn41ZZEN6oRMMPaTM4K9mEq2
	XlqQO5y39LGwKYmUM8kSBsVfYxT8A25jAenLbon4RQTkX4ikypnQuLCKYawm3kclojLgL+1A0bczN
	2twawR4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZITa-0000000GN7K-24aJ;
	Fri, 04 Dec 2026 01:52:42 +0000
Received: from m16.mail.163.com ([220.197.31.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZITV-0000000GN5Q-4B5l;
	Fri, 04 Dec 2026 01:52:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=2/
	pI6CW9KHIrMn18e1qa65WaA9usFohTxTN0SSUUKnc=; b=R1LuJ8h1inL7kMEdWQ
	esYHAZFgnbvo8T9tFyFAv6yuVZhn9NOpellS6cXbHr5+Y86lpvWrspzSbEBCNq+Z
	pzbXa9CF3bmZWjcaJZIO0xGuQoaBUU9UU/1OLmlkMN+I2y+5akAv2WdNxFcZwaNt
	1QwpqrnsZz0L7xaUOXnQLN+z8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3TxLEHBJrVNXmMA--.45366S2;
	Fri, 04 Dec 2026 09:52:05 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Linus Walleij <linusw@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] pinctrl: meson: require PINCTRL_MESON=y for Meson8/8b
Date: Fri,  4 Dec 2026 09:52:02 +0800
Message-ID: <179634912215.74470.18270513836413876412@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3TxLEHBJrVNXmMA--.45366S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zw1kZryktry7Zr4kKr48Zwb_yoW8Ww1fpF
	Z3KFyUKr1UJF48JF4UXFn7urWrGwn3JFW2gFZ8J3srZFWfCFykXrnrtr1DA34UC397CF47
	Xa98W342qFy3ArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUU8n5UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QWXYGsSHMU9RQAA3H
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_175238_468747_F6CDFACF 
X-CRM114-Status: UNSURE (   8.60  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Meson8 and Meson8b options select built-in driver objects under
PINCTRL_MESON. If the containing directory is entered for modules,
selecting these boolean options does not build the intended objects.

Require a built-in Meson core for these two built-in drivers. This does
not add module support to either one.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 9c65441ec823 ("pinctrl/meson: enable building as modules")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
On x86-64 with COMPILE_TEST, Kconfig accepted both Meson8 options with
PINCTRL_MESON=m before the change, rejected both afterwards, and kept
both available with PINCTRL_MESON=y. This was a configuration test; no
target binary was built.

 drivers/pinctrl/meson/Kconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pinctrl/meson/Kconfig b/drivers/pinctrl/meson/Kconfig
index 1af4fc320f42bb893ba9f42f4bb0b6d7e034e512..9f5937ca4171b78078153116e934290dff4319b6 100644
--- a/drivers/pinctrl/meson/Kconfig
+++ b/drivers/pinctrl/meson/Kconfig
@@ -14,12 +14,14 @@ if PINCTRL_MESON
 
 config PINCTRL_MESON8
 	bool "Meson 8 SoC pinctrl driver"
+	depends on PINCTRL_MESON=y
 	depends on ARM || COMPILE_TEST
 	select PINCTRL_MESON8_PMX
 	default ARCH_MESON
 
 config PINCTRL_MESON8B
 	bool "Meson 8b SoC pinctrl driver"
+	depends on PINCTRL_MESON=y
 	depends on ARM || COMPILE_TEST
 	select PINCTRL_MESON8_PMX
 	default ARCH_MESON

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106


