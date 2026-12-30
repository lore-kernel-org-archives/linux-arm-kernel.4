Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 625A060A2613
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 12:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3ZuXRm9c;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOuWDAJW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F4/ZFa6ud+gj0okKoUIb85RYDVDf+sEQ4twlMsy2ZGU=; b=3ZuXRm9cwqsEQUdW1tMeJEd4u/
	aykuYkigT+e5YC3XZ/V8x3Ey4HbA8kTsChDSlqVVQdgP2o2e1/wCx7FfnustLJozhA8xE9RSsnhFj
	+vWEKlTW74FUNMOyiLTQWSVnPcQ8Dh2xoB8sbH259DDpJDE9+FgkLI3L2HesOpwKT1KXRdHMY2K8Q
	mbj64RBXY5zuqJD3WND/NSfXhQc43u6xGYvN5XosstAtROeaUzBNHBOZs/WTr4qDQfoVsuWf2M0tI
	QimaJaVZ5BEbZler2h57tSgtrhcL0Nw+TW8c15kO/1eRlxyv2ONr4TeSvNOLM745RGGFSWSdAAGU0
	PwmaKDhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xisbC-00000005ZRz-44yT;
	Wed, 30 Dec 2026 12:16:10 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xisbA-00000005ZQY-3H6V;
	Wed, 30 Dec 2026 12:16:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2ED8C446C0;
	Wed, 30 Dec 2026 12:16:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798632968;
	b=IixqBmkLSsnSDZ5Grs/Bp2aoZP889BbdzcWrL5VYH2Vh6LkumGp80jJLWp5XVcL2L/J5
	 ScPHIMeNg+dkl1AmrZCmxfRHrRQ7i/wS6whOjlV7wz7y/sXlWtW5dbfQfzxL7PN4aTRnW
	 HWcRZhcRVk7sm5lAm1+4dRhhFXcbhOqO+99hIC6ATHZJ7flsC7vmBBySxaFftVtHHRUtF
	 1EXhAEC308kBqA+er4JrZxmRTv5O+87M6dTiZ49ywnX4QmauTrIEB/J7jGVSkBxydeANp
	 MwpLkanawblJia88kpmSL0ZzG5x9ivNJq3HpB1aVsxLIRCp3b2F7Xxic/kaL/5zZY3Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798632968;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F4/ZFa6ud+gj0okKoUIb85RYDVDf+sEQ4twlMsy2ZGU=;
	b=i6kl/aGfJDdXejQBxP9wlw4xPWQ+I0cSopGBukdnwtzAumhq4lYIe4VM79fxBPXBbjkX
	 dWDlE6fmvWFnD12RT/f9BP/7x/7gVIJrN+Kkevl5QVcfqO8Fnst6yn9FjJTbYe7hrqazq
	 ryTxD2N8DTP8lIxEhkHjNA3dZ9/G7tN5sFAv5g/N8eJjdhqqAvEOs12Iw1MoPn4d/OBvG
	 YSLLHMer0btzGPq5PaRs69hcmrj7ROv9A9J4MrZcictB6a3uOy7gmZOvsyGjUDAG+rslY
	 vd61NowiTGTkS/r3HTMjUYvq8sljunSOIs8iz6sJ6GiSOrFWyk3Y6BApwp4XypWaGQg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 03F851F000E4;
	Wed, 30 Dec 2026 12:16:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798632968;
	bh=F4/ZFa6ud+gj0okKoUIb85RYDVDf+sEQ4twlMsy2ZGU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cOuWDAJWU6JpdiuI9nFsQZlwFLzhs8Sx+DV7DHMD6SHIuMFavd5E7dmP2qMlF/MT8
	 DmqGpxxBcfAqLHPesQWdTOEgK4WwD1dOz1o65Z9+1bLX+BzqZKjW81Komk+PPjDl1z
	 3J7JAhgDdYZHLI0XR1TQqc+/RhTY+eYJYk9Xyz/8UopaHdV85ou/Axbqn1yw+NJW4q
	 pGUn4vquIiKXaZYR1BctMaUq9+cu5qUcAoEEhXbC9ruIK1o2RjkQgW5AQT08iJFZvj
	 lrY0NLLbpEpyEL4wty5il1QZf0BvJxbYWSiJi8WmJtCOSWd0i97Rq7NfQpDjtC6PMB
	 oE8Jd0WOZM+7w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8188A58AEE;
	Wed, 30 Dec 2026 12:16:06 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Wed, 30 Dec 2026 20:15:41 +0800
Subject: [PATCH RFT v5 02/16] clk: divider: Reject a zero rate in
 divider_get_val()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-meson_refactor_n-v5-2-d2400c9284d9@amlogic.com>
References: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
In-Reply-To: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 James Hogan <jhogan@kernel.org>, Michael Turquette <mturquette@linaro.org>, 
 Haojian Zhuang <haojian.zhuang@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Arnd Bergmann <arnd@arndb.de>, Rob Herring <rob.herring@calxeda.com>
Cc: Carlo Caione <ccaione@baylibre.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Jian Hu <jian.hu@amlogic.com>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798632963; l=1461;
 i=jian.hu@amlogic.com; s=20260415; h=from:subject:message-id;
 bh=dAyM87bMWo4tfL/+dd4rEto82y3wpqNGn8LS4wEMG0k=;
 b=GsRY/llc0awHOgkIHgWnX8/UWa2R4PFyG+vnPee7Z2C7XOWqbauCr6v+p6pE63MhnLSDcjhVf
 HsZjWlmyggIBcBcnv8vEZ5EwN2r3Op02cK/0KjLE1K1YsGAGOEfwfsO
X-Developer-Key: i=jian.hu@amlogic.com; a=ed25519;
 pk=zHUE+rNtH9z+Sb8au1/elWknjFQmy5QDVkBoxleuOIA=
X-Endpoint-Received: by B4 Relay for jian.hu@amlogic.com/20260415 with
 auth_id=735
X-Original-From: Jian Hu <jian.hu@amlogic.com>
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
Reply-To: jian.hu@amlogic.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jian Hu <jian.hu@amlogic.com>

divider_get_val() computes the divisor with
DIV_ROUND_UP_ULL(parent_rate, rate) without checking rate. A zero rate
divides by zero: on architectures where the division traps this is an
oops, and where it returns zero, _is_valid_div() accepts the value when
the clock has no table and is not CLK_DIVIDER_POWER_OF_TWO, so a bogus
divisor is programmed.

A zero rate can reach the set_rate() callback through the rate
propagation: clk_calc_subtree() stores the recalc_rate() result of every
child in child->new_rate, and clk_change_rate() calls set_rate() with
that value, even when it is zero.

This is also needed by the next patch, which makes a divider report 0 Hz.

Return -EINVAL when rate is zero.

Fixes: 9d9f78ed9af0 ("clk: basic clock hardware types")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/all/sashiko-outbox-260948@kernel.org/
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/clk-divider.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/clk/clk-divider.c b/drivers/clk/clk-divider.c
index 731eb00f7bed..a7b752934935 100644
--- a/drivers/clk/clk-divider.c
+++ b/drivers/clk/clk-divider.c
@@ -436,6 +436,9 @@ int divider_get_val(unsigned long rate, unsigned long parent_rate,
 {
 	unsigned int div, value;
 
+	if (!rate)
+		return -EINVAL;
+
 	div = DIV_ROUND_UP_ULL((u64)parent_rate, rate);
 
 	if (!_is_valid_div(table, div, flags))

-- 
2.47.1



