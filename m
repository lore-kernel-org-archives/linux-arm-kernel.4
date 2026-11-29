Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ECAA606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 01:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JKoi6CDh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WSyuK3+F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WytHXh1lj+GKIYVq5Z+FIANt1xKLauSAjBE2TA4Tdcc=; b=JKoi6CDh2gzQVj
	cydSni7t8uH8vKdhpoHjCxUPFIyV1Hb4ZnWyyxvNg/+2lEJPO+SO3YG+3ts+7v/4YGwnKkwQGjGAB
	c/BbLIxM8c7SxoKkyHTz47FFu2FmlA5QBEuM4zBP6G8XHpqPlofqao+RZiC8yY3lxacNG74zpqeh6
	i4vVL+XohS0rFaLQz7szCcJVr88G+4UOLxu3uaAvvnBmj4I7XuucYjji91lIbzyryTeN3UnGqujjd
	myX22lsXPaTLbhKQLZFd/j/vwFah9lhUtYxTDoauaEfT5kopPvzKSu2NBE+jgz6PMq8THwDWs3Jfj
	DqCBRJP3aejRXHgjGDng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU35-00000001RgZ-0Yir;
	Sun, 29 Nov 2026 01:49:51 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1j-00000001QW6-0XGJ
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 01:48:28 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-385d8a00598so15294383eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 17:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916906; x=1796521706; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WytHXh1lj+GKIYVq5Z+FIANt1xKLauSAjBE2TA4Tdcc=;
        b=WSyuK3+FqfTPUroQNbsMVFw4MmoDqkfRXhajRffeklE8a2ZVEpEnQ8+4Xpu9rkorCb
         gE78KpLCDdc/Flo3NTXZrKGiwt480DmmRye3yWVxuTgf1p660B/tIPcQLoIQtQdMCuNd
         epna9o2nbhAramHccUgaJLkNiif9lWxvQLFBIzfaksC/7w0CI9QvhRAWyS6XaqKO3JIm
         ojT+CObTBP499cZLNXdIxTM4g5G9w11gmiLrrUGs4FcA4CSLEOYM5XRItaN4jch3IXcu
         OPWjNBBu3ByXP/GVdiOBJQNFsCKmaMdJObxZSt7jZ60Z7LbEGRcZm9AIBk2Ns2ErqnBr
         y5KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916906; x=1796521706;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WytHXh1lj+GKIYVq5Z+FIANt1xKLauSAjBE2TA4Tdcc=;
        b=Eo+i1BYiZH7VP+9oGccqYTGQeasgvtlBs3kKb6C1FAJEpxKjbzwNyCd+gmwqtqAslu
         ZM18uvauDkw4kZvQn7y9ufey0ehAVCCGeinE5kPrbu6s7QjjGTEVLdVrKqa1u+6wYI2A
         7GjcuNZxzwUOwziOKdE27tOQAHvTaJ1RmuWJdp0iNHb/ENpF7/Ay46AvPGeBhTsU+Pdz
         e3Ep/kV1in5/Nr+Q+ZpT6/fCVzA7rD+bQvSf0laz8Ucmz7bwQZhr73kKVWBmnKc4dvG1
         HWXUuYmVAMrapY+UiXuYAhuntg3fr+BfZHV82zhe9NuGQhzg50+a3w9paXtrV4HW+5L/
         /Fdw==
X-Forwarded-Encrypted: i=1; AL+hErH3oPH5IP3t2fCjLSr3jpDpVIpyGonZgDK+LAt4045KIxG4N+YbqqxzT2N9svBk3d5sOMVS2omuBse7XOAxGr7E@lists.infradead.org
X-Gm-Message-State: APuU4Z/DnRJb7gqIXbXQ2AlZXJxQfHRaiHHjWVYcu3//czO50Od8eZZ2
	f+cMFUvObNE5fGhX00MJ5CFZrB27nCZxnwVhfKh8YsH01X3W4HXm2EMT
