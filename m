Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C80F6606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 22:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dIY8GRgI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prjetvDf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kIrPHXTzOylCJz7qP/hzDartCXJypTN6d588gKlFSNQ=; b=dIY8GRgI5Gx66OueMPn4t1X7ln
	5taQFUpbdQF2foxyFYRIgEcUiozLLTeHjtYgP3Y74gjgEuGvAgPunwaV/RUnv8k04oY4eyHOqrJjt
	nrr0sK2z0rJuxuisHka52xpqOoY6KPycKkGIXbaYssC07tMUnDmc+O+/VyGEzk5eSlXYuQ7sdyqMH
	IvOjfGxfqI64wOi4TcedEKvKo9+XrRoIi3vMXtFtewpB1WBtD7HPKk9DCcTogy/rr5yuPy9jYkEqg
	Uf0DXeIE79iGi/nXNckK1SoIKMtoN/Naawktb4R0//RC2LH9Ld15+kAFUJlkB6pwIdc3Gy8/Pws7O
	xQ7Tslog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9HM-000000026ty-2t13;
	Fri, 11 Dec 2026 22:39:52 +0000
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9Gp-000000026q0-0Soz
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 22:39:50 +0000
Received: by mail-pj1-x1030.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso837142a91.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 14:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797028758; x=1797633558; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kIrPHXTzOylCJz7qP/hzDartCXJypTN6d588gKlFSNQ=;
        b=prjetvDfZFzbZy3c6I68ikoDKhE3+3x/IBy5wBG35QJ/GOAdBDyQhsNGdZjfXRksJ+
         a+d0p3MaRcGI86GGyIiuTcTdKtowpp5shQD4RQ4dFW9KSonrK/5CEh5GPOqqjPkCKwN6
         yBKdmAZfKHafA5Y7n14rBoykzKQAV9WJf4uHOEteMlrhDS4+nJTzthLCmd5XlRfkTXMj
         DjwGR3DtWzbFxGin3GKfJf8TQRpHxbVcOisHKpquuXNnwI+0W+QdZ7qPD4iS4b6bWLsT
         vYy9atMbn2JD/4qsIvemutEoUuVKpDEBG6ab9YCV78v6LuqJ62pSYmOdRih+BjyYnkIK
         exmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028758; x=1797633558;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kIrPHXTzOylCJz7qP/hzDartCXJypTN6d588gKlFSNQ=;
        b=z+tnyKMWzo3gAMnSbquyhB4PUq93H/VtDCPK+J0wz2o5cboZp4AI+bs3jMj2ZqQsn3
         xT/hQnQ0JxG4/lgxpw/wN/PQGz2ZYUOXf0XKxY9oi1ro8xJXtvW2OVAxzVdZ74hRgwzx
         kADQD84K8AqpbiRCJd46yEsTkxNkuMRgm7NNU9bwl/w+RPUkVEOnt+xKXErMv9qL7P84
         YNSOuH0ZTFCzPgD6jdKNwT3wIrKDRYz/RJKZj/obY23sx17+ym6gYw1oN4XVPqkKm1eB
         slF51kn5LTTwwDUDiJhQkDUqr3OKMAdcj+JaxXyIJ0llqPITzQYzkSCODqyU8xoJiIAk
         yhVg==
X-Forwarded-Encrypted: i=1; AL+hErHxfXdCFggiJFVzR+S7mH06MNq9rUd5NpKIt1JY5sGK5KcXNzZe2Egb9T+bUpoD8b1raT7llhnclFCWEyEmbtn8@lists.infradead.org
X-Gm-Message-State: AB4q+uEfuF3VZPCKZGzjSSUWDYNJnhtTE0L1amc8GnVHvFfFpfwPFiHf
	n1Rqh8KuG9REVWGd8DnA8CdevHaEEwfoc/HvlFil2d8Ct4yVYVThiGMy
