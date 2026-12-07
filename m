Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E25F0606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W/nn3hsi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UMZNvM8R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iUmwQr1PH5gkGeQO0hqFlGUQnUTf5RwdM4lJhaQj2tk=; b=W/nn3hsiL1VIDZBM/XxTQQMlmt
	79ubYt8GCPD6yy0mNRgCw7l0Cm7zDNvZ/4reexHjd9aoLV+ivQbGrFI0dy+GiTTY7UhrV4HH8lhQW
	9d8dIE+Wk15JZcvwFXQUa4GmdFAgV9dCxJtAkZ47PY5bkFjv3nzI1n4MySdWP2EzVh7ugD1BUx/d3
	6nna8OI1aOH02BumgOri+Kkpb8OYYvJnZhjfc0JH5u43XvEgbLuMx039quAmousK2+QI3nMWGCY6F
	YuqQHzPJYUj4qnlAJLXxZq58YXeBQP+bWXDdA+jXalT9ve46Z2P0w1kawsr0ycfDOHR5xpPreQZCa
	cb81RRYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabIi-00000006MQl-3Fa5;
	Mon, 07 Dec 2026 16:10:52 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabIZ-00000006MFZ-2QGN;
	Mon, 07 Dec 2026 16:10:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4FBB645506;
	Mon,  7 Dec 2026 16:10:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796659843;
	b=YXvNBWMka2DVfCSWXKP0Mok5U1o2ATMHxwYbRMohaLzeI2hBKEvcu2a1jfSclA2gfmub
	 gyXLPxks4HCBC6CP98Gctdfw2ap6bjsgOQ6j60p/WG/Vao5Lo/CMvko17dI5Dflt+Fa27
	 H6g+47DbfL83tNiM6qLlseR7NEIazKN/DiIxACkoIZutSgvZy4qE5GOGLjAERkhsd9Dhv
	 +zoi+M+t9zBaCGFjXz/2Je4eb/xoIlE2zKGhOgg5JluC2mXkVwdApuCJQ2pdrekCVEGnH
	 vMF4L47NUaPBTFOuBKi0kgBjrzVICI9FAcol0gHg0wu3c6HXJ+p6PUOX7/CvR72Ytsg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796659843;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iUmwQr1PH5gkGeQO0hqFlGUQnUTf5RwdM4lJhaQj2tk=;
	b=E36N0f2IHWzgvOkdwXC8lb2BbqtlEAOUSEWIhPGesQaBjImXpFW0spmvSnyEVImAb5e2
	 16HNwmr83Vjv9+NsrcrIz3GBLRR73lzoR1OKSSpbEGgx83YXrMJt9FX5GE+NiJj3RJ9t4
	 Cg0or2DkU2d2IJskX3f2fjITWmqP+6DDMPJJUsI8Ap3zhTPW3vVAKoWciRSdzmgV++Rr8
	 6eaeBWIGPVQKwMCwMV50gBW2Mbk0EZ8KuwqPqNOMUJrIyYqzbY8pJCpo23uRXX3GRGfHw
	 nNP0BA+n1eyr7Ebdw7K+dRlnFu4Vy6zjiOKbnmfeYZ1DzusqbwXAqDuKGeTJ6AeIvew==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C129C1F00A25;
	Mon,  7 Dec 2026 16:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659843;
	bh=iUmwQr1PH5gkGeQO0hqFlGUQnUTf5RwdM4lJhaQj2tk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UMZNvM8RSsGY9REtxaRSCSmUqvZgOUYrgup7/lTOYJ3k6vIstHM2OHWjdoYWGY5+d
	 xuKogqphTJNjsfOy41q0XhaRNCFmvEn/HfpLPJpVnAP35QYGDYrSaV+o7rSbPM3n3E
	 FAp8xR9wd4eIOF3WImc3dUk09+eVXpJAD0h6r9lSn9ChOkcfcfR199ybx8afe8aibX
	 CTVjxJg8U6ZQMoJO/XoZWb/JlLWQYTX6sJHFvCU/GNTjDo9gZSThMtu222JtgLEBWi
	 9VZO9s4GCmo5sjP5VkhpIoDOSL3DEPgMCtSSZNd5iikFpjPvPI1Tm0bByTw8Z26bWX
	 r/yVjy7g+jpiQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5637A50E0D;
	Mon,  7 Dec 2026 16:10:35 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Tue, 08 Dec 2026 00:09:47 +0800
Subject: [PATCH v2 08/17] clk: sunxi-ng: mp: set the update bit when
 changing the rate
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-v861-v2-8-5f227d05c20a@iscas.ac.cn>
References: <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
In-Reply-To: <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Inochi Amaoto <inochiama@outlook.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Han Gao <gaohan@iscas.ac.cn>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Maxime Ripard <mripard@kernel.org>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Paul Walmsley <paul.walmsley@sifive.com>, 
 Palmer Dabbelt <palmer@sifive.com>, Conor Dooley <conor@kernel.org>, 
 devicetree@vger.kernel.org, linux-csky@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-rtc@vger.kernel.org, 
 Icenowy Zheng <uwu@icenowy.me>, Han Gao <rabenda.cn@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659831; l=835;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=la/oTpuxuEOWr3LyemHDkCMjj9muDaLLxOKPRGLduCA=;
 b=TT+vNHGLNVjcflCojNggCAQm37yI+GNOmQjVvH4rTloBQSTYASkGtstw6PqwciqDn09LzFqui
 UDfAZ/cOCwZDoaVo+XnqtNTd3qBUolbCBv2/ZFLOoXpR/sStzB13ORq
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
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
Reply-To: gaohan@iscas.ac.cn
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Han Gao <gaohan@iscas.ac.cn>

Like the divider and mux clocks, an MP clock with CCU_FEATURE_UPDATE_BIT
needs the update bit set for new divider values to take effect. Set it
in ccu_mp_set_rate() as well.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 drivers/clk/sunxi-ng/ccu_mp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/sunxi-ng/ccu_mp.c b/drivers/clk/sunxi-ng/ccu_mp.c
index 7cdb0eedc69b..e1407e439889 100644
--- a/drivers/clk/sunxi-ng/ccu_mp.c
+++ b/drivers/clk/sunxi-ng/ccu_mp.c
@@ -243,6 +243,8 @@ static int ccu_mp_set_rate(struct clk_hw *hw, unsigned long rate,
 		reg |= ilog2(p) << cmp->p.shift;
 	else
 		reg |= (p - cmp->p.offset) << cmp->p.shift;
+	if (cmp->common.features & CCU_FEATURE_UPDATE_BIT)
+		reg |= CCU_SUNXI_UPDATE_BIT;
 
 	writel(reg, cmp->common.base + cmp->common.reg);
 

-- 
2.55.0



