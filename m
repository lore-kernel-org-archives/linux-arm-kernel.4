Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE5D1606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 13:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=se2ASVVU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ll/0cplE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=; b=se2ASVVU2JbowS
	p3Nz7Y/icoieinbwL3MIyL4AilWhBEyR9/64bF8MP2pjnhuFNj8V94WFB6wkuSUzSAEPb3GfEUeLW
	JY9+5zeRf0dsE/CjIFpg1QjPAH1ox6s5PqiQLq65tlavGXJEHV1N/H0+Nz/snS5hMAr7C1kO9If83
	1JFH57dqD/ErYQ04mUj8KuWiZ73IUygCPn7YbKEIhOKfB4bSUFWSk/Yb4pzK+dzAi1HcLsXm6lqsO
	bwcY1AkPwEeU7LSLCRicC5mEp8mGcP0tabmT2bp2ShiG9PzP1C8jGwE0n6J+w1iR6AMxzOsf1/D7k
	C26c84epLKp/YhHTxRuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavbe-000000098Dy-1TiU;
	Tue, 08 Dec 2026 13:51:46 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavZq-000000097Qb-0zct
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 13:49:58 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so44592565e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 05:49:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737792; x=1797342592; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
        b=ll/0cplE0iPuQmmNpP9wB6mq+Vl6GLXRpHq8ERY4nuXxAebUNZgXL6HhhV6XPWFrPe
         eBcAaGkCqWizrkgqixlO6l1sRIQxrcbmSj4AxVE4nV3QRY9FrGpEJPn8cUkgKTAMkMgo
         nikOVzSefpHQl2v6tWCBTx1gAV7vH1lI6/bAxY2AZilA07qkLDvp1ssFUA1UzUkGvQU7
         W8oXAafGl22DSUggph79lPTIJqaOoQQFUcWwmr98eLEDfp51CNvPF6JjzFPTxoydF4IZ
         h0Y+laOU9qJ7myi1PYh9D3h/Jz0Oir2pLY3F0zNBMWERvFCCdEzbiQj4w08Z5P5+odo/
         P7ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737792; x=1797342592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
        b=PPHt1eicAv4eM6AsBP82DQaX1f5bDouWvZyXDSFPxJOhXdk/2OCVFxFlPhu+/q1++6
         n/WhsAkiVAtyMJqjNhmhiFPDmOclj0icVDJK9NIdwiTaJv/wdgbNS4WBTQjgcrHSyXgH
         bRXkJ1uQTv0LjTYGzsL5B9e4rRiOK8ByYqkI/KQppzRKuOkM/DjshxvihvP05OnFf76V
         GrK6l5N5MaTC1l50CSn8GHN0MzXBZSs6LFG+eUss7diLnLAgvJftaNS/cm2fFJi/KSZ8
         1SM/eWw4uKVdEjLWutRhWlSek1wmJMILvN7S+0sgZv5fRA7+uyVpVqRAPO1A0QBQ8RWg
         amgA==
X-Forwarded-Encrypted: i=1; AL+hErHL/rh6sYU2WTLxD1T2q5++BFeQhi64/r1uuuHlTpMXOavsJAuzSNVqiwNa4d22DvFdVBi5TZcNGinbCUhulkMR@lists.infradead.org
X-Gm-Message-State: APuU4Z+O2usQnVTcAAjV0loQfhY4ekDUlO3MRB1JovJS02jIdmtQ2fiN
	l64IAxOcimjKNvOMoYzLjSJwJhSCZsWs/SkRJwmarX+IopDJbfOVcHzb
X-Gm-Gg: AZFdTZcnmjVRIzlurcaqx0iT5m2OCu0V4INIDnndHBmLB36ftbnqGap5pS6VYE8yeD8
	AHDm0SQYS8kUMfeiLaprpQSLNV3nOb99NeVNgyRC9rrm9pM8togJCX4Bxst7L16kzYvynWoXI73
	dy4zwnoooPMXCW7HAk7SR4molieK85XeOeE3j7/oQREAcqGjXXibh4daWVUFvf5hyt6sQbqDWx4
	s4jFytwMnYxmTRvbFhWzIa1Z6RwqdiIpddMRY9A56EiMjNV+o6eCny+m5kdbetX+jiqFySmgADf
	UDDk4Ep4HONtm3BnUQAdC343fDQCCftJLTafILoMOx1A7eD5cpL6VWeoMaY+ltBWt+FzUE6+e/8
	e/4TndZA0FEVYWLHKJMIzo5pnJ1fd2ugvIGZHTVxzqxF8BhTQ3tLli1RE/WL3EjkWHO7AjMbVos
	ns+wKaObuxzxLhbeAhXHLfgABopAJZDzM1X00RenY4+RQdvLQjzPbJFM77AbVHB1Ip7FMKQ9XS/
	WkkRoYkvvRaFnM763NlNur1xBQ+wEof1xnO4aMq1mPbfltv0X9L0CEiDdJCEIbsPVbSPGvH3Yms
	ACcBNGrbRkSwDle9tjsviFGuaO2jsrx1duPw/Pbk+0KbPOi+UdcbWh9UjmdZ2cN3w6z9RQCKTzV
	fZ/tCclA0HF9jVTfcZg==
X-Received: by 2002:a05:600c:848d:b0:4bb:694e:496c with SMTP id 5b1f17b1804b1-4bbeb8ae760mr259866225e9.22.1796737792555;
        Tue, 08 Dec 2026 05:49:52 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm65540335e9.1.2026.12.08.05.49.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:49:52 -0800 (PST)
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
Subject: [PATCH net-next v24 11/15] MAINTAINERS: add myself as PCS subsystem maintainer
Date: Tue,  8 Dec 2026 14:49:05 +0100
Message-ID: <20261208134922.236684-12-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208134922.236684-1-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_054954_394844_A3D0C5E5 
X-CRM114-Status: GOOD (  10.56  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

List all the files of the Ethernet PCS subsystem and add myself as
maintainer.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index bfa5a7248973..a642823993c3 100644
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


