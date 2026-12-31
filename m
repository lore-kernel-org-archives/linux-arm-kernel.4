Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F86606A6A1
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 23:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ie9Ponzp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UJqj2yOMT4wrZY6/SRsaCz9Suobq3aJUixMSOaYdfd0=; b=ie9Ponzpf8egOX
	pMb1/MFm+3pxNrc0jYJPVb8ythDSjcaCJ8MhZgEyxAAbYVAjgabQYOOIEzQXmj6t3vvBpgYSC71r6
	q/KilUry6/Ib1PgSxczQpoCp1sNP+S3xi74TsTkwzc502AhM2NXRw0vmbqB5ZeuRs6fAXg+3jMv0M
	qmeBrEpo/65GBlSeY6tqR8QjpYFHeDLmDuZfirA6QlkoV2snwrf0o2ZKz+WNC2yKQTJYccTAaCDll
	vV6h+YslIXdCaZ1RS6/iO6q6jSlWGvtWT9yA1NVEO5BbSBbEO5om1H9Ja4mvhs+KntWWrLvTsVaNA
	7VMY9ABpA+Si/XsQJ5hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjPzd-00000000gOZ-48HR;
	Thu, 31 Dec 2026 23:55:37 +0000
Received: from mail.erikinkinen.fi ([172.234.120.78])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjPyd-00000000fZ8-3piP;
	Thu, 31 Dec 2026 23:54:38 +0000
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 18F4C20229;
	Thu, 31 Dec 2026 23:54:34 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-watchdog@vger.kernel.org
Subject: [PATCH 4/7] dt-bindings: watchdog: mediatek: Add MT6877 watchdog
Date: Fri,  1 Jan 2027 01:54:22 +0200
Message-ID: <20261231-mt6877-initial-v1-4-f92ca163cf21@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6877-initial-v1-0-f92ca163cf21@erikinkinen.fi>
References: <20261231-mt6877-initial-v1-0-f92ca163cf21@erikinkinen.fi>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_155436_110456_70920FDE 
X-CRM114-Status: GOOD (  11.61  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MT6877 watchdog controls the connectivity and GPU resets in
separate registers. The MT6589 fallback would select a single reset
register with a different layout.

Give the MT6877 watchdog its own compatible and define the two reset
IDs independently of the hardware bit numbers.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 .../devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml   | 1 +
 include/dt-bindings/reset/mediatek,mt6877-wdt.h          | 9 +++++++++
 2 files changed, 10 insertions(+)
 create mode 100644 include/dt-bindings/reset/mediatek,mt6877-wdt.h

diff --git a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
index 55e687b4a6fa..70511c8cbe98 100644
--- a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
@@ -27,6 +27,7 @@ properties:
           - mediatek,mt6795-wdt
           - mediatek,mt6797-wdt
           - mediatek,mt6833-wdt
+          - mediatek,mt6877-wdt
           - mediatek,mt6895-wdt
           - mediatek,mt7986-wdt
           - mediatek,mt7988-wdt
diff --git a/include/dt-bindings/reset/mediatek,mt6877-wdt.h b/include/dt-bindings/reset/mediatek,mt6877-wdt.h
new file mode 100644
index 000000000000..f042d4dc8d4c
--- /dev/null
+++ b/include/dt-bindings/reset/mediatek,mt6877-wdt.h
@@ -0,0 +1,9 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+
+#ifndef _DT_BINDINGS_RESET_MEDIATEK_MT6877_WDT_H_
+#define _DT_BINDINGS_RESET_MEDIATEK_MT6877_WDT_H_
+
+#define MT6877_TOPRGU_CONN_RST			0
+#define MT6877_TOPRGU_MFG_RST			1
+
+#endif /* _DT_BINDINGS_RESET_MEDIATEK_MT6877_WDT_H_ */

