Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97623606A683
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 12:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0M4W0E8g;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kjREBKUL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=d5h20Jz65kf3ag8HEPfLO1Ob/0JSbhx/iF5iqsZRPhg=; b=0M4W0E8gOupdzZ3+NTjk+1RajF
	b8OHoZaS0GFJfvJljSnRIFaMKPQ7gfQ67pyAKB7fjjA+ZLpyTGy0HaGi5CHmmAp7wB2MPidF+kPcC
	9K9+IXHLakLKDoBwkSoXDq7wzD/iXU09jTSzm5CRrtPypUgEUeLSHYIcjxbI73SUi2ezdcjaaJ/bx
	WadxDaseSp2V8mZv2MEdnxydh1NeOnBaR92m085AlVEZQP8i5dOGIg23XTptPLJ1xLeyhVvRESSU1
	1Laj+QCrT6MvymfXX50qYSER4THgRWoFbflu333VNuZQiJm/MPYn6+tBWbN9e7DcYnb3LsEQKL+tu
	HjW0tXvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZofg-00000002OKs-2CTQ;
	Sat, 05 Dec 2026 12:15:20 +0000
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZofc-00000002OJg-3A6j
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 12:15:19 +0000
Received: by mail-pg1-x52b.google.com with SMTP id 41be03b00d2f7-ccca948203aso1088003a12.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 04:15:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796472915; x=1797077715; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d5h20Jz65kf3ag8HEPfLO1Ob/0JSbhx/iF5iqsZRPhg=;
        b=kjREBKUL7ucRPYtwEmyRN907QCZY+k9JRbWtYoEr6IEaLFYr3zv+ZOKfRwyGPs0W3F
         728h0jpM6Bh8tpOwUGsbwiOBsngEYOyrvGi9FiPi7WMdpOVCghcwYvmqv70Enk6BkrTU
         6aJIQyrO/eeq6IJ3H57nkSm+KXUcsLlFkaTQ0aznvXJmi1y0kmLj/Iwe5bDaEVpC8nCW
         B8L0K8ROEKobjyqxOPMgnwbb9YJgsw3471h8CLVQJ4wRdGu2+CXP3QO6fz8vrw4RMcTs
         PBZmc2WuaO1rzyFjSTIh03NdYJILzJpRZusZ5ut1gBQFneTCm6VGkPHG35jZ3iUJV0eA
         JPPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796472915; x=1797077715;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d5h20Jz65kf3ag8HEPfLO1Ob/0JSbhx/iF5iqsZRPhg=;
        b=xa6UnE7f/RpcJQ7hSbwJucH6zvY+fR0est0mtLNWJUyhgnvVGMEWHuczox2hWNrvMb
         sNuujgiLfMv2/OMmt/2+WD7cxj5ambWSA2DToREuxBABuprx8gq+L1w/hRZldsbRf/2i
         PoFMdswHeasqKEQF1xyFpUkH8Le2UHRK3IlyqZ5b2YCWzJcZyg82kQvEjOKJGOjoPdkb
         fJ6FJWxAuJrbomxdJdP/kBXFzCrGXO9f8TCHZ9DJRDXO2FGQcT/RjhIlJKryQ0Sd0QEP
         8CzBRsek1QeNfl2aQaSjK6r2OgI3AGXJ2JHljHd1hVKGANbpwnyRuzhV4nGC1G1prTmo
         +ZUg==
X-Forwarded-Encrypted: i=1; AL+hErGq5YHRNodticI2DMKv2K1cNDHA5sfE7R4/i20ipL+Ktrcq6HiyYODvgtZ/odYIduryAigHr0yMHhK/53sCeOa0@lists.infradead.org
X-Gm-Message-State: APuU4Z+baNB1WIyi98BBvge1wO3KzDP+OFsuF946PwbIBOj+tqZqCBi/
	QmA8o5vpGVFqJ77hB8FfYhX+3Ku3vrQPmimkV/7xB7ob8U518gX9Z1RJ
X-Gm-Gg: AZFdTZfogWVsMysFwupsoAX22/VOm9NmqpvGbM5v4q7FPI1h+0ujYFDA8J+WU1GdQeF
	r5vqJLIEcoUjdU5enR0OBXdmJNE+8XWIJY4jazfauFupLimkwqYcu151dUpdWe+Aem8UhgRXAxF
	USwR7l9vsXTVsxLF0TtDSf92yqRqZGNbSy8j1cuKikcnVMVrxZq2NATDmq7/J+Po6+a7iazpgHU
	vRzLJUb2I7yL5AyYAcT+Q3aC7Emw2Hp10lN3BkzMY/HzUYByUzGV9EjO3kcap9OCLG9/ZU+CCxq
	47BU0EP/3WNkrSEZG5rSO5O1BHRjbv9VU28aZjQ987W9I+9IX13wgmzWJqrCVGV1l98eN09CjPW
	CvltXVwQZm8kO53fkR8Zfo02V/6UqjWZHWWBNoSY1C7ntIiQgwnGBtniJFbiUDJW9+LBPp2OFL8
	LhqjmST28juCFlTO/2bPwatX5DOelXX+0BjPoMChe3R4okZtzgUOaSpg0RyYP5/uFcNOfmtiW2L
	UXSmC0f3IXlrfrZ13wSJQaFhz70WS2EniSmCAxHvV8f4tXeXYtSBgk9qJVZ8li405LC5LCaZ9ov
	5oQl3LqtdGFkTTS9+8Z2wzzXhJJwAxM+cmBGxiw=
X-Received: by 2002:a05:6a20:431a:b0:3fb:a69:848c with SMTP id adf61e73a8af0-41562919195mr5188344637.63.1796472915474;
        Sat, 05 Dec 2026 04:15:15 -0800 (PST)
Received: from arch.localdomain ([152.175.35.13])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e81c0sm2769609a12.26.2026.12.05.04.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 04:15:14 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 0/3] arm64: dts: rockchip: Add Meibeike BeikeYun P1 support
Date: Sat,  5 Dec 2026 20:15:04 +0800
Message-ID: <20261205121507.52434-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_041516_833361_AFD257D8 
X-CRM114-Status: GOOD (  10.68  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the BeikeYun P1, an RK3328 based set-top
box from Shenzhen Meibeike Technology Co., Ltd.

The first two patches add the Meibeike vendor prefix and the board
compatible string, the last one adds a device tree based on unifreq's
out-of-tree Linux v6.18 tree, reworked to follow mainline bindings and
conventions.

Jun Yan (3):
  dt-bindings: vendor-prefixes: Add Meibeike
  dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
  arm64: dts: rockchip: rk3328: Add Meibeike BeikeYun P1

 .../devicetree/bindings/arm/rockchip.yaml     |   5 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 .../boot/dts/rockchip/rk3328-beikeyun-p1.dts  | 257 ++++++++++++++++++
 3 files changed, 264 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts


