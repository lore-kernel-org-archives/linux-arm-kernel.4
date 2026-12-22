Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3967606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 20:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pebmacm3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AUfGvv6P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XLSlOQp1s2OetRYFjKqenCgl2dluAUq80hI0va9XmKM=; b=pebmacm3WZCB8mvfgAbg+r7b9+
	TutGMCNtGLqIn8ffWp4sR9u4r0FStKXFVN8QwNOSNwTe3RalpRv09XeH1mkcALgnJYAjmLcJakv46
	s+AE7Tx8U3F2GQxTzU7NvMfjYVF9J3nO2QEPhrn1PR3RGrrnQMFu22k5z8XcDGKOqzPwRt7il6OR0
	PtRmXeN0dOSyKe8ouZAFKQbKKY41N5Vshkihwc5A/fy2nZaY4mn480MsVXb1rJEr4MXUKUbVre+vB
	JSuokTzpWYGMd1fAUHp73e6tSFtbkn8U/WEh/as4Fvdm7R6i/DSBfsoKsbixUSRxVpmlnuAXvETq6
	CtUAXkKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6qT-0000000BZ5d-2qWK;
	Tue, 22 Dec 2026 20:52:29 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6pJ-0000000BXzC-2I5a;
	Tue, 22 Dec 2026 20:51:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 91C9762158;
	Tue, 22 Dec 2026 20:51:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797972676;
	b=ntNg7hV8OEj8L4Bnx20plFp310mE7OxqPiV5fL4dOeXq5kRIuBlMu0i4PuvH+A8IXi9V
	 PqKugRcp6OvorFsZmcPSFXroMyqsn8ZA+Ks92OmezghADlqymTyBdFhr5iIV/ba5OVnHG
	 tsy8hieehl8QCAFXO+ZxkKlTTzP7Dtozrs1rgn22C2Yv2LoTU8qCwni0fov3r8SBGbZ3k
	 GWSNXUNPAH5ShDDE9Rh182KY/LjKqPLj4v1UN4Wr0uwHotpm5VXcWOtcP999TmHeUQJ+l
	 CUCIsyEi9J7P338OY1M1Gcyt57Y05FU44qhWEbGPGSMFGTD5+SYC5UKxM8X3JA/mUwQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797972676;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XLSlOQp1s2OetRYFjKqenCgl2dluAUq80hI0va9XmKM=;
	b=J1C5U6CQvu+72J/BhO/ZFB5gOSmdZkxh4IOhraV5QkZvLzZMDhLZlIrzHIFZ33f/Bgsj
	 VUqkdUnRCLf9ccuiuQISZuGIqVlDok9wdsvQLIOduKwdYqDZrrHVh7M2cmlo2LNBkXUHS
	 OCZYIbyXpFDDFzrgBbAwbsZXIdGrsg1++YWVJa8K/jWgQHYjTRQl108IBRIZUSXKJEHZT
	 luZ5Ijkuv8sgbB+lZCKwrH0S3WCMnEiY3KYuFDNiZyK6daHhgCCqW+BgCk4X6zalMq0Ez
	 YC30jF4T0VC+wN2HJ2oN2oTQJqzepA7NbVavvEyvWYo9DbUNaIrcI64K0LQ2SB44dWg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9DE381F00AF1;
	Tue, 22 Dec 2026 20:51:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972676;
	bh=XLSlOQp1s2OetRYFjKqenCgl2dluAUq80hI0va9XmKM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AUfGvv6Pt68K0qBHURFbzfGiUqNo0Q2QruNEg2TKkraSDMRXxINr2W1Gu7fbj8IRT
	 QD+SYcp+ylaMvfmG8RhcxFwUqYj3oanVR8MW8n+nNE41CO1Mgb2ZI+Ej/F0v4wIruR
	 s9Mqd+gNV9IuyQxPqDyh2tiS3/IWkt1HVl5KlYJpVEITh6312ffm22NN3VtnDqJaUp
	 tJkupNwM6bR1UO/aw8r7h/ilc13yE0o7FNP01F1BvoKVfgx3xMHUIaVgIPtN1AMtxe
	 LE7qqqwIQ3Iv0hRzK+l+UYbZ00pNU2+hRIU4JZOf4GX1pdsHB+9Q7pXSA3maLWAsEt
	 t8Q5mY1g5ibmQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 29A6156AF7;
	Tue, 22 Dec 2026 20:51:14 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 22 Dec 2026 21:50:25 +0100
Subject: [PATCH RFT v4 13/13] clk: meson: g12a: allow reparenting of the
 CTS and HDMI TX muxes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-aml_pll_clock-v4-13-ea35e7707803@aliel.fr>
References: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
In-Reply-To: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>
Cc: Lucas Tanure <tanure@linux.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1233;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=j+6m93+UE4Y0+B2JNJlS06Go7/r1JGnbpqKdX7b/iM0=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bWoz2BM7YVuHsd0Xzu7yw6JS2/u5/xSqn36VnrxN+8f
 3f4j/mUjlIWBjEuBlkxRZb+uZYn3l0+eubrHvUUmDmsTCBDGLg4BWAivlMY/pcIZn1Yd74jfY4H
 g6DNy9O2YSe9nrDOsgz+MWGWbkmDxxGG/zkrvnQ8qmFyrQ6+99kw5leLC6+g0ZqNoRMU7j/crX9
 rKT8A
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

CLK_SET_RATE_NO_REPARENT prevents the CTS and HDMI TX muxes from
selecting another parent on a rate request, so the display driver
cannot get the divider it needs through clk_set_rate().

Drop the flag to let the clock framework select the parent whose rate
best matches the request.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/g12a.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
index 4558d1a0b831..de5edd7180cd 100644
--- a/drivers/clk/meson/g12a.c
+++ b/drivers/clk/meson/g12a.c
@@ -3839,7 +3839,7 @@ static struct clk_regmap g12a_cts_encp_sel = {
 		.ops = &clk_regmap_mux_ops,
 		.parent_hws = g12a_cts_parents,
 		.num_parents = ARRAY_SIZE(g12a_cts_parents),
-		.flags = CLK_SET_RATE_NO_REPARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
@@ -3902,7 +3902,7 @@ static struct clk_regmap g12a_hdmi_tx_sel = {
 		.ops = &clk_regmap_mux_ops,
 		.parent_hws = g12a_hdmi_tx_parents,
 		.num_parents = ARRAY_SIZE(g12a_hdmi_tx_parents),
-		.flags = CLK_SET_RATE_NO_REPARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 

-- 
2.56.1



