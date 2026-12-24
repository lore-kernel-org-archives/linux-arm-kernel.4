Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2740D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 13:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZdDzo20R;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=UJ8A0UtB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UOrNUSTakEp1KF6V5LxLDZgcBiYkn+M/757M5VubhLs=; b=ZdDzo20Rhvk5mx
	2+j2yAXpG4tcLi6CbZ0iwwFQYUoMHQdf6mU6xr4iOFJdjf2PVkMQaFEerkdOVMTf7sNpHDb80g9Fh
	E6bJVNd+jhf2THbWQi1zUURXzIlBQBi1LezXUNlMpG1i1Ha8LorPHP9ZZqDfaFURFUrTFciskHVFY
	+/ByywokrpJxoIAyMePtsS2jXY86XPoixt4MbFjiwwEnHiaYbdHO1PBOHOJ32+CC9sDRTNQTOnK+V
	49glyRvQpFXJbXvkeJ9IqMexkk4nYKPWuIc5hGrrEQaxhzBBSpcWNSWRzpkTakWpBJ1RmeyIoBuON
	HSWEW6iXGAZznq6YJzeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiXh-0000000FAlV-05WW;
	Thu, 24 Dec 2026 13:07:37 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiXP-0000000FATJ-0jxG
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 13:07:20 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so1767478f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 05:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1798117637; x=1798722437; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UOrNUSTakEp1KF6V5LxLDZgcBiYkn+M/757M5VubhLs=;
        b=UJ8A0UtB5vpEEUk2+vL+PofrZEdR0n+/VB05VyG+2SBOlOmdDJVrcRgV1rYhGrpjLm
         nX7WCh76xzbj8mIo+OOQc6AMOChmGBPWvI63GiFgB9Vp1uO4lRqv6SavPpC1wnmQf9sy
         hcnGMyhpNEpI8tLc9IYiGvdB5plrSAotCDMNmDoFReHmxL90Bwn4g9zsFWzbR3xeo2Jc
         eVejlNX1cWk6W5Usmq0r9PqzfMKwCMxcZtuqyFF+BB5hLJuI5E2IW7hPeXIe0rV0k6L+
         PHGrSrgVBpm9SCAfVLdFsZsP2VCFuCfzVUytUctnrKsL6n1ctevxF6Sst7AJ0URSo2Dd
         ALxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117637; x=1798722437;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UOrNUSTakEp1KF6V5LxLDZgcBiYkn+M/757M5VubhLs=;
        b=QQuFPTxxMb9ibmSKF7sPubpwitaKiOsQ8Epbjc/8i64ccKUdqvB8m2DEYtFndZdtbA
         /45D6VCxDFVy5J3IvJHgqe/LFVdsIT9HfHEDs0lpQkusOE3qQFgp20ltZ+s00zRfn25H
         sHGIvVJQ4kx7kVvWG8APJpzTesK2shqUw+qo0TF96Mtee3g1XKaCKUJMs5Fgk8p9aujC
         otSaPL57lBdo/UBwXmp+NB1Pqv32dPgefOSXuwnE74o/wUgl7Ux3p4zml2QGxbdfEJo0
         UIE5AK/5id9++OMnws16pYA406UJ1MCWgEhU/4DFWHXCNxLqXQamAQCCrLlvArT+qRWJ
         8RWg==
X-Forwarded-Encrypted: i=1; AL+hErEX9GEJp0Uo4iX4AEwoyrKX1BLPZPeE1OeNy8Pv4BoKyJKPzpwlQzmLqJJxG38aoTbb+7S7yV5e/kQ5Xn/owP6i@lists.infradead.org
X-Gm-Message-State: AB4q+uHbsslhFTdY1AtGJhEsRKc6ItfhQD8+y97gj70ZOxYRsyEfxAaF
	+Nlmyh+TnL+CLURC8iuOpcfLSYmpwVHymMaf72LXSiwMdt6z6G84vhg6mNtcR+WJRgc=
X-Gm-Gg: AZFdTZdk/ueAnAUXpmiZRiaQunU5bkPKP7F11MSp3i3NqaNwjDSPI2Z1KYryjubbhz8
	qNQ/fbE+np6++ISGgoBNfApKPBISktmvVxz8tT0TY8Ul0lXcWTnr7UYrfvRQolMgdhA7CUemJhC
	wK3yug3wJPy3be8PdjGF6iA86U/vMv/GNboEson081klPpNxSTIuxs2Nqkvt/1E+81ljIQJ7w5F
	O6C9roXr3g+ziJerRa8BFkr7IUFCAUhShqoNP0cp2C6kFSyXOAUdkCxgHe7w5IO9isD2v14KaMH
	hf8yJpcV4xUPCh5XYcDyVqYABxkF19qhIP2VMWOkkZXzinmxQuzZ3LfLBCzuXpk/efJ/4chpfUg
	AMMBgpbX10+B3x7hNkkFsOZrkY9hqZ/bhvCub81y674C8ufNj+TG57gF3vUf4wNlmAP99gP8taf
	uqIo3mYCo/+b9fX7U6QS2Z+QPhKxEcSJy0ThIk/jYJOHkArN7vGdR8hirYuqTTDiX1UbtFH8b0V
	k5WeBiXCULz3bKCkbb2/OraXIN48l+ut6XwsEClalv1ofX2GWeFL4jK3Ldu7dgO8J/LKEZXpgfq
	Ts1mvvje8Z1Z/MTb2egz3AHMQ8LcLKr0lQTD9Xqpjk9yGoxjgMLi/QRXT+M2Tfg8xqzdXNk/PHM
	1w54XlB8zfBsJ
X-Received: by 2002:a05:6000:4283:b0:4e9:2d8a:31ff with SMTP id ffacd0b85a97d-4effbcc8640mr14498160f8f.25.1798117637290;
        Thu, 24 Dec 2026 05:07:17 -0800 (PST)
Received: from alchark-surface.localdomain ([5.194.92.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm15678455f8f.7.2026.12.24.05.07.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:07:17 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 24 Dec 2026 17:06:50 +0400
Subject: [PATCH 5/6] arm64: dts: rockchip: Add HDMI PHY supplies to RK3576
 EVB2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-rk3576-hdmi-supplies-v1-5-de2670cf7eb9@flipper.net>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=729; i=alchark@flipper.net;
 h=from:subject:message-id; bh=d21QaPM3uPRoqI4HQvIXbsgxVEz2xpUmDZzxU3Z3nsY=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTrSryZ9KDSK0krL/Zwy5/4x/dn+Tw802IvVWKx1Smf9
 ZbkmjLDjoksDGJcDJZiiixzvy2xnWrEN2uXh8dXmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 0EjHWMeIgYtTAKY6pZ3hv/9a/s7ft3sPb3A3+aXd96/8XfhR9Tm9SseufC0XW2yQO4OR4W2PUWy
 t3dfpF5kc2I2VOxnatul7be8KsHrawJ+luPEKAwA=
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_050719_228583_9725A52B 
X-CRM114-Status: UNSURE (   9.47  )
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

The HDMI/eDP TX PHY on RK3576 EVB2 is powered from vdda0v75_hdmi_s0
(0.75V) and vcca_1v8_s0 (1.8V). Describe these supplies.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dts b/arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dts
index dfc756d5ec5e..ecd55c5d93c1 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dts
@@ -398,6 +398,8 @@ &hdmi_sound {
 };
 
 &hdptxphy {
+	avdd-0v75-supply = <&vdda0v75_hdmi_s0>;
+	vddio-1v8-supply = <&vcca_1v8_s0>;
 	status = "okay";
 };
 

-- 
2.56.1


