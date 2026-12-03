Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36EAC606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 02:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2cOhaVZ/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cqdc3NrJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3CAsfFTNyUT2nHQmW2dscdLUQQu6JnyOUYwEjEiF2rk=; b=2cOhaVZ/BlzN+ENPNntNUFcDxm
	j1OKFTAcnpYW7Wvcz0TF48I/qtlmp65bDttnd0Wt/HQDs+4eAzIGLdlNOCfC3zEtpr3pcH7HhKkbQ
	jZdajR9r74qeZ+ryl53/F2AE5MheV5b9+PDzcI2V4h6JQ0u4pIO1DEZmrcPqDRdJsmf0SkSFoTwpn
	78rRt5g+vTY0qKRBCrES2xKO6LubL3wOU+jvVLa79JTHv8oL5LcAlKIavdeo2FXNeWpSsaTzNw6BB
	zG9NCuPrIBneCuM1vjCaqW/mM7vH8WGEHb0sCXNedM8Ci0HgJhH3vlea4XrIzsXK7qTY0fc6HL76g
	0IDi507g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwcw-0000000DEtO-0c3m;
	Thu, 03 Dec 2026 02:32:54 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwcu-0000000DEsz-1ISQ;
	Thu, 03 Dec 2026 02:32:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C4BD841AC1;
	Thu,  3 Dec 2026 02:32:51 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796265171;
	b=i6pvq7uyAljlttNrxilNTbqkQOMdHTH3jkwTD2HYIcf/ysN1WC2SH5VxRInzukUP7ZUt
	 WBBp+qpaVUjjZZ69HKpnLkjo6yOI+cv89u7O9bQmMk+iWqjpbECjOWwJ2zHJdshT6SSRB
	 vs5JeF67yGBlH+/TeTlb3mOpTHP5S7LVBzpybM6zx+h0SOqmHhIH2jGk/C8XD81t82Wzp
	 MTYPyrppQeBIOwKIgFhRMTHURYRvTqHiaGJyueQaRK0/Yx1aUqhcTiUEjaas+H6awPyMW
	 8axD+ZCYGffgY7HEm0ftWhyhom2YODMayTjJzeIDeg0/j+Yk/nt/os9l+/tZl72KGjg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796265171;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3CAsfFTNyUT2nHQmW2dscdLUQQu6JnyOUYwEjEiF2rk=;
	b=p5C/CYlH+Ccf8s3iJB9jjyBZMApGH12L4MvHaWmOjFFEVI7Zmk9RZCHBSvk//p1Mu4Kd
	 t6kAwFr+MfCLP0gysTGu+4BustPIVft0fEpnd0zG0DiCIIwRhYe7sMeXpEM8m/8c+tRfd
	 PLPPJbnaKaAg5TS4JJNc/dPE25bbsiljYrb1+yJx3NoYnQHz3rMun+qaqCnxUctnXczZo
	 E70EG2+aB55+7tBszIljeYYRvIwRx2Bd62MBbsTNHAux4i7RA0oo/jDezKYQ5TqO8+IZw
	 9Bw7+xP5uXSiC1y5CTf6TrZRP2zHJmzlBYs39mF5Bns3xTLIEjqtxioFE6wztfgEfyA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2A8801F00893;
	Thu,  3 Dec 2026 02:32:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796265171;
	bh=3CAsfFTNyUT2nHQmW2dscdLUQQu6JnyOUYwEjEiF2rk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Cqdc3NrJRjBT6k9+C1EO0R6NTE9YoMxrMq8GsuWqyA/CpPmzI502wbra8c5vKwNkn
	 4eqbkCskmdP7wU2qUHHV0hecyetIOj5o/c34XT+RQ/hjy4TXmKX/WRzdVPpx2mkG+h
	 TAFLbzdV7kM6+l1GbiKayM5UrK9aMlgLqrGiLns9wWFGNQc8VlrBhWeByPYr5ArmDf
	 3fUrLgFg2yBmwDRJedNDWNurEx7vfd1838bbFjBhvpaLfN6xNbxv486wdyB2qC4is6
	 QkW09zjxbHyZ+tPoLBuUPkqzZtlm35OuK+D6dvXbs2a1IM14KPlRJKxjfZDXVdDHyl
	 AEXJJ+EYI6/Yw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AA2BA4F728;
	Thu,  3 Dec 2026 02:32:50 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Thu, 03 Dec 2026 10:32:48 +0800
