Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 329E5606A338
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Miyv2leq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hk9Vuniq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:
	References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/vm4ZxXouQ175yLtxFCqalWZEvSo01agfpSqfQzlh5I=; b=Miyv2leqsS9YC1
	MfUH82zNeHRfCKqQLs92JCJ2WsGQWqKGKdffj79anDjo1Kcx59Hdwiks3IkZiITqHC2FvwrT2jdyN
	x76kf2j1xcd422lrpRwEVwiPvTwowgE9o2L/g1kA26wRXW6LyNj3u6XQaawMA3BrqWQ2BzMwzKcih
	d8AjFWCTb0yRbFXs+d29cQh/raNtWWFPRUPMh89FBmQxA3ya4eMJSNcpHHmmTOrrgok8XtkV1iKNV
	mT0PuJu0oVrcQlITJ+tcwfy2vkKMGTkoQHrcIjq5AT8aajbD+pXiIAfMEiIto1ldX+AB94jUpf3cV
	/5sxuhF2HPkzhu268nPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTtk-00000001j1d-0WOh;
	Fri, 18 Dec 2026 09:05:08 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTtf-00000001iyN-48t2;
	Fri, 18 Dec 2026 09:05:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 57CA762105;
	Fri, 18 Dec 2026 09:05:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797584703;
	b=HOnPSnlQLVLNAIFi98HcAOysDiPNQKI0ZdrmxbShAIVZzQEISO2Zvd+an+VYiaikm8Wo
	 4D+7OdxCAQ3MhmcQ7yK0SqLfYRReN1Qq87bYMdArVX3xFGbY5P2u63pQp7xAMW3WFEu59
	 PY/RQWsn3v5H/qPZQrh/DTLxCE5Z6RAxfZuMpRqr8zW5sZn+dR3UDAyuSikaan8//Zijk
	 ZvVPzt7EDIn5N5MRV2F+K1XeeTFsKDvgNzT0Cb2oHzcebyFMk2fb78cNOlnKDGbLOLhJ3
	 za5nu2/7CSYpPV5tKsFfti6/1MRBxU3Uxx9o2VfJhZoTEg69QguEWxwCH5ZtSomdwpg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797584703;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=/vm4ZxXouQ175yLtxFCqalWZEvSo01agfpSqfQzlh5I=;
	b=kjM8KgFZKzZ4A4MpvE+CkBDqh3JBDG7auVOe1OXM/VuWlvu+DokZHQhC1sfLw4uSfXpd
	 bdsPkk3BeIOVkw29+i1dp23/K1pRpE1dGaQiE0SV9kcj7e594xa8vxMShrp2EpZgL990A
	 7VH99Z3tbieF2hyxi6d+judvUkqd+ObyjvrRrHa6by6g0e8C6eiJ4i2dscjSZtAWg5bZ0
	 vUPH+ti3hJs2IPMGTkDmFWQ6Urb/U8rN4RtXXbFWjJfieZG7HwGkY0hQ1eMsILhie3AOK
	 taDjfhPArE8iRzWJqxyRgSIkuYUpv/bZF9/E2Zvso5tM8yeJIHL9of4hYagBZcnuFew==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D1F771F000DA;
	Fri, 18 Dec 2026 09:05:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584703;
	bh=/vm4ZxXouQ175yLtxFCqalWZEvSo01agfpSqfQzlh5I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Hk9VuniqzVk0osJ1SiHABnitpKd+iF3Ij2kgtaDZS3srFEXeV87Rh7jbAzOZWANRP
	 96D/XjCR8OYXJ9JTh6Cjqq5pO7EEsWZw+JxTgQT83wbbQK0DixfyQTKjpYNg5tG4zG
	 elKHgeicv1eYhEx0kJOPN635bUZFGoeNsgtLHIhde5jh9Z6vxl06cCqEbwV18DAvDt
	 UZH8fX1QCDh773PAkjPwqUiD0Vxc052MYSZDGedadRjv38s4d/CmLdNgcboX6caVvK
	 u5B+c8UA/5zMJYrf9utG7EodQLBZvh/oLt0Sk1dGGfHGKhg0K/6dJEKV++WdYlx4se
	 HWhyQvCDTaKIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 59F9C528A7;
	Fri, 18 Dec 2026 09:05:01 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Fri, 18 Dec 2026 09:04:30 +0000
