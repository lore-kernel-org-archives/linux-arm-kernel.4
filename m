Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C75BA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 21:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ljtHMWCT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WX6lFeY0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IGbgbZXH7uLLK9LonwdqrL6SjElt0BDTlzuaCWZiqTc=; b=ljtHMWCTjXCy+E
	xs5Yui8bUNOvgyKTxQ0KiT7zcKKw/uJ/MvY+g1g7UNSWEqePipK7CA2e17CiKWKPdzKN5gqZXtAbp
	2mGxmpPuFS6oQp0i+TN+XCG81zcvauRZYgCCucnHWSuQOip6xcSHAOo3GCYloSC/v7W6/lzUdIIoI
	NeB0Iwkwpt1n0wQAIaRm4WETutv+qxh+UljBErIx03AwVS8HC10K6RC1/ks4VGqdnQlV3eaOZO/M2
	aIBVrlMjEB1wugBlO67XxU4E1Q3cnVrB0DL1R9rDm2cwOYT21CfIU3FpENslzrzsBvzo/8sxvIupB
	f980vsUm1GG9sAAJ0IwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaftr-00000007K8a-14XM;
	Mon, 07 Dec 2026 21:05:31 +0000
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafsz-00000007Jx5-3lyH
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 21:04:46 +0000
Received: by mail-pj1-x102a.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so1978649a91.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 13:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677472; x=1797282272; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IGbgbZXH7uLLK9LonwdqrL6SjElt0BDTlzuaCWZiqTc=;
        b=WX6lFeY02nHPKsQUv/PEfEZioaoMVEXgigDjHnGX6rmE/3FxpDcfAWHzz305xs/cRE
         MdqQBwnGbSey3JLHt2ufTOzeakP2cGFsDaJu0U0UWnW1rwi8T/MWUDSkA9S99U6VNy4y
         nhzeaBbMgAsWbiBqKi1mYEFpNZOAUZQS2iufXMMcGZW0Sa6VCdJkXvl91VyCQKv9NtAF
         jLvl7vnS+iYv8hfuqPHzc1gcUA87sIJu+VBrmr5oDO4MeydJTIMbhdhZHoHpz7+KvuVV
         57KG+hntHOChE7eQbhZLx2/MerPCQW7seL6yHcDv7F6AKxazULTLDU9OYEQUFKxYNAvq
         MALg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677472; x=1797282272;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IGbgbZXH7uLLK9LonwdqrL6SjElt0BDTlzuaCWZiqTc=;
        b=B+/yRyoxFSrKH+rN4RwOUSlXXXWLf+1a5BOleG2f1CLHHhUePv1Imnvc1srejAX6yb
         7yQsAi5nOVeuCZlepBEQfso7lU0+C0DDAZnO9swX8ZT/gB/B2lqvv0Jr57nSYXdVHRbm
         U+0ERAggWhO+zyr8OZJp2bnP/2nxKX8kB1TIVQcxn5BekKCrWf3SAJsdAQY2AWi2gZTQ
         oNu9SSCOAxedx5gW47XQsicJf7PRwNVWFkGRv5MV7wOLOgRB2GcS/ydH02icT0X0txDF
         YpFtxLEhL51IgLPgJs5pzLL98tuumV5EWJWKX3ZkopzDDUrKrEte+SJGlTATiSpmrUHN
         bN0g==
X-Forwarded-Encrypted: i=1; AL+hErF7QOcnb/aaP0Y0eDUCqDfugmmK15PxkR9+UaaYLXIbhU8ZlyJPUb2pzHqZs5AqufK0r2+acrbtHUcqasgIM9IN@lists.infradead.org
X-Gm-Message-State: AB4q+uG5v1k3rkozykarjIb2yeT6zRBfaqeAHlFk2wNSptR4tu1OTJ/5
	P3LVEj6gMWULaW8TIrMrLeSlJt8ltVLM96ql05h2nw57lVJgXUNOhArh
