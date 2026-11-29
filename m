Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D4D606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 16:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qOe8ZApG;
	dkim=pass (2048-bit key) header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=AJX3P9UM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CkoFsCVOv+AkNvYvsUu1UAEVmfetl0BTfqSFjF8gu68=; b=qOe8ZApG29/+IOCl03sx7dyrYk
	BvykwIL7TfcA5utIONDz4Os7Bnu7ExXcPQ8YE9pO0o5AuCZpTa5J2LdGdky24RyyjCu11Y0X8FQqp
	c0xZAW+o67fQx8rFs1dqpFJGNutgCk7Oz/4BXt3BMjvVXJdJMWXjJElCzX6AMWR4+lUal7yNuBNR2
	AsdTjEo3MN7bZ/dbhEqcNDAY1jCmLUo6Er6RZfpRys+7oZcEyBCIEgeOGAFZYzWazHKNP6J4AxCP/
	kjhMFY1PK9tdTljUzLval1sv3Ti2ckcitU0GRz2sMmNczJcnQFENxYnrzi6mcJ+IdBLGe/A3RRB74
	csoUN5DA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhem-00000002EAn-1ZAT;
	Sun, 29 Nov 2026 16:21:40 +0000
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhei-00000002EAN-3udL
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 16:21:39 +0000
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f045b921caso54656955ad.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 08:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=embeddedlinux.blog; s=google; t=1795969295; x=1796574095; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CkoFsCVOv+AkNvYvsUu1UAEVmfetl0BTfqSFjF8gu68=;
        b=AJX3P9UMP0xsW+cjRZpYuu6YMe/JZ/T4okja51ItgrYar3LoKQ/98Iz4M41HrKFhzu
         YAXrGgeduSbgiEPSUYAnO4eGJzBWCKVhro/BDk3teF/D6cI+FWVp4JwoPC42SrEZoyub
         BGpNMQV++sRA47lKpuFnTf+nWNvOvDlYWl1rA1m2vPPIeHiCPumDdbFrgulaxidB1llT
         M5jgbDWABfbuqN6DbftFrK6acRW+jfMCfkn3Hip9tJ3Wo6wqR1OHn/agOzzDhL1+4dtS
         Af4E4KQSQfDZED3P+L6mIQpnu2acMEl+0Tsh0cebatw0fqTzEV1AmriUO73Gpy82xyyw
         +vvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795969295; x=1796574095;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CkoFsCVOv+AkNvYvsUu1UAEVmfetl0BTfqSFjF8gu68=;
        b=gLiUpg90NrNd+CLEH1XBr5V992BE/2A1FHHMG3u83humpd19ai/XgtvawjqKKntzOv
         JjMFgt1/f/P9ihoZcSIFe/RDZZCT5r9CpTAgvCf4VaccmK/YHraVICTczDvj9mNXdbzp
         ijk/S3OU+v2dr06uzqr2AG62fXv9Atp1gikVW0QFEcbOG+PQV+L02cTpmod+8Tl0Ilrp
         DfukWU9vIeZDjLHHlS8MebdnUrReFBCWsi+A/6qIPW+2qWOTlaDJHBafpgZffJJgE9Re
         sPrMdS+WXYfQU+LlE0gZXzIHVdDcNTMK/hl/avKKtiI00hvx9nat+Fh8YrtwR0jfoOB2
         XiYQ==
X-Forwarded-Encrypted: i=1; AL+hErEyCunxuGVOLKNOzauwqg/75wm07ldPLGjfg3rpsVGhPnjvyR/IJs2F2qesm5bQv47HjxX2hk7PrRpapDruVpm6@lists.infradead.org
X-Gm-Message-State: APuU4Z9GnrbYx7cHDnP34K3S6qYZRsIonZwou6OORWiQ6DUrepLVrKq9
	gN2a6vTI8PJqaJJe87B40mng2+Bxmb7YOlDh9J8uUlQwuO6+Ch2+YJv3mQeuHrlts5pWp2uLPiI
	2BSZijQ==
