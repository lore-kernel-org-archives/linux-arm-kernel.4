Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 166AF606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:36:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ex/NQCI/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vw7aE1cQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YgAS0VzG6AX+u9Z1FRk/Z+rTgiY5oDDso7nWGeXsOyM=; b=Ex/NQCI/eHzg4c
	bV8jXcSXQjTduAgO4Ly7VslFC6u02SDipsJDhIpSJM04TIcvXJBNlDHyL4oJUqOLlsPbABq/rbLj2
	r6G0m51HJJiE96B3nT0A6LHoO0iqKuQmQwMtL2aU2/3qA39KIf7NraemYYJuQk29qgkxHE0w15A08
	yD2ptRDrGTrlrs1Hj8gekKGhd4Hwzedo+Ip2DhHuhLWv9HH8gWTkeiKBbD/zZ9xyYhlWJpWg1yEK1
	pMgdowRmDNHU3/3FJfcjpKlrmJgu5V1Ny9yF09n5frMJTqpcHuOFznb3Gbj/DOCpoaYfwtJrOBB3F
	JF2uJ70LuaBnmmU1P47w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdNL-0000000F1lH-3Xgt;
	Thu, 10 Dec 2026 12:35:55 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdMj-0000000F0mz-1ATu
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:35:22 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1722663f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 04:35:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906115; x=1797510915; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YgAS0VzG6AX+u9Z1FRk/Z+rTgiY5oDDso7nWGeXsOyM=;
        b=Vw7aE1cQnmQez5fiSrX5RfhmrO2XV/DCQAQx5udG+sGXaUv5gebT951RFRCn69fYDu
         t/WMbXgROQ2eXMf8CvmItY6ie0Z/QmERTd1ROALsKqYP7xXLCXhsS4VxHRY9K4+UGOFo
         QDNtQW95iQwWspLEokmNb6/1AJlzu5WeRrgelIUbIOk5dTIMT0Fv2IRIF9d1XKlee7iZ
         54DSFdZmgsXZ6tKH7F/bcaa74j4gbUIcTe73Xw5NqmKnT0bE+35iGbIeV0AnfnwRM6lE
         Wjbeuc4LLcyvBn7VRujYnVDB57soVqgXHAS7xqWlObSCKsKF+zGROhpFVXKNxNmhoETp
         u9yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906115; x=1797510915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YgAS0VzG6AX+u9Z1FRk/Z+rTgiY5oDDso7nWGeXsOyM=;
        b=o4RVdXDQE+/Hfj163pfxDxeS15/cyHejKzYUNoWz96UsZ5q7AAVrgzqvpo8S89UIp/
         jYEZ6TmF3hKraSPiLLG1XfbdnQm8790jMIEo5pTjTX4kObd8CBHXcQHJ/ckbU0AvQAaL
         WFBhc5mqKZsu0UahvCULcW3o9xjKJmmTEDRxCNwHOrMQOD+na0/+j2Yt8Mo9GPvCNtHd
         mWbBy3OjQ70QOt5tLjtmLqRMPEQ88bMwkh0GwMycfMA/7qblGwQVAKq11l/dTs+G8M74
         6QI5svjjyTo/cn9zTMJFPpyQZbaUFRiE9LWv5zOD8O0+yNCs3IJ/Ixq63EdfedjA2BAP
         MNtA==
X-Forwarded-Encrypted: i=1; AL+hErG/eUqAPcIn3D75wk3EQVZxzyqMUuhrKzlWhurntrqfw0V3HRLpiqlerk3CzmhixeM6Uk7FXYBEqvva9VeSM2yv@lists.infradead.org
X-Gm-Message-State: AB4q+uHHweKLuFYbRU6RZB5csuD3Ei8Q7PxPtOfqWRs9krMuNvMM//hE
	GDigjEzoczxXSUGY7fGDn7gEWNu1Fed2I/kyR/to3g+feGlVyjBoLATj
X-Gm-Gg: AZFdTZdMnCj0c0xUk91UZRW1nhgHC2fEU6bgokBvTD/ryUU446A7fhCOit9GcUDE7u5
	gsCjz61d2q68ImQ4T189yaJvf98CmNYg75KLLXg/wEO5JG4XxzaAebzxibLuTDO1pxFHmxCt841
	Fj/oZswfj3WqqEqw9v+s9ntrla1hwEKgYVp7aRkt3oSuPtAMJSOdTzdhcSOKGAH6MFHjRllnGOE
	ZN2gc0J3fSyM3NNuDn0W4EUvLzAqDLLTu5edmcsLb8tRL8XhRvgKf4ve0fFkaxBjEdrY3o2KJJx
	xlnpM0b78hvgwm79Y71EVJGg16ViUZB/82Ta2X8z6jf5sZ8EiLnTdREEES+pYzyNJqqcgr0JThW
	fBaTVc+oMGZUPeMjdwaC+yHB5LPLHP25pwdo90uSLqxA3kGLBYtcPbL+U55fxAI2QiBGjKpdJLm
	0CzgohL3DCOHpZwl+x3McyLUZUq02SYNe1fQ9fOgUxlZYmUkgcxvlIe11563O4LQnEnmcCJX2dX
	83a/JN9Z4c+ZwXadv9mWiwXBlVaHHHwjzJKgh2FMqLdZ1Bm4HJVuq6Ey/v5gTD++yIWy8H8uL4r
	DRTNX9OfkU+bSjIL/PE+qvnMgxxpGJMitckQDr5kIBNxRblqP9yCsD5rqb9RwzhivkLp3bNMT5g
	IUQculCqcYv/usaYt3vUxqGAY1alC/49hBw==
X-Received: by 2002:a05:6000:2586:b0:4dd:f59c:d5af with SMTP id ffacd0b85a97d-4e04cd878a3mr9913558f8f.48.1796906115067;
        Thu, 10 Dec 2026 04:35:15 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e1b6e4e628sm5042867f8f.24.2026.12.10.04.35.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:35:14 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	llvm@lists.linux.dev
Subject: [PATCH RESEND net-next v25 11/15] MAINTAINERS: add myself as PCS subsystem maintainer
Date: Thu, 10 Dec 2026 13:34:38 +0100
Message-ID: <20261210123444.1105789-12-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210123444.1105789-1-ansuelsmth@gmail.com>
References: <20261210123444.1105789-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_043517_353422_883E68E6 
X-CRM114-Status: GOOD (  10.45  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

List all the files of the Ethernet PCS subsystem and add myself as
maintainer.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 70be821a1bb3..ee75f6acc2a8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -10036,6 +10036,15 @@ F:	include/uapi/linux/if_bridge.h
 F:	include/linux/netfilter_bridge/
 F:	net/bridge/
 
+ETHERNET PCS SUBSYSTEM
+M:	Christian Marangi <ansuelsmth@gmail.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/networking/pcs.rst
+F:	drivers/net/pcs/pcs.c
+F:	include/linux/pcs/pcs-provider.h
+F:	include/linux/pcs/pcs.h
+
 ETHERNET PHY LIBRARY
 M:	Andrew Lunn <andrew@lunn.ch>
 M:	Heiner Kallweit <hkallweit1@gmail.com>
-- 
2.55.0