X-Gm-Gg: AZFdTZeX3RUXPMkQewSbx0R7aH+qlD+Oest/M5+0noK9l9GS/qbj5OM+PaGe82d/YAX
	5lTJNZXv1r7u3ABdEjQbWj2Y/QlDN/tAcm4J82mSJR3FyeBZidwjoNIriikQ/EKuI76nfTEYtbG
	1IxZ267g2UlO5L8eZOIl6n1ufoRWCM/ljcLwSVLiJ6FBKhCPyIpcoywuCIyy6/RRmar3Zpncdbv
	0//iEFYCkPgfERvqGwTutXn6OXLunc74k1ssYTLq2aij3jBsGlZsy6WF+282XvvJHwTgalgw71U
	3ueGtZ0H6cXCqsiWB2rEhSgcm0VCzB6u94hVnSRpMC7C+oeTmbF03YE+/V+OZaOp0xKvJmbWw9B
	YdMr9Xj5FwJmhJAAau7C9Sx5Ls4Emi44HsS01nrMF5CIxMzrjYraEN/7S2xjKnwfK8HoqTe9PNm
	fB8mJJPynkKDh+DILgn4eLknBRrvSdtgrF5dPUXclU7m4IYKCb0kiq1cwB8I6Q8Z1ZjlWy555Am
	Ab/3UBgQnkifelK7VHrlQxkLBdXoCPwL61HEjLIq/NpqSXRwDhikX4GckG2j8M9FQ5ZPDqNm1uD
	VzzayXU4UdU1j43kmz/Nn8U96onYZSUVMDLAC65FTSzuc/TvrAK9sFAiNTUNjHFjdD/RX+vFuUh
	QcmhNo0Bk7SYDs3ZqvhW2WgH/P96MHQWZSJBdIxDO+skxim6qKeTBWVTZ3D1EhPXII453NFizrE
	0Oxw==
X-Received: by 2002:a17:90b:4e8f:b0:3b5:29e:11a1 with SMTP id 98e67ed59e1d1-3b5e06a6307mr11408664a91.53.1796677472397;
        Mon, 07 Dec 2026 13:04:32 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm111111a91.1.2026.12.07.13.04.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:04:31 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Hauke Mehrtens <hauke@hauke-m.de>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rosen Penev <rosenp@gmail.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: [PATCH v1 1/3] ARM: dts: BCM5301X: drop label = "cpu" from CPU ports
Date: Mon,  7 Dec 2026 13:04:10 -0800
Message-ID: <20261207210426.70691-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207210426.70691-1-rosenp@gmail.com>
References: <20261207210426.70691-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_130438_283046_2F0D43C8 
X-CRM114-Status: GOOD (  11.97  )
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

The "cpu" label on DSA CPU ports has no meaning: the DSA core identifies
the CPU port by its "ethernet" phandle and ignores the label. Remove it
from all Northstar boards, along with port nodes that only existed to
set it.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 .../dts/broadcom/bcm4708-buffalo-wzr-1166dhp-common.dtsi | 3 ---
 .../boot/dts/broadcom/bcm4708-buffalo-wzr-1750dhp.dts    | 3 ---
 arch/arm/boot/dts/broadcom/bcm4708-luxul-xap-1510.dts    | 4 ----
 arch/arm/boot/dts/broadcom/bcm4708-luxul-xwc-1000.dts    | 4 ----
 arch/arm/boot/dts/broadcom/bcm4708-netgear-r6250.dts     | 4 ----
 .../boot/dts/broadcom/bcm47081-buffalo-wzr-600dhp2.dts   | 3 ---
 .../boot/dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts    | 3 ---
 arch/arm/boot/dts/broadcom/bcm47081-luxul-xap-1410.dts   | 4 ----
 arch/arm/boot/dts/broadcom/bcm47081-luxul-xwr-1200.dts   | 4 ----
 .../boot/dts/broadcom/bcm47081-tplink-archer-c5-v2.dts   | 3 ---
 .../boot/dts/broadcom/bcm4709-buffalo-wxr-1900dhp.dts    | 3 ---
 arch/arm/boot/dts/broadcom/bcm4709-linksys-ea9200.dts    | 4 ----
 arch/arm/boot/dts/broadcom/bcm4709-netgear-r8000.dts     | 4 ----
 .../boot/dts/broadcom/bcm4709-tplink-archer-c9-v1.dts    | 4 ----
 arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac3100.dtsi  | 9 ---------
 arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac88u.dts    | 1 -
 arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-885l.dts   | 4 ----
 arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-890l.dts   | 1 -
 arch/arm/boot/dts/broadcom/bcm47094-linksys-panamera.dts | 7 -------
 arch/arm/boot/dts/broadcom/bcm47094-luxul-abr-4500.dts   | 5 -----
 arch/arm/boot/dts/broadcom/bcm47094-luxul-xap-1610.dts   | 4 ----
 arch/arm/boot/dts/broadcom/bcm47094-luxul-xbr-4500.dts   | 5 -----
 arch/arm/boot/dts/broadcom/bcm47094-luxul-xwc-2000.dts   | 4 ----
 arch/arm/boot/dts/broadcom/bcm47094-luxul-xwr-3100.dts   | 4 ----
 .../arm/boot/dts/broadcom/bcm47094-luxul-xwr-3150-v1.dts | 4 ----
 arch/arm/boot/dts/broadcom/bcm53015-meraki-mr26.dts      | 4 ----
 arch/arm/boot/dts/broadcom/bcm53016-meraki-mr32.dts      | 4 ----
 arch/arm/boot/dts/broadcom/bcm953012er.dts               | 1 -
 28 files changed, 107 deletions(-)

