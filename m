Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8749B606A326
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 01:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gSkpHdDv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HvK1cQzG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/1whsI6bqQYG1r56GnK/W8+6juPf8VKKwKRD0SrozN8=; b=gSkpHdDvtkqIKH
	pQM5L0A34GO/JnSfBRKQBLonbLrW/+MQ4W2SUipP/uUk3innyP1Sbj9egivFwrNkzawcr7m4so3mf
	UDDZQ86cpulKtKBZ9TrYjSUeYjo9K3HbjHX+2NvZeuorAns/uFbHetVneongysJW7yg9fTsSvqKYT
	DH74RG6TIpN+wKZTlHXZr3vPZkZJhcTS8WGsuavgWRSlg5sbF5rgZXjoC7vxil/MujBbU36stBjuM
	JgvrP59k1xjXTdZNhyLGFhTZNhdzv3VFq4dT0CN0k6pBlJnAB8suoAd5y4CKwGlNJKtYxxE7Z+KCD
	0Wsqh08qnIX4DjnpSdGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU4A-00000001STa-2HbH;
	Sun, 29 Nov 2026 01:50:58 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU22-00000001Qu3-1gzi
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 01:48:51 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-3282db206d3so8728067eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 17:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916926; x=1796521726; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/1whsI6bqQYG1r56GnK/W8+6juPf8VKKwKRD0SrozN8=;
        b=HvK1cQzGZP7wIXB23AewJOHtxU8ZYbhSxt9hLoKf+FLXeASjZYJSsSCjszlcJyPPjD
         Ef6+ZGceYZ7DqiO1H9dhMhZ8hGF4mlO/bqMlp8qpE3Sq+xStjFrw984f480MFoWXQbQY
         UwMSLgvn9m8OQf6ULOxHgZvUSq7uXDsdZxafSJSLQyJUj3ECQyja7f55f0/ocG1RNLb5
         n+E2RZQQl/ugtHmjufGJ56W0t4qsCU7CPzGRPgs2M1d34Dufz99TdbDUh588bKPxZJX5
         Go+L2K90xgdog/Zej9S1dwPAfMJMhInLkfV2RL6bVx1qspVAWMy/7S7ojTzsKh/CpfGL
         R+xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916926; x=1796521726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/1whsI6bqQYG1r56GnK/W8+6juPf8VKKwKRD0SrozN8=;
        b=LoG7svsnKHC2MzgfCKD91agO4rfIxQLyfkBUXXKvw6glGAEU7lWAoKd4xz8Urn4bLU
         6tuLO2cmxOhIbh1u/i6x/HU4Axq41ATaC6Zp6WIcAcQfTRaqRWrkN4Qhf4RIx8V++W3G
         EoSOhGyRXtFVLlm989k0y6M143UZ9UJ+BoiuQfOI/IaSHhM0PfeCfWYPmoCd1xZSKNLl
         SxYOYu0JluHAVuw9Kn6RmiIKWbGBhMGXC9GSoWniGjw50y/oNnbjbHNfTXOtksmmIGfg
         ORBf+0ibKIg2xLhjPlu3Q0WSeXzsBhFfixosfMnAkRVIjVNx5hX7++GJq/4pEKT6uB9F
         17Bg==
X-Forwarded-Encrypted: i=1; AL+hErH8j3ncU2NV48ocSbqOQWmNbliUCmEunk3V48CeCizQ0ke0n0PAn6RPMhvKAzUD1OTqt2l6VyXqTF91WMMjuv+7@lists.infradead.org
X-Gm-Message-State: APuU4Z/RZcA4oaB8y+G0zVFPVFPuN7ZBUQd6/IO9mzLCwBAFExNaPMUl
	c/iuZv/W1YBADUelLQibx+5SV5t5W0oS7kWWe0ova26BjVfK9m3ZPmwY
X-Gm-Gg: AZFdTZc8kNqLd/nrqNEeEOUeIm/LICrNn+BBw/JTKzdIIkgHSkRcFu9XsQ2hcIPnDpY
	+Bg6rGll/7/081R+SAgeYVb80XKalFJhCYBtPc1rIkY9M1z/Hs31xeR4o+OHZEOLBYXqpGkCjD9
	aR8EJSM2BFDzTLE6PA4WXo0O7QJcCMRgwkNmtShrK7JUQgzppZamVnFTcdgZ2YpRfi7t6/okFlO
	Y9NnED/CU1EA1DVGgXSSgi2vmGxzv4jwgqNwRSDgmTqABVOhMGqds+O9CZdPoVLP1PLEHZhGVat
	uh1SGT0EguKKqIJyVk3uo6ftLwyO4Vb9qBgDB5ts1IoUqT3dX4gZLdpGSLg+myOs0KGDxRgfmyY
	kt/pIx+kyXWEGmOj1Wwd1sgXoJjfm0TKZLrYckk/m23mpGYejEVXargecEkUI8snZw+QsAeauJb
	WgHPSGrkrZeIxhJmC5PqHG3sf8hsjzMUcpR8tznctuzogfBUjOTAMdnDagzG4RwE4pm49HEFqlG
	B+mE7Dvgk3aknCv+uB4k2llXaCV66djKdY33u0OjRrcPKXp76Py24UPCz2XzdXIOzAbr/kXjXx3
	UCGbW75gPDq5U9xLsuzaJjC+QF3uW4Bv1GGrHTnRTA==
X-Received: by 2002:a05:693c:8951:10b0:386:b4a1:d92a with SMTP id 5a478bee46e88-386b4a1daa3mr19167968eec.1.1795916925739;
        Sat, 28 Nov 2026 17:48:45 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:45 -0800 (PST)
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
Subject: [PATCH linux-next 24/33] dt-bindings: clock: mt8135: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:36 +0900
Message-ID: <20261129014745.3375923-25-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174846_474773_560B915B 
X-CRM114-Status: UNSURE (   9.51  )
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
- CLK_TOP_NR_CLK
- CLK_APMIXED_NR_CLK
- CLK_INFRA_NR_CLK
- CLK_PERI_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt8135-clk.h | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/include/dt-bindings/clock/mt8135-clk.h b/include/dt-bindings/clock/mt8135-clk.h
index dad8365a4da3..0693bd0a56d0 100644
--- a/include/dt-bindings/clock/mt8135-clk.h
+++ b/include/dt-bindings/clock/mt8135-clk.h
@@ -101,7 +101,6 @@
 #define CLK_TOP_CCI_SEL			90
 #define CLK_TOP_APLL_SEL		91
 #define CLK_TOP_HDMIPLL_SEL		92
-#define CLK_TOP_NR_CLK			93
 
 /* APMIXED_SYS */
 
@@ -115,7 +114,6 @@
 #define CLK_APMIXED_LVDSPLL		8
 #define CLK_APMIXED_AUDPLL		9
 #define CLK_APMIXED_VDECPLL		10
-#define CLK_APMIXED_NR_CLK		11
 
 /* INFRA_SYS */
 
@@ -132,7 +130,6 @@
 #define CLK_INFRA_MFG_BUS		11
 #define CLK_INFRA_SMI			12
 #define CLK_INFRA_DBGCLK		13
-#define CLK_INFRA_NR_CLK		14
 
 /* PERI_SYS */
 
@@ -181,6 +178,5 @@
 #define CLK_PERI_UART1_SEL		43
 #define CLK_PERI_UART2_SEL		44
 #define CLK_PERI_UART3_SEL		45
-#define CLK_PERI_NR_CLK			46
 
 #endif /* _DT_BINDINGS_CLK_MT8135_H */
-- 
2.56.0


