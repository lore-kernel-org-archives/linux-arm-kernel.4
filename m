Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01173606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 13:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dflpG9QW;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=W6Kog1LW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oVs0hDaA3Wgxb9fuVPQMF1JlOAXBvZetPMDBZB6BkPw=; b=dflpG9QWOn3n42
	uoOwxtMsMWDgRlJmNJ40aAbuj3dHCw9XWxShGXSr5YK6i4Q6/3GX0yNO9tbecDpppJAsnn9Ph0/qw
	yHg37vPrPzFHi00fmPBO3+12RymzLc1VA5FJuHL3wzOh+5A0UkwMf4/WNSFnkKwl03Pfu/ACNmDlv
	U/f1O730EYxx9ifI8wrK1LYL3KlBhnwq7YZdyjef83jYigcYHU3Fj1x3grSYgKW6efm/He4Gfpstd
	Urc55JglviggmqU4FJtPhwVpdrLnN88rajpWzEyBb2hDOddA2HdDq6Qp59ay4yc1mAc+qtEw4/ODW
	jJ2fnfDPy97Ujn6sHcQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ70M-0000000El9S-03pq;
	Thu, 03 Dec 2026 13:37:46 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ70H-0000000El7L-1pcD;
	Thu, 03 Dec 2026 13:37:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796305058;
	bh=3Wvu4SjmYhalNuu1gCwiGgGWBMhyNwiDFjIg5CXnetU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=W6Kog1LWjyJo8FxPxlMOG23hBVVYvPHBc5OOVCLalGIygIGfAcpVTRVBUqGZKTU8d
	 Xi3EknVeQ3O37MteSv+aU2ZhviaGQca2ITtGvHeGcgFFMXOqk2rCvanR3pXx92y2qs
	 3uDdr+hiEQNE9gzKiXwdU/AYYw0jAiKc4KoR+27pQDmoBBjxoxW9Xsh9Lx7VwjV9d4
	 DWUEDkkLvJ6J+W2GkFJsEJmsEYzWls3i62+GUKwZFk2GNVCTg/B4mIKLv3AXioCa29
	 gHLyJSR4zwBM3wphmILrg75hlqIO2/mKjx9+4QE+jG8GCCbE6MLFP7Nl+MwuxDUtNy
	 jKwwSY0ygOg1A==
Received: from yukiji.home (unknown [100.64.0.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: laeyraud)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 2DBC717E0397;
	Thu, 03 Dec 2026 14:37:38 +0100 (CET)
From: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Date: Thu, 03 Dec 2026 14:37:24 +0100
Subject: [PATCH v2 1/3] dt-bindings: usb: mtu3: Add support for MT8189 SoC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-mt8189-add-usb-support-v2-1-9021c5fe2acc@collabora.com>
References: <20261203-mt8189-add-usb-support-v2-0-9021c5fe2acc@collabora.com>
In-Reply-To: <20261203-mt8189-add-usb-support-v2-0-9021c5fe2acc@collabora.com>
To: Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Mathias Nyman <mathias.nyman@intel.com>
Cc: kernel@collabora.com, linux-usb@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796305057; l=1451;
 i=louisalexis.eyraud@collabora.com; s=20250113; h=from:subject:message-id;
 bh=3Wvu4SjmYhalNuu1gCwiGgGWBMhyNwiDFjIg5CXnetU=;
 b=O20UiQhJQH4xaHNs5DeTtBYR5ZnjYLdi2j+KgiImBHIdSgq1p1CW4qG4ioLprHcN43CLFVegk
 qqiXHYNC7ZiDC37GsotPIRJeiONYJL7ZHntr4hx4OSJnl/UbJ01QPiy
X-Developer-Key: i=louisalexis.eyraud@collabora.com; a=ed25519;
 pk=CHFBDB2Kqh4EHc6JIqFn69GhxJJAzc0Zr4e8QxtumuM=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_053741_631590_5B2BB946 
X-CRM114-Status: GOOD (  10.10  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Of the five USB controllers present on the MediaTek MT8189 SoC, only
one (0) is behind the Mediatek USB3 DRD Controller (MTU3).

Add compatible and wakeup control for it on MT8189 SoC.

Signed-off-by: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
---
 Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml b/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
index bfcf13acede0..1153819cd871 100644
--- a/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
+++ b/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
@@ -27,6 +27,7 @@ properties:
           - mediatek,mt8183-mtu3
           - mediatek,mt8186-mtu3
           - mediatek,mt8188-mtu3
+          - mediatek,mt8189-mtu3
           - mediatek,mt8192-mtu3
           - mediatek,mt8195-mtu3
           - mediatek,mt8196-mtu3
@@ -206,7 +207,8 @@ properties:
             107 - used by mt8196, IP0, specific 1.07;
             108 - used by mt8196, IP1, specific 1.08;
             109 - used by mt8196, IP2, specific 1.09;
-            enum: [1, 2, 101, 102, 103, 105, 106, 107, 108, 109]
+            110 - used by mt8189, IP0, specific 1.10;
+          enum: [1, 2, 101, 102, 103, 105, 106, 107, 108, 109, 110]
 
   mediatek,u3p-dis-msk:
     $ref: /schemas/types.yaml#/definitions/uint32

-- 
2.56.1


