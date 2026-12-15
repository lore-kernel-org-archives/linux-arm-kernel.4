Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40FC8606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UOKgeNU5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=fhUNTLJu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bYlnKhS4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CX+zzRmlJyDx/jGHfy67Zij5l8RFSJA4T0nG29e6K18=; b=UOKgeNU5Zq1TCo
	4FqoFd5Au0nBxib4N/RIDfx3ZkP3tYSSh/HO9ezYZzNQJtLrXgfMr2eFnlylHfXUox5HLVyfsJus7
	a5WlYidIMi3aT4Vdoqeu4RZbodZOydxjyro14SnZJLhHNIs0JViAMTkjowofpTQgHgORgehC857b2
	ooVtU6KTyVJixLje8gXIEf3x5JJ31+/yMmHNSNeMRCrun5H9WHufZJ9T0JatchKxzPHQ1/RDQgIop
	UxBSQ1noyHnMsRPmD5UdW/XIakXHGtz9YNTBjnqERzAMu+W0QGis2Izv3cqJbZqewf/RIqUzTeotg
	rAvVlU2dTpKbwm+J/rFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ15-0000000ADfW-0NeW;
	Tue, 15 Dec 2026 10:44:19 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0h-0000000AClV-0oMv
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 15 Dec 2026 10:43:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=CX+zzRmlJyDx/jGHfy67Zij5l8RFSJA4T0nG29e6K18=; b=fhUNTLJuoomeBnzeRgAwjT0TzU
	NAPxii4VF1ECBhv1P1serq052CLo2pFfw3CzsI1fAyXDxHpj9JzbvBIRvtSfwbdtXx3Ov0/zop0lE
	NslqAWePefTRpdDB1X/cyfj+SShqNP79a8c8iABDxG9yBGFKW+TziTD5dwZ5+ERUcnnYHkRV27uF7
	/eIUIQks82sXHYoUO2lNwHWc0IZNi9rRW9qtXjgmwznmVLynNG/nLzVYWBhDpI3Q+vWZMYBi92NGD
	D/r/W6aoBdKVhFsnk56fm0SxB5LjMQqnf/cYAACChgD/l4XFe7FPlHIZFMCfZR2AwnMSgKZmloZ5p
	+HXH88IA==;
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0X-00000005VYN-1Rwf
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:43:53 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso477427f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331423; x=1797936223; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CX+zzRmlJyDx/jGHfy67Zij5l8RFSJA4T0nG29e6K18=;
        b=bYlnKhS4BW8MEGohZRRZSG7z5EVitg3F5K8GEhWTPjV59e3X9eIPaEoBVluXzugVqw
         eiOXJt4erqp/OHGwPwzinMyq65bdKfDkoe+ka+7x6D7BnsRA3M1Gwa5BAOxVZ74Xuvx6
         uSwiIzrDJrWoDCj4m3nj9omb3kEF+BC4LtjqJeyfX+oSlze0SEb3tTDU41Abw2u1X2p4
         NU/TRR8nw+2xBZNsqWNeq7enxm4yYayya2MywmBiehR7jirRq7cZ4v/4rMN3BFoNWXLb
         JuxHFiMXIomNpe30ZtJ5ebZGvwxZAdoJ8Y3h/NNYuiJrrg1meED5Sz+cvq4+JO8RZmtX
         3d0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331423; x=1797936223;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CX+zzRmlJyDx/jGHfy67Zij5l8RFSJA4T0nG29e6K18=;
        b=DhjVjPZTAAvNlVKv8K4AvNqoTZJhlGeMsB3LWoQEQxjl20tRpzaS0N0kvRZA3N5vOP
         c6zCiLnXmknrHr3qj41VVg49QdX9tdw1luvR9Pf7oW+o97hIi9aXKRfzUNWss3KT2106
         ab/b0Lqp7n8YCKPxyPnCqWq++awIADlk3WvUfeSTIR76ZuWyUAuTE2N7/JgMuJ/gTNE4
         xFQBCQT56JLM3qoCFzH7qsWzGwMnybeJe489hl7qMpMAdsgXI+tKlhj9TZt95u6LlAvX
         VO/WIBuATUlEk1a6ZVMyM6H173D5rk9u0Q19f90elq+/GZyfGfYgtISRcgf0CHHpcYzj
         8c+A==
