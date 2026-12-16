Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 014A3606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r8qlnXjY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhP3QoKd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4LzG9qUFZWNXIo1PbxIfL81HIm9Qm4uWJJhbhSNvqkc=; b=r8qlnXjYpHkTzWrxxxEjZUv87y
	GDvJEI1jrs64k7di3D5q0B35b7VI2LiIg31G9tbhLIhR2VVUlWQdIDOWOtd9QRoObFYZd56LI2ITD
	prmwCg0DYkB0HeNt5DHc5hiTwSHLkuv4kZYfvn1Gs8r1mBMR4rBEICkk4W4VH6Jt4j+cZEHQOTB4I
	uptHXZ1BEe3pKr0ntyNGho+fKhbC7jtwu1CDUPd7P76/7C7856Ta/5Mfq2wc6XSAuuF+uIiWjn4Oa
	KfHX7XzesAPb3Z/0DOxMHuCq+eoFzJuvjfHZNfOabBom+nvAozTY8Y4qgzuyIocCs8xR8oCa4z/q6
	UNjz0MGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlht-0000000DDYn-2Esq;
	Wed, 16 Dec 2026 09:53:57 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlhi-0000000DDMA-3mH8
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:53:50 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so12518755e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414825; x=1798019625; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4LzG9qUFZWNXIo1PbxIfL81HIm9Qm4uWJJhbhSNvqkc=;
        b=IhP3QoKdEDHOnojO6tGNeuS41ac/VXn8++2hO+o1hk0lJTCtDIzHS5g8rz24KdYLCl
         aZmzEsFK8Ia1vhrSirqKE1D4OKd5imhFHCAEcqcC8ylll6Zb5MLqhrbjd++yJT1cWE3x
         3T6MGZnrI8XXbXfRX3JublXg9QP8tTtRWpz+sZCPGjp90fglMSW7uNfRfUsLKN3qZfx9
         Qes2P4CCwgyW3jK6IJCct4k4MJGymzT0nu+YUA3kEU/o4LlSYGeoEn6b/BxLaplIZjVt
         BUbzrksm0zfyn6TZG1CgWiryLC9lld+Zaz+6zXw0JutpUkhXVmlzWNwBzrL9nTmi9WJc
         ZqAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414825; x=1798019625;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4LzG9qUFZWNXIo1PbxIfL81HIm9Qm4uWJJhbhSNvqkc=;
        b=BRHrGil548KfacstzoNh1Cga81T0ciyl9Qw8SuCi/WJqh+7do1HbeHK4ltLDyEV6Cb
         HnBs6Opvo/hAR0knMsbcK1fSFS2QGdwRqOvxRv7o9QyiQMAM7kBFbu7K0V0C7vrC4PJA
         coEeLI7wF0+6ZOmG88FxMlQfn/sgfjL01mAbdZHF1bSDrIOsHwc0PYce2NPJyiMSnJBE
         jFXTOBonGGRAR60jDPTVsA22z3S7XqP4nqqMWfLYn84MuNDtN4f7yzex+cOmjEgu2yai
         Inu6k3DIoZhd5XmUNoTysAf7X65gTGhcGCSDa8H/g9bJZXb2gd71UxCQkljuZALcVQoL
         xYyQ==
X-Forwarded-Encrypted: i=1; AL+hErE0ZyCWOEMbjVDQr1l9ERJPlLBQtfZwa4eFbr14f1hAOt9m+v3jYrwBQfebtmllk2PZSkij4Nk8BE73mwqp9i6n@lists.infradead.org
X-Gm-Message-State: AB4q+uHuItHUCsWyD0QakPzp8i5SReTMnm9eSLztPE5R3yj0uvuRdqyH
	rJIO+F8E7uoAH0DX4dGTODcVBrvNlKbj0y2XRgcKZhBqdviA2DF/ayHB
X-Gm-Gg: AZFdTZc7hV//W4D7a+LVUYM1n0BDehuKxc1Z19v7G4NTEpC4MShyC3yrKVox3RY2TNq
	TSn5oBSuCrsVJGs6vyEPYD0xImm2FbmTwv0yXaPU1jj8RjHlvuC36KaqYiLQY5dkLnafZMgsooc
	nxWrQqKMaEVrt+naPJjj13iTemkRtqKsfQtu+i/EfVif7unTo7nZNGgnxeyTbnn4OIbIqeg7VsF
	DM/Wm2UBwA5hR+0iNsfBSYA0PswTeQru54hGycbSclFLRgBntnKw/OtCPrZRzmJDldZflvQSZnd
	q7GMVmLVD6m9Y1V7f9PhKmvG6ofDWs3bWDJkAUkErXK1lFtHijHweNp3lQ8pk2HhAsQPEWdNHwD
	stfxYMdX++iWZkSVyDf2eBSl7YKv2lIeS4JdiIkoUjcvZcEha8FKmcmjTtspGXuQHITc/1CuJy5
	znCdkblmpfcrrxh5PybYkjhsStpp+n5ALzCgRSx6WeVM3Nw0SNPvlyAlO7PIIYxs1QSDr2gScuf
	ugRpVvPi/ZY2WNxYWoncHBP1lwOkRFE1tGoxyyGD8stmNHNXpGLxUAf3R+jZc036zN0amcS4DiR
	o5iMYdfWrtUKUNHUkRH6wwyXkaCVM/vv3agtTSEMx2q0FWtFPsuS0Um45leIrfKRc4OMcRO7MxT
	6FL+/6ZA3sjK196hd+9FSyyHO1Tln3g2GOWi1G1hVeg==
X-Received: by 2002:a05:600c:350c:b0:4bc:1b81:ef5d with SMTP id 5b1f17b1804b1-4bd92e6a007mr40517165e9.31.1797414824868;
        Wed, 16 Dec 2026 01:53:44 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:44 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 01/13] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Wed, 16 Dec 2026 10:53:31 +0100
Message-Id: <20261216095343.2504526-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_015346_960807_8F7A9F5A 
X-CRM114-Status: UNSURE (   9.85  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RK3568 carries a single core of the same NVDLA-derived NPU IP as
the RK3588.  Add its compatible.

The RK3568 NPU has no dedicated SRAM rail, so sram-supply is required
only on RK3588 and disallowed on RK3568.  NPU power gating and NoC
bus-idle are already handled by the RK3568_PD_NPU power domain, so no
rockchip,pmu phandle is added to the binding.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../bindings/npu/rockchip,rk3588-rknn-core.yaml   | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
index caca2a490..e5d093dad 100644
--- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
+++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
@@ -21,6 +21,7 @@ properties:
 
   compatible:
     enum:
+      - rockchip,rk3568-rknn-core
       - rockchip,rk3588-rknn-core
 
   reg:
@@ -75,7 +76,19 @@ required:
   - resets
   - reset-names
   - npu-supply
-  - sram-supply
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: rockchip,rk3588-rknn-core
+    then:
+      required:
+        - sram-supply
+    else:
+      properties:
+        sram-supply: false
 
 additionalProperties: false
 
-- 
2.39.5


