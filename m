Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9F0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mPGt/4tF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0OAWgqX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GrXtvqvfUsvNOIRbLUSgL243AFHB4mRZqckOz7D7xM8=; b=mPGt/4tFK7W+W7wQCXA/Q2hm2V
	2h4YouJIR7HwWpbbuJ4gdjacJo6IppzowzVm07nTSVAxYGmtP+TTUGgzs0FaUbhxjcZGGGR5PzKHi
	u3xIbiWNqd0Yx7LI54FOtSf8tFIHzRChO5RvnsegWxNceKJC9fX+PyXb8TILLPQqzjnJ2+lpbmVL0
	xZjECo0CKqazX92RiYvwLK9ttaRkPsmES6AOaRGJJCUvuvOpzhz8mS8ul2DZENKLNP9nVS43cNMth
	ZpDAsugY+ttoSVppQxO5PdRWg/tv17VSU35bO7ZXUbeqJk9wZHQPsIErp8UZC6/dYW2P66578EQji
	gjWeaQQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfnw-0000000Fgr6-1EHA;
	Thu, 10 Dec 2026 15:11:32 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfns-0000000FgqJ-2as5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 15:11:30 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-387486ad5abso4303874eec.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 07:11:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796915488; x=1797520288; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GrXtvqvfUsvNOIRbLUSgL243AFHB4mRZqckOz7D7xM8=;
        b=P0OAWgqXWZcI9J7ZoZost94Tw9wzLksyPN2vxht/bkEpFVXeDPXHBDDD7g/UcYK4ef
         arQRTqlKlm7YDJiYmttNYy7dPKxmMT6wL/CW2chfpAVnHjGePRAucUpLUXTEBWv9f38u
         uSo6+I2xyIWH33FXBX+9gqYR3KnNTnYCOU9td3pbgzDJ8c8UmC1rf2u3dDAZSDnL1IbZ
         TZux8LxTb8+Sqtxjf27JKB2auACG3Jg0FTwAauAK35rqaGM9IsaIlUZfPcYAR7qmdro7
         WnDF2OCE4lH3tWxOCPB1Ih1wTXyDvtuCzKU724vMfhOOtTdIFrRCZdYXAMyC/SBRloqO
         7ojw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796915488; x=1797520288;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GrXtvqvfUsvNOIRbLUSgL243AFHB4mRZqckOz7D7xM8=;
        b=NbKhrc9M7EJFwoJU6VL30A5cGQDnvjFvMg0FcNbTjUB+aQQm1j+13xv2WD61UKiosE
         3DhL1abXLD0TWmh+ccslsJ0gYcuedOCAKaCaPH6x/Xsz83FgTWOfSh+M+UEqYGwNHxaq
         J/31/2M8kL4AGdCV4Q0Ehnb2QdTmUqbLGUsm6l9246v/C47w1PzstNnivtIp+Dy30a14
         l6A1aGaEP8We3GM3QUgORqANxOa9KEdmLJuZJc1joymTT+wabwY7pDWukemdn4muHKN8
         MxwYwmACVHLnAQZTS7r7MJ5af7rBbVyw2U3yNS1TmL1oMkqXzwJz1oyNwSB+/wevI2pY
         IT/g==
X-Forwarded-Encrypted: i=1; AL+hErHrhy22001NBRef3MZoBX/uEi8tQz2OW6FTksJCcB4XABybs9DIxI3zaM2xDvZI03Lkr4i5sQCFny0wG+Hw+ivK@lists.infradead.org
X-Gm-Message-State: AB4q+uFSFPWkKtkLcLva10ne9QV1bA/i5m4hhjr2wP8FE8VDCY6naFut
	mQV4g4pH5N8DFcF5GnGUv3KZymp5AK740eucgZPsslxySv7sHElSJpio
