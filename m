Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3811D606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 08:32:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=quKdaSnm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G002aikP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ngJApmRQA7b/aDRmRYXxuz1ohzNdlT2NsOZW1rpCX/0=; b=quKdaSnmDEkyn93Fjk4EgpMDhU
	0npM31PmhDcGMZHOn3Y+1c4zMocTLjtQT4oMZXDsiMK8yxqINVtXMc5N5lqm123aGUMOPx1s3HVfc
	/Hy5wYg5PaYUqUUzLA8U/O2b8kYcXz83ybTesOfFKKToSFJVm5igZwAxQot5/876TX+cV367zJC7m
	POr0cATPpotFolQTnteccm9luwqqnp3AFsj6t/lG+tIvSjyesMs8Ne64Kh2jkeDMOIGjfz76uVX/D
	+tbw37HBZhef1LpUem3NA4lcRmj85ZFawzc7UROQJzJ1JlJ312ihkEUTcPxW8xCcSewtyuAgLBC4p
	80XwZVrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTO4-00000001cfd-04qQ;
	Fri, 18 Dec 2026 08:32:24 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTNy-00000001ceA-1h9k
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 08:32:21 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso265312f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 00:32:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582736; x=1798187536; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ngJApmRQA7b/aDRmRYXxuz1ohzNdlT2NsOZW1rpCX/0=;
        b=G002aikPeKvGm6rEpkhbPtTkj6blAW8QlEX88Fn3Ik0XZMSVQAYPWZ+5PaOC6VVjs9
         BP7UWXoG9lJQf0QYXw36kxBlDepnlKxtbwOGyEOMJ9ucMCYTAw0A38kr0JL1yUZauNWK
         H41zsaF0xE+9javEghQR9np+LtSetyR2YJnQKFZtFG5GNI22HB19FDLlJ8VYlQIDPVhE
         6X7z5iNqqsSF4xshnN6dQuqIxEdWRqxW5tkSFI0dfOD+rMcE8XWNLyGOuABZvxN+n5K6
         9rbhY1Jrpfgu3GE4swz4fabMf0RqXJpb0YZXRHbVuHcNtpJH+AvbobW+nGkra2rp0D5w
         1xTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582736; x=1798187536;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ngJApmRQA7b/aDRmRYXxuz1ohzNdlT2NsOZW1rpCX/0=;
        b=0YRwKG2/MKt60j5MARPCmMW0WDSroh2rmvcrgKXX+MwJEyA5jOGGtk9KCEAJghtW1G
         8rHVUsleXYEHGDMPirUad6XPrcwNrh2DmwX0or+3OXt0uHAnRZPklb/w7XSYS7fzDGWB
         9a5QBm6IS/doR0vy/gaUo96IY7/IF9OXpk/vvWiA5WeyMjdCOzBYDzkCG9tOAnGJlSgd
         PiO2whre+/utBfn8QtJLMAZjpMF1VwZoBzXnS5DygygqEniWKaSWb2XvCHJI6Qur/FwL
         rABw7bKNAzU104VxfFZi2wloa2Njhk1CavXNcbzrHZ4vfHLg5pw8E98CQKKTk6FSRXy3
         EEBQ==
X-Forwarded-Encrypted: i=1; AL+hErEFdnGmHHbjQX9ogzLwAACvhlEp0ypTvtKxVPxqVkHtOrW+6KKNy+ymxc7WzGsnuRrBpBR8sIwRNbDacnIHSLvf@lists.infradead.org
X-Gm-Message-State: AB4q+uEe0atBCR+MclIWtJziifxExevQsVvj8cdpTwZ+EEMivTPodmnr
	Qpe8NVtTMxJ7FCDEs5F0pcG0yYWgg1RjbFJOFHa4fwJCX9N5CkJx9/Eg
