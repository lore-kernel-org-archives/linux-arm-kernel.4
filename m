Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C8C4606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 13:07:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2YLKThRX;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=xu4sw+9m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EY+ngGNHpqRCHoztdLyXs/pWl+tcyD/I3x5/pVOtuP0=; b=2YLKThRXWi2zTa
	ES8qZfF02vp7EnRzmE8IfAQnvdTPHEY2ZidwSwauSZFE7/EbXSbfEwh6OFakbvaNhTWaNHhJ8c/eX
	hp+qJav8wyxLaqKFcRKnq+D6RelNKBkYSkC4YM4Bt5enFR7I0JjOHo/jE8SadaM5CV4JK39rFYPli
	vP7Z+amns9c+V2XUwZLyfujaL1lb/HCVRxk/TwfoA641A8ytK3jlIuyklldcPZ5IRo7ZQMlFdJ5Ny
	/iTDy1BiY/UIdpjceZb9XKDpiEdw9XUueWlAfea1M17EBo+e+DWVvxch8Sf1WrXdyJF13vI7OKB8b
	WTXOsznmwpgpNcZDbzeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiXZ-0000000FAcR-1RED;
	Thu, 24 Dec 2026 13:07:29 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiXL-0000000FAOg-0mis
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 13:07:16 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so1439387f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 05:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1798117633; x=1798722433; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EY+ngGNHpqRCHoztdLyXs/pWl+tcyD/I3x5/pVOtuP0=;
        b=xu4sw+9mneCEpUFINqciBTZjGX8M/wahfPSRwznIONbzKBRv4Zif2O5IQj/edufDNL
         KlJiGKp0xGTen4U4W3AlldP9ZG2xOVeW/HBJD6S1GqTycp2/Be0T3+0z/97znqs78Ujj
         Or0/H4/FTZjVre0vWnoesb6SqvoFR4MyJSbBApwmdGOz4DLbAJHq8gO+DDznxVusUacB
         qTvdNkWNAggsCwycGI/GlAvmh0xsLr/z+TJLS2gs3JMJZiEjVq50BgoPw+Fn5DokNYa8
         /Wh0MwBH3i0NnFuZJnQYkKcMoxPxpq9Fmqov00xQQiG3yyJxxkiKq+BHXjI4yA5kaoie
         Se7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117633; x=1798722433;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EY+ngGNHpqRCHoztdLyXs/pWl+tcyD/I3x5/pVOtuP0=;
        b=NxGCzS0sRYlJDoOS0aLksqrHo7rKnvKuApll55Pg64BLu7rYdiH2RRTL7owR9QQyDd
         uoyLarxC4GRCejMtcKT4TdNFR671npL0kSXQLjOkOMfMYr1JgNZt/0d2NyIQTOY3YUot
         dBVORkhNacTEb3ibiCJDnFbce2eSBOyIwHt4CTB/3YM3B0fusdzeDP3S42uw1uubM/S1
         A7YqKlpZ90Zb8KJk4oVPwannHbxAyuVsJ61SBBpYc/FeyNRSZmrstdrNx4HBDSZQiOVJ
         f07CIc1MuUQ8WIdFNZo24DPTqF+csXUcAVtEY9dTPgbqLFFeFHwaKF7MjMJ+/GGh85YV
         DrPw==
X-Forwarded-Encrypted: i=1; AL+hErHczqaeqt7x6cNcraX39kvZ9waKXNSUIlCWumY9LXX1Nqi9MCYFoBGuSMy0Ui8VkzBmSZuL0abQcrvqQOlAkYxy@lists.infradead.org
X-Gm-Message-State: AB4q+uHylipNMJBJoKtjYMnXY0kUlUcZCNDSTGqD+6pqX/oOH1Xlb+BE
	WwwrBXwsCdq+wv9IZoX5KZ+i7RNoyXO54BbjlmXmz7511ElwNymsM6rIsap3Y/whrn8=
X-Gm-Gg: AZFdTZcSJbvFh3uruP1buQU4sGDBBY9z0ribGIOwe7j/Ps8B6EtAweqOTS7DeB9RazA
	NgSRgp9iMoHVaggJQEccZ1hRil6p1bPrgKZIm8NNisBEdOKjaqmH9PPBKrLfDwRxBCzJAy8Jd/A
	ObzhoRJfIYk4y49ne9hphodT6zScsX3iEOpwEC7nAfZBNcKQLgK3PkCGJ78eFciu2DY8uCzyazQ
	xhZvpqF+APkjDp4BpkJ0fnE+GZOk56TBfGO9q0iDCbvctyNM3x0Cqm10Zq68vKJ4JXYx+dSjv7m
	/e0w7MA4Yr09y4jHoeMD+f2fhCCJitbT86CPoNws/fOxjRL46AuGQ7iPaSEDC5srk00Qnwp+l+N
	5HtXhXPGk4f2ecexiZxNrVwR51pKAg2i9BGMu1aYYnlsXSQlJ/NW+Zt1ItodPlyOfTKZ+gJpWuO
	QVe2VHs+0kY8jUPIwCagblTAyH/btXftjQe8zhvivC8sWPcSpXWcDZpIpvC6n2IvEMI017xgB5l
	rs5am22wS6aboMp/Nk/F6Zp6cuu37KVJX0YxWE2Mvkg00Gamg+gkIdJX2WFdD9wQdf+nH5mOuw3
	bGECGKaaNGd5YXfaERLduQrfj/qKk5PobVBiFYO9AExhbp8p9YW82o7CqQLUgdLl7KM=
X-Received: by 2002:a05:6000:2f86:b0:4eb:b9bb:6c48 with SMTP id ffacd0b85a97d-4effe8b8679mr15535888f8f.33.1798117633274;
        Thu, 24 Dec 2026 05:07:13 -0800 (PST)
Received: from alchark-surface.localdomain ([5.194.92.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm15678455f8f.7.2026.12.24.05.07.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:07:13 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 24 Dec 2026 17:06:49 +0400
Subject: [PATCH 4/6] arm64: dts: rockchip: Add HDMI PHY supplies to RK3576
 EVB1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-rk3576-hdmi-supplies-v1-4-de2670cf7eb9@flipper.net>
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
 h=from:subject:message-id; bh=AyeFRfuoezOh5w7CKsmhdBF/X3mHUwHcYpJxEDHHLUk=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTrSry5/SXFaM3RvOPBywrXn1BmZZ5oOFtafxuDUlD7x
 +VXVk2J6ZjIwiDGxWAppsgy99sS26lGfLN2eXh8hZnDygQyRFqkgQEIWBj4chPzSo10jPRMtQ31
 DI10jHWMGLg4BWCq60wZ/qmn6JXeTou0+fTa3jg+juuzcmHyebnGTd9TL6z45m99W4vhf6RhgpD
 InwXb85aerfD/lykRvHu/0r7zeW8es3K/uZnuywMA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_050715_230221_D8D76832 
X-CRM114-Status: UNSURE (   9.57  )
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

The HDMI/eDP TX PHY on RK3576 EVB1 is powered from vdda0v75_hdmi_s0
(0.75V) and vcca_1v8_s0 (1.8V). Describe these supplies.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dts b/arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dts
index a9b27cdb2dfa..6ffd03771b01 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dts
@@ -410,6 +410,8 @@ &hdmi_sound {
 };
 
 &hdptxphy {
+	avdd-0v75-supply = <&vdda0v75_hdmi_s0>;
+	vddio-1v8-supply = <&vcca_1v8_s0>;
 	status = "okay";
 };
 

-- 
2.56.1


