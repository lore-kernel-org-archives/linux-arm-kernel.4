Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0710606A323
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 01:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3Ax2wEE7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tKcHvI7H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XEkloJ/jCwht+p5WvMyHZq5Xs//Og4faq1QsYPZk/f8=; b=3Ax2wEE75iiyL/
	V2GyFvVwyGkNYAnKvJ7srGFlCvW0BX1OkABi6LdEQunIiNBT+G0SxTCxtCdcpFJ/tYsFVzxnGVjZF
	mUHn88XIbd+13rH9+ZODkPjRoTsVCTEz078sHBUN+zqxn5uSlEFY2TXJcB8mmAouJnQXqCoan8sgf
	VOa63GPmcZLn93JZfmMSsYCVvJU63jrGOvbEjEu9jDtjOqOSgHVL/aLkXlvuKIZLVcnwxoop7emAm
	mCFPlA2KEvSn+Zzr6W2Cdc86j8taFcjDmS15yGyKNdUBQfdrjbmleWv3uyIsqw+FRZbwrjT9vqu0+
	p0JcJm4zpx5T8DwcrAJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU2a-00000001ROG-1oWP;
	Sun, 29 Nov 2026 01:49:20 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1a-00000001QKn-41Kd
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 01:48:22 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-385d8a00598so15294251eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 17:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916898; x=1796521698; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XEkloJ/jCwht+p5WvMyHZq5Xs//Og4faq1QsYPZk/f8=;
        b=tKcHvI7HwT9V6vtBoNjbMKb2++IElTt/M5CD0H6+Agcxu74Nz9NXFNNMPQ4D8D+gHs
         JCW1xd9O1RGio2lEcqyhPfL75OHMxeOmoznYP9uh9z3BEEcBmhoqUG/tGN2rDleHQuQ3
         hGa6Qdx6/vO0sz5cR3Q2DIF66LgeWmdKm15kUPHlvpEUGMz2iM2cMERCE7156x4ShYmK
         eOgYNbKkYoG1jlqJE1ga2p8cFI1JGZtMAIPiaccaDk8OobkycUtc8xxoXKN0+3MWIE5r
         n8HShDXPYNuL+n8HszzQc+wbYFlD9FNNUaYgeXDQ9ABAlRzPJgs6Ejq9Gmx6uQ4E6OdK
         0UeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916898; x=1796521698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XEkloJ/jCwht+p5WvMyHZq5Xs//Og4faq1QsYPZk/f8=;
        b=2scViC9kLUOgq/+AvAt1Z+0R7T/jGXh+ySz1K60Fn0Zi+MnOjAcKZs+rtlqDDnNxNb
         VSpRT8r/2lWY50NvobPST3EGrHhOq1x0FWW8kfwQeiQ7uausEKwT9VXjuDwHU15Mf/j2
         iqRaE+jwljTQT4vU1CiUS2QW18gGtjjUqLhWqFvjPPL4H2PTwLdj9HMcnA+qvkvOWJq0
         yhJod6LOyWrJbbEvHwkOi7o6Y3HVk518tB5d2Nbuj4wJsll6kEAqAuelg+Vpfcvoc4Qz
         /N9UMWMiNDqZnoqOBdIUWk8GuDvVdd0aqrLBYGhep+1sJcUBcpGTji1OUbzAsNpwIdaT
         zVTA==
X-Forwarded-Encrypted: i=1; AL+hErHkUEaUvzrqpk6i7Ycjaxsz/S5yqQXJVU4vup3KR5rxICPKLnjxLv/DDUJ+rdxW4eDg062AiTTgzNmvVsWmFS47@lists.infradead.org
X-Gm-Message-State: APuU4Z/ClU+EEyq9K8OcyoQsdit9cWDgkZVI1HYAyvuhRUdgUJ+Nhpys
	z4e8W6XQqxRlLdBB6ng36DZR/aEpa+ZpdT1jRo7K/hExy7RVw7IaVUrr
X-Gm-Gg: AZFdTZcR5MsNA8Q/dK92CD9oqFnogYrtLS03VEbBFGqZGur0KhxsIJXiMoz9hGcEMkW
	QO3gpNM7EtVxLn1f15eYciQ2sRsByTRPLOh9+Cdz2qLDL3pYUK+RQDcEyoT2cHCiN9Kh691HGFM
	EHZu+2iN4Em1wtiD/1j/CJUJ+3iL4ukNe/49rS17NFcxZY/c1a3EiVG/vRYWE1Oohsd/7TDjlz7
	pQbN6ZqGAzQqaZbrxzVfQGAJWSa3HH6D/6IPxAWohX3FX4R3TxTEdqa1Slhw4qdJf2cN4D/weNo
	odwP/YeJtWi9PDAtSxyeRBwLTYzyxcGeHXHeeJtgEUMq0cgJgBn+vJym7fxA0UdANajM0QQ5vU5
	+QQTew10ViSUEvj5hNYwyk8cdowAR0T05t76It8fOag+ApRsWWKiTmV3MXJYL6hQ9kfitdEH+NN
	MA/ag7JFqc1CeHHSkDLRzMXMCLQkb9h2LcMcrXWwzJXcQAGxFJTe2z1gUzk375EbhB+uHLzmoc3
	t07DBFwsw1dhb+SAlp2Y8l6Efl3SBxPp8niqoEvpxMEcBshRn0HyKizyibzdGCV1B42FOSDHDLn
	heCq6ifNvsAvfFSlksTQ+YkMScFgo16zDMGZ4F3+RA==
X-Received: by 2002:a05:7300:c01b:10b0:386:c3c2:a37b with SMTP id 5a478bee46e88-386c3c2a444mr17417248eec.4.1795916898006;
        Sat, 28 Nov 2026 17:48:18 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:17 -0800 (PST)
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
Subject: [PATCH linux-next 14/33] clk: mediatek: Fix MT8173 onecell IDs after common probe migration
Date: Sun, 29 Nov 2026 10:47:26 +0900
Message-ID: <20261129014745.3375923-15-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174819_014539_6BAAF5AF 
X-CRM114-Status: GOOD (  10.31  )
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

Migrating the MT8173 infracfg clock driver to the common probe/remove
helpers stopped using CLK_*_NR for onecell data allocation, causing
a out-of-bounds registration due to an missing dummy slot for ID 0.

Add the missing dummy slot so all clock IDs stay within bounds.

Fixes: 8c9dacbf42f1 ("clk: mediatek: mt8173-infracfg: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt8173-infracfg.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/mediatek/clk-mt8173-infracfg.c b/drivers/clk/mediatek/clk-mt8173-infracfg.c
index fdd994736e83..2feba32da252 100644
--- a/drivers/clk/mediatek/clk-mt8173-infracfg.c
+++ b/drivers/clk/mediatek/clk-mt8173-infracfg.c
@@ -47,6 +47,7 @@ static const struct mtk_fixed_factor infra_divs[] = {
 };
 
 static const struct mtk_gate infra_gates[] = {
+	GATE_DUMMY(CLK_DUMMY, "infra_dummy"),
 	GATE_ICG(CLK_INFRA_DBGCLK, "infra_dbgclk", "axi_sel", 0),
 	GATE_ICG(CLK_INFRA_SMI, "infra_smi", "mm_sel", 1),
 	GATE_ICG(CLK_INFRA_AUDIO, "infra_audio", "aud_intbus_sel", 5),
-- 
2.56.0