X-Gm-Gg: AZFdTZf3PDR//bRxB46y8d4S9NHHeMLJsK1zhNVKJ0Lor4r0trgWTsoS1GQsI8fhRh2
	+1pAAB9cT0imnoMTYeRw5oPRGeobUw1PFpt6m6AjpmahdgXmJ5zrHaDUQrTaOADg2tEpjz6jjTe
	M0Tu1vwdD9WFEWO2lL16v5b8SRVKo61v7RsSmwPL6227XMpZ8GkhtzD5SpVsS+DwPesfhCFcjy2
	se3FIJMWkLXcWuapgK0W0Q/UNZdRWkVuwoedU6hIrketsxargnTOrNTgCR984iabIyv0b9OfuZ/
	oZ2msk88TUWz0aTn3UIkkoyniStfLvLjiMJSmnnBnxtVTGK0lWaMBHltHOcHCyhZ6GK0TGhm7Fm
	jqSCkqyFAAVorXpQQrpwU18LZOm+TvR4KKU/jHsmIlopdTGjiIsQdC/rxLe5tHGOGhGhhmli6kY
	lTa72X19NaW73lG2hTWWarmtK+mgk6XQiqbfxZneSmzfv+NnejUIL840sROsjHQ/GvgpGUJmfBa
	bJCS/WnYI36vINZKPjtTwUM85R4LN7dAuNsb+UnOQDi9Mg82UKyr5rZeIEjGgNvsRPrF7VAKDTj
	jvIIX2c2jw6dyd2HG8jfCsktKGdLxpND3IlhoIDAh9ghDBCWdOtaP3/a48bzZ8KWhF9Bw4WF
X-Received: by 2002:a05:6000:2dc9:b0:4b5:7aed:6812 with SMTP id ffacd0b85a97d-4ec1d0dd3a7mr8511347f8f.4.1797582736228;
        Fri, 18 Dec 2026 00:32:16 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e616sm19556541f8f.14.2026.12.18.00.32.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:32:15 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Date: Fri, 18 Dec 2026 09:32:13 +0100
Message-ID: <20261218083213.1748415-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_003220_543112_3D7EA865 
X-CRM114-Status: GOOD (  12.74  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the "allwinner,sun20i-d1-uart" compatible to the six UARTs, with
"snps,dw-apb-uart" as the fallback. 8250_dw then reads the FIFO depth
of each UART from its FIFO Clock Control register: 64 bytes on UART0,
256 bytes on the others.

The ARM T113 boards use this dtsi too, through sun8i-t113s.dtsi.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
The compatible is documented in tty-testing by commit 1a0defaa83220
("dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1"). The
driver change is commit 031a3d6de3fb2 ("serial: 8250_dw: configure the
Allwinner D1 UARTs"). With that binding, dtbs_check of the T113 and D1
boards is clean.

Changes in v3:
- Sent alone, for the sunxi tree [Krzysztof Kozlowski].
- The binding and the driver change now come from James Hilliard's
  series, so patches 1 and 2 of v2 are dropped.
- Link to v2: https://lore.kernel.org/r/20261217100130.2445917-4-angelo.compagnucci@gmail.com

 arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi b/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
index 13b1e57166040..ab023fd1b26f8 100644
--- a/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
+++ b/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
@@ -321,7 +321,7 @@ wdt: watchdog@20500a0 {
 		};
 
 		uart0: serial@2500000 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500000 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -334,7 +334,7 @@ uart0: serial@2500000 {
 		};
 
 		uart1: serial@2500400 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500400 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -347,7 +347,7 @@ uart1: serial@2500400 {
 		};
 
 		uart2: serial@2500800 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500800 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -360,7 +360,7 @@ uart2: serial@2500800 {
 		};
 
 		uart3: serial@2500c00 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500c00 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -373,7 +373,7 @@ uart3: serial@2500c00 {
 		};
 
 		uart4: serial@2501000 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2501000 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -386,7 +386,7 @@ uart4: serial@2501000 {
 		};
 
 		uart5: serial@2501400 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2501400 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;

base-commit: c9700803be8261f3f0bb59c6032936a4c54ac95e
-- 
2.53.0


