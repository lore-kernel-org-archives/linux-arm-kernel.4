Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62282606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 16:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W61wKEqM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ulwZ8Bfu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=R9XuGBgTx47pzI+oKbBGHPj1vBGds0Zi+KSAqMOh32w=; b=W61wKEqM1DDuez
	72HOfBj0hjpu5RM7tA0uRxTt231HGDGAocGvLadB+lzfHu3Duu+1g61eelt8EPFDDDhEVqEkRk/aM
	SWdUhPz64D9v3Bi/aj2siaKvsB6eiDf+BwO9z5YdPqk/C7dGaGsvkHXlqCCDHfeOO0dK/V0Yes0nq
	okNBGcuJhpd7e/vh/RzNlV8f82wBr3QzYWGt7VDQlIA2dsKCBipQzulIeIi8JbKmXvO+97YLsSTmS
	+lJT9lgY/8C7pBE15YG89gsk1QCb8vYPues2xWXD5rRe2Ni/CLg6BCNx2t8QHMxlkh1pKj/ggL0Y/
	wOw8F4RsEu/3jBsfVp7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEj0-0000000HS7T-1IlY;
	Thu, 17 Dec 2026 16:53:02 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEis-0000000HS1y-0vtC
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 16:52:55 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-3874cf7625cso1317804eec.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 08:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797526373; x=1798131173; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R9XuGBgTx47pzI+oKbBGHPj1vBGds0Zi+KSAqMOh32w=;
        b=ulwZ8BfuK9I+/fJaH1cxMVGTWQRX7vDlEcg4HhFdJ+NJzlPraikff5gcFRiJJg+ha+
         fVn/P0zrzBDggF9HXcyBUeu04Uzv5NXAU+g7FeqGc9LtmR43hZe5P8rLWT34Vmfas2dn
         O43ggFnJ7mfGyyLdcYofhrAnnFJcxZjFtVkv3Sn3ZVR2QH/ZmeSLIuvVfwUUGZ29Qyrk
         4VFNpzAjx9QFxmMDX9o6dpjGL+BJLuy5nCpJXlCTZWNjCsH0C8sQD40t6dWwiQ0744Os
         LjM/VtehkN51sNH9WE//Mg4myTm35D4AW02xTowEk060CMnYsZiVWEOtBQBJu29BmF6/
         6Apw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526373; x=1798131173;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R9XuGBgTx47pzI+oKbBGHPj1vBGds0Zi+KSAqMOh32w=;
        b=djTxMvVDupw21Wy1nctjDDeIg4LubEEafEDPuaptJfrNFXiCii+HvxxwI6persAozC
         9WgtPC3PgDMLrj29RrRU4I49CndrR5WLU9yQ4PcFzkkG4HYSWX0Kf/MkeDTjrIcBlxr8
         z+e0OBV6zFEuljvYt1649baDZzfxZn5lDzljvz8+CJLAwleIIlEq7KSZeiNnDA8KaohC
         MsT2PQ2/yHvfF3k+JjmWe2Ke098Wi2XamDwzlOTX+hiA45OaA5ZldhzDWxHdlqmZOGd1
         s/+2ubOHOry0JN0RepyDXtwyBLxGYRbjfFTAi4xroDq9+dQlOIdVUeNZ2VkhIpqF6v76
         1trw==
X-Forwarded-Encrypted: i=1; AL+hErFFoqnoHNYYWSZykNjbgZIHdSCfcPhW8vBwRDjexuu/AqvyZpY06kWx7f6SzdegWVqkWt+FaIyERW+CAaT/7oNe@lists.infradead.org
X-Gm-Message-State: AB4q+uFLyQgoNjBr2R074XbOy1C33qbBJQeME5sZDxUWgjYIG1RC9DZ8
	Pbvk0Marut7fa9+UPZLcoeR7TWW9OouBQxzXAyOWelQ/W28il1N02Gdn
X-Gm-Gg: AZFdTZesBYsBhME74foYSp5ScwbniVIpjyhFVa3yUJ119qTIiNZymRLt/WfbxzXQZe9
	KjF0loYapsh0aKDl84UQzRssHMWFwLDxunC9lz/1AaU3OY8604OUS5us0HqwwdzSAe3BS4TwxxU
	nMr9OEpbnho+HY9beTJSxcBUN3T4Aoqyo8LCqoHs3rKtZGyO2vmsfZ5POITwhWlCU3vVH/HkhfH
	uwjnmUi4ZQaw/Z/JzeEvU2bkZULZlY9HUMnufDdXvj8jaoke56+I5efLIe3wg3XqfDCEpBuafKe
	jA2hDfMAIyMst8M7ppLLVyNax4LoWXyGbMBq1HXPvPly1Muzo7ojmAWpHC5f1AXVyvLCR3Og5Rp
	kysNmHuRxCDfjCi2y1+QpTOGOcu4ujIWeYvQ2Ts+WGQQ1jSDIUTM0xZ3TTWB9uo0pvQSfyEv+64
	wjKqiVi543/rzvdeHU1MqnzAcq4RfoINd3GAbM7C7f6IwIjGJ9oQxkz7EyFuOT5KcMMnLylpbQ6
	9l6tRttdteqhKp8IwHL3B8O3zsbTG+WPqOsxCmNIhwj2xLQjjqWuL+xv/giepkXTm5Vy/9i4vhQ
	NQCcbizbekSSn2r/yR+qBHwkYW7Khs/jXRIJw5dfKSO6xMgdQ+iSW9zQzC6shjnEGsBOIrxlJVk
	lgzoMQ1MnJ7JMlCYdKsvY
X-Received: by 2002:a05:7300:5408:b0:387:13e7:d0bf with SMTP id 5a478bee46e88-38a725b2c9fmr2612237eec.12.1797526373120;
        Thu, 17 Dec 2026 08:52:53 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm22600755eec.27.2026.12.17.08.52.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:52:52 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH v2 2/3] dt-bindings: arm: rockchip: Add YourLand CodeBook
Date: Thu, 17 Dec 2026 16:52:43 +0000
Message-ID: <20261217165244.2284702-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217165244.2284702-1-weihong.guan@gmail.com>
References: <20261217165244.2284702-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_085254_264875_79AAB228 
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The YourLand CodeBook is a laptop built around the Rockchip RK3588,
made by Gedu Information Technology.

Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
Changes in v2:
- compatible nanocode,codebook (the vendor prefix, Conor)

 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a9f196c26f..2b213b3c19 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -1483,6 +1483,11 @@ properties:
           - const: xunlong,orangepi-cm5
           - const: rockchip,rk3588s
 
+      - description: YourLand CodeBook
+        items:
+          - const: nanocode,codebook
+          - const: rockchip,rk3588
+
       - description: Youyeetoo YY3588
         items:
           - const: youyeetoo,yy3588
-- 
2.47.3


