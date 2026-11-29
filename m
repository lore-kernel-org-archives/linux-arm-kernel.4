Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE76E606A323
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 01:50:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pqCvH0Yg;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rx5qmuy+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SoIK+pGyTF/yB6+ncd+7RFRH+m8FzRAqw9a6v/kQYAo=; b=pqCvH0Yg/2CrcO
	rl30Rqg76Ctgw+/yzbjIlM0A0vMpRTvFDl2jwDI/V8q4O7ZNTNBnB4Ne419sKnbLMYYlitaZiXgfB
	2Z/8rbOK5zxWA52fmflyCFY2ADOjExnF4ys1+aeffMYAvXLRZBdkmYzhTKxKzIrqRdf85aPv7paaG
	ZdDroc7uSrku4thPYNPwVdpo1zdDVdJOqu85521SCdYzT7m/eCNMkSXnZkJkFWY/ZVXHpYZBBvVBj
	kdOsUvErPtLriS57Z3rnJnXMkl7NaAJ6Yjvpk+U/DALSVBRO4k+vAxCzu5rAXs2sFPe+c3mnj/2Ky
	xzbsei5riZ5MiYPJyWrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU3e-00000001S8Z-33B0;
	Sun, 29 Nov 2026 01:50:26 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1w-00000001QmF-3hEg
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 01:48:44 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso910091eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 17:48:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916920; x=1796521720; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SoIK+pGyTF/yB6+ncd+7RFRH+m8FzRAqw9a6v/kQYAo=;
        b=rx5qmuy+Ifgn2ZpCu/5h3EqfiHfz2iIbb9Itp6UDMv2yJYI7QxLrNRs0V7SP1VMwaY
         oFHvIp4WJRZJ7ILX43DuB8ADCknPPrcLbFslmrw5GkxgGywfa0flfm+FfGCdO6VjMlGB
         eun3DfbsvmHC/62MhcU8SieaSIPdSagmJKiqB7aKWMb2dTw/1/Ce9aQLLxWjhKV+uCYH
         /e1DsbvyRLKn1xxaya+r+Ua5ocfbS/n6E0sW4XcSGdAbXwln28N9fR+G1SyoWTrr1AXd
         0/X/1osPUzXZRcvo/qOjaCb/VmlRBtSjjcVeyJeGkoFjgRaYaQr3/LJeCToxvM3AJ+HM
         fruw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916920; x=1796521720;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SoIK+pGyTF/yB6+ncd+7RFRH+m8FzRAqw9a6v/kQYAo=;
        b=U0MZFxR4V7PvqCtBRaBFGIQKM/3i1kO4uBhvEERQum7sJCkFIzDq3Xo2papYL0O4s3
         u9xDUPuPZtIkEhDnBT2L+B4SiU8XI4SZT0G1p3KSGFCdstjGufHNBf1AYjwLLjcQbKOr
         fxVFy4+1EqQPLlhcV31at+01ZszC7J/i91MZu/0tx+gayVj60W4NNrdMCv8TNZybRpfi
         XJZLLKOyqLCL3e9qUci0NxoVNUC5lBjBrDoeOuLLe44cUHeuEZrYv6yjPn8hLeU6khlt
         hXuHbkyCD3k7pEW/OWzsE2ag74A8n45XhE0W1LD+xDS7l7AC5v2Xuq7zlUJHsMJptUuM
         IYqQ==
X-Forwarded-Encrypted: i=1; AL+hErEYZwMxNWhcFfyLVy7JHjf8mBgYNsr0SU9GDUblj+rEUUQhY8uFEyduFlhDXYnwH/o0oEElyzBmamxtXPrV0Yhw@lists.infradead.org
X-Gm-Message-State: APuU4Z/XndR4bkujwkx3N9zIbZcTCVCpuWb6ApyjYiV2CXFq15n9K3Vm
	BGfzqR4FPVCZE2U6ZRMYhSFZkwpIFusCqMq3+4Xwps2ZDwgQSzzO8uZ8
X-Gm-Gg: AZFdTZc2GDnKJbkIiu+4Gxgbji6vJ+qdse51yMF5EYO+NIfisWQ7BC4T7VbHs5P7xs7
	1vGJJyP+38++bhz/bFFi5/9JC8LUEvQS6RW50j0HeZjo+Kz4wmM+l3TiTj1AIKtW6MiGp8uyhUL
	HfTps3qV98UYtc9Ia4bM5BJNCEvJqZSLec0UPcuVJWiv8gvFRsei9a3+UbHGAjAyr4q3+SZx4TQ
	4I5bclL8MiAwJkY0vWJuPVGllueJfDMWP/CdhXJmqciPYSaWRiFYrMc/7eLlfL21Cvdfd8cz8Iy
	oYhA3U9zL3hLM23KU3KYD63GbLdNYSpZryIz3pk6Inv0y2JHQNRC2nEGPdmIvwLJlZtdqVVJAoJ
	rzJnah3UWnyu+L8dbzj8rg2Vwvw5eZI623glvrlj5byEIATIB1i8VI2Ht4WhM3BaKwWI/qG4sdx
	zqNA+Vgbfx22yxLhcegBLnNKF9JLtNlyz53QEF9YyO0g7rjHHx2jE3wBODoJIYmCVg30VYm0zhm
	pCfK5/363jTq1pe00FyEvErGHZm2tDmJuInmtSBk6vQLzSpb62kH42kcClBXkn8nv1XgYgejgOE
	rMc2PWMQkHgSQlm+3HLtbSTlRuOaEVgRvR7ofIPPNA==
X-Received: by 2002:a05:7300:bf27:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-3856c9a7dd1mr32202146eec.3.1795916920186;
        Sat, 28 Nov 2026 17:48:40 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:39 -0800 (PST)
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
Subject: [PATCH linux-next 22/33] dt-bindings: clock: mt7629: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:34 +0900
Message-ID: <20261129014745.3375923-23-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174840_988735_40BB0447 
X-CRM114-Status: UNSURE (   9.38  )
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
- CLK_SSUSB_NR_CLK
- CLK_PCIE_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt7629-clk.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/include/dt-bindings/clock/mt7629-clk.h b/include/dt-bindings/clock/mt7629-clk.h
index ad8e6d7f0154..6c7acebda6e1 100644
--- a/include/dt-bindings/clock/mt7629-clk.h
+++ b/include/dt-bindings/clock/mt7629-clk.h
@@ -168,7 +168,6 @@
 #define CLK_SSUSB_SYS_EN		3
 #define CLK_SSUSB_MCU_EN		4
 #define CLK_SSUSB_DMA_EN		5
-#define CLK_SSUSB_NR_CLK		6
 
 /* PCIESYS */
 #define CLK_PCIE_P1_AUX_EN		0
@@ -183,7 +182,6 @@
 #define CLK_PCIE_P0_AXI_EN		9
 #define CLK_PCIE_P0_MAC_EN		10
 #define CLK_PCIE_P0_PIPE_EN		11
-#define CLK_PCIE_NR_CLK			12
 
 /* ETHSYS */
 #define CLK_ETH_FE_EN			0
-- 
2.56.0


