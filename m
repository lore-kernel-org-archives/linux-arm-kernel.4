Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE76606A698
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 04:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IQWYVPlF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZNoGSVd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=o6eE3zpay7sna3M9e1XvUnO37Q7YfNyoLy6jHrvP7sE=; b=IQWYVPlFksBV3QwgFnSoW5Dpvq
	Eeru0KlMp4QO0QMWLLLpOlvhJbqbSQX1Y9h0qc+wfgnn10ZvlIVSY0G3adubGLPVhRNFT2Brj0g29
	IKGPFI8jHYZFTLvU+NnUj7BdgY9iBxMONcf9NfciXeIIRBWXTE2HO3k6wzABkLOdhtDKBt75/K9re
	qxfk0hFHywGWkzpLlKR+Z33zdi+g3F/j+Sc5Q+hMtaFIm8m70luzvy3cUNu8pKI41CtV/HYUgxL9G
	rUVLQavvyk+R9VN9M7mdR6v/RyqpfwTZJHKZJs+AXdlqm+KM7U5p5sN+KWpfFKU0iqFXuNk5ihZan
	ExzlJB1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi2VO-00000001ZNO-2IJ3;
	Mon, 28 Dec 2026 04:38:42 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi2VN-00000001ZN5-1VCJ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 04:38:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BBB9743738;
	Mon, 28 Dec 2026 04:38:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798432720;
	b=IvxzgxCQNAL0iohvZSBUxetGxmSPsLcltxctEaL79Z3kJxnOuO+3f8RYkQd2E+MMUV/N
	 tGyWPGPQrBgFLcrZSwmjSXwjlckHgTP3Ng0Re3lU624s1YDKsjUf30YnLz1d0oG5qZnmh
	 huWmGbQz04o3ZdK2+jTn72iRTgPk+jvEm4hrQAqChv2XSOuH90rzWua0JaHjKcmSxGGC+
	 sLe9ganogHsMC4m2FrjPCzak5pfZlU1n1aH8BVS+0dKBnitr9iQB9K2Y/WqoBGG9tOA3u
	 6j+gb2O4rQYDQaEPQdvqxoA1GwA1eFl0wC6Xg0zJ7JqKIXWGAMK5cR64gF0U53hberA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798432720;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o6eE3zpay7sna3M9e1XvUnO37Q7YfNyoLy6jHrvP7sE=;
	b=vbLRy7wE3n1qldF6GnVp2ixIwE1yyCOnz7am9kt2LNP3383prwykg/l2rwOcZ7YBCs8L
	 Ohb/Cz7ArO6HfYCReXcrZjY65DJMmDqUJoST3pd4hBBA6bwy7zzx62YaZaIN84YrfvKUJ
	 au03asZMPgKlp/aogrBppke4wNq5kBygaFvnwqtKSfjMsFjH6fMiBsz65ZdDIXKMoXLa+
	 HNQAD0ic9y69sEyJGVjlVIRWQkj9fSc33b20Km0EiE4E1rsO0mzEMQbaFeIX4vOAccE0q
	 Udbo/NtMEQOdUdJovysSdqB6Bz5TLO16L48XQNZSyIkZzEm3wGIf2J6JGpcpUoxs8fg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 17B931F000DA;
	Mon, 28 Dec 2026 04:38:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798432720;
	bh=o6eE3zpay7sna3M9e1XvUnO37Q7YfNyoLy6jHrvP7sE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dZNoGSVds0GEF8TrUlB3dVlpcSmQLUEix1nmPuAQV6ywDR+yHp4xOWmY+T+kLs6Vz
	 RsLY5AeNt8Jz6HNsO0Dz0OSd9ezsyQ/pDWE18b9lvWduLO4cbX8j+EhkzeYkYIxMzT
	 tRWzTPcuU7Ko1wSdbLqwW0X+CDupMs1kP7FzD6YfUXKk7q7SrOYvsqI3wQSGZKkMpB
	 HsV7fhEc6JlKfu9u948NfyKBIGUVf+9A/33zYyxc/nxC0auZAgwaM+tn3s47pz8Nvi
	 9Aoe8kQkNmhIH1MaWNxTqWgPC+NTkH/G6h4lop8WIiI0XQEf8LJqJk7h4j2XOW5fkZ
	 nERu6nqYFMS2g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 975C458288;
	Mon, 28 Dec 2026 04:38:39 +0000 (UTC)
From: Xingjian Du via B4 Relay <devnull+xingjian.du97.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 23:38:39 -0500
Subject: [PATCH 1/6] clk: pxa: add determine_rate to muxes that have
 set_parent
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-b4-series-1-pxa27x-fixes-v1-1-a63c1416be8d@gmail.com>
References: <20261227-b4-series-1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com>
In-Reply-To: <20261227-b4-series-1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com>
To: Daniel Mack <daniel@zonque.org>, 
 Haojian Zhuang <haojian.zhuang@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, 
 Russell King <linux@armlinux.org.uk>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Dominik Brodowski <linux@dominikbrodowski.net>
Cc: Arnd Bergmann <arnd@kernel.org>, soc@kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xingjian Du <xingjian.du97@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798432719; l=1180;
 i=xingjian.du97@gmail.com; s=20261228; h=from:subject:message-id;
 bh=saM9ecqYJiJKaCjdNgWemetQY53prlxLEpvzWqBtX50=;
 b=lHCMNZCqYOdXMAxMXBEc7FdImsaK3nM139m2S3SDozws42SY1B9wGxT2BmzGeRK0hajKeltfI
 ZxsUmSDFlzBBjg3pqA/aW8Bd21PZzxBG4cFx6s5z71WW8OlaZ7DIZL1
X-Developer-Key: i=xingjian.du97@gmail.com; a=ed25519;
 pk=GpFy4vAWEcPF9KpjB4bG0NmCI97UaWCgbQow8i5E0gc=
X-Endpoint-Received: by B4 Relay for xingjian.du97@gmail.com/20261228 with
 auth_id=2024
X-Original-From: Xingjian Du <xingjian.du97@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: xingjian.du97@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xingjian Du <xingjian.du97@gmail.com>

Clocks declared with MUX_RO_RATE_RO_OPS (such as the PXA27x system_bus,
memory, and lcd_base clocks) set .set_parent = dummy_clk_set_parent
without providing .determine_rate.

In __clk_core_init(), the common clock framework rejects any clock that
implements .set_parent without .determine_rate and returns -EINVAL. As a
result, these core clocks fail to register during boot.

Wire up clk_hw_determine_rate_no_reparent in MUX_RO_RATE_RO_OPS so the
clocks register cleanly while keeping their existing non-reparenting
behavior.

Signed-off-by: Xingjian Du <xingjian.du97@gmail.com>
---
 drivers/clk/pxa/clk-pxa.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/pxa/clk-pxa.h b/drivers/clk/pxa/clk-pxa.h
index 7ec2d2821..695d02f22 100644
--- a/drivers/clk/pxa/clk-pxa.h
+++ b/drivers/clk/pxa/clk-pxa.h
@@ -22,6 +22,7 @@
 	static const struct clk_ops name ## _mux_ops = {	\
 		.get_parent = name ## _get_parent,		\
 		.set_parent = dummy_clk_set_parent,		\
+		.determine_rate = clk_hw_determine_rate_no_reparent, \
 	};							\
 	static const struct clk_ops name ## _rate_ops = {	\
 		.recalc_rate = name ## _get_rate,		\

-- 
2.98.0



