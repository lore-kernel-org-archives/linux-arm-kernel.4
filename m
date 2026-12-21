Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A67A3606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 13:45:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N/nONyZ5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zY7FmFnG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=c1zs1nCd3sE8ky+sZqvJoeU3t8pHZipbZGObAQlV7oA=; b=N/nONyZ5+lxU0d
	pbb8/e/TtcESz4I4UeP7V5cTmoppE1id1Mw1f9lgjl+Kc+mJspoStYTeWVinLynFCOxuRbdnP8u33
	LXOKcopbtOImZQbh5sGcc70HB1mhSs1MLZh+qNttoM6vsWIW3WlfhwRR5PGDmxXbT3dWy04B9dsOq
	01FyemPtu9KofTxBP+lqPm288+Um2JUBPhIseuVvrpisi2xU4lD5zzBm8eB8v5xziguJMDUTLPyxG
	rXN93shpWKTiru6VqgLP60qYu9ue+drUt8ZA2X8jo/eYKX7su6yHV/zJ0aSzribHiyce3i+EjtVF2
	lItjp7E6HJtaKHYlojMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdhf-00000008Ba4-22vO;
	Mon, 21 Dec 2026 13:45:27 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdhN-00000008B0F-1GEm
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 13:45:10 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-33fb4680717so8965782eec.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 05:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860709; x=1798465509; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c1zs1nCd3sE8ky+sZqvJoeU3t8pHZipbZGObAQlV7oA=;
        b=zY7FmFnGdRYsReqUGw+VtDJmbOcYT+4UU7pys5La39hpyHfEP46zcoCW4tiZih7jCH
         DPI3BrVltw763d2GbD10iFEX3YVhHuzy5e8ZpYUjeVvepS5OHCWSX/8eat5y/g2rspEy
         SNSY8iYDVc8MZVVt6+OBzLQBcjOnoQHbqx7u8rr/Q8ZWjJ5BjFbTQvmRE7nnSq/FxrFV
         xxjccA2kqXLoGzOgVKIx5ZNajuFCiQc64hiAq/i9R5n7JwcqA9YbOBbVlo9c7hbBzqhn
         olj/JfezeSTIkPLqgUJq3pul/SWcmCjDqxKRmRvkfplWVVrR28H/Syl1sLCR/NnGqkA5
         avFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860709; x=1798465509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c1zs1nCd3sE8ky+sZqvJoeU3t8pHZipbZGObAQlV7oA=;
        b=LsmEVpn6iBZoAYweiedCxHDJm1eSkcE8uMDge1PACOo9ksckRuSyDiN5Io62RAQ5CN
         LZpEX8I/eipzxuupICiCaMpHNU61rZXp/JGSc6mT0iWuIALXNitGq6NC3t/iGxQpwGWg
         extTRl+PrW1t5LLYoVETKhHhEZlJJkSGfVLaEfIMMIg/vIOHYIOLGTmp28CpE3jRNi/t
         M5+l8Wni4AojEuwS9j3DHroo1F5bK8yhCGJGyaN3jTCp3vu/Qy+IoYxFLZsl+xIFlPaG
         p+Fg76AMVxWB4tWcaX5/EbP7yXCMlYi39tbBNIhF58eREZzPTT44WkPoUsMMvZL9heIb
         a+8Q==
X-Forwarded-Encrypted: i=1; AL+hErG7GwN7aZszw3vyrLkjiFCB/NDO3lp2LwgdhKPJGIUpM0xPqNGppfATMj651Rto8ju2/P2kyDKoNOSibGrHK76R@lists.infradead.org
X-Gm-Message-State: AB4q+uHvYSQm5plJSgN5wzmam5EPgTvpqB6RM1Sq1nz+ZuDwbtiFj58k
	HKSJCh2DhXHMDQPO/C9f89TrwuHUu6d67zUNBdtoOqOZKYgxg2yWDx2L
