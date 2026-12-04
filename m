Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA032606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 07:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fu4DhJhC;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BS8GMhS+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=N2Qab4UaBQWpVlql9LCyeeGMf0/rT7NopfTt/8zwVNA=; b=fu4DhJhCjnVGtFoS8J4Sa1j77+
	FOZpRHqZaXfy5CNt7K8VDHUcEAVN84+4xEoYDrqY5iZmNjZswmAFUzU6TOxdDOhbuhAzmjciOX/1L
	EHrUmmgSAwnnNWBNBzb5SigFwrmxTDY8v7WzsZlE4SIMSyCQUG1Bty0Lwcnp96Kahy5T0ddnOb5zC
	g1roykS0yha2/7SPw8KjRl82G0jng/F7pomW3h/k19OqMj3TQqNUH/ukXS+zjOVyt1wclGu48+R2Z
	/pIdeKyMAoO4RkLaiP7aBxJPyhHImCKtB3LoQkE54K/FyAkCBr4Hnlg8DLozQnHlKst0rDcgOc16z
	VJ6caaFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZO66-0000000H1nz-1KRD;
	Fri, 04 Dec 2026 07:52:53 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZO4X-0000000H1QM-07Cq
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 07:51:15 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-491846221ffso518541f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 23:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796370671; x=1796975471; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N2Qab4UaBQWpVlql9LCyeeGMf0/rT7NopfTt/8zwVNA=;
        b=BS8GMhS+fU3Z+Uq9MBYOjjxUV4grFGTlDiUuqZ6K12zSkbN0WBoOOb8JAI+UOGyA5Z
         6v5DQbj0tzWD6t8yphzagIwd6Z7I75w920+qcPEE71KwiPKXJfvT/JZZu4wzdOzlgfIk
         PjYrz6IvvQNSQHoqRzSdAB+ruDMZFrpp1ywU9IjBWwZxFQqBXsP16RoJdlsmzvISgY31
         M5lFQ1d24l0/8nkvgM6MetFec7iUd0O0YkuH5axKZj2ffcoX0ZFWE0F1MPmLpTIBYwaw
         X63+rI/Qk9z8fYT1f8IS7h90mwbh1od8FHiuun1WGeLbQ7wA1dRcQ3/E5+C5PZ7LcK5R
         MqFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370671; x=1796975471;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N2Qab4UaBQWpVlql9LCyeeGMf0/rT7NopfTt/8zwVNA=;
        b=Lrw7hLi2aALvOstAHh0Yi0apz1Sc50EbWhDlouSn8pHrCvU2oDARnYa3MUoSimgeQL
         B+cdA3JfVQs+zYU3gwsNu5Cf9QsKwF7/hwQiy3Rl5+4uVGOJgQ5XJOG67mx/rOdMMwux
         CyeYgcmcr/zQCn4rco4Rpw7yivx440nURfVMDNDc+wRGjvVzCpriLM2CIB/prGKCiqRE
         fEgYVZPh3twiU3/D2FLQa2eW1W1lryklonBpkuHVGxNhzBqtbRANW7ulhG04FJCvSygx
         X3eN8YQ5hRIONPsRWNcYYsw9kR3zrXM8RW0aYceKjQngxXM8zcyo5oSNDI8BHw+KqF1r
         NiNQ==
X-Gm-Message-State: APuU4Z+qJCcCtv3hr1t2MDorWhdM9u4WTSeRPiVL7kiPj5B+6AuKYyYk
	6OAFaJzXpJQKPS6ON7lADLG32LWi5ylRGO53/5UuJaOEPMAqm7l0jw+ALb61ZHdPt6Q=
