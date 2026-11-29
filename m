Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 502F6606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 01:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vPW5CQiG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l07rBY8B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=efcsUJs10pKd7xBb4Vhm70nkt2vvo1YdPKexwxObP34=; b=vPW5CQiGKOp8GH
	hLoKFlXJfGtShCusmEJ6D6lQ9D3o1PkB152JTLsB2pNWa2ai0LqUQPGUOw/uJvdwUJMtKnC0IShhK
	Nq8g1xzIZBAtlP9z/R9g91GM8rQEU7OudwBN5eDspCoCk1DdDdX7gjvYafWz3ajUjTI7uxWGKK3m9
	km5knCa4jGS3B59ABoa3007H/Xs5Rz+a6VdMi9TlfFKN4mBPj7TabGLwCAQwfebDeRspmDwlxGk2Y
	iacyHh124ojrDiYpmYwv8QKR7NOAmKxIuPPMzjOtHCfaF2q7HBlhkElTRCNR2m5BoNtao7rgmCSOx
	yfJsnXZD6yK7FZyX76Fg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU5Y-00000001TP9-0spq;
	Sun, 29 Nov 2026 01:52:24 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU2R-00000001RIh-0H20
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 01:49:18 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-386bd881d39so854185eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 17:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916950; x=1796521750; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=efcsUJs10pKd7xBb4Vhm70nkt2vvo1YdPKexwxObP34=;
        b=l07rBY8BiWYO/JihGec5uyNA7O7CvPJF1tuApmsp/Hbg12GvmbWHIMrCTgsYFi9DJa
         ZGqZ16R8mGG1i3dABA9YQEzsqOaZKt4ZnqlqcOixhcLamS7Odoh3v2MC/0fq1vlgtn9S
         cDv6aehlyiatxCS1wFol4cZ+/1qH+FSTYB4OsJjhLDBm7nKU1EUjmzvwiQChV7YVD7LC
         DQYHwgMzNgHbk+gnQ9m8KrdkIbLrP8fRU2lZ4321mypNaE90wuqCIQrTzZlo0czfy946
         yE/XZw/rm9r7OxCVAT+ThJBUi8lBTI/ZXihtkbEjfEMDtZZAXnxN71jCyACTfgOeNu3r
         HTnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916950; x=1796521750;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=efcsUJs10pKd7xBb4Vhm70nkt2vvo1YdPKexwxObP34=;
        b=hI34EX8hfZyv/jqrfWPiOzjVL+iL5+Mscjoh2umyE3Vw3K4TNJHN3rci/wW803+/cC
         1ZErqdmxVHvIwWA9bXY+hmHnKV0zYud0LWPUMyxIcIBGt+V/QPoDWDMrI3TuQ33mMdop
         3HmLFZBBTLqAYFKSuqZLAIvwo1h+i1dkm1hRIYOPPsk8ERzZZNslZ0MJiXXnfW3AeiDl
         biWIoJOxrNFavno0nBSvqByjWzl3en/Nu/xHxGa1P9Wl6Yaotbz9B2jQazqEof65q4lP
         +8I88q0f1dC8f2e6wHP32kRt9R4Z5zsknY5mlRJO7K93lWbRNBv/E1fJNhJEzZAT7qAK
         Fqvw==
X-Forwarded-Encrypted: i=1; AL+hErFz54jebiw0HcfEcRVEZCIzatLTKBnzst1aak4EKy4RjKzp4xKK9Dn4jCBcnsjp6UyiVOcnOsWHojpc1Gh0O2Z2@lists.infradead.org
X-Gm-Message-State: APuU4Z+tdNwgAB3wAgYQNmq+3QfMT80nZmhBl1a4rBfhC05wtTHF70sn
	Cnk6lBqUeQNlSR/qimHfXMlSeXOgGPcKizw6kOKiqiIXx8/PV5p/bqwP
X-Gm-Gg: AZFdTZfDWKg3Y9Oc6HWkii+DftxkVIlVKkR0buZns2NM5WqNh8XAxC8cdseONXSxDIM
	6J3QYNd2I/06+c6YjZuP/Z2Jq2HLQ45TToS8Dsu5NGnh6dNbMY8y5JkLx+doxhbzK2jKoDpqqkG
	RwdOc9d8FZIDG3Qrkth4DBrjbXdv4hxMzlkgrd8tjLE6FSBC9wq8nsvS2ueQSeBvb2IckaZg6++
	pU7/5zcVyLTcG4rWJawgdlU7HWRoysya4Q4JHmt9Zpa4NUmRSLnIbI8v+oBsQxTGCwb8r89qxi1
	ZRgnh0LtS/3TAJS06GV/jdS24rdm6Scmy6Lf0MVDNFWM2n+M70csAj6MwPeuuSH5NfDgxr5fEsq
	yGuoTp50ARWkwWCyRff3d3sD0cR6PQQa8Wrqd0R/nkk8PtaMrTnDrBxsvvHfn9eUxPbdvCZWGZL
	3bAv2ltrTaoRqbpDWth9jNxEYwO3SgqpbfDRBOu6o+OmiacxpcHKx5MZpvOI9eU69BcMOZElT4C
	Y/rulIfgKQFtgYgPzrkX1bqPeTv5iLcLuUJm6Eic/aWg9mQUqW6RSHdUDnV3GQsgWbfNEeRj2fD
	wIEwGgv1GWAJIeEkUZqFnsvgwBHjMxhxqcf3Yjwo7A==
X-Received: by 2002:a05:7301:418a:b0:381:3b6:6c3d with SMTP id 5a478bee46e88-38571417ca8mr44317113eec.35.1795916950430;
        Sat, 28 Nov 2026 17:49:10 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.49.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:49:10 -0800 (PST)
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
Subject: [PATCH linux-next 33/33] dt-bindings: clock: mt8516: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:45 +0900
Message-ID: <20261129014745.3375923-34-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174911_124617_BDD4DD8D 
X-CRM114-Status: UNSURE (   9.69  )
X-CRM114-Notice: Please train this message.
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

Remove obsolete clock-count macros that are no longer referenced
by in-tree sources.

Removed definitions:
- CLK_IFR_NR_CLK
- CLK_AUD_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt8516-clk.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/include/dt-bindings/clock/mt8516-clk.h b/include/dt-bindings/clock/mt8516-clk.h
index 816447b98edd..4f8a35cf987e 100644
--- a/include/dt-bindings/clock/mt8516-clk.h
+++ b/include/dt-bindings/clock/mt8516-clk.h
@@ -25,7 +25,6 @@
 #define CLK_IFR_I2C0_SEL		2
 #define CLK_IFR_I2C1_SEL		3
 #define CLK_IFR_I2C2_SEL		4
-#define CLK_IFR_NR_CLK			5
 
 /* TOPCKGEN */
 
@@ -223,6 +222,5 @@
 #define CLK_AUD_DAC			10
 #define CLK_AUD_DAC_PREDIS		11
 #define CLK_AUD_TML			12
-#define CLK_AUD_NR_CLK			13
 
 #endif /* _DT_BINDINGS_CLK_MT8516_H */
-- 
2.56.0


