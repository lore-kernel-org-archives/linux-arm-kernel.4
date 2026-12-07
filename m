Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA67606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 21:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W9iEQ90R;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bdc1xxbV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1X/iJ/1S3ZWS93EhrizGq8aB/lCRCqzYi2trWiuY/hQ=; b=W9iEQ90ROykSeygSORskVvDhz0
	FpKwTTbIiQHt+dgq78oeeIFry6T6BQHbJSw0IOZVJw8G8ltxK4A+k20sTjzCsrKsN7gL9DQOhGHMf
	W+Hy4O9a0J7ENjtj3G9r0HaBrXHDmlPXcXQprr4ZZQuwkuT44sby8Lgd1GStkmE2H2rR/cD/6rTXG
	zpAvkJQ+kNNFA5+/5eWcfB2UvrnpE1p4C4UzIVz7uVepFDYs2Q87Sb3XhjZvly5cH//UNi5ZEBry/
	H7Gjx4Hd5lLPe5LbnmchTC44EtqGJtRwYuVhRpLoaY/22v/jLAB00daqnhnPAGP4h+nMCETH4TCCI
	FGkhM6ig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagas-00000007Wuu-2jeH;
	Mon, 07 Dec 2026 21:49:58 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagao-00000007WtR-1Pab
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 21:49:57 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so26907835e9.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 13:49:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796680192; x=1797284992; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1X/iJ/1S3ZWS93EhrizGq8aB/lCRCqzYi2trWiuY/hQ=;
        b=bdc1xxbVvnThHzEy3aHTNIZvlbfSPralfYBLRKp7gMAMWh4VGLPfGlhh+StEcA1226
         GHfItkkDxKygELYNqdan+pHfNdIQu/rj7SPrJGpk2jyoHgTlwfW09HlbhJ53Z/PzTSMa
         oLlkSDeihle8GFKl70AVOt+W4PxuN+TcrLHeA2eNA/1+hYKVgtFReHpSrf7ARY+EHlFa
         48Wz6OrgUPVOxqT1uLZ8AWB9k5sNWUlSzhMKPffLyuAqp+mA3KNC+H0ej4uo9sszsPSH
         uMS/p3M64wMVGUVic8C9Nuzc4DpGGJT9lB63NAzHEWjhDulLic71oarlIy8wZ7O6lgeq
         36rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680192; x=1797284992;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=1X/iJ/1S3ZWS93EhrizGq8aB/lCRCqzYi2trWiuY/hQ=;
        b=rqFjKuxiv0cQ4CyKLjeKx64xjRN3TIB6PQGUUxclh2No+O4EujyLTsiLhUr33Ol/PM
         8SGWFHvREg2rvIPlg16p3vST4FLph1qyuLVq4sJyaeMU9GPQ8mdsv2jlS2vVmwBEkqnE
         DSmY3O/29ScUMEGplNQp29CQ9W9VM06/IvLYwCqcWmIAd9I7Z55xa4ri46ds6Fe6N+IV
         MFpH/W8KqX9ygRFcLFY6uz+JF/9spz7cicfkPcDJJ2mLCDfiHCrodWS7wAoV+sNFeL1q
         pChCi5kxJAvR32YYoPpSq6RdNPP7dVrvyLcBTPJsJVjoAerZAdSOm3O5SpERMGtvlRoM
         51pA==
X-Forwarded-Encrypted: i=1; AL+hErEIse1B2GFBK8nLc/ineeKMIVh1fJpGTxEmuO0gkEykXo1wrKJRb5CBpce9nIn+xczT1y8nTaoTEPF6fRFXoCVZ@lists.infradead.org
X-Gm-Message-State: APuU4Z/HCFmdIbMI6D2HhzvPe5zBkyr/Ooa4DFuJkpTi7+gVOpFYDUCd
	G0/chj+kVAo/fmgO8tPsLtUs3ZFuyYKvqCIAl1UCLaotVHBN+5NX1Npm
X-Gm-Gg: AZFdTZfsDAHv9xihNCVJqOJeIvR2eOLQTxH3N3ptv1oqAW8YcQWRZo2M15qyYtpFjOR
	nL9T5X48SaisZOvx1hsGNin+VkMoB6bPS7X9miJHRm4t54EmZ0Lu5TwkCLgoVOFL6VEm9wyNRMG
	0dQWIamfgPyNd2ho5Fqq25BDk0e34hFFufAcCREGITANSIrtA7oqkug2l/O1fxG8I1IYVWKxhU9
	5vFKADkooakrT+9/6HsogfiQZC/iAVkdnGgR3YNJxZZ7Qj9X7z2v9tKRkiGH4s66/rnZ67ADmZX
	J2zPUHDfTsMTawLI3hvgeBZj0m7cMFWGLQvgphwIstHrNHJmzTffu2fDHslNtYP8W2FqYzLDLhi
	4g4hUVPiFZJFIbZInKkzCoYxT1ga/HYCUohGgKLRY7p0LKITYBAbYQiHt71Gzw8vIfBwcmARjyR
	Ag4Y9gZslOlb4shO5G7k88TZ+X2BdIJdN6D/kzL4vSmU6R9sdd7Em+scC1oIILuPTmrpoUzrYUf
	NxdBWZFQeMyl+FJtE2Lvi5c9rzngxpVeB0p8oftLrE2gqSe63UJHgN9U0eKPcqNz1g6v9ONZdv/
	hTlqdfaKAFePOQro+FghfeRvstjxvskhgHxHbsk3ffqUN9hzNw43uGFCtE7lLwhBk+xzqY/3
