Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 482E3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 09:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H4WkmIIn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BN49JIL4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LHyw4K9LY/ktFOhQXRHQtkLN3eiqDvqDp2FCTbrZdMk=; b=H4WkmIInYInrJH7c1M29ipxoXM
	Jx89HNLrzN6Z6lZsp7Dkkaib8lo0z4d2w45q4/nUdD8qRUYVPxlxX4+k3lqvnHDbBkTAD6TamY1Oy
	HvMU1OSWfomj41yxIhTwwCqhaPqZ1g8araARgG7aHsbcmno9Z8987oGQBLQzegCjiSTdQ09wTRSxb
	7uAifi10iJ7imIcLNemHLSmbRXNj4j8yjJguvARHISeWFCYxM36Ts5EsU5lVvoqT9NY5n9cHgcaj2
	l2o+2ZkjMbtalvNjqSiPPJ03hMSUABgDfAck4FYGQ3Ohxaa4aE9Ab2N02u+Xtz0+GIDQsPjFay79Z
	qjd0pJJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvrx-0000000ACyt-2YMn;
	Tue, 22 Dec 2026 09:09:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvqd-0000000ABtj-403W;
	Tue, 22 Dec 2026 09:08:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B2C1941750;
	Tue, 22 Dec 2026 09:07:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797930475;
	b=WHNpbvCscfl4mBP1kYt8xP5nnxAJ0w6auDDdoRPxCflsP0x7uLjJgL+K8XIo8BENQvTK
	 kCsFyehmhNUieJzpl5EMtj+QM4k+vCDyWMbCzvlMOD2JxVuxvJbQ87jAnBNG82+RBCynL
	 8RQz2vqL1W5XeFETTOO4CVjLIvGk5S4jrFPRD3XhmjWDPJhlfTepphoed7bdhJu5JtERr
	 R51eEeL6ym0PamHrsh48/AshBJN9FwvBdWdP/30QdJjkaVRgaItWnVjWLJtMzw76WsZS/
	 YvItQnZaK8nQ3aiwmvw/CXEb0uqHkRUMx8m9uHv2W9lBx+AiGIKTZPt+JstBsmk9NhA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797930475;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LHyw4K9LY/ktFOhQXRHQtkLN3eiqDvqDp2FCTbrZdMk=;
	b=Ys3nf+C1xErlFJn5xhsYXRLpgUrFmBCLfPHa9ygCUEzkV9Qzpp0aOMGWF+eeEUf0m0ea
	 slJTAB+lCWjIoQGcOsLcHkTrZSwMivognNalpSLaF3bjBPbXpGJhKAjGucYeERyeDkv9e
	 NlEJn25jqA2k0KR1wyjAxiVQbFVYTd0uRzLgJHtCs7Gx5lrgEEz+X0/A1ugbOTVrusKbf
	 M7FLSvrhAVY/AQbesmGY4khAXOIWynSsSsVhYTBDacexBTQwGZhPFIuvbryiQoml+NMBg
	 WSlBmweA5TRZuMi2vrkSQirWTUjOao54LblPIjECVWzT2aYXDJVPLqdqUZuyT3Zizeg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 069AD1F000DA;
	Tue, 22 Dec 2026 09:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797930475;
	bh=LHyw4K9LY/ktFOhQXRHQtkLN3eiqDvqDp2FCTbrZdMk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BN49JIL4mdDw2Ll/kc4Fum0IDGd73mzjXbGADbxq0mgFejjveoGnj2dFrHo5rh0Wi
	 B3YyM/GaK9sUhYxowcKTdHvHH0j10T1qcLxGHZXJ9lFDkYcJoFZo6ulliLt2k1eDh4
	 rrT9DyxUlBJbscGYPIbw2GPlnuPw/YR5+2AUXSXhCzhLm0xB3TuDPxA4jrIR/YpsX9
	 G9FhkZp37nSPaTgdwjIpjPvIgjiD7lcNXkmX6bq9WBLYUgXb/wDCG8ny3A1HA1Tyyv
	 xm7axU4J/iygQSReN8opdCn7hCXn8SEoOAUprxhKg2WoRbWWAqSj3VXi6nlu0hSu/t
	 BzkLixll312dQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 88339566E5;
	Tue, 22 Dec 2026 09:07:54 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 09:07:54 +0000
