Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8496E606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 03:42:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=px+aBtls;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EoUa/Lbj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OTkNosmphpQdzp+hIQh1vfpLVUonZZ7j7ROWmWCFEkQ=; b=px+aBtlst/OdiCjIFxp0MIvsMs
	agfe73gsig92wpsLC4ypkRuj1I8VlRD7+Rs0Gf3s9B4yUymzvhh3dpLl+PgwnX8LWicxStXpyPvPI
	akeeMJsN1pPYIW5KI2ktHb+Aehxo7EFA5zd3ImVN0RFDlcNkG6xyonJfg8OUgdn8Atiha6n0qFZZB
	DW6O/GwTjbrndqUzxCW9KRsAPQ3QdiHatZ5lLeRE7S4QQ87LTQ6j+3xGXNWdYUxJnne5CCLbzZ4pm
	/8Db79fSvw1Mf7lyDhKAUP4G4x1tTdcXjn67cODwMnFF3Nmw2DlUzV3lcBJN8AJHfVmwpyLS9MFVc
	J7PX32oQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxiF-0000000DQ1J-2Y4E;
	Thu, 03 Dec 2026 03:42:27 +0000
Received: from m16.mail.163.com ([117.135.210.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxiB-0000000DQ0B-3tKy
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 03:42:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=OTkNosmphpQdzp+hIQh1vfpLVUonZZ7j7ROWmWCFEkQ=;
	b=EoUa/LbjqJ11ERkuoaiKC6suxjmk8+qPru1VIsoyMtHibdQVKa0GVVYjt6bSfc
	d+wFdZJAWEgjxUI/g857alfrd9jdaMTNdIv6gCpLRszyXcKvs906Rr2OrUiS5b9n
	eLkr7DKEr2uObK8O8GRdS7oXEmKDGwMjVXrBolNMnCQUQ=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgC33ywG5RBrgo8kJA--.36499S2;
	Thu, 03 Dec 2026 11:41:59 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Stephen Boyd <sboyd@kernel.org>
Cc: Pengpeng Hou <hppiscas@163.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andre Przywara <andre.przywara@arm.com>,
	Chen-Yu Tsai <wens@kernel.org>
Subject: [PATCH v2] clk: sunxi-ng: a523: export the main CCU OF module alias
Date: Thu,  3 Dec 2026 11:41:56 +0800
Message-ID: <20261203034156.61689-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PSgvCgC33ywG5RBrgo8kJA--.36499S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KrW8CF4fur1kKFW8Wr15Arb_yoW8GF15pF
	sFk348Kr43GF48ta1xJFn7WFWFgas8XFyjgry7Ja15Zr9rXF13ZF1rKayjgrn8Xr93CF1Y
	vrnrt34fJFWDJwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRCtCOUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gdZImsQ5QcggwAA3o
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_194224_468513_5BA779C0 
X-CRM114-Status: GOOD (  10.90  )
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

The main A523 CCU driver can be built as a module. Its OF match table
works once the module is loaded but is not exported for module
autoloading. Export it to provide the matching OF alias.

Fixes: 7cae1e2b5544 ("clk: sunxi-ng: Add support for the A523/T527 CCU PLLs")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
Changes since v1:
Use the author's full name.
Previous version: https://lore.kernel.org/r/20260905133452.64544-1-hppiscas@163.com

Codex assisted with patch preparation and the changelog.
Current review: Codex (Assisted-by: gpt 5).
Static review only; this revision was not built.

 drivers/clk/sunxi-ng/ccu-sun55i-a523.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/sunxi-ng/ccu-sun55i-a523.c b/drivers/clk/sunxi-ng/ccu-sun55i-a523.c
index 0714090cc3b08af800fed56f45c5f009a638a7ba..a812add654118f78c9c393cfdee247e9210cb7b1 100644
--- a/drivers/clk/sunxi-ng/ccu-sun55i-a523.c
+++ b/drivers/clk/sunxi-ng/ccu-sun55i-a523.c
@@ -1671,6 +1671,7 @@ static const struct of_device_id sun55i_a523_ccu_ids[] = {
 	{ .compatible = "allwinner,sun55i-a523-ccu" },
 	{ }
 };
+MODULE_DEVICE_TABLE(of, sun55i_a523_ccu_ids);
 
 static struct platform_driver sun55i_a523_ccu_driver = {
 	.probe	= sun55i_a523_ccu_probe,

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790


