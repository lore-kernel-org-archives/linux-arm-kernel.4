Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9DCC606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 04:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hVK2lRuE;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=GnT0EvP7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Date:Subject:Cc:To:From:Message-ID:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/f6bAn6EuYwQ9ZuGDTmk2ZgsHCa0UWl6r1EjDDspc4M=; b=hVK2lRuECMizcc
	U1dlPDXN1kIwRGvmlm4VRpD8+3dwVU8Juf1iEngLWqtFEQ2XjGsPOWcnO6oBejBEPIZWqsWT/oGkW
	hJvknjp5aY/v1dGh3GCx0lkl4whLgq/yZNUpx8TreEjB8uuIMFuaQOD1UnkvI/Vt6OtbwEgm7dfVm
	mAAq2dCG0R2ADggNbP9T7qQOrwLt2XXRhZo2F7zqan8y1JCvkm8LUPbQq60X9DB1ZCDmG4Pmu/ofG
	burHDwhjJzszF/ZoJ58yyTe4vdu7OcfkJDj8pVT8SUqPp2/3Xcd/RjF26L/wH5RP5UTw0nU8DcbsY
	qo+qVbykaMsKLOunzIcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjqjB-000000027mD-2FCR;
	Sat, 02 Jan 2027 04:28:25 +0000
Received: from out203-205-221-235.mail.qq.com ([203.205.221.235])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjqj6-000000027jx-2XsH;
	Sat, 02 Jan 2027 04:28:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798864098; bh=/f6bAn6EuYwQ9ZuGDTmk2ZgsHCa0UWl6r1EjDDspc4M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GnT0EvP7fgtoXqCagMWAopjDqC7HRzT9SmDJSeA/YxFDK4lYld1bWxLU8NgcWwljM
	 Y64zTaCHqsOBRhFc8Dv2j3luC2r+8IG2FnyBJv3qsdtFZ5ixHv0m46UJrHQiqzszA1
	 t2TBrrbu63lGyIgcnNxrnAtD1B5hTiH8qhMhZTXc=
Received: from feng-VMware-Virtual-Platform.localdomain ([171.88.96.234])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 702A2CA2; Sat, 02 Jan 2027 12:28:02 +0800
X-QQ-mid: xmsmtpt1798864084tr9gywbqy
Message-ID: <tencent_96075C91BE972C23C01C8260AA4DEB59FC07@qq.com>
X-QQ-XMAILINFO: OYTBn1rNHH7tFI7v81hFqft9HVMoY+kZgdeBeGuUSKznG8xTgmbvkt9BmDKpX1
	 r9HHGX/4sK558Ux2bwXVBle7dUFgIFnmVcNiW8WtOs9lW2ZXdEOXEM7fldQXqGPCODlFF2pevmQy
	 v+EDWlz258MK7e5Ejx6RnyqZigH4wTHmZ/STuGikPn0Z9/SDoGGT8jW51iEJEq7S4PDEKGZ+urIs
	 JHkqcAC3ATGJ7mFYzkVTKP9joP2RTwbXkhiYDaZrh+no/6eb5I91ThItsby+xve99S1NNe/fANIE
	 8d0M/aiElM9z1m8ZlGvwoSq9XF5ksF13rD4dYt5pAJ8MKg9SKDMKxrqS8T06BFVGbUqiXRDSxOOY
	 DQSI8LMDEjfGmZ2igZTwSJ0NCkFwbRmOuONmduFZaDPuSEe+ktUBUN+TBY/FqT03Fd0hBzDeQTSR
	 Wp7uQ+GUNoByf1l3cut2bqJuXtBa/exn8aQITFianYfZH5cADS7LrK8oWykK9iLFZalcD2jBPNAp
	 YceGC5pVMrYgVj9ZNrG5HX1UWA2wOOpzFvKQ6coe1j8VA6Xr2LS9/Nbo6St9kymK0Zvivzsg3X8q
	 FCON5HyAniiZe5vPE4JtGNfPsKdJW2+6rtNQ5EzoWdnIzL1dhRtaL3smOwKTRIc9tW1zEGOQBB4a
	 HxizWyhl9AgPxZ/cQ95NAMns10svtzUnnQk0nGcxId+Z1iCII0JM11WUq1sfPN9qDFy066RCYYZO
	 ZhqD+cism6vBBtGsjOGCzv3y+tF9CcFa+iyJTw4PksszVztPAfTfJZakeThingEKR6ywPYmn9dxS
	 i9fOuI75gkERt4BsqBF7On1IS2gfRPk9nGbWeJrFkVJZ4vR0C0vOBuIXuJBpCNHrZ/kSnt6BbhcZ
	 gVyRn6djvYgWe+onQKlIu9PVjzQVnT7Sqf0jSX749PNNpqKzgjFsc+kvP12YLvztOyUYQb3BL4b4
	 kb9Byd8i1AI6MuZl569T4IG6ogPoN0BlBRncMYpG+izo4+/Rhc+XDqQ/y0kU4ek3YgiYf8HN+atS
	 HcHQH/AMinqP3q29EEKmvo5QGPz4HmFaUCLgon5IRt3PVx8kMERYHdq4PVhYIRVdXaSALheA==
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: HaiFeng Zhang <3168522529@qq.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	HaiFeng Zhang <3168522529@qq.com>
Subject: [PATCH 2/3] dt-bindings: arm: rockchip: document Firefly AIO-3399C
Date: Sat,  2 Jan 2027 12:27:54 +0800
X-OQ-MSGID: <20270102042755.113414-2-3168522529@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102042755.113414-1-3168522529@qq.com>
References: <20270102042755.113414-1-3168522529@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_202820_984007_C0A06EFB 
X-CRM114-Status: UNSURE (   8.67  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the compatible for the Firefly AIO-3399C board.

Signed-off-by: HaiFeng Zhang <3168522529@qq.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index 687823e..889f5ce 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -178,6 +178,11 @@ properties:
           - const: firefly,firefly-rk3399
           - const: rockchip,rk3399
 
+      - description: Firefly AIO-3399C
+        items:
+          - const: firefly,aio-3399c
+          - const: rockchip,rk3399
+
       - description: Firefly ROC-RK3308-CC
         items:
           - const: firefly,roc-rk3308-cc
-- 
2.43.0


