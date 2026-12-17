Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 828E3606A326
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 00:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q4jNW0zb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCW8r+Ax
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=; b=q4jNW0zbf1yyfA
	gWqIjlnnFwgZe8C66bVz2Pz9XqwC4BTNx4fXNrHi1vXa56prUJD1Kc4uRu38e6BHTnSF3IFxaK1IK
	od2EsnbbMjeu5k6Soql1yTCDvkUU0XpqDST0yQXuurpv0RmJDdWojtaKmt1R7aUkAH84tVYBzrh50
	V4+ZD/e6PDELSVOdgP6wBAi/B5MdOINDx/Vv8O78EXt7eZVTAdXUkC/tOv1M7EvFKp68En4TMiQnA
	iq99xdmeleGIcfzBcWn9XMz59X00Q6AywyDWkZFXZ3heE1fjOpD/XWmKPKNa8LEkzd8F/O+cSHx0Z
	7VZdB8treCY+U/qwC4sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBm-0000000FNMd-3WFt;
	Thu, 17 Dec 2026 00:17:42 +0000
Received: from mail-wr1-f45.google.com ([209.85.221.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBk-0000000FNKF-1Vxv
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 00:17:42 +0000
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c84abcb549so96879f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 16:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466658; x=1798071458; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=NCW8r+Axaz/2aCezCBGIGKX1tPADrYMFGuDaDlc2jkNPbV3v9Ia1vdOK342BhcbgJi
         KpHtO3HfIkrRoUFaDcd9Y8xdtBTsxLcutEx5H9RCwAyS1NiVuLz6Vg3QxUausfqu2THR
         CLW+sq7YdToHdy07fEDvcqn3FxjeCJ1cYXoYbQTB92BhUbtbFollTpxoD5McP0e7FW2Q
         EDENTANl1HO4TB9+N4xn9AexLXpg5NU0ECtD9diXjAyZpiZTLj17ywtMcRvj2Il4vF2r
         t4Kal11RaziKROUB1H6ok5nRvX86tNEZH7fad/MEwJ8r9SvsUEI5ZgUMfPBntAbmIFyW
         x7+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466658; x=1798071458;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=WyE6wrTZqh27KRm47mMwEAw3DlQt73gT+a5HvXCBWUp70NddIllSZLMkRETdSBW/si
         nDkmgUf7eji0yWmOfARUu6jXj5KanYcJxJXFK3OcqbU51g7FlcEe2Au0ykZ4YNlbleMn
         VgBJYPt0sdHLjqmP0G6dYLH7eSGGV9Im3lRp2V+fRq5yzskQBpcWNEQ0PxdIaBDP+Uov
         Fsn4oaCse31ho5wYbC/wveW0+mA3dLeeLkfX+429NRrlHq5hfgGwNneS7Q4XX3iILAJJ
         Req94/ssjn4cpP+WdGruFCMwFqTXRl+ryfmdGi+OxpLsNQO4H7/acWtihthK89saotCP
         T6vw==
X-Forwarded-Encrypted: i=1; AL+hErHif0dCcUH85104AazZT1Zs4rPbdBTf+mojkzI/GYOm3VJ5n3lY0vYHEN0gHJ8+2pcgRWkLh0sSX0IssyHYIdH5@lists.infradead.org
X-Gm-Message-State: AB4q+uEDAW/PAcWXGjWUopyo5IDwiPLFZfjk7MSsRvjeHpS4aOm5iBmD
	y/8U2695T0NvcNAfiwZmkwazUGuKnKtER3D2+ntzuCRX4R9IMC998gKc
X-Gm-Gg: AZFdTZfiwuQ0Z4K2x9jqfxty4j2P9R8b2lPynA72Pry4jwhjaNfJp+PLzGJDiZanTj/
	XhKN9YR9PaDchghTpmpnilEMw/NRFqKYn040pJ2wzAScR50gaZNo5FmiOMcOxRs8nhh9fK8fILG
	9trFZUqLkF0bIYDXo8H6qR+VjY3/m0BJ7Qp4CD/51Ile9MpvuY3EaiuPqM8oqWucSJcncdnVJrw
	k+s+E5ADkEZ3xqLKCVbySJCyVqXX9tI3CPhZBhWy8nMSsWhGR9wtnuFuzAYRaPW6lZgvp0R3wAA
	jIovgd52PIBfK12lOiAEIBJZ3amR8X5rc36OPWeA0nQdbaVaWxhRvDuuqwCn8uvI9/pVuxmtkGY
	rp+AVd7e7ce8CdTbO9pifH6005RJc7HrMNVDdyvVICvIxUO9h0LOpnOOpM7nuw8D6a4AxVROEcP
	BnsrgkYa59iszm5W8pFvDPmH/s395dZ4JsfAv6U6GL9R2qkzANzKuhR9/UpgMt+ZQ0QAHMA38k2
	JM4njh/L9R08KhFahI3/+6cL21NRhWYgFcp9+WC6PmSf5Dz3gS/8QmU2TNlm0tFl4behKJAFSy/
	+J6Y3uWhFYMcNXoHnu7i0s+n9DXLcTres6yWI5gGMgcz9xxWw1CY7gcit2lLqAplrghks6x/N8o
	k2x9VMquxAfJx+NxObC21r6q5
X-Received: by 2002:a05:6000:607:b0:4a5:b0ea:3f5c with SMTP id ffacd0b85a97d-4ec1b30f013mr274876f8f.2.1797466657981;
        Wed, 16 Dec 2026 16:17:37 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:37 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v8 01/13] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Thu, 17 Dec 2026 01:17:23 +0100
Message-Id: <20261217001735.3242899-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_161740_412819_4636ACD5 
X-CRM114-Status: UNSURE (   9.64  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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

Acked-by: Conor Dooley <conor.dooley@microchip.com>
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