X-Gm-Gg: AZFdTZebZ5f6c4YUnMrz+QKLUzdi4JAMShh6ThFq1zFScadj0Vfpc9px/NIjxSTCzb0
	9XXZifNxQp/nV3YL89qQ+MWSv4l097ENAEEWpT2N600nEPSbzPCUmNzXSIUts0zEQN+5ssFf8py
	ePBcP9uSZC7532o+62E8fhf45A53LwUwCkMNNDBqHybSSHLPZSriznqZGT7u0eSSH34XfMnSQc9
	WVYEiPt2EWY4FB/LMpSiSwcHLWmVAxBV7yy54DyW7BVbnx81Ty3oj+QYLXM97v3qhlJY3OvfAy7
	+p0NnHo776FKjP8QQlaOeoy+6NTX7j3zXv6RMIJ/zRYGR3qpmgmjXFBiLTsWxgwvWHKCEHzzPHy
	SvaY+7oGEF0gL5XT+iNe1q6WK+2C3x7YVes41Vr5vEuvlNzmFpOxNa9vowhmCsbVNx6c7yEr7LA
	+RY6ZkuYRpPwZwYc2XI653zdIMVwiQfaZN9o75yfEuko0LOmO2Tu/CwCLZzkvphv4xkKX3ovPsV
	+e/N7UkU9YF/3aNDDTC1MrY6yKtAJ4/G+ORtaKx8rgLdzaeoNRyE7X2SYGcSmFeVAYuPkBiWsrZ
	/rR8jkhJHIsUac16xefkNbHUF5Am0bCh5Lo7PdfW6BtvC14FJz5mroJB
X-Received: by 2002:a17:90b:2d48:b0:3b4:bef:9bc7 with SMTP id 98e67ed59e1d1-3b8ba1c732bmr3398756a91.7.1797028758058;
        Fri, 11 Dec 2026 14:39:18 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bedf0949sm5537475a91.2.2026.12.11.14.39.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:39:17 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: linux-watchdog@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wei Xu <xuwei5@hisilicon.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 0/4] watchdog: histb: Add HiSilicon STB watchdog driver
Date: Sat, 12 Dec 2026 06:38:43 +0800
Message-ID: <20261211223853.1543818-1-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_143919_144590_B7665082 
X-CRM114-Status: GOOD (  10.69  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The watchdog integrated on HiSilicon STB SoCs reuses the register layout
of sp805, but deviates from the standard sp805 in several ways that make
the existing sp805 driver unusable on these SoCs. Add a dedicated
platform driver to handle these SoC-specific semantics natively without
regressing generic SP805 users.

v3:
 - drop "hisilicon,histb-wdt" and corresponding descriptions in Kconfig
 - reorder node properties in DT binding
v2: https://lore.kernel.org/r/20261124012755.328774-1-mmyangfl@gmail.com
 - fix issues reported by sashiko
v1: https://lore.kernel.org/r/20261122065549.3265519-1-mmyangfl@gmail.com

David Yang (4):
  dt-bindings: watchdog: hisilicon,hi3798cv200-wdt: Add HiSilicon STB
    watchdog
  watchdog: histb: Add HiSilicon STB watchdog driver
  arm64: dts: hisilicon: hi3798cv200: Add watchdog node
  MAINTAINERS: Add HiSilicon STB drivers entry

 .../watchdog/hisilicon,hi3798cv200-wdt.yaml   |  52 +++
 MAINTAINERS                                   |   8 +
 .../arm64/boot/dts/hisilicon/hi3798cv200.dtsi |   8 +
 drivers/watchdog/Kconfig                      |   8 +
 drivers/watchdog/Makefile                     |   1 +
 drivers/watchdog/histb_wdt.c                  | 305 ++++++++++++++++++
 6 files changed, 382 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wdt.yaml
 create mode 100644 drivers/watchdog/histb_wdt.c

-- 
2.53.0


