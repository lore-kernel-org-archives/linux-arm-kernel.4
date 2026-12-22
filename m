Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4824A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 12:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eUgYoM1y;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fE7dgnZL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=v0vuG/uq23pmnkTAywnIgzUxjUhj/85E87OU2eN5lOE=; b=eUgYoM1yTgHwku
	oUNFie/IhZNAzO5cCW0Zt1gmsUEtOYbvJ7k6xA98Ue5HDtp1m7RCaWjCW+knTY8o+mhWShqHopFND
	Jx650FPtcXSnYRIBAYKc3K0NC/ZHF+tWH8qkV8a+NIQPnSUfIZk8ZjKFD7lDtWANGJhY15mpmHBuL
	B++ezAqNdFAkmC5zumInn3Gk2WkS3ODNlI8RYGRb4lWSbH9xrsqP16helfF22SCzpgP4Q7LXJF9P2
	jBSarbpoBPl/P2oEY22HTbeOQmdvdxEZ/52d1KFQy/19WbcY/d131RCT/yATsy1tVvB+8YJg/WYnt
	3zlpxg6vUhZP6EmRWcTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz4T-0000000Ae6S-3W9E;
	Tue, 22 Dec 2026 12:34:25 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz43-0000000AdRi-4692
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 12:34:01 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso5769605e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 04:33:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942838; x=1798547638; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v0vuG/uq23pmnkTAywnIgzUxjUhj/85E87OU2eN5lOE=;
        b=fE7dgnZLz937lOWLC4nWeDLtOh8DZDI8MNjTsLAUcFie+COPHeAPH68hOtKrCZEum0
         UrpKv5apjkEuQkgusLbCCR+lw9AXHRgOx70T+9uPYy7YOWXMieOifXJ6xU8bjRHX0YUc
         7vuWOr09SagNEHW5vn9gHZhyxsbZsEscInKLrIaCSYgftW5xI3XGU6UF59/zJ9HPIzat
         aNPi3Zk5z8eGcthwLgoAWfxBoH3KMFIyfGUleopKKHf3EPQnoI0IOwUqF5FTFQYD0rRy
         uNll9+ptaC9eJqtjJNB+NqaYbBW3kTObiWr2ooeo9Nmfi0YPC/ibIDsyFTC9b20miDhF
         8k5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942838; x=1798547638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v0vuG/uq23pmnkTAywnIgzUxjUhj/85E87OU2eN5lOE=;
        b=fdtc02DBAc+E0eb9lTPAMdppElwZDXo/oFwjZ3//qqtdBMdOVUobRXi0TNqmqN1iaQ
         NmA4J2pbxKQSMOC/dPGNMNhS9ET41AzXd6v9Ahv/T/8BwV3zLpDTWIEOMvGN7FxEeFnu
         Ygj0INhUYJI+tSNwHLSpD4Ru2Ore8pCsrGNsgX4+6GVt14qY0iLcSwZKTdCwaaGZNYxL
         BcK4pIaqopaUvACaihOjVoxjU/ynIvkvtubOhe0+Xqx/qvx02nL06aJEAci4UDFfPpQp
         7qF0knRpbD4Zs8AXfwF1dVXHabj3MzO1kOvbrpZ6zmFaL7nEjYDKVu4xVFw+J9vH78mz
         8X+Q==
X-Forwarded-Encrypted: i=1; AL+hErEquDWP09D8ndc0i9qf5ngk01ZkPgwv4v061YgjqntcMoMnOpOKKcjSBwiSwCGsLu/MkPGUndo+Xo30+Ce0EXvC@lists.infradead.org
X-Gm-Message-State: AB4q+uFHvlhNXUZqbA35Z2dXR98h00tQ0BpzggierEHjGUEQ91ZWFfC7
	+IONyoxrSZeogs8/IVt29uq/mPGbATgrlCdzIdXHO9cA4r96OlsB9RJp
X-Gm-Gg: AZFdTZcrvlZMZTDqiuyWu28Ey2La/i0So/Fv59801j8D4MuispNfQRosq9GLsOKZfzd
	LaN2gNmxGgPaVwaFn7GMy6yzWnQ3slLZlwDffAHEjCKFtYMknb6bZaect65apos6BW6HL1Z3tgf
	fhYDwAehDChI4ebyacK/cHgRSqvENSmF6XF4tb3v8jp8WUuJUIS+s+iSEHXkhOHSVC+haDGLlHV
	Ad1xUji+/v9HXS6UxgQyAj1pTly4SXdCE3Pi5cYGLTiX+3TqW5Z502XzjbHrryvYnoyYy4Tk9Gx
	EPMFRfvWjyhiuwYfJk55ERwS0DxzbzILgjA+TyP3y38hBbOam+EasiGs/mPcAfcf4Yffq6I3vpP
	GbJintuP1p965be8iSQBPPLosCohR0x+zovYnedT9cj44BlBJULhhqYEl1tB8SPGvi/PmwthW+F
	SKJ23rko/K8J4fLeZ+ixk3Opcz/9i3UhNkmPGz23WDwihhNa+a+7v2Cko6QikyxvQGq4CGtGrP7
	x6eIbycMCnsIaBi2kPqdHyAuwQqajHUarnoYy1kLWFJkbqNQBMQhx44uNEaC+02dPNfaGOqS/d+
	zX9yPkbZRJ8IQAgDictbiRyzhTO1WHw1Wt5jDIVzU01Eg8sHHCW/Y42ResVwmu5kpf064/L71ZZ
	NReFdTO+VCUbNmq2YAKbm
X-Received: by 2002:a05:600c:4e45:b0:4bd:c09f:8d76 with SMTP id 5b1f17b1804b1-4bdcf8d6febmr37003655e9.24.1797942838231;
        Tue, 22 Dec 2026 04:33:58 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm266809355e9.14.2026.12.22.04.33.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:57 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v12 04/05] dt-bindings: iommu: rockchip: Add the rockchip,rk3568-npu-iommu compatible
Date: Tue, 22 Dec 2026 13:33:53 +0100
Message-Id: <20261222123354.89289-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123354.89289-1-midgy971@gmail.com>
References: <20261222123354.89289-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_043400_072428_B12F3D52 
X-CRM114-Status: GOOD (  10.96  )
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
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
index 6ce41d11f..e8832710d 100644
--- a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
@@ -23,6 +23,9 @@ properties:
       - enum:
           - rockchip,iommu
           - rockchip,rk3568-iommu
+          # NPU/ISP MMUs are an earlier revision whose page walkers fetch
+          # DTE/PT through a 32-bit bus
+          - rockchip,rk3568-npu-iommu
       - items:
           - enum:
               - rockchip,rk3576-iommu
-- 
2.39.5


