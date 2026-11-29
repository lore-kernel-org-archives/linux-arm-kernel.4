Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28357606A333
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 01:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Stl9Y5PG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NBsi0+9A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mvfHqDriEeYluYMcAytSrIm1xnINdZjUJ4rLNXHc+fo=; b=Stl9Y5PGdCZ7Gp
	nZgchYl/s21geX2Z+0SyVv8ukqZUxaTQtjpKO0hmLAIKCHaHs/SBV2HeuhUIYpHTNZEF/hmYORUAR
	Zi1oOWco/+ANlgVxzjc34Ja0nC/vGA4ohHxf9uQNb07Nf4Apxon8/HnKrmMkL0BZ46udY4bxJjUX/
	k5BG/XgQtNbDgtpitW321mkxz9qhFX8MyQRLwQZlVsPkDnOeX0SpENY8qG1BCuBCYtpNKlqhF7ODj
	tNW1j+FCcW7b6YtFNtTu7RH/FALdeARKK450QEboNvFcMUFssxzZqaUaZefc+pPUMnE6vMCgcAbet
	CFWITiguk6i25sFWCXZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1C-00000001Pja-0Jx0;
	Sun, 29 Nov 2026 01:47:54 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU10-00000001Peo-3rIF
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 01:47:44 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-3282db206d3so8727102eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 17:47:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916862; x=1796521662; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mvfHqDriEeYluYMcAytSrIm1xnINdZjUJ4rLNXHc+fo=;
        b=NBsi0+9AEG4AMBwBgIbqTEWZqvqsVB8PO0Tc5UW4eo1xo5p8CeWWptglwEmNM8o3lf
         zPIvqtaxoEHB5GT5B34MDAqvh5f/G40nbSOmXBc9RTHtGMmU59aw7+aoDVnyPuN9rO/v
         8bYdIu+jmtK4oQKpf73d0uAlefEbtzQ7W9+B/SK+jNrAjJUXHm0WUYmT8SwPgqXqVCi6
         QP1KEiXRMhH88yYfiH1UEB+IDyCRfmxCW4o8j0QxfamrTF0aZvLGHI0smEDMP/KFmEGv
         rggBnIgXLR2t2Z4EzB5KshWB2kuVcArnSBYYt/S99chSFdtqcggtMaAwwPaSAr7DvpkT
         Hf2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916862; x=1796521662;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mvfHqDriEeYluYMcAytSrIm1xnINdZjUJ4rLNXHc+fo=;
        b=tjrtV335UQAbfmJ+c+M102J7FOb7vQRTX6IksSD/rY1YaPGm3y7MEQo/w8RhsGF/EA
         SbRWOUk7G6wkCqdJhXk/eIcQ4OItPQmL7r3lg7mxfm1zOTFHydNg9fvLXRG12Uh75/BZ
         NQzwbbkO3k1jnCTTNmoyZgh0Bv3muId7+uZaYrC1X+bwmsaiYb9xN9R4Gbfy/tNHgTkv
         MdaqkYk8bIEIvu9rf4SO1BZbQu/mXnTMvRQP/NaTXk5+MaLn8C4biFwUlxHC3EbFcUcO
         zR2n6R+bdTOFJ+Nk/lxB2OWoWLowhdDS7xirpKj/GcHzkPQkeSUqLFtPCI+DP1LvzbbJ
         /siw==
X-Forwarded-Encrypted: i=1; AL+hErHAWd6QVEzC2lJMKDczzp/7OZBSVWOhsQMi98RcabvS7VRlWm33Vv4pq3vCVv1eJyu1UVYLl+bJz2v3HUHOmFn4@lists.infradead.org
X-Gm-Message-State: APuU4Z9CRAuklmyilEj87pbERiBw+3cE15634GnXgG0lRLjzLc78Fzre
	NCWcn5gcp2SVhCrD14idATaKrsEFvSQ3Of+Tz4k4WmC/18lfSBdGpcgo
X-Gm-Gg: AZFdTZeqcSWtY+rD9RryUFzSBFUYV380LRpaG+rrMoCu0Vl8anO7fSRaYQblQ4DPt6K
	l45SEMw+bvWT3YlD8gGLxRrNpbEi+1pbcgYLLYBwjQGNQGFQFhXvYByVA6NU8PDuf0zKTLdNaw8
	X65fLaJDuhDxuP9Ss5LwmwnZBOmq4lPULu2bXFbZjc4dTgV4HQiHlpYV0ZO5Yu/WTGywPfZpxZl
	43JX4HF2+JI/b1a1KqG1gp9LpNnC7auA5RdMnpGBeghPEEz+Bt5E2lMlqNPp1aEWRQINwkrqG4S
	ktmTQaU6Vql/YBngM9j2+Papeyq/gHeM6sqH8Gpbke9CICX18UGMEeVvN/PAdE+ZnhDK+BnickH
	V3O5h8zu0xu+xESQ55TfLl5bn0RZnBCeomep0naqFjGVbYgcFZyfw0v7o4v4mXp5Ng28alEfkc+
	dLKCPqtscrdTjmac9KvEsFIo9euoUphAT4TpfdSAt02LnZPPSabI7Bqs6eKbINDGPADal9+s9+P
	iA4o4crg9+z3mOfzRjQrurt11RgSP17NmkE0S7+m83kZKaesm3GP5aR8fBU7jDr/3k4vtFw1pot
	CBePP2u8MaKkWE5QBf2nuR0L73gKbbjlh36wFkILyw==
X-Received: by 2002:a05:693c:41d4:20b0:386:cedf:5e51 with SMTP id 5a478bee46e88-386cedf61efmr13533988eec.26.1795916861926;
        Sat, 28 Nov 2026 17:47:41 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:41 -0800 (PST)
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
Subject: [PATCH linux-next 01/33] clk: mediatek: Skip common MMIO mapping for PLL-only controllers
Date: Sun, 29 Nov 2026 10:47:13 +0900
Message-ID: <20261129014745.3375923-2-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174742_958985_A2C713F8 
X-CRM114-Status: GOOD (  14.37  )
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

mtk_clk_register_plls() maps the PLL registers itself and does not use
the base address passed by __mtk_clk_simple_probe(). The common mapping
is therefore redundant when a descriptor only provides PLL clocks.

This change was mistakenly added when adding PLL support to the common
helpers.
Limit the common mapping to composite and divider clocks, which
actually use the base address.

Fixes: 5a5a9ce0c656 ("clk: mediatek: Add PLL support to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index 26e5e177929f..f5938672ba20 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -487,7 +487,7 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 	}
 
 	/* Composite and divider clocks needs us to pass iomem pointer */
-	if (mcd->composite_clks || mcd->divider_clks || mcd->plls) {
+	if (mcd->composite_clks || mcd->divider_clks) {
 		if (!mcd->shared_io)
 			base = devm_platform_ioremap_resource(pdev, 0);
 		else
-- 
2.56.0


