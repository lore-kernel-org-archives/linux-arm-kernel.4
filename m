Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB7C4606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aSEewmt1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NRyw6YeF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SJz256a9/145Rcy9bUW8dZo/bdWC3ShMEP9H40PBLBQ=; b=aSEewmt14uzbeuU3mtXcYYRB0r
	J0VIpp4rHEQIk0N3j/nD0WUB7KU69i2H3RGvOagj7wxTcosKHuHnzrIJgp5no0ePJPnp2uujPC6ra
	3wDoXH38xUg19CeaCo6Fs00CHjdL4nsM669a4kjpiO/rQhqEHojViiGBCzJvY9CZlrO7mLuJagB+e
	XwCID6I1tg4waTtQpgQcAkal03hrrujIDNGXDe9FlJDuNx5aN5Cu5pLT1yQBPNXWfTcGgN6TiToBL
	KcQt6f78xNurGyn93A3r1TVOh/Sbzo3UCoUVmddoZKdT58b+JqPP10kl/3A8KaoGDauOi/1um7q03
	+o1KJ77w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG9K-000000005PS-0gqY;
	Thu, 17 Dec 2026 18:24:18 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG9J-000000005P2-1QMo;
	Thu, 17 Dec 2026 18:24:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1DC6940226;
	Thu, 17 Dec 2026 18:24:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797531857;
	b=lx3r8LsIDlRFDLpaognxsz6M5/q2viCjnSoKx59pewnW6idhXAlt51odb2geAq/ABUal
	 6+YttVOsjMAyGwf/YSvV3ze09Gq2MSJBg+4dIFGa21bP1n6krSCLVBNTTVEWdXw+0igmz
	 0wM9jjKwKZA5nkvfAxwVi5W/Biizm77PAr9vLTVt90wHUCf0q2nkbyYQ1taqdC0NyhpjR
	 S9XjtbDueqP8cByfPx1IAEeWYY9mrSAn/r1vrkDj1+QS7pWsMHwawWGxA+W1y5RsyMLAu
	 6db5DX8hQFZ8SUd/Xwl6lBzDa5RGyUq0XpnDO1Plmyq5jD0naz0PqYJzTXa8UaejaxA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797531857;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SJz256a9/145Rcy9bUW8dZo/bdWC3ShMEP9H40PBLBQ=;
	b=B2J/aWj/bySTolsf7ZYjnMWJSce3+9S0ilJfMCmJ1u8LTlgfC5Lu6R49AM8f8oLAUSxj
	 T1mumxerqU5pLUiaj1xz90XK6wrlCnXG4P8DziEd/7kQKsNnw7FXu/6IoA0ZoIhHx0HhA
	 jk5QEIvCITluIiBlY6I3C4UjhiVjzhjJkcOCGUH3dYMmzGghDG1liypDLkAQN35rg/cuv
	 eJuhSh14TKit1R5qixWvPU6YjytIVDO1jcBpEzyAOLjQRhj/V0YxJRguuGeF4h3BoLcmv
	 o1yjccwLzTIfv1CK6e3VwRppWT5z4osn59wouwxTfUt1cSaowQCPmhnZ12b9R9xk+MA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7A79F1F000DA;
	Thu, 17 Dec 2026 18:24:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531856;
	bh=SJz256a9/145Rcy9bUW8dZo/bdWC3ShMEP9H40PBLBQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NRyw6YeFrxz6en428A5OuztGovdvR30+xd8HZkRj8LFpX3GZhKO8eT/KIb7O9THUK
	 I1Zkm3/0TGDHDk/LA9v0wIpjihkW27VMXJQ8j4+90fDJjUpaprXySnP9ocNLfdplx6
	 3WmAHkhfpOpsASHanCh8fW6tsehIuRAqbjImsAZIfKLE20ZZtQXJcAFvtq20HmRD7y
	 /P5pG6NvHcd7tc3ndIoaH0ZbqEzA9sszMWPJ+EHMOCLcRtWgvWLOdMCsNCGWQnsp2/
	 tTN2WdQS814RFgo/TpRlLsjs30oInCASwGzhrGGGmTBhIxaHzCk0zy+xkrHAMTAh0i
	 MQYvGkHWWYA8A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0B124411CF;
	Thu, 17 Dec 2026 18:24:16 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Thu, 17 Dec 2026 19:23:50 +0100
Subject: [PATCH RFT v3 01/11] clk: meson: g12a: fix hdmi_pll_dco fractional
 width
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-aml_pll_clock-v3-1-a4a73d5a8d9a@aliel.fr>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
In-Reply-To: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>
Cc: Lucas Tanure <tanure@linux.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1200;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=/298bio2MkNIAcqIjaB76uUw6lNn5vvuaNPWlc4p/3o=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7aKxuGV7SVpmUUHznqezVymkuPqeO9R8rqXa3737agV2
 vA06JhGRykLgxgXg6yYIkv/XMsT7y4fPfN1j3oKzBxWJpAhDFycAjARNi2Gn4xSjxZ75cyvnebv
 vP5neuS26E1Hd/DUzb74ve1ZlZWzxVWG/27fThWcz5i59M7hY478q58z8i6eWFOzgsnt4om65bN
 zzPgB
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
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
Reply-To: linux-kernel-dev@aliel.fr
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

On the G12A SoC family, PLL fractional parameters use 17 useful bits
(with a 2^17 = 131072 denominator, matching HDMI_FRAC_MAX_G12A in
meson_vclk). While fixed_pll_dco, gp0_pll_dco, and hifi_pll_dco all
properly define a fractional width of 17 bits, hdmi_pll_dco was
mistakenly configured with a width of 16 bits.

This causes clk-pll to compute the fractional multiplier with a 2^16
denominator instead of 2^17, and masks out bit 16 when reading or
writing HHI_HDMI_PLL_CNTL1.

Fix the fractional parameter width of g12a_hdmi_pll_dco to 17 bits.

Fixes: 085a4ea93d54 ("clk: meson: g12a: add peripheral clock controller")
Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/g12a.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
index 10e45e639b20..667ae27dcadc 100644
--- a/drivers/clk/meson/g12a.c
+++ b/drivers/clk/meson/g12a.c
@@ -866,7 +866,7 @@ static struct clk_regmap g12a_hdmi_pll_dco = {
 		.frac = {
 			.reg_off = HHI_HDMI_PLL_CNTL1,
 			.shift   = 0,
-			.width   = 16,
+			.width   = 17,
 		},
 		.l = {
 			.reg_off = HHI_HDMI_PLL_CNTL0,

-- 
2.56.1



