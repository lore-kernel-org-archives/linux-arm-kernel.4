Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B054606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 02:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y4b1eeN5;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=DaqGCgw5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VOPoKxD96LyFAP/PJGvSLcDZKFT16yCCOVJ1dTFxaA8=; b=y4b1eeN5N1LqoR
	i0MZlPMRaRxta3VhV1mI/eHTecTPs0w0t2+iyX3+VZDtAdmlfVW92DnYNKgc0TQbN964D533tfMaq
	MP2wtuGGVDkp05RoOVNgjRjtLaXrKRoBgYbsNDz9Xxd6uzhaIP9EaeC+sYfSEexuKBV/yRfBMNrlK
	kh/lzNOpWHzhqldO+p8W0g4OBaAGLFNcyzVzq6IDwvj9bmT5yXfHAUmGAsjJN2hd3/MhQOmZ4tBIA
	amb1bmTTVcHkgRbI5GuVVaqQhRh01Kmp4j2QqOOALwBbxU+9SU+P0p8kClFTuU3rVMvwBStKHXpiS
	OTfiBPVUs6cJVmEeE4Mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqoa-00000002tmV-1mNz;
	Mon, 30 Nov 2026 02:08:24 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqoR-00000002tkT-2CEL
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 02:08:16 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 946FB42A36;
	Mon, 30 Nov 2026 13:08:07 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796004487;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VOPoKxD96LyFAP/PJGvSLcDZKFT16yCCOVJ1dTFxaA8=;
	b=DaqGCgw5OOjnAlBgZUtqeY5feB1BOf0gerYBMKfw6kP/g91QjUtVXFjjVOXLDDlHRngWvs
	AcQub1/e2E8hENtp+YwP6C99aw5FEjp/yRAdtg3YXXjyvysdyCxemwqNhu1ZjXLZQw4PsY
	EiXftQv/7OAp/9pjRwtYXoqNWsFU5sIPpgipnV2WZD5bacuhxoK5K2VdavHcNF/NPpoJ8n
	/XevHQyyvGLbZ1oiTc97ZKywPLP7Z16XnoOMUU5fxGv++PR9LwXEleWYH1O9QJJR3IwH45
	izcjzlxndJHdDYDD8w1tNI8HiTquR8WFEfo5BGJt2sYmDd9ah8tvRpvhboK84Q==
X-GPT-Reason: This is a legitimate personal/technical communication.
	The content is a technical RFC patch for a kernel/firmware change
	(dt-bindings) which perfectly aligns with the sender's identity
	(alastair@d-silva.org) and the recipient's mailbox (alastair@d-silva.org).
	There are no phishing indicators, no suspicious links, no urgency/scare
	tactics, and the From domain matches the internal structure of
	the message.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [RFC PATCH 01/13] dt-bindings: sram: sunxi: Add A733 system-control compatible
Date: Mon, 30 Nov 2026 13:07:46 +1100
Message-ID: <20261130020758.3593663-2-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130020758.3593663-1-alastair@d-silva.org>
References: <20261130020758.3593663-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_180815_867804_E32A2393 
X-CRM114-Status: UNSURE (   8.16  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the allwinner,sun60i-a733-system-control compatible string for the
Allwinner A733 system control block.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../bindings/sram/allwinner,sun4i-a10-system-control.yaml        | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/sram/allwinner,sun4i-a10-system-control.yaml b/Documentation/devicetree/bindings/sram/allwinner,sun4i-a10-system-control.yaml
index 6e6ab2168a2a..4d3445a87f14 100644
--- a/Documentation/devicetree/bindings/sram/allwinner,sun4i-a10-system-control.yaml
+++ b/Documentation/devicetree/bindings/sram/allwinner,sun4i-a10-system-control.yaml
@@ -37,6 +37,7 @@ properties:
           - allwinner,sun50i-a64-system-control
           - allwinner,sun50i-h5-system-control
           - allwinner,sun50i-h616-system-control
+          - allwinner,sun60i-a733-system-control
       - items:
           - enum:
               - allwinner,suniv-f1c100s-system-control
-- 
2.53.0


