Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E7DE606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 02:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZSxbrriM;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kt+fQtbK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KOWUmya55eyguprcmqSsa/7LQQaqPNvdiCAgzxjzw+Q=; b=ZSxbrriMtRgNxtr+L5m3lTpdbn
	3qN+TqJkLgB2juK4uyL7tMgWTo3izPV+BniCWLFoobj51gT+0IsTHlZi5G7TGu6N/c5AbezlojsIX
	TPzv26g+34NkmFULBtxp8LNf2e9zCI39Sn1JNJXpq6/bzlZ+QLzU5Gc1tMATENh5+D98H2dtDsAdP
	vaVlTsQ3wJ3wAQexDSDOxmSjQV91yYhImOfsKyME7lcd+9tTdRQsaAMdCnTM43kV7hIXr+sz2BQpR
	IFlAYhFcU9wSM0z/AF7W9cY7AoT41AIzZbT5REcxKvLC3a2eMfsc3rIRofVuUHhQFc5uVAtpYBeWv
	M0ZToC0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJ7n-0000000GQzu-1RD5;
	Fri, 04 Dec 2026 02:34:18 +0000
Received: from m16.mail.163.com ([220.197.31.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJ7f-0000000GQyu-3V22
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 02:34:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=KO
	WUmya55eyguprcmqSsa/7LQQaqPNvdiCAgzxjzw+Q=; b=kt+fQtbKvzboSaKtEd
	Vd4y6DzQC/tHHqUNLAb/+1+bOCIDKMYsQn7/+ZmwAjYSyNWnGfWIv//ykWY+1KpY
	pIQKbtHGvQMDTDolHmdFtvDvYBCtOp5LcLxgEJMnv6xAtmt8geoGxeXMB7Bj4Kt4
	Ccm9i4dK7Vu0FIGtjBRbtqoOY=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD318ZrJhJrXby2NA--.21070S2;
	Fri, 04 Dec 2026 10:33:16 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Aaro Koskinen <aaro.koskinen@iki.fi>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	Russell King <linux@armlinux.org.uk>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-omap@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] ARM: OMAP2+: display: use IS_ENABLED(CONFIG_FB_OMAP2)
Date: Fri,  4 Dec 2026 10:33:13 +0800
Message-ID: <179635159347.74470.16721954824494760766@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD318ZrJhJrXby2NA--.21070S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFy3Ww17Xw4UZry5trWxXrb_yoW8XrW3pa
	yktayvkry8WF1xKayDAF1kWrW8C3s5Ww1jvrW5Cw129ayUZrWxZa4rKayDAasrJr93G3Wr
	ZFWYyw1IvFZ5Ar7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRZYFPUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7g0EzGsSJm351AAA30
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_183410_481593_0553C7AA 
X-CRM114-Status: GOOD (  11.86  )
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

OMAP platform setup does not create the display helper devices for a
modular omapfb driver. The helper registration is built into platform
code and is needed before the later driver can match.

Use IS_ENABLED while retaining the checks for a supported, available DSS
device tree node.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 5ce783025c82 ("ARM: OMAP2+: Don't register omapdss device for omapdrm")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built the ARM OMAP display.o target with Clang 18 and W=1, FB_OMAP2=m
and DRM_OMAP disabled. The omap_display_device symbol was absent before
the change and present afterwards with the same configuration. No panel
was exercised.

 arch/arm/mach-omap2/display.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/mach-omap2/display.c b/arch/arm/mach-omap2/display.c
index dbec3bb9fbf469492856cc1e35e472ddc62b0dd2..0b96e7da2eac45548088093264cfef7dc5e8ec90 100644
--- a/arch/arm/mach-omap2/display.c
+++ b/arch/arm/mach-omap2/display.c
@@ -57,7 +57,7 @@
  */
 #define FRAMEDONE_IRQ_TIMEOUT		100
 
-#if defined(CONFIG_FB_OMAP2)
+#if IS_ENABLED(CONFIG_FB_OMAP2)
 static struct platform_device omap_display_device = {
 	.name          = "omapdss",
 	.id            = -1,

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106


