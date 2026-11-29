Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF12606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 01:48:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h9cAvcPp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pma79nrO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MEo77P1wmEaBOZtR43gphlNNoqawW3uLumQKg64gN0Q=; b=h9cAvcPpwLmJqf
	q65sEJSR3xKU3tc7xVFYmHg9gdeg1UMHanZfH/imh5mBWf6LL0QVepYQEZ1bJIIwWCzjJcXGZQlEz
	cNdZ5hke1O2Ipq/TJd3Hjdax/dhqwDq6n7NBX+x0W4JCGdFrlKqDzwo+jF9bcEkxt1zMF8fYBulLv
	FSQOwSrWMtN1Ac7XBlmrYGu3C/3ucF0RYbJ9H5n+BgguIhy4iMpTDlLA9FZDO18A3F6oLiUS802NU
	J/Zb6EhmQspykIpyl6ImfLJXh7nR5mrpTPhi6dZ0fy96cV3dWIrBB2TK8M1XQMe0eI/BTtMPLrgQT
	0pGK8HCeiHDuJU+mwVog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1t-00000001QiF-1vK3;
	Sun, 29 Nov 2026 01:48:37 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1S-00000001Q9a-2NJs
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 01:48:14 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-386d1859e1cso3492613eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 17:48:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916890; x=1796521690; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MEo77P1wmEaBOZtR43gphlNNoqawW3uLumQKg64gN0Q=;
        b=pma79nrOHw3yEf8Cejl+xtJvVw3yE4kw9R0VZCz0GZ8ma1FjhKSJRdfvprIO+mqIg/
         PFXgOdyoFzypbCky8I6LovfTRfgFZLwtdvf5tb2UeBa1rjMMw2Xd96l3ZgCQX4WVP9+7
         7wLkHepGTpBk3CgPJicWxCxAsq8Z1Iwsk8V2ogRc8xrFX67gth4Wh4KVDpG2713SrjRh
         +EHwpMBItXrfZmTtsF/5oXNT2N/MgMnvHkHMompu/thYOWxU8Xw5y8Wy/MfBu6KKwvsl
         RwvzBvf605MqPlXiU1Xv6Odin9zaoSt58EklFBp5EajvoF1TcA/dbB5GKxA178mNPZ1y
         IKsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916890; x=1796521690;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MEo77P1wmEaBOZtR43gphlNNoqawW3uLumQKg64gN0Q=;
        b=jJoWL5/seSRlmlh/M+evpms0rjns6af3bUklck+0CsBYtBTOZx8KigTLXIU6Y081CG
         c0tjTSFML9T8Bc7Upz7VCnfIUBlCavDTUZCU+MDQTQRcJOWB00egXLxiDTgC+1RPYNVZ
         fRz4awhDShyOJewMnyT9RC41vadbWupxZo3GBWl7ydcFAl8aL4BXx81yi/BHGkQ4kvd4
         6tm+nTDkRyQkUCEA5Yn6ScIKiSQekMTUFMX2rEHsW+ThriYysZMotwkiWpvnMeDWlUUS
         UD5qimXtflUvk13s+N4N9he+ae7RLXUHy+pTf0d6NdXhc8wSTW9LcQ1JZ/w6EwGylYzR
         p7JQ==
X-Forwarded-Encrypted: i=1; AL+hErG9wmH/KBRxk2goHXsWYjL0uBNP8t2zie9kQyB9LGH8shvBKrIn4v0bt4JQUhHulgJpbLnT7t5jeh0fx+YtHTmw@lists.infradead.org
X-Gm-Message-State: APuU4Z+sHgddx8UhGxaCWiZE79F6nLq0frbIxVl6Kh6Bdi6QQXFMPxj0
	uOmINdgbOHqFj+EEeWmj0//SpkZB/9b+5ibL+VEF+MhP13bLRPS9NBq4
