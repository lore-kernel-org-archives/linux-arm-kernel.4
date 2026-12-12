Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEBDD606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 10:55:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EOqinioc;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=W8x0ORIR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cqNbDxhOmhDSz7hMe0rfVbkVams98xDbFpadx8clFUQ=; b=EOqiniocNgccSOmOOWORqx3/hn
	ALg0RghBZbPP0YAa+yVZumh2XKr1+h+tpRPRy/FNwU2nCWmfbPbcCE/SLgOLIujiJt5goBkvWP5o9
	Ex3GBUL+3IE2pec5zSh0OeeDiuALHzzsnqQCDkBgvSLoZfHq9xKHg4NMv6Rm0LUieevnQQwayq16I
	LhACMeIpt2h+pnP6jUiA+9FTJV2/tzQ/veNjYaIG4UV9ctsWtFS/UIvOavLHkHofOlUmB2v3GEllK
	cQevnUiITEuiUq4+APB+QUmwb+sgm7gCb59la8o7jgNpqZ6wSPiXBs4uE4D1wvXn/SGOwLo0Ubaet
	UWkr8+oA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKlb-00000002u75-2idE;
	Sat, 12 Dec 2026 10:55:51 +0000
Received: from m16.mail.163.com ([117.135.210.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKlY-00000002u6d-0gCr
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 10:55:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=cq
	NbDxhOmhDSz7hMe0rfVbkVams98xDbFpadx8clFUQ=; b=W8x0ORIR1M8mq5OEkT
	z1z1QdaP1XaDdh4rBvz0yYYE7J8i8/WI68CqlMHfSnTHSLFDJOqHG6LnioskoXmY
	PStvQvLcrEiFJMzOEnABe6xOTDXe8XQG+SR5P4sEh3BXjaQj1Eht9QjwXpqRzAIj
	l7xWEeN4XNpLiJNFyMpfKINFE=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDXr04FKB1rrN8WLg--.14015S2;
	Sat, 12 Dec 2026 18:55:02 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>
Cc: asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] cpufreq: apple-soc: release args.np after of_iomap()
Date: Sat, 12 Dec 2026 18:55:01 +0800
Message-ID: <20261212105501.82997-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PigvCgDXr04FKB1rrN8WLg--.14015S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ww47Zw4xAr4rKryxKw1ftFb_yoW8GFy8pF
	W5WayUCr1rtF4vgw1DuFWUW34aya92yrWjgw17CanYvr1DXFy8Z348WryYgFZ5ArZ5JFnF
	vr1UA3Z29F45ArDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jSHqcUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC+AYtwGsdKAapBQAA3n
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_025549_064330_810B5927 
X-CRM114-Status: UNSURE (   9.97  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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

apple_soc_cpufreq_find_cluster() drops its reference to args.np via
of_node_put() right after of_match_node(), then passes the same node
pointer to of_iomap(args.np, 0).

Keep the reference until after of_iomap() returns, releasing it on both
the !match error path and after mapping.

LLM assistance was used for code review.
Runtime testing was not performed due to lack of the required hardware.

Fixes: 6286bbb40576 ("cpufreq: apple-soc: Add new driver to control Apple SoC CPU P-states")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/cpufreq/apple-soc-cpufreq.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/cpufreq/apple-soc-cpufreq.c b/drivers/cpufreq/apple-soc-cpufreq.c
index 7c50ce74f..63332f8bf 100644
--- a/drivers/cpufreq/apple-soc-cpufreq.c
+++ b/drivers/cpufreq/apple-soc-cpufreq.c
@@ -220,13 +220,15 @@ static int apple_soc_cpufreq_find_cluster(struct cpufreq_policy *policy,
 		return ret;
 
 	match = of_match_node(apple_soc_cpufreq_of_match, args.np);
-	of_node_put(args.np);
-	if (!match)
+	if (!match) {
+		of_node_put(args.np);
 		return -ENODEV;
+	}
 
 	*info = match->data;
 
 	*reg_base = of_iomap(args.np, 0);
+	of_node_put(args.np);
 	if (!*reg_base)
 		return -ENOMEM;
 

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0