Subject: [PATCH v2] dt-bindings: gpio: rockchip: Add RK3572 GPIO banks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-add-board-ok3572-c-gpio-v2-1-8198accf4fe8@qq.com>
X-B4-Tracking: v=1; b=H4sIAM/UEGsC/22Nyw6CMBBFf4XM2jF9yENX/odhUdoBRiOFFomG8
 O+CbF2e5N5zZogUmCJckhkCTRzZdyuoQwK2NV1DyG5lUEJlUgmNxjmsvAkO/UOnuUKLTc8edVG
 bc2Gy3KYnWN99oJrfP/Ot3Dm+qjvZcdNti5bj6MPnl57kttsrQql/lUmiQFGJ2hWp0ZLoOgxH6
 59QLsvyBR6imfDIAAAA
X-Change-ID: 20261203-add-board-ok3572-c-gpio-38fa98a67c54
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Cunhao Lu <1579567540@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796265169; l=2280;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=6midFJjSlceXCFehbqvssi4apJ/3PX8VD3BXe+emOhY=;
 b=I9ulbzh5sZUGPSyN+rSE9mBI6Alv+10i69OcMCtHK8/FI9QlQwrNLIK5MHhfgvvI5FKU2I8Fd
 6Pph6m67UgyAoRRm5wmOfFbuRTWpok1AoTth9uidmQtDOc9dbffzyWI
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: 1579567540@qq.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Cunhao Lu <1579567540@qq.com>

RK3572 GPIO banks have four parent interrupts and a separate debounce
clock.

Signed-off-by: Cunhao Lu <1579567540@qq.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Linus Walleij <linusw@kernel.org>
---
This is one of the subsystem submissions for RK3572 support.

The Rockchip pinctrl driver in linux-next already matches
rockchip,rk3572-gpio-bank, which is absent from the GPIO binding. This
patch documents the compatible and describes the four parent interrupts
and separate debounce clock.
---
Changes in v2:
- Split the original RK3572 support series.
- Link to v1:
  https://patch.msgid.link/20261022-add-board-ok3572-c-v1-0-0b0fd85a31ee@qq.com
---
 .../bindings/gpio/rockchip,gpio-bank.yaml          | 24 +++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/gpio/rockchip,gpio-bank.yaml b/Documentation/devicetree/bindings/gpio/rockchip,gpio-bank.yaml
index 774e9c7de606..8655854ac0a3 100644
--- a/Documentation/devicetree/bindings/gpio/rockchip,gpio-bank.yaml
+++ b/Documentation/devicetree/bindings/gpio/rockchip,gpio-bank.yaml
@@ -14,12 +14,14 @@ properties:
     enum:
       - rockchip,gpio-bank
       - rockchip,rk3188-gpio-bank0
+      - rockchip,rk3572-gpio-bank
 
   reg:
     maxItems: 1
 
   interrupts:
-    maxItems: 1
+    minItems: 1
+    maxItems: 4
 
   clocks:
     minItems: 1
@@ -51,6 +53,26 @@ properties:
       of this bank, on SoCs such as the RV1106 where each GPIO bank has
       its own IOC block.
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: rockchip,rk3572-gpio-bank
+    then:
+      properties:
+        interrupts:
+          items:
+            - description: GPIO group 0
+            - description: GPIO group 1
+            - description: GPIO group 2
+            - description: GPIO group 3
+        clocks:
+          minItems: 2
+    else:
+      properties:
+        interrupts:
+          maxItems: 1
+
 patternProperties:
   "^.+-hog(-[0-9]+)?$":
     type: object

---
base-commit: 0e320f0c98b38bcea61b4ccda1bb1d929342b8f7
change-id: 20261203-add-board-ok3572-c-gpio-38fa98a67c54

Best regards,
--  
Cunhao Lu <1579567540@qq.com>



