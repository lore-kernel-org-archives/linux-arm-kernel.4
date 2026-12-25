Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD49606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 16:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wnvroBVT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8/WwurV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hJYGQa+/KnvHd4u4OvoODxenOETUbrk/gedeJTijuoQ=; b=wnvroBVT1rWmetM9Ma5GQprex5
	zQxFTnPDBtrPiPGL9+A4tX2Anjiob0saIxLue0nsCTIKHr/Gmy0ogaxUKGxQ1QtnJT9312GOQt8X5
	ZpXOLZcEd7GnXctXBgxTFd2FNxnFSKmMBHSQOFfAClfeOByFtegf8Cw+1b92KjQXcT8CRF4Q1zxwo
	tOcT2xDgE4UZLcwYrTibDgN8eS1cgEUjlzjsSb1+tk3w0xU3bvxB6MT93xRn2wYDj4MhsG0sHMNJF
	dW3sWO5J6R0WNy/BX5SxMd1LeJ17gCbAZnR2S93K9P5PTP0ydajd6a5Pba92Y0H8c3yk5egIUNLj4
	OnlEp25g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh8UM-0000000GZ0m-2ZCr;
	Fri, 25 Dec 2026 16:49:54 +0000
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh8UK-0000000GYzr-0GIZ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 16:49:54 +0000
Received: by mail-pl1-x62f.google.com with SMTP id d9443c01a7336-2f7309e15a4so31830075ad.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 08:49:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798217391; x=1798822191; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hJYGQa+/KnvHd4u4OvoODxenOETUbrk/gedeJTijuoQ=;
        b=a8/WwurV0znnc6n8vRSG+rC1CbvQuqiwlZ3q6bvPjdeJGZVpcq38X9snfKiujXJS/L
         k4E28OBLLscoNV2GLXnahcv0FberoPEPlWMjK6aIf1Ht9M776NTPXl9f+gBPvvHMQ9nv
         tMdGLCreUk0w6gmYf3w3dzc36SbP4UOLmWU7dtdVadMRw+MDZr4caomn4CRIexmSNOM7
         ciqOojoJnmkG8md57JEaFI/77WpSB/1ikRZ2Xd3aHktJS0CrI51QpEQmhSWj0+ENaVNz
         GWUjJJCxVHtW8YNyqmA/u1QV9Fatk2KOdmIX61V8QsboIy5aDi+Efb08XqmsQ4TgivpL
         66PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798217391; x=1798822191;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hJYGQa+/KnvHd4u4OvoODxenOETUbrk/gedeJTijuoQ=;
        b=pahGeA3F78MIpjqO8gP2+4jDxYyUEOERzmkWJkP4CYn/lAwUnZAeyhEgypywMWfDOj
         cFK5gNkAjlF1fel7/Kl2MyIWYmLjMPImKqW+5rNv7fFFegJhdB/zI/6gM42YvGBKHkC4
         ejz9d6uDkcKc1GgG0gjkQKlAGS1FihwGUfP3sp9i2ijTgX/VN5j447BwF+SZDWC+a3v2
         ZsXDfSNZXknN9/XBZiUsfw5qbQmSzQ4FfgjkXJuVKzam/hZkJ9y2RVM61w6urcxQkQU7
         Wl2FYs0FLL4SUUYkzGSvx722u0xXMYXa9q4bvPssSHhKCGFqSYzwo6+Qt0jI4SdjdR6U
         CDbw==
X-Forwarded-Encrypted: i=1; AL+hErHJ/T+hjPq7bWCFHZWPuptlz2n1DiwYNRtB5vMUYXNUplqua5QyxKMycZiq4/rbEAmpwlIsRqPXzoeU8HS3ckuF@lists.infradead.org
X-Gm-Message-State: AB4q+uG2s7nLbsmeQxcNvjHLSniYSN/pGhMfyBjhGGsUd4WowInteJXF
	FSvNqYYTrdyEt33fEUWtOBQ/ycht9P03FiPwDpSwFlN0gZy0FGeRd7ST
X-Gm-Gg: AZFdTZdaD1jgyEp0anQik8lMRHrbu9cmPWF+VAnfhFuOvl+5SdTuwlpYYTeNjzm0ZQN
	EeiY/LulSCQGaOufqBVNIAVlzslvWg5U7pQSYEwI6ExBdeVn+Fq5C4J81Ywira43xAPFDP6qmyn
	i8MIIJHEnQU4QmgraL1V+KevZfW4Zm6JE+KGdSL4u8DFBSrapn6Cs/uKx3PaqaRjy0XmeHjdBPT
	8+aOdXvSbEd+BVQaENg5AbkXw9VnIuMbB/ppomdxStkNG07Agx6tkwt8gyUNbIaAZu5U7Ix7Jf4
	GHSC8wE+4Zw3+deUfmhe9RR99abUqDR3kCVcPfIzltWwqI6doPUeUG+Tys2veyQg/fM96uCy22B
	vTvjkCfepuFU0egIHoIm+ZWw0GaNBWvmMMI9Q5ShT4wrjKk4wj7dpGyeG9JZS1+BSmsSfD6HS7U
	CJCa6LMWJyureNwHm5LHIBZL+HzhbYDNbZ+BqlHEkDz2EV3ER2WlWtStF/8czOM/jVrfo4wTwu1
	P98u40I2IsPxWbUHVrMcrEZ1P/g79tjSt7b8Sy2p7bJ4XPGSwDGSCPnv23BgIECK5gSW71un0op
	4B7ufMgcpUDWjnpGsWT/qoFoASa0Sgs1EI4JH8nB4t1IR4rLXTJt2f9vCuc7nvos1CqU8f1qote
	tztrLxKaQHKcHZb9YFHEQ5LDk2hehyBMuAgNA1awU5Ew9Q/ci4Hys2TgZ3v6ktglHV9azhTg/w2
	FJAtEokoQfLDJxUPi9ghfiqv/YEZdFtOPO2yKQ09TJb3sRANkTpA2RiJpS7L+vn3pNOymT