X-Gm-Gg: AZFdTZd7k+h67wIu2yWAAY22P6n+bUzUzvujEFMZLoA8MYivclYyQtBoScZYUM8nIvT
	fk3mf7JEo97+zaXjkfmqvkc+eBSJsgnwunCHUOV0nOqvGE5kf7qRjf2lSPhKyZMp3XbIHvZiDnI
	he6MS8krZKkMw+WjDX8q5yLS+l8ue6UUkMGEQplQ8HhtCuJ5R4Pqbj8498yQpooK/LSYb5lXPpB
	Mktu2xLxA3D6+VHOoSFAIclFuKP7Y6hCpc1t7rv/mIE9LTs1w85Xg7iDNKAbOJ71qQJPCm8e5uO
	k+Y7KLgvh8uPe+SzwSKpIUM4PIBQ4y4FeXwtYlFQFLpC1Kzz5SXh/p5qoFTHPHbljgoBEeBxLFk
	fwmH3A4sorSwN16QGXF6aU89uTH7B5VZRhTbD4uBG9p0p2xIs1E8HVm4pRgD7wTHky6pqxBZYzc
	sMcvfVWguXGwHN8MjbF84+uhIMHxAifpN4BsLFNn32qlbs00c6xv4dePBXAzKgvT9hFnvpEgrCo
	lYaCc3uo2qqOpKAwhRn+ePGh1TniGlRR4Fgr4FefNlrxunZvVeB1MYBiYL0+getTD+9L4MwzDLw
	tF13eYktGkcl8vkvYCYC7Am7qjt40JpbjE49Trt33A==
X-Received: by 2002:a05:7301:182e:b0:386:1901:d994 with SMTP id 5a478bee46e88-3861901db11mr26572854eec.5.1795916889751;
        Sat, 28 Nov 2026 17:48:09 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:09 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 11/33] clk: mediatek: Fix MT6779 onecell IDs after common probe migration
Date: Sun, 29 Nov 2026 10:47:23 +0900
Message-ID: <20261129014745.3375923-12-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174810_679577_B9F506D9 
X-CRM114-Status: GOOD (  10.27  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Migrating the MT6779 topckgen and apmixedsys clock drivers to the
common probe/remove helpers stopped using CLK_*_NR for onecell data
allocation, causing out-of-bounds registrations due to missing dummy
slots for ID 0 and several unimplemented clock IDs.

Add the missing dummy slots so all clock IDs stay within bounds.

Fixes: fea303572802 ("clk: mediatek: mt6779: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt6779.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt6779.c b/drivers/clk/mediatek/clk-mt6779.c
index 45a9e5693658..61c23e1148b7 100644
--- a/drivers/clk/mediatek/clk-mt6779.c
+++ b/drivers/clk/mediatek/clk-mt6779.c
@@ -17,6 +17,12 @@
 
 static DEFINE_SPINLOCK(mt6779_clk_lock);
 
+static const struct mtk_gate topck_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "topck_dummy"),
+	GATE_DUMMY(CLK_TOP_MSDC30_2, "topck_msdc30_2_dummy"),
+	GATE_DUMMY(CLK_TOP_PMICSPI, "topck_pmicspi_dummy"),
+};
+
 static const struct mtk_fixed_clk top_fixed_clks[] = {
 	FIXED_CLK(CLK_TOP_CLK26M, "f_f26m_ck", "clk26m", 26000000),
 };
@@ -1114,6 +1120,8 @@ static const struct mtk_gate_regs apmixed_cg_regs = {
  * apmixed_appll26m is the toppest clock gate of all PLLs.
  */
 static const struct mtk_gate apmixed_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "apmixed_dummy"),
+	GATE_DUMMY(CLK_APMIXED_ARMPLL_BB, "apmixed_armpll_bb_dummy"),
 	GATE_APMIXED(CLK_APMIXED_SSUSB26M, "apmixed_ssusb26m",
 		     "f_f26m_ck", 4),
 	GATE_APMIXED_FLAGS(CLK_APMIXED_APPLL26M, "apmixed_appll26m",
@@ -1218,6 +1226,8 @@ static const struct mtk_clk_desc apmixed_desc = {
 };
 
 static const struct mtk_clk_desc topck_desc = {
+	.clks = topck_clks,
+	.num_clks = ARRAY_SIZE(topck_clks),
 	.fixed_clks = top_fixed_clks,
 	.num_fixed_clks = ARRAY_SIZE(top_fixed_clks),
 	.factor_clks = top_divs,
-- 
2.56.0


