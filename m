Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA033606A336
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 01:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yl1CCZqW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HarFM8PD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BhIiGoNsmbPnxwcNpeJkWMxot0DjA/c5P01ozL8Wc0o=; b=yl1CCZqWkK6ceK
	t0JlPGNEU3tIcE0fG0w9ZHv3ZYEbDTnipOdpNniYQoXKPygDlOImyC5qkTq9ITpWU93G0MFAQKYK6
	BCVTl4N72VV2D0sYmOK9JTV0afmMBnTvckIcWgU2gG/ZQf/V7OY519m4soblZjaRT8MxYaacS5bKB
	KvR9V/dZR8c/dT/WIwItIOpRzw6rxw3PPv9hLaubNXhhPbYxw0eZZEmi6yprE7D+Fl0K/V/1pqrWg
	LsziO7G2ER5c7mS+62WoPrbCt/7WgmyFh7zw3UKcwYKgVR2m88L8tzPOsL9hFyJv63L+xGUuK4J6A
	YUD7kGho49Eyntr6eVcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1M-00000001Q0r-33Lq;
	Sun, 29 Nov 2026 01:48:04 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1E-00000001Pp3-24gI
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 01:47:57 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-3863db981d4so13184548eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 17:47:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916876; x=1796521676; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BhIiGoNsmbPnxwcNpeJkWMxot0DjA/c5P01ozL8Wc0o=;
        b=HarFM8PDOH3AR/27u2cuGm9PaAyEwN8VOMlv0Yh59Cy9EQH1Kx5kM4jsqLymabpEwS
         4apVsBW6BEJQGzZ0G9Qeg9boNr5XIfqEiinBPuN1jn0YWVi0nsxQCEgUMvBqCqzdZa31
         GlamhWHcq4y9P9BOUPDiOW1VylosCkE04vIzcl4xFw1wZdWARSScYaMf5H0AHvFCT6xU
         G0hStUvkj3ZyW6JcVt6Ac5eRr9N16JMYxs61LCDVti2iuBuDeZAUSAYYIlVD/0NXmBTA
         sWUg1S7mtXFyQnf8PJQ10NDqFZcXTkE5ispAqYUFYVhSdJaE6nYP/FiDL71MPG3+1LXY
         +FSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916876; x=1796521676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BhIiGoNsmbPnxwcNpeJkWMxot0DjA/c5P01ozL8Wc0o=;
        b=U53GkzETzbD10WQS6o7ARwrZfFuQ+FFLyZxhz2lCKkqnWfNAL+Di8P44Nsp/KP5cvX
         guBcyCghw5tZYEtm7hc79gJjI5aGPQ4jK31LZL/H5QhwEGv14J3OztdsMuPFC3ErB+KB
         jTWuqcRkBweFavC2e6FpAVvS0IoIrW8EWKVIJapO7oA9Bjh8YlnSwXJ77KWi2Xz7+/KQ
         t+4LkG75ohc2daMNxh1yqGxWMcHK0XpweCWOInXzFZbTx6++OnUCOuBSoE5RxVpwPjYa
         WdjUxkgG36+UAjARKexvvpA1Ty41uq5gJktq4FXWcScPHse6q4m4SznoUyyX3ilxGQLb
         RxoQ==
X-Forwarded-Encrypted: i=1; AL+hErHznwBSnp0re35JfjUKGjYEnUSlOSAjB0HfYO/MeJlsNA1+PsggQpJ+DgUbOGUr6XX67s1VCiKr4Ep32SnHnOMT@lists.infradead.org
X-Gm-Message-State: APuU4Z/vojPo7Sz5cpROJDcTlOW6hcoP8lzVoUEbtbG8QAeefIukTCru
	nTNBV89m+nXPpndqqr3YgVBtsbpIHYaGfNDZ+z/Dle5FevvuXw1wN6Op
X-Gm-Gg: AZFdTZfDNgkNMOcT1rtNvi8kbMn98HnULtPQ7kIyJOrJj23witoywv+OKDtMNhYvKJX
	oKl7Qt2l0ohLeBVbgvesfp3sCNA0ibeVGEoOC7HQtflQclOx688XlRjsC6Vx9L7C6HSf8/WxdUV
	1o3F0UP2G2azjMNNGDFPJu3Q8OeOBfx2EAoEOJEaAu32sK8f5z1zumYzkBmGFAzR+jFfFrZ2Qd9
	zRPR03JCCGKq+Rf7P36C+VFjR+CwA1rOiZY6uz+ZyueSquFiX5AC9MpT0uFgIDq/MPi9KiMI6iC
	fbXUITHQlcgen0LH3z6DPpLOFuz5fmSy4SPxgETW+ZOGig/krRUiB6+8/MybjLeuPQebW00nomP
	TgXlDke7FNaCNyovHTZ/9by+mH+dQ7y0aVkTd8NmJctC3JPghVNNPPe3Z74kGOtI5yrfAWiNXax
	BcWrBgNNEuQd/R6ZjaKf/dugLwsT/4eCA4xD6ncveqQX94CKg0NZlhQOSLb0ZJJH1HlMyPa8hwh
	43u3LZfsIW0vcZB996uTlGpg1bCMFz6ZUey2j7KUx9DwpLYnfs8om97vJZZDcr21PADxmWpmRVo
	Jivdeo7TY+20OHuFwDk5tpzy85UYZNkTvN2RLO6+ikYd9g84ld2HbGFKM19tOD4=
X-Received: by 2002:a05:693c:60d7:b0:386:a01f:a31e with SMTP id 5a478bee46e88-386a01fa8a5mr26425876eec.29.1795916875787;
        Sat, 28 Nov 2026 17:47:55 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:55 -0800 (PST)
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
Subject: [PATCH linux-next 06/33] clk: mediatek: mt2701: Keep CPU mux descriptors alive
Date: Sun, 29 Nov 2026 10:47:18 +0900
Message-ID: <20261129014745.3375923-7-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174756_584613_D71754F0 
X-CRM114-Status: GOOD (  11.76  )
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

The infracfg clock descriptor retains a pointer to cpu_muxes
for clock registration and unregistration.

Do not mark the array as __initconst, as it must remain
available after init memory has been freed.

Fixes: ecc3a07f599f ("clk: mediatek: mt2701: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt2701.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mt2701.c b/drivers/clk/mediatek/clk-mt2701.c
index 5ea0c4acaf1b..73df452e1cfb 100644
--- a/drivers/clk/mediatek/clk-mt2701.c
+++ b/drivers/clk/mediatek/clk-mt2701.c
@@ -479,7 +479,7 @@ static const char * const cpu_parents[] = {
 	"mmpll"
 };
 
-static const struct mtk_composite cpu_muxes[] __initconst = {
+static const struct mtk_composite cpu_muxes[] = {
 	MUX(CLK_INFRA_CPUSEL, "infra_cpu_sel", cpu_parents, 0x0000, 2, 2),
 };
 
-- 
2.56.0


