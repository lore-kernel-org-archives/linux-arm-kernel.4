Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A96606A329
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 13:45:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vqAZzPq4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DRQSdcgV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=; b=vqAZzPq4n5V7FN
	QoBUpWi14nUDxxTd6cZWC81yN9yCDxpB4dm13EXBxUnlqrvUf/cRbfWJuZyKIJJHwd2sGtHK+ITth
	9FnBuSNhX/nqp4Q2rMEdQvzKmhWoKPPQ/vm3vAABMPkCqigAFO6a0++UBhW4G6+tw3YJ7/fMP8Eex
	Ci5FsOjvnaMlCO0aOGO1Q3y4DKlcm5f2IHqzNFgJioCOTvpAuBZxS2jMA7eQt22gED4tZHMJw2e9g
	B6DXlyuDtrtr1nBwj4IrNPgX/jSfkNJ4lmENg/nsTdDhw/gFyitBu7A76pEzAaiynO6NUKCDFb49F
	xN/7jRC/oL8R14wuy13g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOA5-00000008IkR-3YeH;
	Tue, 01 Dec 2026 13:44:49 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOA1-00000008Ibi-3YML
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 13:44:47 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-48e3b22e971so6086780f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 05:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796132684; x=1796737484; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=;
        b=DRQSdcgVa+RKyzDD0Hrchk+XFI7+pYRg2vFqP0+gnzw7VJF9JPX2JssLpKeObFkQU2
         SxpjgROSYAyXE+N0pIArUetGcLcQ7zWK04ygRqofSQQqMU/8KEaEF2pH/D/1QDjc0Ig3
         SwFyjc6qkqzvb9k4DBoasPOwheLULguQR6yeQW4jBCIOUh0yoKYjtvfjAsgoX3naCq61
         jgm4jIukuDW9b4BqW+kmBWXqTtsKwwaPjAH/cV/GiAwiT5yzvdmZ8zWZx42fmHzw696e
         Cbj2v1kcKqyAAOb+gx2OvLTdLqzJOhF1hVxuEN2BZro9ETMMHYDR62D1590zvp/BfDuS
         BI2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132684; x=1796737484;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=;
        b=VXq118ifomnLwL3Sf4trZkgOLHXec22KUGgnap7KeFLOzU6geaXOg1FV7Ua9D6Y+9Y
         sMQwoa20IafPaRyF+F/n8GhNiWrM+xkzNyeA8fNR4anDXHHnH1vLVwECjvNZ7YOeiuDJ
         ifcYEbl/1t06SIvTwQZtfYJMPzp/Wnh2QZSyMHzdOV0djQ5kZjNduy0Yr76hFyO3Mw3b
         3KUBEEy9tYR60S5lzVUTOsfLRWAc9Sj+1IAfmTAGo66sY72XqAc6zkzAKzLBqhqoaGRE
         cLK3U0Znn+tcv+SaWr4j/fJ0De0/5HDGsWoNYrZHQCCVrTUrm2RxUaMZww+VszA5uzAB
         UXTQ==
X-Forwarded-Encrypted: i=1; AL+hErEi46qXrq3f5XhjE9WjHsJH9Ucrt9d7IvWS6hf2+a8/kxgPfa0NrE3pW9J26kPQM9ELqjf8u7mBvPGlaEc3USXV@lists.infradead.org
X-Gm-Message-State: APuU4Z/tU/iyq4Z5JmTzadEwkhdKV1z/m1CenxCE8zjUf5zRFx7Cz2e1
	C+iw/7r68mpCVpRD7k9MYF9EVmcpB47cEIb0/LVjWHJQLtinCghyinZz
X-Gm-Gg: AZFdTZcFbgeb3uNJ7zfwgIYK73sNPu3/caJP1RL+SBkAB+McXEdMJ4nysExbZThXUsh
	rjqA1q2MdlTFPGUgvaUeoqO4ATfxKkrgl6eJI3Fu7fMRHLYTn6AfZhjMA/ndf6RUS8UDAREEkDP
	avRfbBZpLOfONz7CrNUwIk71RTeQy7C51qh6nGAn8Qppi9AcoN3PTN/kM4+tREDXGik5sij2p3H
	DxRGgac7zG6Vo/Kmqk19rf/4+vZ5UWW5hj4Y+G4mX++Fa49QiQDEpt/N+koEOXMdRN/OQd0vpFp
	OVB7oyD790a7CXIhmlGEhq3NFbMkEQkHlyAG6EspLliz9bJg9Z/XYi3nl1VheaborvT7pLbL+BF
	2+H8F/dnvt4z3nxnaofL2kHV/UmO++2wk1UJCppOC9l+ysE+m9PC04WcmdvGMGe8FuNdboP+pQV
	hUyeDcFLRSoo3iGIcGCql4V627rIWy8pMXuVWy5zjVbXs0aR8NoQVo8YBJLO9oSJYnftJ3PRRmw
	UtpEIxxx5xZwoMgUVrT8g4T0GD581i5O9StptB8xKbGHH3q9g8Ze9bQ6xdyrb0r9f4t7pyvOkia
	i37784JO2g6Hb4u1ShZf6EIxyuUM4i0JaHicUuS96uC7a7VIQeEHXQ3/3P2v8VmjGk7Zv3tbtU1
	WpiO2aT4O6DpP/CYkHHs=
X-Received: by 2002:adf:e010:0:20b0:4a8:647c:f965 with SMTP id ffacd0b85a97d-4abb348dae1mr53710871f8f.41.1796132683807;
        Tue, 01 Dec 2026 05:44:43 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm70195987f8f.4.2026.12.01.05.44.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:44:43 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Qingfang Deng <dqfext@gmail.com>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Ahmed Naseef <naseefkm@gmail.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v6 4/6] net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
Date: Tue,  1 Dec 2026 14:42:05 +0100
Message-ID: <20261201134415.137116-5-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201134415.137116-1-ansuelsmth@gmail.com>
References: <20261201134415.137116-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_054445_933359_18284230 
X-CRM114-Status: GOOD (  12.15  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Now that the Mediatek GE SoC PHY are split to their dedicated config for
Mediatek and Airoha, we need to imply also for this new Kernel config.

The correct config will be selected automatically based on the GE PHY SoC
depends rule.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/dsa/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/dsa/Kconfig b/drivers/net/dsa/Kconfig
index d62f0cccf13d..0283bbbb77d7 100644
--- a/drivers/net/dsa/Kconfig
+++ b/drivers/net/dsa/Kconfig
@@ -56,6 +56,7 @@ config NET_DSA_MT7530_MMIO
 	depends on NET_DSA_MT7530
 	depends on HAS_IOMEM
 	imply MEDIATEK_GE_SOC_PHY
+	imply AIROHA_GE_SOC_PHY
 	help
 	  This enables support for the built-in Ethernet switch found
 	  in the MediaTek MT7988 SoC.
-- 
2.55.0


