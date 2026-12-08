Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB319606A680
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:54:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AXmRAkK+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CAdfxP+9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Lj103a9PydIayp/3pYL/ZzbQcwYf1jfdkEoQ0warEBo=; b=AXmRAkK+WaJ+xl
	7Tmi0vOtZ8PVFw8GaD9VcFloOi/c6FAQlM6OmEfJyOp3M0fwAvMBd8ek1sl1nrR9USK0VcyQngq2F
	IdB63be9A+tpFTibvueS+4LwyKyru7WkgGnU2WMn/qHkaeZovJuhxorMTvf1HiFR0cd/jpxCLnm58
	QWtfx3fwjurLKE5yOJsRcJ6gyyRrgkP28j4caf0e8WwsEckNyd1VC8xN1gI9AfHx1oB7ECfKFX/D4
	xQ2gFwknSH2737npqaOWancd8wQLEHp4EyyA3hPCFHm94+RHsW4xNCujDkBDMBUSMhohsIj+Y/xd7
	W4cxiH4v9E7O660akSLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawa4-00000009IbF-1zl3;
	Tue, 08 Dec 2026 14:54:12 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawZi-00000009IYv-0Xmt
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:53:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9177E62608;
	Tue,  8 Dec 2026 14:53:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 086711F00936;
	Tue,  8 Dec 2026 14:53:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741629;
	bh=Lj103a9PydIayp/3pYL/ZzbQcwYf1jfdkEoQ0warEBo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CAdfxP+98drUMOsqJ2dmtn975P64tMB2Io7sjaFPzrngidJNKw88n4M/GeIw4GY+M
	 837A4VElPN8JKKl8sk49bWjp5YXFMrAX1LlLoyayfzDUOZvNd64OVvWZiMnZPd9mRo
	 3uy0QYlqC/k3vNIGLouhF2LogTSIqtMths5ge2Vt4UkymPsRRkN0wRvR3nX+/MTVIR
	 Rx9E0cAq1TYXzn0BbFsGEyQprCpBo9Tlg58R4jLiyFuscavedauKCy81SgePNb9T0k
	 2RPVVtg2+i8V8zK3XawdazN86lsyHCqEPdPtolLpiaX41EngXMjK1cigIAqc90dJLf
	 ZhIYiBQlWR2WA==
From: Chen-Yu Tsai <wens@kernel.org>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Arun Iyengar <aiyengar1990@gmail.com>,
	James Hilliard <james.hilliard1@gmail.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: [PATCH net 2/2] net: stmmac: align BUF_SIZE_8KiB to 16 bytes within 13-bit descriptor field
Date: Tue,  8 Dec 2026 22:53:34 +0800
Message-ID: <20261208145335.2357050-3-wens@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208145335.2357050-1-wens@kernel.org>
References: <20261208145335.2357050-1-wens@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 8137b6ef0ce4 ("net: stmmac: Fix RX packet size > 8191") changed
BUF_SIZE_8KiB from 8192 to 8188 so it fits in the 13-bit enhanced RX
descriptor RBS1/RBS2 field (ERDES1_BUFFER1_SIZE_MASK) and is a multiple
of 4 bytes.

However, DesignWare MAC DMA engines require RX buffer sizes to be a
multiple of the DMA bus width (4, 8, or 16 bytes for 32-, 64-, or
128-bit buses) [1]. Because BUF_SIZE_8KiB is used as the RX buffer size
across DMA descriptors and registers, 8188 (0x1ffc) is only 4-byte
aligned and violates the alignment requirement on 64- and 128-bit buses
(where hardware ignores the lower bits).

Align BUF_SIZE_8KiB to 8176 (8192 - 16), matching the 16-byte alignment
of BUF_SIZE_16KiB (16368) and BUF_SIZE_2KiB (2032).

This patch and commit message were drafted with Antigravity (AI coding
assistant) under the author's direction and review, and compile-tested
with W=1 C=1 on arm and arm64 (not hardware-tested). I don't have
hardware that supports enhanced descriptors.

[1] STMicroelectronics STM32F4 Reference Manual (RM0090 Rev 22),
    section 33.6.8 (RDES1 RBS1/RBS2);
    Intel Arria 10 Hard Processor System Technical Reference Manual
    (683711, 2023.07.23), section 18.5.3.2.2, Table 192

Fixes: 8137b6ef0ce4 ("net: stmmac: Fix RX packet size > 8191")
Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
 drivers/net/ethernet/stmicro/stmmac/common.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index 947eac0170aa..fe47760058d7 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -533,7 +533,7 @@ struct dma_features {
 
 /* RX Buffer size must be multiple of 4/8/16 bytes */
 #define BUF_SIZE_16KiB 16368
-#define BUF_SIZE_8KiB 8188
+#define BUF_SIZE_8KiB 8176
 #define BUF_SIZE_4KiB 4096
 #define BUF_SIZE_2KiB 2032
 
-- 
2.53.0