X-Gm-Gg: AZFdTZdfAk0IE/SRthjxKO3IDn2LiiDlWU4GTb7IjkWlz8tLO6t+ArRrmplCji8X4Oe
	OnYoJWj/fz8Fhdw1Q58rV44WM16fkDuQnjOidjp7fCWgrh8Y+d37ubqcU6brbwuLynFUHt0LAcz
	8DRK2oxbJ8Cox2RbT4LhFHOXr3wVaSwgsS5skJG7y6l4fES444vbjdrb6p4+UcAJM9kgt2/ksSv
	ZbWp0qK2NpcPN0NcOoRzpwEpjUSVRJgohIT3U8E8DDOt1479gbZFdtSuYMdLZ98mSOP/tgXSkV2
	AxRFkw72jyH/hu7IDOVMw+XymQCf3ZlqnnBzs2hV8IYMd+Jb3JzGG+Gv02iujhJ8DFx/P+mtidJ
	2iU4eYXN5loC/efsLBVLm4BvNKA/WoGD9OW5awvFNOdQOXiHHY4k4V4Q9U0n5S0uPIVSkvWWPyI
	IZN9s8fNANNEoMzVHe+pUYQDKFNZ1TjmkgzP/0msZV42s8RUa6V5VawfUH0/ay8MqSV32r3B/bK
	LrcT350y0mVOTOf2KU/prQcoYG2NqTZlhmT8cGeGUiKtiVZtEya4aIcghQpctIilukC8mrkHLLe
	00CV0nJVMp/ZARy/RqB1S1pBsGqd4cZGilO9OKzAPgISEsfE/jJa1larrL9mR8AiiQrXQf7m+Y0
	=
X-Received: by 2002:a05:7301:7a06:b0:383:71a:2b14 with SMTP id 5a478bee46e88-389bc5628e5mr5568260eec.10.1796915487493;
        Thu, 10 Dec 2026 07:11:27 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef2620dsm20433686eec.6.2026.12.10.07.11.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:11:26 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ondrej Jirman <megi@xff.cz>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH v2] dt-bindings: nvmem: rockchip,otp: Add RV1106
Date: Thu, 10 Dec 2026 15:11:20 +0000
Message-ID: <20261210151123.1486581-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_071128_649829_C0C90324 
X-CRM114-Status: GOOD (  13.88  )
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

The RV1106 OTP controller works like the RK3528's: 0x80 bytes, read as
16-bit words. Its CRU has the same OTP clocks: user, SBPI and APB clocks
for the non-secure and the secure controller, an arbiter, a mask and a
PMC clock. Like the RK3528, it needs only the non-secure controller's
user, APB and SBPI clocks, each with its soft reset in the CRU.
Rockchip's own RV1106 device tree also lists the arbiter, mask and PMC
clocks; the OTP reads correctly with them gated. The RV1103 has the same
block.

Add the compatible with rockchip,rk3528-otp as its fallback, which
brings the RK3528's clocks and resets.

Assisted-by: Claude:claude-opus-5.5
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---

Notes:
    Changes in v2:
    - rockchip,rk3528-otp as the fallback, with its three clocks and resets,
      in place of a six-clock entry of its own; the driver patch is dropped,
      the RK3528's data drives it. Prompted by Sashiko's review of v1 [1],
      which asked whether the clock named "phy" really was an OTP PHY clock.
    - Krzysztof's Reviewed-by on v1 not carried over: the binding changed.
    - Tested on a Luckfox Pico Plus (RV1103, the RV1106's smaller sibling),
      7.3.7 with an out-of-tree RV1103 device tree carrying this node
      ("rockchip,rv1106-otp", "rockchip,rk3528-otp"), after a reboot and
      after a cold power-on: the driver binds by the fallback, the 0x80 bytes
      read the same as with v1's six clocks while the arbiter, mask and PMC
      clocks are gated, and the Ethernet glue takes its PHY trim from the OTP
      as before. Not run on an RV1106 board.
    - The node can come with the RV1106/RV1103 dtsi under review (Simon
      Glass's series). Applies to nvmem's for-next as well.
    - v1: https://lore.kernel.org/r/20261203122416.682071-1-weihong.guan@gmail.com
    
    [1] https://sashiko.dev/#/patchset/20261203122416.682071-1-weihong.guan@gmail.com

 .../bindings/nvmem/rockchip,otp.yaml          | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml b/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
index 7e4d5e1c4c..100aaffd8f 100644
--- a/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
+++ b/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
@@ -11,14 +11,18 @@ maintainers:
 
 properties:
   compatible:
-    enum:
-      - rockchip,px30-otp
-      - rockchip,rk3308-otp
-      - rockchip,rk3528-otp
-      - rockchip,rk3562-otp
-      - rockchip,rk3568-otp
-      - rockchip,rk3576-otp
-      - rockchip,rk3588-otp
+    oneOf:
+      - enum:
+          - rockchip,px30-otp
+          - rockchip,rk3308-otp
+          - rockchip,rk3528-otp
+          - rockchip,rk3562-otp
+          - rockchip,rk3568-otp
+          - rockchip,rk3576-otp
+          - rockchip,rk3588-otp
+      - items:
+          - const: rockchip,rv1106-otp
+          - const: rockchip,rk3528-otp
 
   reg:
     maxItems: 1

base-commit: ca20d5a011d35fc25e328fe31ac47f7aae557c5a
-- 
2.47.3


