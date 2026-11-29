Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F715606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 01:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C2hF1muV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zP2J9bI+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ehUYFSFTqcBikrwNKIDWwIj/OZSYnFNQEVEEVgWbqjg=; b=C2hF1muVJvBqSg
	M4Bm6X38++30yG9Zvk6Yc1xJ3iCE0ZvoK3puNQQQCPs8mOHaPgHEAcuwQn4NEGCSc/GOYFjl12Z7D
	uHIcVLlKAOmr1QshBx3fLD26Ya+J9DuZjT0RFUl/2K1Ec/Aw2KV9+bAiM9dumxf15ByAGMoAqSV5c
	4+OTLPmfIHuAAsfMGr6zFdGH70AGpYJRcnpugTkQ0elUipiaWP1OoYNmfGwohSEYdkZFDZU+SA5Y8
	6MIIcTewGZqqZNleSlbm2c6MtF5HvihT8JPC5OPEvyWUQhhtdpqA98RHX/fJ0N34NmQz2jEScFGAo
	WhfMJ0Ns1eKLWIba/u5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1X-00000001QEZ-08ap;
	Sun, 29 Nov 2026 01:48:15 +0000
Received: from mail-dl1-x122b.google.com ([2607:f8b0:4864:20::122b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1H-00000001Ptz-1zWr
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 01:48:00 +0000
Received: by mail-dl1-x122b.google.com with SMTP id a92af1059eb24-15ea896ddc8so15237884c88.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 17:47:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916878; x=1796521678; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ehUYFSFTqcBikrwNKIDWwIj/OZSYnFNQEVEEVgWbqjg=;
        b=zP2J9bI+a/RWO+PTObWs+wfTOyBubE8VnKPxdhUc5BfZqT+6dn0g1HAudNxkl7q2i8
         oQiPuIcaSUY7DohDimcbiNtMV2diIfL6WhSz7lIU76Iun3B/EN5KLncwzyl0mzyJxRzt
         hvxaErBsCSJl6JV9zs/HgFPPQQuLjgh7yaOgY/NCdAnXei4JM24QdKRSMege9TpL4tow
         4DikpnjxefaJW50CS/5PMGuqyDxncznSzwg9EJS30tcBvAm6vq9kOhl+cd3xeWFXLK19
         0DT3uIAw+cq/N4I6+NYlDFvTCB6XL/NQ8/etgiaGRakieWqUoD8ajv9+DKZe6EUzj36y
         Rhgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916878; x=1796521678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ehUYFSFTqcBikrwNKIDWwIj/OZSYnFNQEVEEVgWbqjg=;
        b=SrzdzwTCQKDODXLLPgm5nD+IPIwEJarsYZyUGbXF0LgfKni7molfo0UQJJHCYeNgrJ
         qY4iePa/aJfSx9COwKHoL/VgNL4Exmyuc2U6QDQRVJYh9HJfkAiNpmu9hoM4fpKAJW3V
         Bsfk8GDmONkxhY30suDt8iw1/DGCGFyr06jcKGNxtsPHRl+F4uMFKHPGqu2Kr4DWTXes
         xnexkEGprIoUsJv8GPcCe5n6kKrJg9ANeA56f5OqdjKNASccEOnr2ijwwJJb4P95ONQp
         obv/XAjmOW14QByrJQ5YS69DzD9MwFXMhBBRaFRdd6JzzAcoRLw+W/buons8fM63dMZy
         2D4w==
X-Forwarded-Encrypted: i=1; AL+hErHUofC/xzN1tO5c05XJ4vELS1XX4wtbYgxe8XA7f82az4GFJPVaAsrgvfce4cF5m3N0c7rw7g1ysRtbWJ7dNP3b@lists.infradead.org
X-Gm-Message-State: APuU4Z/FBeE938gJJjgsq44uKKtfZaLwOU+RkC5V9r60Bk7bMBMtIbjN
	wxxEIV3upNFoHZ7gF/e/ys2VWqrE1UofMLSw879CFUN9HMIEEg9jleHn
X-Gm-Gg: AZFdTZf88EXLeepyM+5tYRwOtU0ONaCktPE7Hzuzdv2ICwt6XV+JWeodqsbXnckL8cK
	Sg0uxryiPgZchlt8WwYtiJ4NAt6rRsh7p4oVK9VGOR0p9+/qqvzNj6X2HwOmlUfMnKoDXj089xr
	hmw4qYnb+YD6wKGmfC8R/hU0N35TtAWq0WBB7vM/6prlDB0pEea+E+16dIibeKoecAjcVFKCb1H
	XFnYjPRIh9XJ5uCW3TzMhxrownmn1ZWgN18hc0SynDoIKGGSd1OccZBkEEe00H53NSYln298R5w
	9hJeRIqExVcl0qaB3Qp0yzb9lyB/cf7+TPF4aWbYAONXaUImMRdEQt79mWOIbYzHreUEzJnMMK1
	mClDFtiQeiD7wK+TFIJrT1YC0f65R/oPILSFNuGmRjxIHKX1oduNMxB22D7IQV5UK2nRC4npE6G
	mKErtgaS2/8lVx+A7FLTC/8rkNT5ggW/KBPmX3HWvkPbypsMnL/LvYvwywWjiWIeq1z27S9vv+v
	8qgXW0bE3yuGPOtpJ9jpQqJBLD0vvq1XGxiz6amfbl0LrYLXAwBJPi+vJ+rIVPRBeSk8CcKjAPR
	OjCtUfGmdiCMHjOCFm92OZsiUNC0F7LkFKTDbxfr/A==
X-Received: by 2002:a05:693c:8084:b0:36f:4981:da16 with SMTP id 5a478bee46e88-3857073f5ebmr26975009eec.25.1795916878537;
        Sat, 28 Nov 2026 17:47:58 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:58 -0800 (PST)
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
Subject: [PATCH linux-next 07/33] clk: mediatek: mt8167: Keep muxes descriptors alive
Date: Sun, 29 Nov 2026 10:47:19 +0900
Message-ID: <20261129014745.3375923-8-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174759_519937_5ED809DD 
X-CRM114-Status: GOOD (  12.75  )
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

The MT8167 topckgen clock provider uses the common probe/remove
helpers. Its remove path calls mtk_clk_unregister_composites(),
which walks the original descriptor array to unregister the muxes.

Drop the __initdata annotation from top_muxes[] so the descriptors
remain available until the clock provider is removed.

Fixes: beb47f194207 ("clk: mediatek: mt8167: Convert to mtk_clk_simple_{probe,remove}()")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt8167.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mt8167.c b/drivers/clk/mediatek/clk-mt8167.c
index c88c41aa7fdf..d05523294251 100644
--- a/drivers/clk/mediatek/clk-mt8167.c
+++ b/drivers/clk/mediatek/clk-mt8167.c
@@ -519,7 +519,7 @@ static const char * const nfiecc_parents[] = {
 	"csw_nfiecc_sel"
 };
 
-static struct mtk_composite top_muxes[] __initdata = {
+static struct mtk_composite top_muxes[] = {
 	/* CLK_MUX_SEL0 */
 	MUX(CLK_TOP_UART0_SEL, "uart0_sel", uart0_parents,
 		0x000, 0, 1),
-- 
2.56.0