X-Gm-Gg: AZFdTZc1enNjr7VSwnER/51aVc4sAtuThHQt7f+w1Erd8rxHrzCXI+v/hgcsTbWMPmT
	k3YXgg45t7upiTSye/9DRBNPXQnw6GYk1VMAT/Z/wpMzebHcqE4OOzolQR3+qAHR/on10S3vtAG
	xZ4JKUHMBJOtHtMrFL94SIQw5iHYZh4dzB3ljuaC/3GRMV1Wc79ENbnnMlO67kKwATmhQCInBao
	LjON5jg/lpB4Fmy148j5sKSDXu7VGB1unX+aQ7rKm3TveHE0s/BQyJVj2SXoqXmHHcOhoOpMF9E
	VzpdXhM4TJIEmVew//Cz55IijnbmBuMV0bSWQTKBk7rNEagW8XV50Vw36kVrOnOLumtXiq40+g4
	Gog9KzhtxyfXQ2EVRXRdHGUSb3nWGu8aqL5T1mTetq2UV0s6gsr7TigmNDrYusW7UEGbYY4VBsg
	ZDtxOkuueCoWasFun8Yok1WxkUROQiAUHzcHbR15/rkF1qiGvM1R0kdJ+ZlHkD8mj1O3VQ8FbqV
	kKWBePQDooYujmTJS8uUhupexMUwyIPtQTfkLlPb4PPsIDkjiXMUfJUqxicQFQ3L2u1bQ5pPonn
	o5YVMmIMe1uCHzv5GZp8uZzZlIoTvGaOihO/ZsNXZ3puHZvPD2EgrdheZOJOJcjWdI6J8qp1vBx
	Lew==
X-Received: by 2002:a5d:4441:0:b0:490:50c1:f359 with SMTP id ffacd0b85a97d-4d1eb7d7137mr1504980f8f.39.1796370670874;
        Thu, 03 Dec 2026 23:51:10 -0800 (PST)
Received: from frobdeb.bytesatwork.ch ([213.55.198.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8aadsm3933884f8f.18.2026.12.03.23.51.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:51:10 -0800 (PST)
From: Frank Obergfell <frank.obergfell@bytesatwork.ch>
To: Nishanth Menon <nm@ti.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Alexander Forsch <alexander.forsch@bytesatwork.ch>,
	Frank Obergfell <frank.obergfell@bytesatwork.ch>
Subject: [PATCH] arm64: dts: ti: k3-am62l-main: Fix sdhci0 clock parent and DDR52/HS200 properties
Date: Fri,  4 Dec 2026 08:51:04 +0100
Message-ID: <20261204075104.335817-1-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_235113_186217_8AF22FD0 
X-CRM114-Status: UNSURE (   9.42  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Without assigning the parent clock (<&scmi_clk 124>) to clk_xin
(<&scmi_clk 125>), the eMMC controller on sdhci0 fails to initialize
the card with timeout error -110.

Set assigned-clock-parents for sdhci0 and add the missing DDR52/HS200
capabilities and TAP delay properties required for reliable eMMC
operation on AM62L.

Fixes: 5f016758b0ab ("arm64: dts: ti: k3-am62l: add initial infrastructure")
Signed-off-by: Frank Obergfell <frank.obergfell@bytesatwork.ch>
---
 arch/arm64/boot/dts/ti/k3-am62l-main.dtsi | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/ti/k3-am62l-main.dtsi b/arch/arm64/boot/dts/ti/k3-am62l-main.dtsi
index 5ee30565b3e3..3a5a9968ebdf 100644
--- a/arch/arm64/boot/dts/ti/k3-am62l-main.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-am62l-main.dtsi
@@ -286,11 +286,16 @@ sdhci0: mmc@fa10000 {
 		clocks = <&scmi_clk 122>, <&scmi_clk 125>;
 		clock-names = "clk_ahb", "clk_xin";
 		assigned-clocks = <&scmi_clk 125>;
+		assigned-clock-parents = <&scmi_clk 124>;
 		bus-width = <8>;
+		mmc-ddr-1_8v;
+		mmc-hs200-1_8v;
 		ti,clkbuf-sel = <0x7>;
 		ti,otap-del-sel-legacy = <0x0>;
 		ti,otap-del-sel-mmc-hs = <0x0>;
+		ti,otap-del-sel-ddr52 = <0x5>;
 		ti,otap-del-sel-hs200 = <0x6>;
+		ti,itap-del-sel-ddr52 = <0x2>;
 		status = "disabled";
 	};
 
-- 
2.47.3


