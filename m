Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA14606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 23:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=REpuA6kZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZkA1Z/iW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wT87b28bubWHF16AKmzcf92VLuNrN0wkFoHkiIyzO5Q=; b=REpuA6kZkqT+39
	k94Q5J83K1jS8W31z/LMl9ORMi3CumRyL7lMbEy6JCbCLo0xQOIEtfcNNwVnas1ofi5haxz33RYOv
	CrwByxOr2Lr1okrLJNh8tX5k3jye5lbJf7HwhRejpeGQ9r7OgtKZlA322HE9I39UktO79s66gKNxC
	KCqf5HsvSB3KWojliIDispekYGoCMNAreXSuWUzKz4gUYtgyE5SEQSOtAEzQQm4vogPJNCwPnt85k
	/gv+21/SCy5psDIqtRXu7VxrxkejGU4SaRb4aWjIKFuqIOC/qKA1dgYMO573ByJsfaFnvS6O7ZOBT
	FyarnnrdFSJB13LZ/51w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ7w-00000006tfq-0Nyq;
	Sun, 20 Dec 2026 23:15:40 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ5a-00000006sNG-40ZQ
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 23:13:16 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so31769605e9.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 15:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808393; x=1798413193; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wT87b28bubWHF16AKmzcf92VLuNrN0wkFoHkiIyzO5Q=;
        b=ZkA1Z/iWKntST6vNKtx4i5StEpHE4oGBPZZNLES37SFC3CrwYw6ysHUGwoJB6YJcF1
         RpFlUvu2xmDqnEu9M4GZam+pc9gnrSnFffQi+qktqoOLa6OUYKJRqaW4qSxYeqfCXa+w
         G69ekVtnAVzlEDOe4IXp/WhgHW257VwGv7cf8SzuY91Z+QpeaDz3S/jd8AY7tIMcBzWp
         dqKytjakMdu+tHcZK8Yfn9CNOupFFiADDn92/655+KYcRIcRkOdGDNM23zR5g4FO76hi
         bOcpv7WmraedA/+eBKY8eMHBVXuRD9HreY5KUaia6w4eOGRarnD8HeR6kT5fwXTu3t0l
         mNPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808393; x=1798413193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wT87b28bubWHF16AKmzcf92VLuNrN0wkFoHkiIyzO5Q=;
        b=oNs2lhKWmdrVUsLgbobd7Kj68BebEep78ECxNVtzC4M5ScmaOlmbvHaTSXx8StciwF
         M41Lx+8CD/J9aJfhcSlRMNP4jqLauCYzoVgjQBRy+xjbbqtEXoIlVvOcdFHgvTjSZLwG
         KrHGabW7NA4SHtANvij89hTEgaEGGvcQMCPuqM7TWde3feFQS/3YGezwMnDFY3XTCixC
         LoglfvpOcPJwzH/Kc9bn4cawVA2cNoNJXZzBg9NIgYXiVVJ2/J9SV+9rr7UQ4Jn9LGO1
         G+99LwgJM2dZpMzu8CbKq7t+XOufjJnRKWeInzMxoQrzLIiHu0uXhp/cFTk+yFJukisO
         R42A==
X-Forwarded-Encrypted: i=1; AL+hErHjwV+CQu+F+/igWFHnRacqnT1H6BwbzWVtL0gXBg3IPR1ctTTCbLHoBv8zOBcg5tdXoKTObwfgRdNzQD25NaZx@lists.infradead.org
X-Gm-Message-State: AB4q+uHA08yENEtYxIzJKJH9slJNuPxELbkLnww2whDuJQlf5FHOXMqf
	bzdsXKtkxFTP4stSLigS9SvoNmSyFKTECw2VCTn3W1L2sb6CHuiPXcuR