X-Received: by 2002:a05:600c:3b0e:b0:4bb:6847:791f with SMTP id 5b1f17b1804b1-4bbeb8bd481mr251492905e9.7.1796680192216;
        Mon, 07 Dec 2026 13:49:52 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:1396:2b87:c9e9:eea6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a19d7sm4806265e9.0.2026.12.07.13.49.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:49:51 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 08 Dec 2026 00:49:48 +0300
Subject: [PATCH] clk: mediatek: Fix module dependency cycle with
 mtk_clk_get_hwv_regmap()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-clk-mtk-hwv-cycle-v1-1-6a63b079d5b9@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ7CIBBA0auQWXeSlgWiVzEu2nFqx1ZsAFFDu
 HupLt/i/wyBvXCAk8rgOUmQp6voGgU09e7GKNdq0K02nW4PSMuMjzjj9E5IX1oYrT3q3hBZHgl
 qt3oe5fN7ni9/h9dwZ4r7CErZAJ1ojqt1AAAA
X-Change-ID: 20261207-clk-mtk-hwv-cycle-8892a6cc8efc
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Laura Nao <laura.nao@collabora.com>, Chen-Yu Tsai <wenst@chromium.org>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_134954_442633_DD1521EB 
X-CRM114-Status: GOOD (  15.36  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

clk-mtk.c calls the registration functions of clk-mux.c and clk-gate.c,
and those two call mtk_clk_get_hwv_regmap(), which clk-mtk.c exports.
With COMMON_CLK_MEDIATEK=m each of these files is a module of its own,
so the modules depend on each other and depmod fails in modules_install:

  depmod: ERROR: Cycle detected: clk_mtk -> clk_mux -> clk_mtk
  depmod: ERROR: Cycle detected: clk_mtk -> clk_gate -> clk_mtk
  depmod: ERROR: Found 3 modules in dependency cycles!

Seen on arm64 with MFD_SYSCON=y and COMMON_CLK_MT8196=m as the only
MediaTek clock driver.

Make mtk_clk_get_hwv_regmap() a static inline in clk-mtk.h, so that
clk-mux and clk-gate no longer import anything from clk-mtk.

Fixes: be8999925937 ("clk: mediatek: clk-mux: Add ops for mux gates with HW voter and FENC")
Fixes: e504d3bdb3d0 ("clk: mediatek: clk-gate: Add ops for gates with HW voter")
Cc: stable@vger.kernel.org
Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
The MT6895 clock series [1] adds a third caller in clk-pll.c; with this
fix it needs no change.

Tested by building arm64 with COMMON_CLK_MEDIATEK=m: before the patch
modules_install fails with the depmod errors quoted in the commit
message; after it depmod is clean and clk-mux and clk-gate no longer
depend on clk-mtk. Also built with COMMON_CLK_MEDIATEK=y and with
MFD_SYSCON=n (W=1, no new warnings).

[1] https://lore.kernel.org/r/20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com
---
 drivers/clk/mediatek/clk-mtk.c | 16 ----------------
 drivers/clk/mediatek/clk-mtk.h | 18 +++++++++++++++++-
 2 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index 26e5e177929f..f4c4a11724d7 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -731,20 +731,4 @@ void mtk_clk_simple_remove(struct platform_device *pdev)
 }
 EXPORT_SYMBOL_GPL(mtk_clk_simple_remove);
 
-struct regmap *mtk_clk_get_hwv_regmap(struct device_node *node)
-{
-	struct device_node *hwv_node;
-	struct regmap *regmap_hwv;
-
-	hwv_node = of_parse_phandle(node, "mediatek,hardware-voter", 0);
-	if (!hwv_node)
-		return NULL;
-
-	regmap_hwv = device_node_to_regmap(hwv_node);
-	of_node_put(hwv_node);
-
-	return regmap_hwv;
-}
-EXPORT_SYMBOL_GPL(mtk_clk_get_hwv_regmap);
-
 MODULE_LICENSE("GPL");
diff --git a/drivers/clk/mediatek/clk-mtk.h b/drivers/clk/mediatek/clk-mtk.h
index 11939e3e0b38..c109299b9a88 100644
--- a/drivers/clk/mediatek/clk-mtk.h
+++ b/drivers/clk/mediatek/clk-mtk.h
@@ -10,6 +10,8 @@
 #include <linux/clk-provider.h>
 #include <linux/io.h>
 #include <linux/kernel.h>
+#include <linux/mfd/syscon.h>
+#include <linux/of.h>
 #include <linux/spinlock.h>
 #include <linux/types.h>
 
@@ -272,6 +274,20 @@ int mtk_clk_pdev_probe(struct platform_device *pdev);
 void mtk_clk_pdev_remove(struct platform_device *pdev);
 int mtk_clk_simple_probe(struct platform_device *pdev);
 void mtk_clk_simple_remove(struct platform_device *pdev);
-struct regmap *mtk_clk_get_hwv_regmap(struct device_node *node);
+
+static inline struct regmap *mtk_clk_get_hwv_regmap(struct device_node *node)
+{
+	struct device_node *hwv_node;
+	struct regmap *regmap_hwv;
+
+	hwv_node = of_parse_phandle(node, "mediatek,hardware-voter", 0);
+	if (!hwv_node)
+		return NULL;
+
+	regmap_hwv = device_node_to_regmap(hwv_node);
+	of_node_put(hwv_node);
+
+	return regmap_hwv;
+}
 
 #endif /* __DRV_CLK_MTK_H */

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-clk-mtk-hwv-cycle-8892a6cc8efc

Best regards,
--  
Alexander Letuchiy <asalde.le1@gmail.com>