X-Gm-Gg: AZFdTZf9Bhc5zyab97IZrmrdWuPBtzvjN9agwbu142e1FnsXGLGvXp0ChVB5PaFGbOG
	nNJgsL1e8LN991+sHveR/PICOe66fP7Ha6QtTNE8c6E5hKsO5BpiBmvvG4VeiYzFsyRl68IMoPY
	fuq3NbYI5AEY+Lw8GJX7S3ylEKx6rwjdGicDMNb+rU0zkxp0fyqesOn82MsKjYR7lNtCZRgXMaz
	ihWeA4216AufoOZPhjFvaijChN9dTwsi3cKY7C4Zns7ekpzKU8bRHst9gqGGoabQRkn+VtUzJTw
	szFlJKoIJd3KOBSX+CoetkDXT2uGK/zA6mmbkeozXlkmDnpLlaul6F8PBzfck7k9J05WL4mQWHG
	D1YqAFxQVs6n2DlYKTnDxaqAs3hr1A795I/6X38DSqzfEtswK6XL39k9rMq58siCRinaF7SpVW5
	6vCeXrpnzGSeEURuypzvgfWH7IBd097x7mcdU4fI5zcFqRICKUeSEl7w4YtTzIvGBCr4rLiGzSl
	w6wTQlPQnjC2lW1/BDwvFYbElzsGDM0h3PXXz2/3b0HN072XDoUZ8tvSox0cLm9Rr46fUB0viiY
	4LXqqUpouUMX7MYfL2l7gHN6Ff7OQ7f+jm5P+eeCZA==
X-Received: by 2002:a17:902:ea0c:b0:2ef:f3fc:e610 with SMTP id d9443c01a7336-2f03f1cf406mr361997835ad.57.1795969295496;
        Sun, 29 Nov 2026 08:21:35 -0800 (PST)
Received: from ltu.. ([171.245.23.133])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c6e50sm151622885ad.13.2026.11.29.08.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:21:33 -0800 (PST)
From: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-watchdog@vger.kernel.org,
	Maxime Ripard <mripard@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>
Subject: [PATCH] dt-bindings: watchdog: sunxi: add Allwinner A733 compatible string
Date: Sun, 29 Nov 2026 23:21:18 +0700
Message-Id: <20261129162118.4157045-1-tien.nguyenminh@embeddedlinux.blog>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_082136_988305_BC2BE6FC 
X-CRM114-Status: GOOD (  12.45  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Allwinner A733 SoC has a watchdog compatible with the one in the
A523: the control, configuration and mode registers sit at the same
offsets, with the same key fields and timeout encoding, and the same
choice between a clock derived from the high-frequency oscillator and
the 32 kHz one.

Add the A733 compatible string, with the A523 one as a fallback. The
A523 entry is already in the list of IPs with two clock inputs, which
the A733 watchdog has as well.

Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
---

Notes:
    Tested on an Orange Pi Zero 3W (A733). The sunxi_wdt driver from
    next-20261127, built as a module for the board's vendor 6.6 kernel,
    bound to the watchdog at 0x02050000 through this compatible pair, and
    keep-alive, magic close and the expiry reset all worked.
    
    WDT_CFG bit 8 was measured on the same board, in interrupt-only mode
    with a 4 s interval: it fired after 3.906 s with bit 8 = 1 (the
    32.768 kHz clock) and after 4.094 s with bit 8 = 0 (about 31.25 kHz,
    from the 26 MHz DCXO side). That is the A523's assignment; the A733
    user manual (V1.00) describes this bit the other way around.
    
    The node will follow on top of the A733 .dtsi under review:
    https://lore.kernel.org/all/20261126-a733-cubie-a7s-dt-v6-0@gmail.com/

 .../devicetree/bindings/watchdog/allwinner,sun4i-a10-wdt.yaml  | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/watchdog/allwinner,sun4i-a10-wdt.yaml b/Documentation/devicetree/bindings/watchdog/allwinner,sun4i-a10-wdt.yaml
index b70a6b45a..c49abea74 100644
--- a/Documentation/devicetree/bindings/watchdog/allwinner,sun4i-a10-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/allwinner,sun4i-a10-wdt.yaml
@@ -34,6 +34,9 @@ properties:
           - const: allwinner,sun20i-d1-wdt-reset
           - const: allwinner,sun20i-d1-wdt
       - const: allwinner,sun55i-a523-wdt
+      - items:
+          - const: allwinner,sun60i-a733-wdt
+          - const: allwinner,sun55i-a523-wdt
 
   reg:
     maxItems: 1

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.34.1


