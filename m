Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F85606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 08:26:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jt6Ir4/m;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCllkm+L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iiDlPH1PhPGRsEhW0fCPxIChGVHv6IbviYF35Ijb9nE=; b=Jt6Ir4/mOHhPQT
	NoHceUg45F82ryaig2anvyGqt4c+cqvjfT5j4L0yJ/qTgI3Fdn5LvqwjRlDsxxVsCOQfZeKzzNo9J
	aqseurIL8lWDK6xqp3LvoOlyqjRgGac0kqwAZqNp8WLb0Te6tglRPC3+PxqHAZPR+ypdh0piKdJm9
	+qk+OI1mcEHOjD50p7j1Auv0tJYQjbdYWPIVcHHDbjPhJ0kKrDMgn1lDqrV77/Vswu1GOEStl+Jxf
	0gEgJv1TIHXKdDsPHBfeyNH6ORzeg/mF8zEtA7BM8cCZxU7Rw5UxwBN9977vj7DaRfaZkY46ayrG1
	XM9IRmOz8TRcuQkYlEAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIRR-00000002h17-06oN;
	Sat, 12 Dec 2026 08:26:53 +0000
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIRK-00000002guW-0UBY
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 08:26:48 +0000
Received: by mail-pg1-x529.google.com with SMTP id 41be03b00d2f7-cde84cb8803so684789a12.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 00:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797064005; x=1797668805; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iiDlPH1PhPGRsEhW0fCPxIChGVHv6IbviYF35Ijb9nE=;
        b=QCllkm+L6CHEv7f7ZUrvwwdorpItgd4mKNeyWqSoDlSDN9GLqBC13s5ssMwTTomeID
         S+5uyx/t7EX+XNCOq660ehqsZCmeHL44vStSRpqgnQe0WqCyNmrgXFhOldfv0jnHGkrg
         uvRPZOxk7HW+6m08/xwPFknFRvValEVaWtX4iloKFlt0i3PwNRY/O8U0R5PZSBSOflTa
         mPfGIMi5NPUEDT6Lu1qi3SojqTtqqGMB9dGSkSaKW+DCmcuBHf7ts2GEmtOZiyBS3JYr
         rO+62WLQucKZMQwRw21TxNCKwAj1NBGl7mlfSdgGjCtEW31zOh+4x6BgDR2xF/+jaimp
         q0zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797064005; x=1797668805;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iiDlPH1PhPGRsEhW0fCPxIChGVHv6IbviYF35Ijb9nE=;
        b=xGGKWqfMRLMGUjr454wx2Tze/G9hbBHTJhvg0s5qK1uY3Qr0QbLxN0HDnAIS/aKIva
         2kFazLGo2n8gElYEEuDDM0PRHnDdnql5m7bkJrKNI/i5yGyLyabIPzGykVTncUn4uMRl
         XZ6aV4UZKCy2HuYr3GJOT8oJD4RJDmo8mlWRdbdKhHRkkHrI0+BI33x7UZ82xyQmbVmP
         zagH94yCP9BdNNZDaF57evt8WbUnvxiVpztReLR1AIsTL75+1ZOPS8cWwzAYj7cl1bCY
         u+5h9LW7QCSpX5Q5/ZneX20BL8E4h5RE3jMEwMhid6KhuR65kswzRCsq29Oa0F/Q5QHi
         N+og==
X-Forwarded-Encrypted: i=1; AL+hErH/9AS5tABvErXVGvnT8wEjyzxV3vtWIND8lnfv43Ku3dTiQNcyyKTjdQYVGOZIvFgdL42EJurtRwbxUzLtTqaN@lists.infradead.org
X-Gm-Message-State: AB4q+uGz6afq0dvYXivpUSQvrXloUT3HUMRNnZJkYc4dKpT3MJ9ciB63
	uV7vOoKL48Bsk5ctQLh6iRBMdSQfHx+/xXRNnJz3zuudDrcLI8F0gqwf
X-Gm-Gg: AZFdTZcmEDLFbHS1AVL9ftVZesPnalWWEEnc7ecHbfjrl/apysK0Ahs5N0NrXNRSrbi
	Zz7eG5z642frFu7uB300ZRW/8u2OphSlJEfYix723dUVTNndBoMLh50kqmyZDRblGnlCQoiN55W
	1htnamv6Gxwu4WFSsFCljX+rdIWbPYM2vQCvcqx1zbgOf2UFkArVsceZc77/yxa9+Yjy5/TzK4y
	UATrSq/Npgp6AnZq29S7vvdEkjEKAnww5L8pJ1gP9LgfS2hlDIUsZTNeXxyx1dcEQ6ByfudVevt
	bR4s9rhWHONz6gZ1bPPbifXCyLYj0cpsMtaA+jxZu7sKaSCFf0OIYH4h0VhkCrf5rE0O7eAJjQp
	6j67RSyTK/5H3j6S70rDGT0Z9USPUqoEzycIIhjVtsV6z2GYY/WosOefwEuf6ZYYpUusvoNyLUa
	5xgBm7v3EYnylgTMK3i9mYwEbcNLwjtgmgo+kwiY+G7r16sFs1/yUSMb2/wrddNzirVUw/d7qV0
	QwMfIIOcfPetssb4/0XLryCg1kO6kLzrSfspqPp3JLoXt+PW5GNj3Ifz5w8/+VR3DtMBl92371i
	Qt0o4+RXKgh4r1Y8HcZvx+F1DyihjngIaG+5uACYvnD2bbL/8aAsrLePXlxfh5H/dMIdGiy/YtQ
	1amsJmDicyCsVLNl/2jA=
X-Received: by 2002:a17:90b:3ece:b0:3b3:cb22:72d0 with SMTP id 98e67ed59e1d1-3b8e9fd888cmr206941a91.29.1797064005185;
        Sat, 12 Dec 2026 00:26:45 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cabc9sm4125160a91.2.2026.12.12.00.26.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:26:44 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v5 2/3] dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
Date: Sat, 12 Dec 2026 16:26:28 +0800
Message-ID: <20261212082629.81478-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212082629.81478-1-jerrysteve1101@gmail.com>
References: <20261212082629.81478-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_002646_720032_0E9206AB 
X-CRM114-Status: UNSURE (   8.65  )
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

Document the BeikeYun P1, an RK3328 based set-top box from Meibeike.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a9f196c26f34..5bffb090cfb5 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -904,6 +904,11 @@ properties:
           - const: widora,mangopi-m28k
           - const: rockchip,rk3528
 
+      - description: Meibeike BeikeYun P1
+        items:
+          - const: meibeike,beikeyun-p1
+          - const: rockchip,rk3328
+
       - description: mqmaker MiQi
         items:
           - const: mqmaker,miqi

