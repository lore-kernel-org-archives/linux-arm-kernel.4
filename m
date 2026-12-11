Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E061C606A330
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pOKbN9T3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZkF9W4fg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+rQJPCkn9nxI9T9N4XHQUnDmwxg08o2uFo2bcLt2VFc=; b=pOKbN9T3rYNoNh
	v4EXePdTl3R+xN+YeCK9g4AFbRTuL1hB9unK1EYrYWBD7g2ERiUx5PKMzbGeC0vSCrSgTjTbPgXxb
	nvvKRON6F362Nb6cFaBtWzdhxf2Lmol7n6FNx8YQDtQwZmD7vKPEAc+vfJPnjurZyaywzc10PhAWF
	bBXumYYsUb3zH5e/635nTQ9RQZsEGA+tV3Qsw4c2eyMe4oIrxuX18U9Ip5aNPw08fD86qw3cEvsls
	SCpcbWWdyokBJ6HHgX1JZxcTP1fGg5XZEuhTrZQ/ktiexemsPvrE1DrPoCnl7ZAp1Lb/+ZN59GhP8
	3m97UXqr1jsuMbsHjPNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc19V-00000000tpZ-1Jfs;
	Fri, 11 Dec 2026 13:59:13 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc19C-00000000taQ-3oKl
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:58:56 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so8465525e9.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 05:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997533; x=1797602333; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+rQJPCkn9nxI9T9N4XHQUnDmwxg08o2uFo2bcLt2VFc=;
        b=ZkF9W4fgTQ+0w648jpUL/QLXNBGXXuII2WaFq697PZT2qLXt0Am2PKPpyvz9+RzM1u
         B78cGBb9Md+38elhbOZP30un6UfIQU7mhvsp+Cof4lDUjJyLXcp7pujZMtzhnehs46zx
         PNzqPUubPCx+M9tlUBlxpGPsRuIRp2jX9q220CH+lkd7rnMEJgBhHN8WacyKftZXE/a1
         Q3WNVXKPlyIcROOQ7hHb7w3NXw0aL4w4C9LrUtS7WtLWsgPnpOCNnuiPO+wQ8RF9sAgL
         mbkZtYoOUKBjlvSkC88yJTycWl8V62tZuffcNbTkOIXzF44Fogg37+xyEaZOnrfYvsr+
         yESA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997533; x=1797602333;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+rQJPCkn9nxI9T9N4XHQUnDmwxg08o2uFo2bcLt2VFc=;
        b=ggiezoBY/G/pMewDQdyRE2hOka9nlCdwGhsZYOpDx6hlIqNiFH1rLfX6u+51iOo44M
         sTV8dyY4AGaXMKyhagzr7geTUm5BA5Ahut+WIlG+qf4CbqVNWosFssXfhu74bXRHttjt
         0SasBSEAuJudPL9gMbXFK8xzM6+Mx8sbgk86qhX0Ng5UdU+ogZ3u/Vnudyrd2pQR3u0N
         TuowKPt3f4rx1hZ/oFXgeCp7M2j5r4lEv7NweWhGVTTA7HDofJeF8GdQUU5jID3OxrDY
         Wnz2dpQCUf5153QxQyZCDNU3cTA6BNC0at+pkSL3u6WvMcwBINrEV2jCAW8pF/bmhtyF
         qGjw==
X-Forwarded-Encrypted: i=1; AL+hErHp7Sj3FrsHlwbad3z3tpsUQNibnyD6VRhATa4wNxZTjiiwY07ct4md8RjK9kgf6x5G51vlKRG73RYB6gvpLfs7@lists.infradead.org
X-Gm-Message-State: APuU4Z9bWtvw+NZkmmwUda3ouR9CkrmRNDEPxsr+W0xkbwRG36Kp5skj
	NMm2LK7QAI4WuV47vS8ewuk3OMHbNDmhtn/ksWslqdZd6IF/LpD8cWR+
X-Gm-Gg: AZFdTZdYUGIUpq7A/lj2yBDYAe5pEni3oPailKYLmPVMCu0eDTp6CaRPJIOi0oC1Ri7
	r4FQdc9YtgSDcy9ATczU6BzMPEjIfckkZk31WswbE1vXnVUdKaLbRwmPY9o4eFzRJ9XzCZLHK1z
	K+Ct/HMFN1ofxASq5zR/Hbt5+U46Q3g/A8GJ7fhjI7yzIJ2ZBCJCwqVTF9pUdxSiLPDbnDjwMUj
	PIIEdM2pWxs0qbSg3KHbSaLeJA8+G67NIoXAYqzEiAfhk3OYDYWQ/qv2UcYQwwXZHlQiTQwT2NJ
	014gsF3OCcr0d7ZktdAXfaDDeYDlU2xdIFfY4T+psNJ+Nq/obWOp6AEG8dA/bhSYfRLMbG64XYM
	VR8M7sQzQGJnSLtspcCYxT4NLfHeBOwwC52moYSvEd8884mP34P2Nzn9+5iNTTe5s+pF0wkqrL+
	hFQ32PZqgSidjbGF3mghsiEt1S6qEt+9ABzY9JgBRhALFojKyKkXxjduM7NmrPWfVwdsoPlmYvH
	Hlw1Rxxc1wcPQaDzSYJOdEQfFQN4SGGjqDUDq7E8ITDwqNzmWYhYXDCGBAqb91qimn/AGt3wVkz
	uJwb3/Zg9oLaNzVprpACSgex+dAwnBmMecTlPOr2tQtEg0MAJhY=
X-Received: by 2002:a05:600c:548d:b0:4bb:f744:73d5 with SMTP id 5b1f17b1804b1-4bc27a20102mr51804225e9.18.1796997532854;
        Fri, 11 Dec 2026 05:58:52 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:52 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 7/9] ARM: dts: sigmastar: v7: Move the reboot node
Date: Fri, 11 Dec 2026 14:58:35 +0100
Message-ID: <20261211135837.1216279-8-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_055854_976645_4469C6F5 
X-CRM114-Status: GOOD (  12.44  )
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

From: Daniel Palmer <daniel@0x0f.com>

The reboot node is currently inside of soc and that makes
the dt validation stuff complain that it wants some properties
that don't exist for reboot which is just some glue and not
a real device.

Move the node out of soc to fix the warnings.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/sigmastar/mstar-v7.dtsi | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi b/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi
index 3eeafd8c71212..db661e189eec4 100644
--- a/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi
+++ b/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi
@@ -73,6 +73,13 @@ xtal_div2: xtal_div2 {
 		};
 	};
 
+	reboot {
+		compatible = "syscon-reboot";
+		regmap = <&pmsleep>;
+		offset = <0xb8>;
+		mask = <0x79>;
+	};
+
 	soc: soc {
 		compatible = "simple-bus";
 		#address-cells = <1>;
@@ -105,13 +112,6 @@ pmsleep: syscon@1c00 {
 				reg = <0x1c00 0x100>;
 			};
 
-			reboot {
-				compatible = "syscon-reboot";
-				regmap = <&pmsleep>;
-				offset = <0xb8>;
-				mask = <0x79>;
-			};
-
 			rtc@2400 {
 				compatible = "mstar,msc313-rtc";
 				reg = <0x2400 0x40>;
-- 
2.53.0