X-Forwarded-Encrypted: i=1; AL+hErHV75hwcEPb6irDH5/PoAnLE2QGD53eEC1DKDpHYLf4W0Sw05c6B0FsWkDKbdu6lA0i4ibpyyB+8Qf2QjmyGK0H@lists.infradead.org
X-Gm-Message-State: AB4q+uFRoq4/Rc7l7SkMIXB/zB5yLj4xDz0ZfWwb+ZVXzIgdNFvSe3Uf
	ryLK/MxXCJiW9GJVAmtZ1kjOAR8hC0ZyHmOVt4Tg/rQvryt0mn11JWR5
X-Gm-Gg: AZFdTZeR5nlLEBb8fHQk5K38BqD+p3JZWi4kQ26KdaHg56iHk69I8v7DfVxxephFwrh
	Z5cBp8Uttb7yLreDoCFh9x7AZ52twTiP+W0MxaAp8gvrfNn49usdzvDH+cDVgF/aEhq7D9s0Jxt
	Q94VcErpGHBo5EhLyldFkywn0j2Yl4T3F5hZ5AiAaVB4Pc0PnzYuBqOCZrMTGF5ih+XJIbnLGOu
	D0n1w/ZA1JPhLdHnwfcxqYxWo1xIJALGEjuUfNHpsxxOwi0YMXMSOFAi1Pwjk5GifMV74O7g7RG
	e1mHAB699Iex89i6XM69IxcrnE0WQIFk5gnJbI9i7XL8zxMrdap6u/kagZQIqN+SpJ3zOu3ycLt
	VG1eiUNH5amAKIPjg/Meo9Un9siULt6RvvSrHBCaliix7oVbETHnt1sGlWUhQixisLbmZG/flgk
	T9KhWc1jGjALSq8+4Ut/6ci6mgBASoYHmfIfQUswsCTQe8f4A57bMkYTj6JiC5WcQroDRFznatR
	17OvIfnU7CZ7JUwzeGgjwjnLvBxZmcYHXfZD+WNpGdT4aboNfnhBZH8rQW+pmySWuyZad1FPWET
	rV4YoOu53LHw58M+9dpJTxh8zLHt4m4vrEJMCMBnhk7z6MyThI+Dkg/B62BBKtdub2hc6BQk46P
	1aouk/VgX61SO6P4ySTWr
X-Received: by 2002:adf:e001:0:20b0:4b3:e605:163c with SMTP id ffacd0b85a97d-4e55a30706fmr11716228f8f.42.1797331422916;
        Tue, 15 Dec 2026 02:43:42 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:42 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 12/15] arm64: dts: rockchip: rk3568-rock-3b: power the NPU power domain
Date: Tue, 15 Dec 2026 11:43:29 +0100
Message-Id: <20261215104332.1959585-13-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_104348_705315_CC6FCA10 
X-CRM114-Status: GOOD (  11.11  )
X-Spam-Score: 1.1 (+)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Midgy BALON <midgy971@gmail.com>

The RK3568 NPU power domain needs its regulator attached so genpd can
power the domain up: without domain-supply, vdd_npu stays disabled and
every NPU register reads back 0. Also give the NPU SRAM the same rail.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
index fe5350f2f..95715a450 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
@@ -860,9 +860,16 @@ &pd_npu {
 
 &rknn_core_0 {
 	npu-supply = <&vdd_npu>;
+	sram-supply = <&vdd_npu>;
 	status = "okay";
 };
 
+&power {
+	power-domain@RK3568_PD_NPU {
+		domain-supply = <&vdd_npu>;
+	};
+};
+
 &rknn_mmu_0 {
 	status = "okay";
 };
-- 
2.39.5


