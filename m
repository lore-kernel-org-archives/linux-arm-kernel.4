Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA453606A686
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 20:51:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AkDNH5pT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9hU4h5m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SJz256a9/145Rcy9bUW8dZo/bdWC3ShMEP9H40PBLBQ=; b=AkDNH5pTu3/WPUwx9WEhJeK6Jx
	n8Vt0c3kWEXbaf22zS9StwAFH63hp78SwS6Rk8b0EXo3O+hOyRmd/7OTNPh4b9z0UtRireQ4uzfF0
	CArpI1+5ghsFJIGcJ/hjqcDnWXWGyV+jju7biHmZ9pePF3BAjm2WyN1TO92Ku9X4hP85z6JaFCblW
	/8mPMJannTTeieFj5V0AGRWt3aFMA8HM5xnUmgO8Tnep6jy28GnYnhlZd172NSwIsEhxyBFC1r6yB
	5AlcAv0gtF7xV0v41iQs6hwkCTjegqBlo+E4VjgOx4WULldE4lvjcOoT2AdTkeZjQd3xEqTkberGG
	BjbOqzkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6pG-0000000BXvL-2h6G;
	Tue, 22 Dec 2026 20:51:14 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6pE-0000000BXtN-2JSn;
	Tue, 22 Dec 2026 20:51:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 04A8F601E1;
	Tue, 22 Dec 2026 20:51:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797972671;
	b=HTEzDb9md57WRrKzT5Gq+Hk0qgWddUztdnOhPZhdC7GplNx6P9xdmURhk//x3tuKxF9L
	 3bzVXH9YTO1FnN6OxlfLe9cAtGrFBIdZOQ/FPhxqIvGKwFDAXZaNiJzkUQ4nPIhbcJFFB
	 OBgwTsC2+DbJpooco5o4fkzl3BY/bDkQkuSnZtGQLUQTbGkAEznOugDwpw7T2wIdKGfk9
	 qm5HZrNeqcnHXMDOuRfodlB26AgoLkYyqZoQXB4SFzAf5/VaxHkfzV9x14yd9T71/+8Ht
	 oqxkCo7OCM5yYSvTmqXmV6R6JJKYuL0lJLqaT7pTJ1DG1aAoKVQPZRTDpMdvZOSSFmQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797972671;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SJz256a9/145Rcy9bUW8dZo/bdWC3ShMEP9H40PBLBQ=;
	b=LVdtw7njADUUVjUB+B6nEXmLa618eJfYdSWiI84COyaoD2QKjp9orm/Iz+4yoLf/zt7v
	 lJSrAFKL6FNjaXuGaEwLSESsEi6OHMcoPuRgwy2aillDhNN9134xQueejZK3zN8krpzvh
	 q4yArxgLEnlp5P3MYAp2/ns2qnmPuu+AKKlCe0c/z59UEJrC3BR8DpZVd+F3bvDXi5nAP
	 MbNV2ELtir/uhoiFz01PPPjZ96/o+tPuK0QNGyhPWLMv8EAUo632fE6r0NxZOlr6UJWIX
	 R6cJ2uKZnrLTo1EZkNWMp86ASTC9QxHRU/4q6AbLpWOX0YBq1vnpQxgDIATQGqHoTWA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 222751F000DA;
	Tue, 22 Dec 2026 20:51:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972671;
	bh=SJz256a9/145Rcy9bUW8dZo/bdWC3ShMEP9H40PBLBQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=C9hU4h5mjUR/WAljNPc1nbS8KowiV2p7ds/h+nSWLiS0+eo3hpZabDbowquDMsxBW
	 O4HuNUEwlJkgyrUyQwIK/Ylsu7uw6LzX3GizQH7QAl6xWaMa/eHjsOSThEBQTacf55
	 yXNVP0lBOtfBLDd7SeLbSZ0NTW/J/poYTDTqtS6ACic6HN11ErFceQEMm8f1oXT6od
	 BnwmTupDq88Kl//ve+kyna70LpdeWbTwxGqmP8TSrd0c70b/iC8FzmOlU1UvSjR8dU
	 TYFNPFAhBZv2Oe25jrVfou45/5XThw8n43fsCfofOYYPyvuDWWvT2zYapH58hHUcW/
	 Ka/hZr5vcdNqw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A099256AC8;
	Tue, 22 Dec 2026 20:51:10 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 22 Dec 2026 21:50:13 +0100
Subject: [PATCH RFT v4 01/13] clk: meson: g12a: fix hdmi_pll_dco fractional
 width
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-aml_pll_clock-v4-1-ea35e7707803@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1200;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=/298bio2MkNIAcqIjaB76uUw6lNn5vvuaNPWlc4p/3o=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bWo/VyTue/35Z/ZOrUwhBTruJWwjBn7akolbfSgsecZ
 2fJnvnQUcrCIMbFICumyNI/1/LEu8tHz3zdo54CM4eVCWQIAxenAEzk33GG/4lHeU7c5U1fzZhQ
 /u5d0u/wZeLL5irvfGgv4L/t750T2WUM/xNUP+mVRH+/OTtyp6D93hgPq5V7041P/pJwvaMYr3S
 6lREA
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



