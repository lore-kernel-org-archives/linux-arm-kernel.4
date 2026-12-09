Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 361E4606A842
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 19:28:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bo6W7FgI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=AqHOAioO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nX9L8YgK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=; b=Bo6W7FgIM5IYOE
	HX+q+x7s9/GpAwNj6ZMxiYfKQFx21cGp4/UPLkpWY2+AJrWHe4ZdPNrUENgiDJ41IBSm41F889muc
	plaS/xWTE3iqe1I9hAziPBeToJXS2EKpR9tTbhjhpWDMU3ivLONL/xXwgjd0CD58xQoAkHX2CexDT
	hqeswOek/7yxidv4FNlhYUgUt9DdPOrvtgvjBdic9ug3qrHCmde4GdEEXXTu/yUVwbWicEdiGIgfi
	z5uGzEgLfczM54gTvrlrTlcSA6bInabcFsRDf9sZCovC6HmLmIlMjONcMPObQ4uy767QynF7/pX7N
	SYEzvM1SGQH93c/2a1tg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNKL-0000000D7jg-2GPj;
	Wed, 09 Dec 2026 19:27:45 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNJx-0000000D7Ei-23xn
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 09 Dec 2026 19:27:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:
	Content-Type:Content-ID:Content-Description;
	bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=; b=AqHOAioOtpIoHcijbKpLVayxGx
	J10C1TwqsLIFcQ6WubdWNBt94pvtnRf5sJLNSI38ykVZlMOJiVFXi5qs7FKXV3AMDBLS4iIPd9KTa
	VOUU5z/QwX+jkWQFSvZdWhVoMdLdjIbgwFszxYcx3/IEakwjf1KpL7VtkOopaWplykasBs/Cn3HLA
	9BAEVUvRtT/fU5b11DqTFfWdPzjpTCVgQrjfF/6p7xQK/rdNmLWwKpFKomdkvszOHbIvu6eWmrlA+
	BRhaTlBd96uJcyISzB+B9kbPz4DwWqU2OGJAWnGBVd1V6UrTcqErY5PzsVQhGLrjd2jWL+1aXd804
	K2V6RkLg==;
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNJs-000000012Fi-1pmn
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 19:27:19 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso762500f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 11:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844435; x=1797449235; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
        b=nX9L8YgKqMB/FE7r1qoBK5GmBZtPp4aZdIOiYXnY3c4sZV1iKxHJa5W15XVOuN+t9U
         oH3ycNuzl0h595tRmT0BWLahVRT+eO8wpYVWh1huigk0BA3UoSRMMtuMVgTxwpzjRDHd
         t+dSYxrVWxG/dmGLmUf9BrfrZq64WaG68afBfaNcBu5hwYX/V0ggX7iwIRc29wbHrcK5
         5KCrqCRHgMaBbXVkl+Xpn4QuPvh/rnOV5GSjZ5+c2X0bdjWgG9YR9q/Ciogs3FWN0G81
         YcMS46IaWKCXWWOdWgIbc7B52oB0NNDBx01B+3SSQSPmxU/7CX9CMpoLl6jj/ziSW27u
         yXgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844435; x=1797449235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
        b=xxGwBzgMlTC+WMmaaEzlUp0CIziLcmEzSCaUUpqf7PlO+VH3LybPxlHyOCrr6dUoCk
         l5DKzOnrwdyJcMZgvHPMlfPKoVvmtw85DyS/vkhprmYUyfk230YRlYB/4pP7HIFQlG/2
         XPz0ZaW82CGwYMEoXUAOTnWJ3vrgCJirf1wWmYpEjIlW/bTacZJOOEov7KS+g6tGpJNW
         ro68M1R+exzsGq0WEJYR8lFddNMb3TqQdWx4opz1oSpkQ4bNWakBtpdzFmyDw8+KOJmk
         TRsGdNg8tmQIgdGykijRAT86+hZNODD+wXSPVMzaoVttvRbtxuJb0t624H5hre6gR6xN
         cktA==
X-Forwarded-Encrypted: i=1; AL+hErFZuW3hOEN295VoSa56K+NPNbR6x4izHSGlPatJ0uJgtvdHrRd1w33xGYQXJeCUM6N7NxUKfGHH0stO5MRfMxp3@lists.infradead.org
X-Gm-Message-State: AB4q+uHliWwMX3Vv8tPYjG22fyYxk2051/Z5LKkbYSJYyRPfooKgKxaH
	mRngKLKJ4B+ouwzT7z/kaIlFfkb07cc0fqHnASDBYWfFUf1g/MUy7qpu
X-Gm-Gg: AZFdTZe9HBoB528/VvBuWCxAE64ySmCe3ZeZ6H/9hs7JRJjT8nVKAL0TM4rA+ws+LNe
	OzyWtC7+mLCPMArTybJzDVmyjVxG/mDYq7zORrLLB7w/pXSxX9MSyQn/EDtoBpEBocsjCJOE1oy
	qYPjpww4SVAboMgeB2BRH4ZAhg5TOdU6w3nu7sNeAldHMmjwJ3hqBKsYbHVXWaYEDkJ0n2Cxp66
	W4MBG3huopOUzZVDkZvOB2EOg4AtJmZ8uBTYDqojD24WMaDfjx8WfUFKXi0PqTM51901VH94KfP
	5At0epwuCYZKOK3tC8ddgOcbWxy+h3XyqD7azh5DV2F4nAT9p6zXTGKsTA9y7C7kx6MjnJa497v
	nCmmvgUW9kzB+QcPreF8wnHM0jAFtfVqDtRfTS1N2qGNz71o08m5XJfPXZc+DfHogUdOPtn0YAG
	9VR9mR+05Lys/en4D6N5csQv3ZmPdzJjWno+CcgcedE6MUXl6sTwHpZiRkL5934xeOIopIYPq5x
	BIhKyZe6F6oKaoSI8PiD8KO9RAvKVEifeRMz3xJrz1lLlzD2zITcMV3nRh6IrEm9akFyrWcBUmq
	7RswzZXAl2ZIYSTIZsqwP2XSL5O+YcCi0r+MrB9AfQEz3zmnk7IaKl7vPH/Q4EgONs8o4cYrTo6
	55C0pM0M8LPPzisilxAH75k+u+SJe32JN8w==
X-Received: by 2002:a5d:5888:0:b0:4c3:c220:c1a0 with SMTP id ffacd0b85a97d-4e04daef9fbmr6651195f8f.56.1796844434990;
        Wed, 09 Dec 2026 11:27:14 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm8658055f8f.38.2026.12.09.11.27.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:27:14 -0800 (PST)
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
Subject: [PATCH net-next v25 11/15] MAINTAINERS: add myself as PCS subsystem maintainer
Date: Wed,  9 Dec 2026 20:26:35 +0100
Message-ID: <20261209192644.816952-12-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209192644.816952-1-ansuelsmth@gmail.com>
References: <20261209192644.816952-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_192716_402590_156C74AF 
X-CRM114-Status: GOOD (  11.33  )
X-Spam-Score: -0.2 (/)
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


