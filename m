Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B6D4606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 20:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0+KMKOId;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCsHVU8Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7DMkATg1W/b1xgsh7peRVT1iXsIEfpo9NJc3tGwsIIQ=; b=0+KMKOIdP+AGk9foBa8eQfVFy3
	SimM3p8tej7wHF4VsIIsB2twgXtTNwNgcvGWhQKjRbZtN9YTMGG2CvQDpCiu2VIqVQOcZ3+RBmJ01
	tWxgydKKFagJaxvPRayHu3o9xJqZ82A2AaErgnI11bwaBRicjC+4PAeLWMk5oD9ViMxC5cIpRP7th
	hRfwTTMdW6uaT5NOD3KZBe/h/cuJ41g/pXhXJNlRXZA850mR5BQgchrakOnTLeLPu8uK35kHqcBK3
	Fk/dK+XUNdIrv05+eQmI14FJxtOMJWczO3fdeoy2COFb4j8Zm75kWWqOikFaf9sPSt0u3F8x7cMDP
	uBhyCD3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6qT-0000000BZ5T-2GSn;
	Tue, 22 Dec 2026 20:52:29 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6pH-0000000BXxG-30RF;
	Tue, 22 Dec 2026 20:51:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7274541357;
	Tue, 22 Dec 2026 20:51:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797972675;
	b=qsBh6OBgf365orDLLkjYzxgAkxH+LFy/NGw3y8WiELkCAfSwu6gOJLMUjAmZddR9BglC
	 orAFnpaFv5p9wwXP46ZV/QBv10H/YqjaPclxEHP5azxrmAeOFhmX+a4vTBx1WQueni4DX
	 Y14Fd3CXqnujVn/OCHbqyxuogxp2EsUMdNDBdLP4q+GAoyP7Y7lQPfS3RrJPfV+TwAsNw
	 zaExq8lW8M4hyxaE8u4yuaeF9H8h63b6cTQ1U2mYN+WR8nKQVB+SL2ojrrymXJTzPuRMU
	 ykNzyQGqtywYVf5+pcV3U0HlwcIOLpFyq164bvXkjtmDKQ4u7mcRo+dhOaw4pvJEHVQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797972675;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7DMkATg1W/b1xgsh7peRVT1iXsIEfpo9NJc3tGwsIIQ=;
	b=CCqOOLWzcbs86WxSAEgP/YvgoNEyovZC2WSWvLvJI373lIfjo7SpzCQ7cbk+J7VWeV2j
	 8fRGbpILXhfzeufCxij8rW/Kc2qJWCLDQSrMJzPjW6D6eYzouBNhbtQEaOVkL0T3eTHsT
	 KvblleOJl1M3H+/Kvj/uK9SLczY1Ab5YOyPV97tZ6EYGKHWKDGDTxi0PpvwEoGoOZDfqS
	 HoEAUoEkh7heU4LzXlqM6tvvISs5tWg+V6wFlh6aRUVMG5Pk1pWcEf8JpGO1o7dfyBXqa
	 BbK5vRZIvrk0S08WFIgS6w1fUOxAsJ3p30Odec3C7I4uFKPje+wd4zhTNnEguUPLNvQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 636051F00AEB;
	Tue, 22 Dec 2026 20:51:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972675;
	bh=7DMkATg1W/b1xgsh7peRVT1iXsIEfpo9NJc3tGwsIIQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FCsHVU8YdoKqvdaw0HwTvxxdIp9Rr/LlhpeRIFkPFmyjQp6xdFzYFfs9Y+fD2uAlv
	 +I2mkaIk8tf9HUOcQBiJjFKn1qb0eobzp+v/wS63PhGza/8/u6WKkZmEYoVWaBlc0g
	 4dhfjVHeSkovDM4TtF6nW/XYy2STjBsjNO9nP7458weDTzjzg5MacG96PSJ8C0hII8
	 v5DDeXuzyAXNc9ljjkomfefcbVA4MfQObaIb1NZ/RXF/QLZVP39OJQBlw9NUGopdXe
	 ZEeTHV/HB0DtLzA9ziASJQfQD1zSbUF7uX4rtilYpQ1QRyy3koAlKiCiy97s7Zvkel
	 lYaP5g0XkRMqw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E7FD456AF4;
	Tue, 22 Dec 2026 20:51:13 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 22 Dec 2026 21:50:24 +0100
Subject: [PATCH RFT v4 12/13] clk: meson: gxbb: allow reparenting of the
 CTS and HDMI TX muxes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-aml_pll_clock-v4-12-ea35e7707803@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1209;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=J4444Y/q1PQ1JZCbx7TZj8RATeVp6sakQVnVk4Je2TY=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bWo92xjuIH55V4Xavs8TopuDWvZ49tBteLZdM1dnwWL
 it+V5XeUcrCIMbFICumyNI/1/LEu8tHz3zdo54CM4eVCWQIAxenAEyE2ZyRYfPtXyWnXi3ffKrj
 wde3ksGNt+J2KX0R/qakf6hpz+elP9sYGfo/p21Qnl6c4NEeMi+CfzWPJOuxX4vCX7GGBM6ZbKa
 axQwA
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
 drivers/clk/meson/gxbb.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
index 09850160d7a5..4301c2a23365 100644
--- a/drivers/clk/meson/gxbb.c
+++ b/drivers/clk/meson/gxbb.c
@@ -2491,7 +2491,7 @@ static struct clk_regmap gxbb_cts_encp_sel = {
 		.ops = &clk_regmap_mux_ops,
 		.parent_hws = gxbb_cts_parents,
 		.num_parents = ARRAY_SIZE(gxbb_cts_parents),
-		.flags = CLK_SET_RATE_NO_REPARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
@@ -2592,7 +2592,7 @@ static struct clk_regmap gxbb_hdmi_tx_sel = {
 		 */
 		.parent_hws = gxbb_hdmi_tx_parents,
 		.num_parents = ARRAY_SIZE(gxbb_hdmi_tx_parents),
-		.flags = CLK_SET_RATE_NO_REPARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 

-- 
2.56.1