X-Gm-Gg: AZFdTZe2ZTl18lDnsUnQBR3c+knQt00G+dM+vDqB85U5auMj8cUmovbBeJzrYOwsqEh
	1LDV7L+6uF9WJUHgkcCXtEFae1oTfXL86evMQ3OJQD2Ip7FRn244t5nsLDWAty/Qq4v3ron4mAJ
	hNTc13SPT+A09N5q1Nk3jnzqEQ4+oR29SlHuYyHW16fioNgu+HzYMsa/Fe05u/qiM4WMmXAgKYd
	5D8yZXAchwJuI44pgdsvVzSpksMENeKTqXP3Ni+eIx30cgq7VYosjAfCps4lZBcaEL4oKU4GEKd
	fos6Gm3jEvUMR/nxOtVG0kqrbNSrBP5ZHKJgnQMYmvbH/f6cEbV+8Qc++nMi29L25+jOhmZSYxR
	1/XrvAx4ahfv+96cvd+XNSFMIIxMb33MJmZSLguwk2XcwuGe7iDBRDuSiQNy0TtfIomKugiyBNU
	PRc0vD89mJQ6nmrmWQE/Cb5ug8Vs/U0StFmYii3n6g/Ik3Qlnfi3gWldhakxa5IpmDkw9cyGWNF
	oFHWJWXhPfHYFlMponP3DZGcdk/m7oHi/ngnWsyg/S6klXkSbz5XiwMO9lfcjAjUans0VZZctZ0
	ibwKTgrjT2yoDvtGJEWMnVXW4+1VFqcbZZpybKuBxEfPDh2sqE0pF/TuLw5iMOY=
X-Received: by 2002:a05:7300:2d06:b0:38a:bcd5:59d with SMTP id 5a478bee46e88-38abcd506acmr4861904eec.20.1797860708652;
        Mon, 21 Dec 2026 05:45:08 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.45.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:08 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 12/18] clk: mediatek: Reserve missing MT2701 audsys clock IDs
Date: Mon, 21 Dec 2026 22:43:56 +0900
Message-ID: <20261221134402.3672780-13-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_054509_339366_0701850C 
X-CRM114-Status: GOOD (  11.18  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Migrating the MT2701 audsys clock driver to the common probe/remove
helpers stopped using CLK_AUD_NR for onecell data allocation, causing
out-of-bounds registrations due to missing dummy slots for
unimplemented CLK_AUD_ASRC11 and CLK_AUD_ASRC12 clock IDs.

Reserve their IDs with dummy clocks in the MT2701 audsys clock driver.

Fixes: 0f69a423c458 ("clk: mediatek: Switch to mtk_clk_simple_probe() where possible")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt2701-aud.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt2701-aud.c b/drivers/clk/mediatek/clk-mt2701-aud.c
index 533d35614661..54659bc2e3d6 100644
--- a/drivers/clk/mediatek/clk-mt2701-aud.c
+++ b/drivers/clk/mediatek/clk-mt2701-aud.c
@@ -82,6 +82,8 @@ static const struct mtk_gate audio_clks[] = {
 	GATE_AUDIO1(CLK_AUD_ASRCI2, "audio_asrci2", "asm_h_sel", 13),
 	GATE_AUDIO1(CLK_AUD_ASRCO1, "audio_asrco1", "asm_h_sel", 14),
 	GATE_AUDIO1(CLK_AUD_ASRCO2, "audio_asrco2", "asm_h_sel", 15),
+	GATE_DUMMY(CLK_AUD_ASRC11, "audio_asrc11_dummy"),
+	GATE_DUMMY(CLK_AUD_ASRC12, "audio_asrc12_dummy"),
 	GATE_DUMMY(CLK_AUD_HDMIRX, "audio_hdmirx_dummy"),
 	GATE_AUDIO1(CLK_AUD_INTDIR, "audio_intdir", "intdir_sel", 20),
 	GATE_AUDIO1(CLK_AUD_A1SYS, "audio_a1sys", "aud_mux1_sel", 21),
-- 
2.56.1


