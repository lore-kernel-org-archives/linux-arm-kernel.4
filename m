Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E41F3606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 10:05:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XPwYzzdN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8Vv3oRhl54y3SgAY0u9sCOhPzhyrqZq5hWLJRPe8cNU=; b=XPwYzzdNW+2wua
	s86xxGIxkJVdndw4z99YR4Ha4IBn/Wd6aLgl4vG/emEd0bE3Aa+Ly5epetXCuXdWW7QmgjhZvJ1it
	GZNe0JsGIIrQMPtn7Ivs3c83lwbdo+/+vfNmsPqaGEMj8fMzyzxZEFHDk3q2Jav9Sa2Wk4vuH9SyE
	dEKqUUdYI/y8IYErJPH5c8Hr5C6uJNiCN4dq0eR4ZhTI8ldaHvYMC114DnZpQcONgcNAiYrrynnqJ
	MaLx+45YoM89ytSSSZ5oWv/XmYbM39MjZDB5/4rFS0siX4xn8+/qpnHRK4lTpNYWfr6v+YWkI62Ie
	64WsEUR6qaai7oeK4+Yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRf-00000004VXB-0zNs;
	Sun, 13 Dec 2026 10:04:43 +0000
Received: from mail-wm1-f41.google.com ([209.85.128.41])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRR-00000004VB9-2iom
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:31 +0000
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so6732135e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 02:04:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156268; x=1797761068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8Vv3oRhl54y3SgAY0u9sCOhPzhyrqZq5hWLJRPe8cNU=;
        b=GZp/0U3E/uzkNHlzeGM7xwEGv24MYopoalRr0bLtWbKIxOau9PXE3N9GNVzgHQtPzK
         83MIIQ0qcyQfgbrcQjvhQANjZzgxrxmlYj/K8Y+paWEYoSNHTzfUugIj6Va2FGch3ijg
         CygZaalDlqFYLcPmDQbzpCPTM89/9iHtUSstFeLbnW3odDACIDfgQDheo1HyW/Vgpnug
         E21wKvk6kMvqZwVDrLo6rACuemyaFjKbvXlf2p8Z46QRbFdyKovMwtcO7BXgZ6ufIEku
         oIJGjweESzYPFzxi69C+HBKPuTgc8nA+8tzRq83/J0O+Tbo5WouUIZy4pa/jXdsw6Rfe
         H1JA==
X-Forwarded-Encrypted: i=1; AL+hErFbiJZSWsbVnhsUkzek+Cvg4pF8UbunaJNnZMLy7vn810b4krEojYVsVZVIRAk/3NddhhOOEsRZi4deII+tVc5s@lists.infradead.org
X-Gm-Message-State: APuU4Z/E1z5GvCj4ZAGYJ4dZefMq8JkByDBHltC3pddSj/AOOHnHqdF+
	kg/eEwTBEWPUDW82JIxZi36dUPfjxNeSBJboZhSL4l0FrHW/yO5dlHPL
X-Gm-Gg: AZFdTZdG+QzHwOxSD43aNmYXMjAMTxgprbkfEqvDdeRR3UNABANlW21ydwDFHgsxFCg
	sBge1bZvPzjgY+40OvCeHge/ANkQLuDoCfdMHkHB29nY5XvCB5ctPaK+PLsZQp4j634dwKo6HQy
	CrQQXP9JkC7+iZMPKnN76CAwEoD5Q2ho/FcYtZWg/8+8bF9E/ZNQ7tRPxU+rdABXu4BMUnd9Eaf
	3GhsLP6YO2MjJELr1RcYjjYY/mM+MKgzZuUr+6edCoLTdABRRpKpQC2mN4Z1KZLLOFHC6L5hEE1
	rZZVMg59XCqJUqEDEErvW88NsbriymNgS7vXODIWTU2RbKKpFiq0c5mK0SjUyDcY4pyvtPLqh7A
	zvVzXkbLt+MK0wmVVe2v4/sHPAV+jH06/MtcNeez9tAJfllP81Wxt3U2C4qF0AC16XzEamcb/FK
	pXF84B2DAZKvETJ65Y9upViPazAED8MVy0vSmUvC/cCiyJsRR5lTgsDzPNVtsRmOArXkCeR8dF+
	eusOFVZEIbtoP5QEfUzuo9LUpdAHHCgEgBHy43bG88fMkL7QDPslgle3GugU55rJk12RdWfmozn
	j4xGkBzc9S77Lhhhii6743XEHJqhvu7TTYwQRTKxky9jKguab0vTltwkx7p4zrt7mY82BBK8uv8
	AAq1GQUJ9mc20tevi+sdDwyQLxYS3mFLQCc6XmUWrU07/Cg==
X-Received: by 2002:a05:600c:870c:b0:4bb:e25c:ea10 with SMTP id 5b1f17b1804b1-4bc350790a1mr65584685e9.32.1797156267737;
        Sun, 13 Dec 2026 02:04:27 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:27 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 02/22] dt-bindings: mfd: syscon: add the Amlogic T7 system and power controllers
Date: Sun, 13 Dec 2026 10:04:01 +0000
Message-ID: <20261213100421.907799-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020429_698733_72E5A355 
X-CRM114-Status: GOOD (  11.68  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the Amlogic T7, two small register blocks hold bits that several
drivers need. The system controller holds the secure enable of the VPU
video encoders. The power controller holds the memory power-down bits
of the power domains, which the secure firmware does not switch.

With no binding for these blocks, a driver that needs one of the bits
has to map the whole block itself, and two drivers then own the same
registers. Document both blocks as syscon devices.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 Documentation/devicetree/bindings/mfd/syscon.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
index c8bf46035913..5b811d0fd832 100644
--- a/Documentation/devicetree/bindings/mfd/syscon.yaml
+++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
@@ -41,6 +41,8 @@ properties:
               - amlogic,meson8b-analog-top
               - amlogic,meson8-pmu
               - amlogic,meson8b-pmu
+              - amlogic,t7-pwrctrl
+              - amlogic,t7-sysctrl
               - apm,merlin-poweroff-mailbox
               - apm,mustang-poweroff-mailbox
               - apm,xgene-csw
-- 
2.56.1


