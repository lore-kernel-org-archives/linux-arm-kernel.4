Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A0D60A2625
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 15:07:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3Ec9+dKp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=nyl.ro header.i=@nyl.ro header.a=rsa-sha256 header.s=default header.b=ejFWDKxO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=j3H0qXofGbhx7LiFAlyyX6LV+mR+tsgW3i5ASw/0Kd8=; b=3Ec9+dKpJJnWsr
	D63v+zFeYDw0gEJUjbfEV9GKCPoxxFcHWNwDpULY23PGeEgKsNVDxNwLX/W9SMJMr3BJ/e31k88c3
	h79IB3jGT5+WxyyD+cO1Zdxqx+fTl0H+ZTepLK2GkmZmwVvXIJAeyyZlzNWHr+WmZ2ouMnLrxLRas
	yV/pTrFDjj6F2tD+eYUFOCqzCPiOUiRL5UEwHnEC6IQFfrI1CkK97Dwa9mEHYRmSwYlac+GgjNVpU
	qtIQzdxn2LCn2qc8iBPF8vJLSjHWLmAzEi7zyC+JkQQ1AJJibqcQt35EpEjt64XU7Qd3bCvm70QK8
	8RnM3Z5Mr6FgVJmBhfrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkPt-0000000FKXb-2SEd;
	Thu, 24 Dec 2026 15:07:41 +0000
Received: from nyl.ro ([81.180.250.69])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkPd-0000000FKS1-1UOJ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 15:07:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nyl.ro;
	s=default; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=j3H0qXofGbhx7LiFAlyyX6LV+mR+tsgW3i5ASw/0Kd8=; b=ejFWDKxOT/+j2cfBwHg3YWoNNU
	EfxtgZ7EkirTeshGUgNJ/IZM3yDDW+cuSnLNNg5WqRtnpsCaN9K8/PwbvVP+IqdeDX8hAM17HxYa+
	6GYa3aX2m1D6rGZxobZNT/lwAKz5ovWeqli0sz+Ka/5/PDCvEzRxFujW8e0sgEBiqB/LcX3wL9+Ja
	J+tp6i+fy0FboiIVLW71VkkhujGgrI2wIcWDWFeiZiqwrO/b0SLCa6rNsX9GRlJp0sulHe8hSfjev
	M+Wyg4puswo1yvpkJPNm7bwRAlTggfiSO72FAWVOcKm3vsZjoyUcmwmFbjDap4CGpku/ewPa1ZgoP
	80hMNaMw==;
Received: from [82.76.49.101] (port=54990 helo=arch-legion)
	by srv.nyl.ro with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <me@nyl.ro>)
	id 1xgkPc-0000000C5PV-2r6K;
	Thu, 24 Dec 2026 17:07:23 +0200
From: Nitescu Ion Laurentiu <me@nyl.ro>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Tomasz Figa <tomasz.figa@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nitescu Ion Laurentiu <me@nyl.ro>
Subject: [PATCH 2/6] dt-bindings: soc: samsung: exynos-pmu: add Exynos2400 compatible
Date: Thu, 24 Dec 2026 17:06:47 +0200
Message-ID: <22cb1dd7e97f06d15744f3c6dfdfa173d2cfd732.1798121855.git.me@nyl.ro>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798121855.git.me@nyl.ro>
References: <cover.1798121855.git.me@nyl.ro>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - srv.nyl.ro
X-AntiAbuse: Original Domain - lists.infradead.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - nyl.ro
X-Get-Message-Sender-Via: srv.nyl.ro: authenticated_id: me@nyl.ro
X-Authenticated-Sender: srv.nyl.ro: me@nyl.ro
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_070725_569596_1D166E09 
X-CRM114-Status: UNSURE (   3.21  )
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the samsung,exynos2400-pmu compatible string alongside
samsung,exynos7-pmu and syscon.

Signed-off-by: Nitescu Ion Laurentiu <me@nyl.ro>
---
 Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml b/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
index 5bd39876e3b3..30ab589042a6 100644
--- a/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
+++ b/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
@@ -33,6 +33,7 @@ properties:
           - enum:
               - axis,artpec9-pmu
               - samsung,exynos2200-pmu
+              - samsung,exynos2400-pmu
               - samsung,exynos7870-pmu
               - samsung,exynos7885-pmu
               - samsung,exynos8890-pmu
-- 
2.56.1


