Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD4E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 13:45:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KYig4uRY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dvXZskMZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8BddDEVScljHnaq1PxE6BSd7avirLr8ELUySiAUvrVg=; b=KYig4uRYk7V1pe
	JTVAbkEOTaV0TQUROMFOmrgvCt3AWbj+E3txJTVEwHl1ANDFUgVGhxY7hScEcronsFFY0awrL73Zc
	6c+/5ztTeZWLjbHqjD9ztUBN/v02wZp/n4VVuzE9k6NKYlf2wykhJ3XAcOhQQGjg5Y0A4+zu5HFki
	w8VVQ7+FjcSv5boYIPoFsetndbyeDYw4cCb2w3Sb8aFhXvcCnphSqmY0hMU+shooegJNM8xBr8p9I
	cGPYx+nsD2ju01jfWdvwjPLwLd4WwX7krM39KDi0nbSgNdg9Ho4TfZ21JAfBuqLdb/xKtr+ILHzUc
	8yLeT1FhIJSVip1liH8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0B3-0000000AnOj-1dUK;
	Tue, 22 Dec 2026 13:45:17 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0Aa-0000000Amh1-4A6i
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 13:44:50 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso7603275e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 05:44:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947087; x=1798551887; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8BddDEVScljHnaq1PxE6BSd7avirLr8ELUySiAUvrVg=;
        b=dvXZskMZLFiRv71OuQXllbtHxknCl9vT2gRhKYA0trjLNWBEC17c6PLA9e3mAewMfs
         GH0Tenih4jQCEtkcXagUpIQ2R/1cEWbkfjKbFEWdkD6PkKOtzcsTtn49vKGxjkpLasHX
         IHJdZ7O+afenojkeAEEYaqL4GufoKVqV6mD8bPrcFEhxyNBSJA9lEN9pzVlXG6l5zo0G
         c8n1IxossJT69J1ykinjNBLnWOcqaFbaWU5rNlbBEeC6K6ln+rgZc43WcX32n5hjSj3k
         OGBq7DES7uNovPKLtv5U2UjV7bfhEAe/U8KtKS026pZG6L/A53cozC5Y+Mtqvk7a1kay
         Mq+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947087; x=1798551887;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8BddDEVScljHnaq1PxE6BSd7avirLr8ELUySiAUvrVg=;
        b=JJDqa4+sBLJJm2P6V3m3v89U/by01K/L6eDbbTYCWfBqyuJ9wq9tIUWk0IztYmQmLX
         25wFLnulCSSxUQUXmWWK7YpyPzpCYJ7sK7wbeiBjwTwO8A+xlE/pvPzPaiLBhd9WIrmt
         SvCIiqcFQi263orkJQ0M3hvNZ07/L9k0U0EYtqQTrJ/WwFciuiyAzkh3/Ham1VjLNC2A
         bWBaGyByQ6L71qHELTF786KuWeh/gOBg2077OxoWBTr8kzZBv6tzivqZJmliXUgL0hsn
         alJ9kbWfViMJcXM366WlJM/SNtIEEpkyFAqt1vIMlDh3qmmJ5J2Vm3NfRiXrpc3VMJJK
         uuGw==
X-Forwarded-Encrypted: i=1; AL+hErEeZrnuLmQW8E2o1BYaTAdnuHmuThsfFzTVaWQNedq5jN2idiO1yHJztWJtg1Z9fCcMjJRu4aHD8nJpLatg5RbE@lists.infradead.org
X-Gm-Message-State: AB4q+uFyXdQqNa8b/ZrS3BcRBSHkzhx1LKWWevfWKAuqagLt72r1avND
	o8hx8PsewapyA+GRMDCeeal7upaOtMH3KPkmj3qgM0kh1eGkqwIJDTpV
X-Gm-Gg: AZFdTZfekGip2eG63uX8FuuId94gbzUxgvM08Gt7wlU1Al625rV6Y37W6Yr8aBhowEK
	bRNjgFZDIrYt4yiS8sGp/zTN2P8GxCKgA0LuDftBb3tNhY6HYyfXnHyK6FVaagtIkd8Lw3JWEsH
	hYCW51XFeNz7vWoaBwtIsOm6Y4Tafe4rHpU9w2z+IqzeMu8sfgUR4RUjHUngwvHgFjN/skLrnx0
	6m7fK8n/VDHSj1iDLOJ0EpSSbuTeMPEIaSzpLtbk5M4B8o0Z/DMufw5j9ny8b1eE87dNW8r+mfU
	n/hWSPvUFqh2hA67JRj2MEW+vEoQ+CYKW6/VLi4lIPUIqvdZt6bdTAf63i7GSMYsUhJJA5tuDP1
	BjYQmkPOjzBbbSvm7jDXGP4x6PK+CY2vqjZbRD0dgbI8wtcaABy0DqzqiXBxGbPZn11CjDv57YX
	wmwsL0O0/VadxmMjm/JIqfMqFs8tRyEbyns4Xl7bX2TvLR4f1vWVj+lUZNqmeGEVyxou+oltaqY
	UPxqAjDxfmG9HeqI7NTqnEPsWH0qZhDNJ4NDFeGXH/g/dMyoHKAcKanCbH6nuN1fNICx5Sw3pIb
	pB3rkfGPAoYepthoVgJbaY9Xk40Ho4+qEwKF/DLp725f/AXjAM73/VhMehvUxCHi8hr/cKzvyZr
	ErhHMKKKcXRqBn43Kfou5
X-Received: by 2002:a05:600c:4c29:b0:4bd:5d98:ad68 with SMTP id 5b1f17b1804b1-4bdccf5d1e3mr47084905e9.14.1797947086920;
        Tue, 22 Dec 2026 05:44:46 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm19280295f8f.58.2026.12.22.05.44.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:46 -0800 (PST)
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
Subject: [PATCH v13 04/05] dt-bindings: iommu: rockchip: Add the rockchip,rk3568-npu-iommu compatible
Date: Tue, 22 Dec 2026 14:44:42 +0100
Message-Id: <20261222134443.120120-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134443.120120-1-midgy971@gmail.com>
References: <20261222134443.120120-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_054449_040561_ADA9F0CD 
X-CRM114-Status: GOOD (  11.59  )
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
 .../devicetree/bindings/iommu/rockchip,iommu.yaml         | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
index 6ce41d11f..9fd818928 100644
--- a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
@@ -23,11 +23,19 @@ properties:
       - enum:
           - rockchip,iommu
           - rockchip,rk3568-iommu
+          # NPU/ISP MMUs are an earlier revision whose page walkers fetch
+          # DTE/PT through a 32-bit bus
+          - rockchip,rk3568-npu-iommu
       - items:
           - enum:
               - rockchip,rk3576-iommu
               - rockchip,rk3588-iommu
           - const: rockchip,rk3568-iommu
+      # NPU MMU with the generic v1 fallback so the node stays bound
+      # even without the rockchip,rk3568-npu-iommu driver entry
+      - items:
+          - const: rockchip,rk3568-npu-iommu
+          - const: rockchip,iommu
 
   reg:
     items:
-- 
2.39.5


