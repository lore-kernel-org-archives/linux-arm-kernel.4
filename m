Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEEBC606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 13:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gVhEIEtl;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=JNMm6HmW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DABGI8Es1p3JEmP0mtel/5uNRJN1yvvnTI0hWeGhJWQ=; b=gVhEIEtlLI4RDe
	rxzmsxPvXOYNJNfgu5C654NezC3HzvGp1rETHiXPJ1t3R1DTzYsPgEVSfKV1w0yXWQiGN/8wUUfOQ
	njVX8HgP2j2OfzvWPzfLCfq9T/6PJIe2o6DFxVI/FHoKhUjsIraqXzVnG0FrfdHy031DZsucbzo9v
	b6/2nFvgLUmRqvjFRxRuJ+OqhmeH9QpLUipwJBmya0KcX7MNUzY1iQ5xrDVmeByWfC7G1PUfY+uoY
	7zPDFwaB2rDuTFLUMglSBPvhjpBF6jvMIKq7zB3ZngC4yLfdt8FtU3Zd7Q4G73iAJcgfcrellaowB
	CIAB6nZGmygHmEv2nGrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiXi-0000000FAnf-1yoM;
	Thu, 24 Dec 2026 13:07:38 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiXS-0000000FAWt-3RkQ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 13:07:24 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so2343259f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 05:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1798117641; x=1798722441; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DABGI8Es1p3JEmP0mtel/5uNRJN1yvvnTI0hWeGhJWQ=;
        b=JNMm6HmWJeg6IIvdBRjZnpGmMzqXg2bPCGcLYje/bdglEVn0HejPSIUAHKIJlw/BtQ
         Ric88YQ7KTROQ7hks8gJRy+FuJ5er6KWvtAyWsb7ZLlgdPDfqs60uFxx5U2Epf0S8dpO
         9loXz5sP/kKo4gjQcotSJ4/sf96+lV9ZJdkPHgxnBA7Z6clHb1vKg9m+tRMFDbdURrTM
         1sij8uGYkNFPYNa4WNMXAkEh1XV+PgkUaBF0pnTTFBMr8lVz4ZJiHBObllT/d5ZFVsyX
         eQI7/lQE7Bpcho+obeO2aGIm2vOoR+mtafVwKqKv+JUimdlr5dyXuxMq1FBBN3qO7uLb
         Y9NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117641; x=1798722441;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DABGI8Es1p3JEmP0mtel/5uNRJN1yvvnTI0hWeGhJWQ=;
        b=Bog+T6i7lfIbjS+Uz8itRpxM54maQsayPAyiDTvQcpedFF4Ky9oiIjZnihxKzp2gtQ
         TNLM/EzCme3xBwBvAjpkVvTNLLCyzTzvPFW16LMqaI798lPB7Lf/4tczAECpweTJl20I
         c8b5g2NLT1RE2kfa5pLySsVCQCmMHEBrLRPmjvST8EepPuOUv8ijP8GXEtW4z4G3ijBY
         d6BGmemnra0r/H/G52Acfv/vhm9/FkRBh3AGyfmpVEH33xFb1OWottRFzrBBpuDl+57D
         Zp6ZaoD0UqtvibRwcZEra/AeGU87iwigZjVTZn+rQrSMo0iYOYHuUES8+ANxPSGzcyrj
         kG0w==
X-Forwarded-Encrypted: i=1; AL+hErENRwS3jGQJpEOdadPgaWvwKJbK13ZVbR9ZmC/ZU41BL9eh8JhRYx0NSEbBWuVvc9STHJH8xlvBnKmmvaxLOH8x@lists.infradead.org
X-Gm-Message-State: AB4q+uHcHuNJ83GyA7XHVIpotQ5b8B8RzyHdVIBpQF3KeODgZyTBSygu
	+Hu2yi8wlOXFQBxqzKpfFFbzeYEnW9goOJL7DRRId71orJTZq4x6YuqJwmopysvt950=
X-Gm-Gg: AZFdTZcBjxnKuCza+rDj4dPC8FNdzwIjsXcnC+bvosV/vr6JUVm9E030tdN9Vlsy394
	HuD1s3QJZUIDJdvlfY366CJj8q2bbqwnCp1MbGiZ243lph38pCJlRmPcZ+EJUXxznPJVudpp9j/
	XbI10YnsnuSlmy4cP3+vXrk9X4RBk4o5UzAjxwXq5Qk/ieybte+Ic/WIPI6des3T3VM4LTYrTgc
	8LfUF4FqvD9K7R10iAUCvIlMrfx0Gg5AxoMtIrgK6lFqd/it9RmfOMcQ+eLgDcRYE7o9k1poMeg
	hHHBAk0uMDYswlgdHq35RvZLbrvr57bEQFepmigG4G2GOhphthAl9HF1SSRQDbv9rXPT8wNnj8f
	D9KWZ8LdvZDnSW6PWt0RPQz6XcfCtK2V6FG0p4Tcx5ymrD/akOLn6E8YHklZGnts4js0FHyYdXK
	XxoDbo6gvSuqUv9JgADtfTbn0/6Nxi2ACgexxNfSJJpRVwT5+QWtt1WdJlATZuUXL50N6zjRAkY
	t72yUlOMitljeS6lNnsCq1/OBYZ5vCTv466WWkcBa0IJ0jnTQPQ8kxve6mZY3WDKKKx4/VYW9Vu
	+ebAAK9uEdj4ep0l5CaJUd58NFmQHxZwXftLQWXwjynAaYmvO37OYHRkMgEFtZ94NQzy
X-Received: by 2002:a05:6000:248a:b0:4f1:3f79:2dd0 with SMTP id ffacd0b85a97d-4f13f792edamr9923957f8f.18.1798117641284;
        Thu, 24 Dec 2026 05:07:21 -0800 (PST)
Received: from alchark-surface.localdomain ([5.194.92.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm15678455f8f.7.2026.12.24.05.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:07:21 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 24 Dec 2026 17:06:51 +0400
Subject: [PATCH 6/6] arm64: dts: rockchip: Add HDMI PHY supplies to Khadas
 Edge 2L
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-rk3576-hdmi-supplies-v1-6-de2670cf7eb9@flipper.net>
References: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
In-Reply-To: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=762; i=alchark@flipper.net;
 h=from:subject:message-id; bh=ZiVt8PM/ELqo/w4R1MMCRa8t8E9icAvDhGRzvRZx38M=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTrSrwpTYhsmLD1weX++EC2XQ1nl9Zd6RWQ9audI/5EV
 eDmQ7+1HRNZGMS4GCzFFFnmfltiO9WIb9YuD4+vMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 oZGOsY4RAxenAEx1cxsjw6ylq/cXlS85XPkt9acIyyXlzq9VzNnGubPi94UeSXRh/M7IMHnupQX
 Tngo/PHe3QiCtKV7xwtdQkymah/9/Xnm8S/zcKyYA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_050722_891374_799E8A62 
X-CRM114-Status: UNSURE (   9.55  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The HDMI/eDP TX PHY on Khadas Edge 2L is powered from vdda0v75_hdmi_s0
(0.75V) and vcca_1v8_s0 (1.8V). Describe these supplies.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dts b/arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dts
index 3121a0ba7c7c..41829ccedc7d 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dts
@@ -139,6 +139,8 @@ &hdmi_sound {
 };
 
 &hdptxphy {
+	avdd-0v75-supply = <&vdda0v75_hdmi_s0>;
+	vddio-1v8-supply = <&vcca_1v8_s0>;
 	status = "okay";
 };
 

-- 
2.56.1


