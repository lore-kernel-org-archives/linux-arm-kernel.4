Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 104A1606A688
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:37:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aaH/Oy5Z;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRS4RzXM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bJ+eRPvXdVS9JqEeTj6kO17yjmeFeS+fR0QB4iZ/g64=; b=aaH/Oy5ZiyJRmT
	WRx2aSquoK/7NSTfh9TfI/CmUQmyXAg/2V5Ygu/CO26zrytgfSTqfAVuFuC88X86f/CF5cY9uE1SW
	yIq7J+B7GwkATjwJ1QJXFmnMqHGNqqIL7/gDbe+XIGi9MQd/q+hTgEpdxtYWFv/WWig+PPfgQW29H
	PQ28+JPyJAS36sndZMqUZVzj4VZZt5B77gJZRgRS2bDAo1D/Xbd1Ltb364RgiSRv/nrK4Kw7bKHbR
	QeQoERVgTcAOTkEPYAc9hM30PaVVdamePVaDgLWvpRunY+NnclnN/TsjYSUp/8NT/ndeOQ8wB/EtK
	OktnyCT0mvZjzNJ5/D8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJjL-0000000CTY4-3RnE;
	Wed, 09 Dec 2026 15:37:19 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJj0-0000000CTFQ-0PEg
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:37:00 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so8278405e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 07:36:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830615; x=1797435415; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bJ+eRPvXdVS9JqEeTj6kO17yjmeFeS+fR0QB4iZ/g64=;
        b=SRS4RzXMLCgvKxTGxzDbvl0w3hKzN4LrFB/ld/BkoQ1D2QivnZDzeDAxK0sHc9PcEu
         9G2D2jMV1/6dUVs8auHJwClJooXjT3RIRr9LGSKgXSEbVDnnE9958PzkSTHB1MyEfopI
         a2qBGvBxTe88WoeElaMu20STcMTC8PpPWX1GigQCcHJn10S+N6n78GTCtMKK3MjL5XnF
         f1teVJ9ONIkgP+Nzdsa2g6j1Qdtrf0gj8QBt88huDxNl4/kTpSLwFBCK/g8Wq4SuHnYo
         5UXhsX4HMMUoNpIfmi3SQhxHFAJlyO4W0mLJb6Dm+Fs6HB4o8Oa1/3pJd2d4Bj7X8mYE
         t4Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830615; x=1797435415;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bJ+eRPvXdVS9JqEeTj6kO17yjmeFeS+fR0QB4iZ/g64=;
        b=RrU2pxumdYEXhbZqRqARi77o1BPW/jmjHbH9JAkqPGZdXnx4qVedtpFpaJnWDr1QfT
         0ZqQXNTuKR5+xikT/5TjOaYy+3npeTLI3xHztwETbXMaK7emNpzAzlkeyYn+Y3qNqgda
         Vql+mOOU1tlpJwyO7yMQmtmQKvRYhc2skf7gvpovg+CqcdHj02bh9MnHcwA96/AqDYGA
         hCfGUscKmbWXHAKPip/8QvVeT+dRjYkRlWUhsewx8XacN3mX4z7arx6oaz0h7WqkQzZ7
         /sPHC1nzo2poXPHAPdbrjP/+32EWUkJKNIZS2BSboVMDi9WY4p3ewaBmyJOKGXsYO9tx
         Q2Mw==
X-Forwarded-Encrypted: i=1; AL+hErE5VsS8Nk8LVq0xikc/IZMphdleVdfotoya7mArgguzyb9hA3otZUFtnneIp8bjYiWfiI/2AAVlkwFQF4sTuXPK@lists.infradead.org
X-Gm-Message-State: APuU4Z/FE3dpoQSXk8iZVMjS6kcrO+qKKwQOwEzqWMQQVITWq3B8p0iC
	y58oiKfgSsfeRIAR894ySY8G4p02ztQbYxtztfcssVp2FwGZ+gHuT1NR
X-Gm-Gg: AZFdTZd0LBt9pQnZO2iXzklQRN/DjWjDkPT09aB8xsMqFjU5cEBZoSCLkMuyg6qt+hn
	Emb/Lw6wvHVQ6WhU/OEYFT3TqVbOHNFUlDzvdys8u7SbqA2zrS8eATSZWiFOfuj5o3jrywsjnOP
	cVhNAnj0MSrOO6jpCNUCsGavWIdhn1uq7BUm4J0VLHk+HD8/h6q/gBkadX7BfYIJd+qvgJIQ2yD
	OjxmckPnlwAquZQqdMwTgmmkRyjGNeRP1AR94/tOa+WDrW9SMKW0tJV8iap7p2p6K0625C4vLZ5
	myVoNUdaIFOuSfWBb4f6/y4U0tobX1xFEBox84QQXZFU16VoL0C0rBEQb5WbBDd0C47e6a2lIlm
	b4e6GDwYqSRPvEZ+k+H+w+CeV44GHBO0G2hh0ZDmKZ8BYxISr9EtwQze3MzByNXQimYFFwe+oqO
	+3MEMDDPViffLG8yxPnN+y/iFd0LqRPzcHhaa/ou5ubhUz766XFcBHTUiYDJVJbsXupsWU/q8Be
	co/uGDLRIXtOzfdGQ3NyD4ZjauyX5NnM0pAZF/eHwx9kt264wwxNRa/TKpCK9j0V4oS2RZ6KUwe
	CX0ITls0Y/x/+Pu/2ZB1GLU7+fWpkhT9167pSA1nJVePOppMSP3jpRxZEqR1NbLHlEOW/fUgLTj
	oJM3Qb3Ls0thG7Qvxt9PFYjEFHbFwn+ybWF4wNLQJqXIDRS6HQpLDRbzyUEmu3PhWiQrzc2Fzom
	kFG+wiHiVveoQA
X-Received: by 2002:a05:600c:524f:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bc0ed53394mr60173625e9.26.1796830615283;
        Wed, 09 Dec 2026 07:36:55 -0800 (PST)
Received: from cypher.home.roving-it.com ([2001:8b0:fb11:0:3889:86e0:d449:e2e1])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc0f2468cfsm55783625e9.5.2026.12.09.07.36.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:36:54 -0800 (PST)
From: Peter Robinson <pbrobinson@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>
Cc: Peter Robinson <pbrobinson@gmail.com>
Subject: [PATCH 6/7] t-bindings: arm: bcm2835: Document the Raspberry Pi 500
Date: Wed,  9 Dec 2026 15:36:26 +0000
Message-ID: <20261209153639.727669-7-pbrobinson@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209153639.727669-1-pbrobinson@gmail.com>
References: <20261209153639.727669-1-pbrobinson@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_073659_002210_2FEA3EC8 
X-CRM114-Status: UNSURE (   9.58  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Raspberry Pi 500 is a Raspberry Pi 5 built into a keyboard. It uses
the D0 stepping of the BCM2712.

Signed-off-by: Peter Robinson <pbrobinson@gmail.com>
---
 Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml b/Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml
index 7ad6583f7fae0..45b635d915bc0 100644
--- a/Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml
+++ b/Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml
@@ -33,6 +33,7 @@ properties:
         items:
           - enum:
               - raspberrypi,5-model-b-d0
+              - raspberrypi,500
           - const: brcm,bcm2712-d0
 
       - description: BCM2835 based Boards
-- 
2.56.1