X-Gm-Gg: AZFdTZfZcgtkU4LhtmAIi85k7yzggabtdhqnWO1mc8zx02c2QLOGaX4I/HZazsaa2yu
	A8QdFAVv0QG2MGgucDEac0l+q6aVy7HALluphkTgTg2BEklvewWiR1Hn/kayZkTuTlAGmm6pWt0
	mTnygVgApIkB9qsGDhCeGRZ2N4ji8VYLqR/tJe2iQnWTbPBgHe0LWIM6qccuo6aF8/uleUuqjMe
	pe9IEa6zKgbxntb8KWiVqe8M9Vf0OALlrrFIrZSYPWaip7MRYHGdeikmXPhIrtfOEeboIhZeIsW
	L+xw+87+ewKMbRZCAtECYSWQS68Og27trRDeF/YvBLNKlFicnuQjQrlvxugfRa/2FHSlD+oRIWX
	w50ShvNkfH0U/ejHc3UIR8sTZa4vT+gcg5OAA8l+GOGu5NlWIqZNtkUJbqSnIojBAK7/mZldzT4
	8aDp5xqusvm8EovEFnUklW5tojFdI/OwmuWyBsZl5qdJbGp7EPkvHk6hl4JabgHJq/KtIA5t7C3
	tBv3o4zZvmB9C5/zrmEIciLIJ7gEqUkZSDwBC1YDNP7h6AHaorG/yTmtsNrCvSOyF9rZk4NQCsN
	MNL38kujSCf89TcewPaOhy6bEC2xD33G6DxhJRr2zSPyk/eyyEActWqoX3OMZxt46EZgJecXaRJ
	sN4vF8c/LCCHzffG2qgVo0PFp
X-Received: by 2002:a05:600c:198f:b0:4bd:9711:25ca with SMTP id 5b1f17b1804b1-4bdb2482212mr98840845e9.0.1797808392956;
        Sun, 20 Dec 2026 15:13:12 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:12 -0800 (PST)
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
Subject: [PATCH v9 04/13] arm64: dts: rockchip: rk356x: Use the NPU-specific IOMMU compatible for the NPU MMU
Date: Mon, 21 Dec 2026 00:12:59 +0100
Message-Id: <20261220231308.40951-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_151315_096281_CC3F619B 
X-CRM114-Status: GOOD (  13.01  )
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

The NPU's MMU is not the same revision as the other RK356x MMUs: per
Jonas Karlman and Chaoyi Chen (Rockchip), only the NPU and ISP MMUs are
an earlier (v1.0) revision whose page walkers fetch the DTE/PT through
a 32-bit bus; the v2 MMUs (VOP, VPU, ...) behind the generic
rockchip,rk3568-iommu compatible support 40-bit DTE/PT addresses and
work fine above 4 GiB (verified with Fluster on an 8 GiB RK3568).

So give the NPU MMU its own compatible, rockchip,rk3568-npu-iommu, and
add it to the rockchip,iommu binding.  Leave rockchip,rk3568-iommu
untouched: RK3576/RK3588 DT nodes list it as a fallback compatible and
must keep the plain v2 behavior.  (The ISP MMU has the same limitation
and can use the new compatible when its DT node is added.)

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml | 3 +++
 arch/arm64/boot/dts/rockchip/rk3568.dtsi                    | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
index 6ce41d11f..2c275d59d 100644
--- a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
@@ -23,6 +23,9 @@ properties:
       - enum:
           - rockchip,iommu
           - rockchip,rk3568-iommu
+          # NPU/ISP MMUs are an earlier revision whose page walkers fetch
+          # DTE/PT through a 32-bit bus (see rk3568-npu-iommu in the driver)
+          - rockchip,rk3568-npu-iommu
       - items:
           - enum:
               - rockchip,rk3576-iommu
diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index 7d16dbb27..2117ce4b7 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
@@ -29,7 +29,7 @@ rknn_core_0: npu@fde40000 {
 	};
 
 	rknn_mmu_0: iommu@fde4b000 {
-		compatible = "rockchip,iommu";
+		compatible = "rockchip,rk3568-npu-iommu";
 		reg = <0x0 0xfde4b000 0x0 0x40>;
 		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
 		clock-names = "aclk", "iface";
-- 
2.39.5