Subject: [PATCH v7 1/7] dt-bindings: power: rockchip: Add RK3572 power
 domains
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-add-board-ok3572-c-pmdomain-v7-1-716d4a7448d3@qq.com>
References: <20261218-add-board-ok3572-c-pmdomain-v7-0-716d4a7448d3@qq.com>
In-Reply-To: <20261218-add-board-ok3572-c-pmdomain-v7-0-716d4a7448d3@qq.com>
To: Ulf Hansson <ulfh@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Elaine Zhang <zhangqing@rock-chips.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Lina Iyer <lina.iyer@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-pm@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Cunhao Lu <1579567540@qq.com>, Finley Xiao <finley.xiao@rock-chips.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797584699; l=2881;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=Yz8++0jJEyM6jpRaxaYzUUyKYLMJsbJ8sMwDcbfL7LA=;
 b=WEFComfIZOW8HHBDLtZdAgsyBqz+0iBNxWZ0VwGogPOj8bqbjm8UZys+MRk69LKoTI9WbwAV0
 qkLmsbVBSwXAiIbj3RRoXYmbOabds35UFLrIfZwAybzdRXjRZjdbhOZ
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Finley Xiao <finley.xiao@rock-chips.com>

Describe the RK3572 power controller and define its 14 power-domain IDs.
Require the system GRF phandle used to check firmware shift-ready status.

Signed-off-by: Finley Xiao <finley.xiao@rock-chips.com>
Signed-off-by: Cunhao Lu <1579567540@qq.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Heiko Stuebner <heiko@sntech.de>
---
Changes in v4:
- Describe the system GRF register as firmware shift-ready status.
---
 .../bindings/power/rockchip,power-controller.yaml  | 17 ++++++++++++
 .../power/rockchip,rk3572-power-controller.h       | 30 ++++++++++++++++++++++
 2 files changed, 47 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/rockchip,power-controller.yaml b/Documentation/devicetree/bindings/power/rockchip,power-controller.yaml
index b41db576f95d..fbf3e0ab4cd9 100644
--- a/Documentation/devicetree/bindings/power/rockchip,power-controller.yaml
+++ b/Documentation/devicetree/bindings/power/rockchip,power-controller.yaml
@@ -43,6 +43,7 @@ properties:
       - rockchip,rk3528-power-controller
       - rockchip,rk3562-power-controller
       - rockchip,rk3568-power-controller
+      - rockchip,rk3572-power-controller
       - rockchip,rk3576-power-controller
       - rockchip,rk3588-power-controller
       - rockchip,rv1126-power-controller
@@ -57,6 +58,22 @@ properties:
   "#size-cells":
     const: 0
 
+  rockchip,grf:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: System GRF with firmware shift-ready status.
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: rockchip,rk3572-power-controller
+    then:
+      required:
+        - rockchip,grf
+    else:
+      properties:
+        rockchip,grf: false
+
 required:
   - compatible
   - "#power-domain-cells"
diff --git a/include/dt-bindings/power/rockchip,rk3572-power-controller.h b/include/dt-bindings/power/rockchip,rk3572-power-controller.h
new file mode 100644
index 000000000000..c2316fa859df
--- /dev/null
+++ b/include/dt-bindings/power/rockchip,rk3572-power-controller.h
@@ -0,0 +1,30 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR MIT) */
+/*
+ * Copyright (c) 2026 Rockchip Electronics Co., Ltd.
+ * Author: Finley Xiao <finley.xiao@rock-chips.com>
+ */
+
+#ifndef __DT_BINDINGS_POWER_RK3572_POWER_CONTROLLER_H__
+#define __DT_BINDINGS_POWER_RK3572_POWER_CONTROLLER_H__
+
+/* VD_NPU */
+#define RK3572_PD_NPU		0
+
+/* VD_GPU */
+#define RK3572_PD_GPU		1
+
+/* VD_LOGIC */
+#define RK3572_PD_NVM0		2
+#define RK3572_PD_NVM1		3
+#define RK3572_PD_DSMC		4
+#define RK3572_PD_PHP		5
+#define RK3572_PD_AUDIO		6
+#define RK3572_PD_IMG		7
+#define RK3572_PD_VDEC		8
+#define RK3572_PD_VI		9
+#define RK3572_PD_VENC		10
+#define RK3572_PD_VO		11
+#define RK3572_PD_VOP		12
+#define RK3572_PD_VOP_PRE	13
+
+#endif

-- 
2.53.0