diff --git a/arch/arm/boot/dts/broadcom/bcm4708-buffalo-wzr-1166dhp-common.dtsi b/arch/arm/boot/dts/broadcom/bcm4708-buffalo-wzr-1166dhp-common.dtsi
index 698685b889e7..6704340a9c84 100644
--- a/arch/arm/boot/dts/broadcom/bcm4708-buffalo-wzr-1166dhp-common.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm4708-buffalo-wzr-1166dhp-common.dtsi
@@ -178,9 +178,6 @@ port@4 {
 			label = "wan";
 		};
 
-		port@5 {
-			label = "cpu";
-		};
 
 		port@7 {
 			status = "disabled";
diff --git a/arch/arm/boot/dts/broadcom/bcm4708-buffalo-wzr-1750dhp.dts b/arch/arm/boot/dts/broadcom/bcm4708-buffalo-wzr-1750dhp.dts
index 25a5abb42b67..719631423600 100644
--- a/arch/arm/boot/dts/broadcom/bcm4708-buffalo-wzr-1750dhp.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4708-buffalo-wzr-1750dhp.dts
@@ -174,9 +174,6 @@ port@4 {
 			label = "wan";
 		};
 
-		port@5 {
-			label = "cpu";
-		};
 
 		port@7 {
 			status = "disabled";
diff --git a/arch/arm/boot/dts/broadcom/bcm4708-luxul-xap-1510.dts b/arch/arm/boot/dts/broadcom/bcm4708-luxul-xap-1510.dts
index 4c3feb950d5e..eeda1a7a3ccb 100644
--- a/arch/arm/boot/dts/broadcom/bcm4708-luxul-xap-1510.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4708-luxul-xap-1510.dts
@@ -91,9 +91,5 @@ port@5 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
diff --git a/arch/arm/boot/dts/broadcom/bcm4708-luxul-xwc-1000.dts b/arch/arm/boot/dts/broadcom/bcm4708-luxul-xwc-1000.dts
index 9f884f11f8fb..71164f47f354 100644
--- a/arch/arm/boot/dts/broadcom/bcm4708-luxul-xwc-1000.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4708-luxul-xwc-1000.dts
@@ -94,9 +94,5 @@ port@5 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
diff --git a/arch/arm/boot/dts/broadcom/bcm4708-netgear-r6250.dts b/arch/arm/boot/dts/broadcom/bcm4708-netgear-r6250.dts
index 7bbcb9e735ff..b1196522c6a7 100644
--- a/arch/arm/boot/dts/broadcom/bcm4708-netgear-r6250.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4708-netgear-r6250.dts
@@ -142,9 +142,5 @@ port@5 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
diff --git a/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-600dhp2.dts b/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-600dhp2.dts
index 6f466a584ee8..c39fd4e9cb4a 100644
--- a/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-600dhp2.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-600dhp2.dts
@@ -142,9 +142,6 @@ port@4 {
 			label = "wan";
 		};
 
-		port@5 {
-			label = "cpu";
-		};
 
 		port@7 {
 			status = "disabled";
diff --git a/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts b/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts
index 1f4b7bb1b29c..ca7d14278340 100644
--- a/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts
@@ -132,9 +132,6 @@ port@4 {
 			label = "wan";
 		};
 
-		port@5 {
-			label = "cpu";
-		};
 
 		port@7 {
 			status = "disabled";
diff --git a/arch/arm/boot/dts/broadcom/bcm47081-luxul-xap-1410.dts b/arch/arm/boot/dts/broadcom/bcm47081-luxul-xap-1410.dts
index 7eda4acc11b3..efe7788c1abd 100644
--- a/arch/arm/boot/dts/broadcom/bcm47081-luxul-xap-1410.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47081-luxul-xap-1410.dts
@@ -87,9 +87,5 @@ port@5 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
diff --git a/arch/arm/boot/dts/broadcom/bcm47081-luxul-xwr-1200.dts b/arch/arm/boot/dts/broadcom/bcm47081-luxul-xwr-1200.dts
index 64f56a320099..717954be8032 100644
--- a/arch/arm/boot/dts/broadcom/bcm47081-luxul-xwr-1200.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47081-luxul-xwr-1200.dts
@@ -154,9 +154,5 @@ port@5 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
diff --git a/arch/arm/boot/dts/broadcom/bcm47081-tplink-archer-c5-v2.dts b/arch/arm/boot/dts/broadcom/bcm47081-tplink-archer-c5-v2.dts
index b06a5935bea9..a4aa7544bf02 100644
--- a/arch/arm/boot/dts/broadcom/bcm47081-tplink-archer-c5-v2.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47081-tplink-archer-c5-v2.dts
@@ -136,9 +136,6 @@ port@4 {
 			label = "lan4";
 		};
 
-		port@5 {
-			label = "cpu";
-		};
 
 		port@7 {
 			status = "disabled";
diff --git a/arch/arm/boot/dts/broadcom/bcm4709-buffalo-wxr-1900dhp.dts b/arch/arm/boot/dts/broadcom/bcm4709-buffalo-wxr-1900dhp.dts
index c72c76015aaa..8a26fb2fa6dc 100644
--- a/arch/arm/boot/dts/broadcom/bcm4709-buffalo-wxr-1900dhp.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4709-buffalo-wxr-1900dhp.dts
@@ -155,9 +155,6 @@ port@4 {
 			label = "wan";
 		};
 
-		port@5 {
-			label = "cpu";
-		};
 
 		port@7 {
 			status = "disabled";
diff --git a/arch/arm/boot/dts/broadcom/bcm4709-linksys-ea9200.dts b/arch/arm/boot/dts/broadcom/bcm4709-linksys-ea9200.dts
index df926ee77a1c..1fe3de996f40 100644
--- a/arch/arm/boot/dts/broadcom/bcm4709-linksys-ea9200.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4709-linksys-ea9200.dts
@@ -203,10 +203,6 @@ port@5 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
 
diff --git a/arch/arm/boot/dts/broadcom/bcm4709-netgear-r8000.dts b/arch/arm/boot/dts/broadcom/bcm4709-netgear-r8000.dts
index 3d48b2a6d160..58da050aa20b 100644
--- a/arch/arm/boot/dts/broadcom/bcm4709-netgear-r8000.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4709-netgear-r8000.dts
@@ -242,10 +242,6 @@ fixed-link {
 				full-duplex;
 			};
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
 
diff --git a/arch/arm/boot/dts/broadcom/bcm4709-tplink-archer-c9-v1.dts b/arch/arm/boot/dts/broadcom/bcm4709-tplink-archer-c9-v1.dts
index 7a9b7895dc05..bedd0b2219d8 100644
--- a/arch/arm/boot/dts/broadcom/bcm4709-tplink-archer-c9-v1.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4709-tplink-archer-c9-v1.dts
@@ -145,10 +145,6 @@ port@4 {
 			label = "lan4";
 		};
 
-		port@5 {
-			label = "cpu";
-		};
-
 		port@7 {
 			status = "disabled";
 		};
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac3100.dtsi b/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac3100.dtsi
index 2d2e7e581291..0f563a3950d6 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac3100.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac3100.dtsi
@@ -152,17 +152,8 @@ port@4 {
 			nvmem-cell-names = "mac-address";
 		};
 
-		port@5 {
-			label = "cpu";
-		};
 
-		port@7 {
-			label = "cpu";
-		};
 
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
 
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac88u.dts b/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac88u.dts
index a4c8928646d1..284d1807c4d0 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac88u.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac88u.dts
@@ -77,7 +77,6 @@ port@3 {
 
 			port@6 {
 				reg = <6>;
-				label = "cpu";
 				ethernet = <&sw0_p5>;
 				phy-mode = "rgmii";
 				tx-internal-delay-ps = <2000>;
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-885l.dts b/arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-885l.dts
index 7137bf2452a7..d1595dbfa58d 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-885l.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-885l.dts
@@ -169,9 +169,5 @@ port@5 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-890l.dts b/arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-890l.dts
index 9029257fe1f2..234fb73f2320 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-890l.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-890l.dts
@@ -207,7 +207,6 @@ port@7 {
 		};
 
 		port@8 {
-			label = "cpu";
 			phy-mode = "rgmii";
 		};
 	};
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-linksys-panamera.dts b/arch/arm/boot/dts/broadcom/bcm47094-linksys-panamera.dts
index 1fc92eaf74ea..62b7c249f0bf 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-linksys-panamera.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-linksys-panamera.dts
@@ -184,7 +184,6 @@ sw1_p8: port@8 {
 						reg = <8>;
 						ethernet = <&sw0_p0>;
 						phy-mode = "rgmii";
-						label = "cpu";
 
 						fixed-link {
 							speed = <1000>;
@@ -240,7 +239,6 @@ port@4 {
 		};
 
 		port@5 {
-			label = "cpu";
 			status = "disabled";
 
 			fixed-link {
@@ -250,7 +248,6 @@ fixed-link {
 		};
 
 		port@7 {
-			label = "cpu";
 			status = "disabled";
 
 			fixed-link {
@@ -258,10 +255,6 @@ fixed-link {
 				full-duplex;
 			};
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
 
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-luxul-abr-4500.dts b/arch/arm/boot/dts/broadcom/bcm47094-luxul-abr-4500.dts
index 393a3994c3f3..7ceb53582eb2 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-luxul-abr-4500.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-luxul-abr-4500.dts
@@ -47,7 +47,6 @@ led-usb3 {
 				<&xhci_port1>;
 			linux,default-trigger = "usbport";
 		};
-
 	};
 
 	gpio-keys {
@@ -113,9 +112,5 @@ port@5 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-luxul-xap-1610.dts b/arch/arm/boot/dts/broadcom/bcm47094-luxul-xap-1610.dts
index ff05766d5171..6f9c190bc730 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-luxul-xap-1610.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-luxul-xap-1610.dts
@@ -106,9 +106,5 @@ port@5 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-luxul-xbr-4500.dts b/arch/arm/boot/dts/broadcom/bcm47094-luxul-xbr-4500.dts
index 947424406bf2..f6b30cfe93fe 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-luxul-xbr-4500.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-luxul-xbr-4500.dts
@@ -47,7 +47,6 @@ led-usb3 {
 				<&xhci_port1>;
 			linux,default-trigger = "usbport";
 		};
-
 	};
 
 	gpio-keys {
@@ -113,9 +112,5 @@ port@5 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwc-2000.dts b/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwc-2000.dts
index 59b6b03d9683..0fc6a46b2bee 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwc-2000.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwc-2000.dts
@@ -81,9 +81,5 @@ port@5 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwr-3100.dts b/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwr-3100.dts
index f7f6d045b5f3..7c9852efe597 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwr-3100.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwr-3100.dts
@@ -153,9 +153,5 @@ port@5 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwr-3150-v1.dts b/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwr-3150-v1.dts
index c83c063270e6..b2d4f9198460 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwr-3150-v1.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwr-3150-v1.dts
@@ -144,9 +144,5 @@ port@5 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
diff --git a/arch/arm/boot/dts/broadcom/bcm53015-meraki-mr26.dts b/arch/arm/boot/dts/broadcom/bcm53015-meraki-mr26.dts
index fba1074b7c9e..ddbaf5b7f362 100644
--- a/arch/arm/boot/dts/broadcom/bcm53015-meraki-mr26.dts
+++ b/arch/arm/boot/dts/broadcom/bcm53015-meraki-mr26.dts
@@ -133,10 +133,6 @@ port@5 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
 
diff --git a/arch/arm/boot/dts/broadcom/bcm53016-meraki-mr32.dts b/arch/arm/boot/dts/broadcom/bcm53016-meraki-mr32.dts
index 8c1d94a5b546..aa156b3b749b 100644
--- a/arch/arm/boot/dts/broadcom/bcm53016-meraki-mr32.dts
+++ b/arch/arm/boot/dts/broadcom/bcm53016-meraki-mr32.dts
@@ -176,10 +176,6 @@ port@5 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
 
diff --git a/arch/arm/boot/dts/broadcom/bcm953012er.dts b/arch/arm/boot/dts/broadcom/bcm953012er.dts
index 9819bc429c76..449d33e2eb82 100644
--- a/arch/arm/boot/dts/broadcom/bcm953012er.dts
+++ b/arch/arm/boot/dts/broadcom/bcm953012er.dts
@@ -85,7 +85,6 @@ port@1 {
 
 		port@5 {
 			reg = <5>;
-			label = "cpu";
 			ethernet = <&gmac0>;
 		};
 
-- 
2.56.1