X-Received: by 2002:a17:903:943:b0:2f5:317:6712 with SMTP id d9443c01a7336-2f77210dabemr113377155ad.7.1798217390586;
        Fri, 25 Dec 2026 08:49:50 -0800 (PST)
Received: from chuang-Aspire-AL15-72P.tail34016f.ts.net (2001-b011-e00d-d45a-d6f1-3f54-eb44-6fee.dynamic-ip6.hinet.net. [2001:b011:e00d:d45a:d6f1:3f54:eb44:6fee])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0644bf3sm128151565ad.70.2026.12.25.08.49.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:49:49 -0800 (PST)
From: Pin-Chien Chuang <1a2b3c4d5e17@gmail.com>
To: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rice Lee <ot_riceyj.lee@mediatek.com>,
	Macpaul Lin <macpaul.lin@mediatek.com>,
	Eric Lin <ht.lin@mediatek.com>,
	Peter Wang <peter.wang@mediatek.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Koichiro Den <den@valinux.co.jp>
Subject: [PATCH] arm64: dts: mediatek: mt8195: Set UFS lane count
Date: Sat, 26 Dec 2026 00:49:38 +0800
Message-Id: <20261225164938.890426-1-1a2b3c4d5e17@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_084952_099834_C4B46022 
X-CRM114-Status: GOOD (  13.27  )
X-Spam-Score: -1.8 (-)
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
	FREEMAIL_FROM,FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit e72323f3b09f ("scsi: ufs: core: Configure only active lanes
during link"), the UFS host controller fails to probe, so an ADLINK
LEC-MTK-I1200 (MT8195) can no longer mount its root file system:

    ufshcd-mtk 11270000.ufshci: Tx lane mismatch [config,reported] [2,1]
    ufshcd-mtk 11270000.ufshci: link startup failed -67
    ufshcd-mtk 11270000.ufshci: error -ENOLINK: Initialization failed with error -67
    ufshcd-mtk 11270000.ufshci: probe failed -67

The SoC has one UFS lane per direction. MediaTek's factsheet for the
MT8395 (Genio 1200) lists the storage interface as "UFS 2.1, 1-lane" [1].
Without lanes-per-direction, the UFS platform driver defaults to two
lanes. That had no effect until the core started to compare the
configured with the connected lanes.

Set lanes-per-direction to 1. R-Car S4 had the same problem [2] and got
the same fix in commit 8dc2615d5702 ("arm64: dts: renesas: r8a779f0: Set
UFS lane count").

Fixes: a28f98103890 ("scsi: arm64: dts: mediatek: mt8195: Add UFSHCI node")
Link: https://www.mediatek.com/hubfs/Factsheet-Genio-1200.pdf [1]
Link: https://lore.kernel.org/20260911073058.253000-1-den@valinux.co.jp [2]
Cc: stable@vger.kernel.org # 7.2+
Signed-off-by: Pin-Chien Chuang <1a2b3c4d5e17@gmail.com>
---
- Tested on an ADLINK LEC-MTK-I1200 with v7.4. Without the property the
  root disk is missing, with it the board boots. For the test the property
  was set in the board file, which gives the same device tree.
- mt8395-genio-1200-evk-ufs and mt8395-radxa-nio-12l enable the same
  controller without the property. I could not test them.
- The thread in [2] asks whether other platforms are affected. MT8195 is.
- I used an AI coding assistant (Claude Code). It found the cause from the
  boot log of my board, ran the tests and wrote the patch and this text.

 arch/arm64/boot/dts/mediatek/mt8195.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/mediatek/mt8195.dtsi b/arch/arm64/boot/dts/mediatek/mt8195.dtsi
index 9aaf8b6edcb5..6f96f89eab5d 100644
--- a/arch/arm64/boot/dts/mediatek/mt8195.dtsi
+++ b/arch/arm64/boot/dts/mediatek/mt8195.dtsi
@@ -1489,6 +1489,7 @@ ufshci: ufshci@11270000 {
 			freq-table-hz = <0 0>, <0 0>, <0 0>,
 					<0 0>, <0 0>, <0 0>,
 					<0 0>, <0 0>;
+			lanes-per-direction = <1>;
 
 			mediatek,ufs-disable-mcq;
 			status = "disabled";

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.34.1