Subject: [PATCH v2 2/4] clk: meson: Allow SoC-specific entries in a shared
 clock table
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-sc2-clk-v2-2-028b71d9e1a6@gmail.com>
References: <20261222-sc2-clk-v2-0-028b71d9e1a6@gmail.com>
In-Reply-To: <20261222-sc2-clk-v2-0-028b71d9e1a6@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Yu Tu <yu.tu@amlogic.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Jian Hu <jian.hu@amlogic.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797930473; l=2331;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=bBF7saU3feEPVb/9T+71Cd54152jOahq8ucBFFlq/08=;
 b=uvHqTPgNcSwNYos+XBrZBfahAdUMkk5gW0PvASOxopgP2paRfLFnrEvCoDlQgr5b8qptYSUEb
 yK+KuqgHEHIDTf/sR6tCmZlN0dwPG7X7r45QasF4opjLyd4Dr5w99/7
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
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
Reply-To: msingh2127@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mayank Raut <msingh2127@gmail.com>

Related controllers can share most clock IDs while implementing only
a few of them differently. Allow a second table to fill holes in the
common one. Use the same lookup for registration and DT consumers so
an absent clock is neither registered nor returned.

This avoids copying the entire S4 peripheral clock list for SC2.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 drivers/clk/meson/meson-clkc-utils.c | 13 +++++++++++--
 drivers/clk/meson/meson-clkc-utils.h |  2 ++
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/meson/meson-clkc-utils.c b/drivers/clk/meson/meson-clkc-utils.c
index 870f50548e26..16325b1ca295 100644
--- a/drivers/clk/meson/meson-clkc-utils.c
+++ b/drivers/clk/meson/meson-clkc-utils.c
@@ -12,6 +12,15 @@
 
 #include "meson-clkc-utils.h"
 
+static struct clk_hw *meson_clk_hw_at(const struct meson_clk_hw_data *data,
+				      unsigned int idx)
+{
+	if (data->hws[idx] || !data->soc_hws)
+		return data->hws[idx];
+
+	return data->soc_hws[idx];
+}
+
 struct clk_hw *meson_clk_hw_get(struct of_phandle_args *clkspec, void *clk_hw_data)
 {
 	const struct meson_clk_hw_data *data = clk_hw_data;
@@ -22,7 +31,7 @@ struct clk_hw *meson_clk_hw_get(struct of_phandle_args *clkspec, void *clk_hw_da
 		return ERR_PTR(-EINVAL);
 	}
 
-	return data->hws[idx];
+	return meson_clk_hw_at(data, idx);
 }
 EXPORT_SYMBOL_NS_GPL(meson_clk_hw_get, "CLK_MESON");
 
@@ -40,7 +49,7 @@ static int meson_clkc_init(struct device *dev, struct regmap *map)
 		regmap_multi_reg_write(map, data->init_regs, data->init_count);
 
 	for (i = 0; i < data->hw_clks.num; i++) {
-		hw = data->hw_clks.hws[i];
+		hw = meson_clk_hw_at(&data->hw_clks, i);
 
 		/* array might be sparse */
 		if (!hw)
diff --git a/drivers/clk/meson/meson-clkc-utils.h b/drivers/clk/meson/meson-clkc-utils.h
index ddadf14b4923..baec15dddcac 100644
--- a/drivers/clk/meson/meson-clkc-utils.h
+++ b/drivers/clk/meson/meson-clkc-utils.h
@@ -14,6 +14,8 @@ struct platform_device;
 struct meson_clk_hw_data {
 	struct clk_hw	**hws;
 	unsigned int	num;
+	/* Optional SoC-specific clocks filling holes in hws, also num entries. */
+	struct clk_hw	**soc_hws;
 };
 
 struct clk_hw *meson_clk_hw_get(struct of_phandle_args *clkspec, void *clk_hw_data);

-- 
2.43.0