X-Gm-Gg: AZFdTZcztmLNt69axdH+6uGVnjPmDEenODNau4bAKvLDs6z8v+Uw0YyM17SUN2+Lcgc
	dotd1+ECAxB4h71wEEWydDOMN5ifynQe/4xM5+9DiZgBoz+Y10Y+l/FzVlbrVTuDM66N5LwTJHn
	CUThtgDfwds4Lk0L3wTthrhp6QbB6tAlJ9k65SVyPorg887ZIggy/DuSFfm3oXCwxnf8Vq/6YDC
	OmlFis3ElIsTDDMDzrG6d88DcIKpYxCLDV2ym3pSFbCmx2yy9fDVcqw2CVcQJO9Ip+z4HYLUo4m
	yAt8YpSH9FX7YcLO2uyBuARK9k1XW3Up9ztjgTa0xwTeuvCSVDZZ4oltKfAx4MPhqn6n0caqzyi
	SEsYjNBfQF4oN42cJ2WQHt6fhmX1p1Nnh3SFJOWoaXVGYUXZY5RPIo8N1qn1+B6pCtvVL7fEKq3
	Kycq+tML8vjuruNloeG//Bx2xdW+n22sJDK1sqiL7lpKTdNAb5+oqejVssliD3TXLVFGtp5R7eN
	4U29uqRWuF7MpXjkHDxzWAfrssKznB2W++NeExcs5/xoNq5RFK9TZY1lUzrMT5XEBsHKRLUMvzG
	bm0/kqpHGOKAvWxIaKGU7+gdRHWg0RK0Q7l7aIdE4dU=
X-Received: by 2002:a05:7300:c01b:10b0:386:c3c2:a37b with SMTP id 5a478bee46e88-386c3c2a444mr17417506eec.4.1795916906369;
        Sat, 28 Nov 2026 17:48:26 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:26 -0800 (PST)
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
Subject: [PATCH linux-next 17/33] dt-bindings: clock: mt6765: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:29 +0900
Message-ID: <20261129014745.3375923-18-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174827_186686_7DBFB55B 
X-CRM114-Status: UNSURE (   9.29  )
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
- CLK_AUDIO_NR_CLK
- CLK_MIPI0A_NR_CLK
- CLK_MM_NR_CLK
- CLK_IMG_NR_CLK
- CLK_VENC_NR_CLK
- CLK_CAM_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt6765-clk.h | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/include/dt-bindings/clock/mt6765-clk.h b/include/dt-bindings/clock/mt6765-clk.h
index eb97e568518e..22b46efb4000 100644
--- a/include/dt-bindings/clock/mt6765-clk.h
+++ b/include/dt-bindings/clock/mt6765-clk.h
@@ -239,12 +239,10 @@
 #define CLK_AUDIO_I2S2_BCLK		8
 #define CLK_AUDIO_I2S3_BCLK		9
 #define CLK_AUDIO_I2S4_BCLK		10
-#define CLK_AUDIO_NR_CLK		11
 
 /* MIPI_RX_ANA_CSI0A */
 
 #define CLK_MIPI0A_CSR_CSI_EN_0A	0
-#define CLK_MIPI0A_NR_CLK		1
 
 /* MMSYS_CONFIG */
 
@@ -278,7 +276,6 @@
 #define CLK_MM_IMG_DL_ASYNC_TOP		27
 #define CLK_MM_DIG_DSI			28
 #define CLK_MM_F26M_HRTWT		29
-#define CLK_MM_NR_CLK			30
 
 /* IMGSYS */
 
@@ -287,7 +284,6 @@
 #define CLK_IMG_FDVT			2
 #define CLK_IMG_DPE			3
 #define CLK_IMG_RSC			4
-#define CLK_IMG_NR_CLK			5
 
 /* VENCSYS */
 
@@ -295,7 +291,6 @@
 #define CLK_VENC_SET1_VENC		1
 #define CLK_VENC_SET2_JPGENC		2
 #define CLK_VENC_SET3_VDEC		3
-#define CLK_VENC_NR_CLK			4
 
 /* CAMSYS */
 
@@ -308,6 +303,5 @@
 #define CLK_CAMSV1			6
 #define CLK_CAMSV2			7
 #define CLK_CAM_CCU			8
-#define CLK_CAM_NR_CLK			9
 
 #endif /* _DT_BINDINGS_CLK_MT6765_H */
-- 
2.56.0


