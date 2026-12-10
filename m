Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CADA0606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=psuBTHmF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ns/X0697
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xB5coP5U6Ll+Ssu2rFA+Hom3eL+QFIqRipg9Q1zZKMA=; b=psuBTHmF/RLFvMUo5reh/2G3Lo
	0MaIWee6+PNxkj5HlkJPhO/Nk5J6TZTvjwff8F+zt4rag8qzkAGus7fqLJAvdANrwaqE47mPGiRKM
	AqULIt7PcAuVCEf48S7H8Idelzg+tte1JgcZ4lBqy6N/BXbuJrxeMe/G+iTZX9llRCPTO7mtInQiJ
	5qDWg3sXWaWC06toLLdrc8ilKdGwzUAO0DMayOqjqx0e7cdCkwu2/X9Ci78lgZhHGLvxzbyqQ2bLT
	g7Qd1P4bb+xkvkoe3ovQ4wT+XwoLo7e2V/mofWXjdxQFjzdFJ7cGojz6RVZsSHRIJAEOG5XVMQ4bV
	1eOxcnyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeuZ-0000000FRQS-35Vh;
	Thu, 10 Dec 2026 14:14:19 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeuV-0000000FRNS-20r2
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:14:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2EF0441324;
	Thu, 10 Dec 2026 14:14:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796912055;
	b=xkXSJ4dqw0R7g+z71VOPyhdv9FDT+O2dbvsoQbfsO8P5feNzyW+0MqHNIGyJVo7UHLRz
	 bgRsQU7eOkB1l7IibDMtqUUzpguYeVXTwAfK725z0r8tgQljRzW5+kr8iYOVWkawW4OZG
	 8Pn1Q7yh1RlCo5pHFLcTt5EcMC3oiEdpvyE9Nfw8v/t2NYXhfVKAmxajiFv4QtU2asTHZ
	 c8CLPS/ggLDn4N1bIF9PyaojmqAaHMyIB4K1N4GEn6y+22Ovm26kCmJ6HRruMDmSy9aJM
	 YwNcxVTX7BJUNX1dOuMSwrYpT/bC4LUmw3KIa5P30vuTAYaHFd1UsnzvBJHt3DXuJwQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912055;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=xB5coP5U6Ll+Ssu2rFA+Hom3eL+QFIqRipg9Q1zZKMA=;
	b=XdSKA93QbPSTtKp5NCmnKJpBy9/JjqBSgLvQbwmiwaS0sVcz1o7rGzcrqEHbjpNuErmw
	 bhUjv2okqakLvvw8knohCzMBvsw5tE5SLV58asS0nZht4cEJEldgVmQiQz8xHAYNHl9LO
	 4zhi+9slEIYnPHyszdJ2gIuSCc7k0GZeVG6sShL6b8L06bWcafA/LkZqmHArePOKpnCdB
	 63XCQdCNfNwtUJIkGOxiMIphxGAsEjjY2/Z0ibbIszoGeC4dboqJ/8MgYSEpayZMe6bDr
	 AEq9WUMB9sqLoJYx+H7VEUE89VNxfXeSnw+WO+cmvjeHLYWeLlLvjCAB960IPTD8Eow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8F9A51F0092B;
	Thu, 10 Dec 2026 14:14:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912055;
	bh=xB5coP5U6Ll+Ssu2rFA+Hom3eL+QFIqRipg9Q1zZKMA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ns/X069750MTIm2tfCx4P2fMn7GuzO0lCeTHg8D1TIl7uio2PF+uNbvYfXq1bp5gU
	 9IQrooyHH5dNW+xaNQwYYKHNkWpA44alklo+gjCaYkoiaEJfMbzpeG57so6GkpQmg/
	 iJLxi4Zk/zZNsh3Bib2iYn5qC1vvv5vBsyRrcub0GRgc4TZQfJwguW9H1w8OUyyJRj
	 RpusU+CvUKJugCW8lXkmtFaTShd3kJTV+FV+xWq7kSEIWnQzmD/nXtvwXUjpfxcStV
	 253yWzeed//nD1JSa2YVzaj+233tVxf0zx4OTLqMCCsqfKz7cxM/0gur16l5UQP5T5
	 bCXIHUh6rQzOw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AD2DC52085;
	Thu, 10 Dec 2026 14:14:13 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 14:14:12 +0000
Subject: [PATCH net] net: stmmac: dwmac-tegra: Disable clocks if reset
 deassert fails in resume
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-dwmac-tegra-v1-1-59cafddab58b@gmail.com>
X-B4-Tracking: v=1; b=H4sIALOzGmsC/yWMwQrCMBAFf6W8s4FNkFr8FfGQZrftFholiVYo/
 fdGPc7AzIYsSSXj2mxI8tasj1jBnhqEycdRjHJlOHKtdZYMr4sPpsiYvDlz1xKT9Rcm1OKZZND
 P73ZDlIL7X+ZXP0so3w/2/QB2XKK/dAAAAA==
X-Change-ID: 20261210-dwmac-tegra-4d860d01a7d0
To: maxime.chevallier@bootlin.com, edumazet@kernel.org, 
 andrew+netdev@lunn.ch, p.zabel@pengutronix.de, pabeni@redhat.com, 
 mcoquelin.stm32@gmail.com, kuba@kernel.org, jonathanh@nvidia.com, 
 thierry.reding@kernel.org, davem@davemloft.net, 
 alexandre.torgue@foss.st.com
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-tegra@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 james.hilliard1@gmail.com, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912052; l=1932;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=KDt1BlBDNfuU4iukhhKb7Ripb4dCXlE4ysAgCCOr0dw=;
 b=GRJsmpWvDa/tbmhBz4QytgSETTLH7vyAEuU+YsCetCLKSg1RuVs+rm/JcXpmw34tRwwjKQy+E
 vRfdHcNU4XpAzw5IOFVmZgb5x0nAN6rfW3jzct4kBqOaHKmAv5Lukgd
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: shyckless@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Suyuan Wang <stevewong@hust.edu.cn>

tegra_mgbe_resume() enables the MGBE clocks first and then deasserts
the MAC reset. If reset_control_deassert() fails, the function returns
without disabling the clocks again:

	err = reset_control_deassert(mgbe->rst_mac);
	if (err < 0)
		return err;

The later error paths in the same function (the TX lane timeout and a
failed stmmac_resume()) already call clk_bulk_disable_unprepare(), so
the clocks stay enabled only on this one path.

Disable the clocks on this error path too.

Found with a static analysis tool and checked by hand.

Fixes: d8ca113724e7 ("net: stmmac: tegra: Add MGBE support")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
The same reset-deassert cleanup is part of a larger change in James
Hilliard's stmmac series, which is deferred in net-next:
https://lore.kernel.org/all/20260927-submit-stmmac-reset-fixes-v1-v5-13-feec6c14dd06@gmail.com/

This patch sends just this cleanup separately for net.

Compile tested on arm64 (W=1). I don't have the hardware.
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c
index f786b6ce4480..102faa960d0c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c
@@ -79,8 +79,10 @@ static int __maybe_unused tegra_mgbe_resume(struct device *dev)
 		return err;
 
 	err = reset_control_deassert(mgbe->rst_mac);
-	if (err < 0)
+	if (err < 0) {
+		clk_bulk_disable_unprepare(ARRAY_SIZE(mgbe_clks), mgbe->clks);
 		return err;
+	}
 
 	/* Enable common interrupt at wrapper level */
 	writel(MAC_SBD_INTR, mgbe->regs + MGBE_WRAP_COMMON_INTR_ENABLE);





