Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B4C1606A330
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 08:08:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Nf4u1WJ9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMD86/ly
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wqMvfgTgMQN4NgwNhggzns3bLjoj/53H4Juon/HGJhM=; b=Nf4u1WJ9xxf8LV
	p7s7F6mcCgt1yaLd6Orp9vTLFbM3NbDo8syc8hot7ySSZkOPf0eupsp0nZs1/YMoCRqNxQu7Q2nwz
	zf2cZRFiUAdk0u8435/4a0Ml6xqtEW8KzTM90D2TWBVaXXuhzVNYtJpka7orCW/5YRz8keT9q2xnk
	ORmjPXeEI5sNCydUn3Nry5M/9BS+T5hHrGbo5114v4Y/6vXx7tEebDELH84nssidpFEW3Yf82KXbS
	xqoOcpQcf3boHphblPoSqp9EZgBHN8O24O+ONP/AGjmiVkLMZF1LD76YrWtXHxgfThyoYRxcmDJ+C
	lQYH2NxLkayQCInOZfNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCiP-0000000BAnO-2s8F;
	Wed, 09 Dec 2026 08:07:53 +0000
Received: from mail-ed1-x52f.google.com ([2a00:1450:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbChI-0000000BAZ9-0Vy7
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 08:06:45 +0000
Received: by mail-ed1-x52f.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so707406a12.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 00:06:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803593; x=1797408393; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wqMvfgTgMQN4NgwNhggzns3bLjoj/53H4Juon/HGJhM=;
        b=hMD86/lyO0sP0cWxUhXk9ruxqv2qvV6BVbsKjPEw/eTXJzlUXumzyobpsqOAZc8CBa
         SywrZmQ32FCVeHEgX0lL/wnD0cL0bxTs53vD7EDu+hRU2bQCxZ2nF6mf23OIVKanDWUL
         0m/TFI/6+WnmEUqFgQsQ93jVWE+HqrTBedLUb6xHJRLJRK0nfUBmXKRFc+EZHNi6nCeB
         mYDqAcKZFmQOlXGpUhWbe7VbJBcbTkADRdbi/+ebZDgbLhmwlod8rjaYYoQpYTlitfen
         Ns9xKzQR44oVIBystIe72XZF8ysoOW5vokbNm5htpvKF4BmwAY6T/x03irnksSKe7vLb
         Tcxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803593; x=1797408393;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wqMvfgTgMQN4NgwNhggzns3bLjoj/53H4Juon/HGJhM=;
        b=VdKvothS5xFHPXy61ggdbYYESWBBssHkl2qSyYf373w4ICwUrZjmRkQ3UkoCzanHIo
         /crK8fny2OygeYf4s8EC6UUqexLNN5FoHoehbH4oqmA+J0NS1V4l4ub50F4+PELJT1xw
         PThkVXD46AutJKCLWdlZniZ6olZMiTo6oUmHqXkfV1wvsJZP8fgPMW36Ej52cxH2YSfm
         HZxi4CTyhT09Kps0ZRKmWqv27D8LrRyY409AB1ETFF/Ecossj4gRpipJjxrXTXyzBzUN
         ssnfW+MNlATpYD/e8Mpa6IXugzAOKe8+MWT2xz14mJMbB6JOP5ywmY0iBpyjP+6NZo8G
         H3Ew==
X-Gm-Message-State: AB4q+uGN4NBzJ7NFtyxL+aP0gaSXwglv3n4a3/jbWgXTzt8ldIC6MC9H
	dWKMjTbAfdWQYUW9yrVES9rynPdl5v+Fq0iA+PEhuikF3MSlM1bcFdAQcJmGGYFK
X-Gm-Gg: AZFdTZd6gCR50Ha/uJPb4Yg+kJgNM4w6RJrxowRV0EwZs3JoS37s564hHovH52pVwEG
	oPPBD7UxkZ++XycDJ9QGopJ22wVmpx/psEYTLmBRV9xn+Qd2cIKHNHbQPeLTLiNJ39oKb0x5Kas
	b3phI5mzDxCZc/dYpZtjI/IMqYwd8MkVRYryvFrSMsIh577tjyPKbU/manaloSIdxMSZfCUDcWc
	qtwoGGaV0uxtVDjL3qlm4iaqyOFYfUCiwMApabDIfBrKzhppr8iJLdG9HkU318uP8KNkKy1t07X
	UoxEi0Bk383DnzEP8C24ERGL3bqdElvGuiCHu03TmZ7cFIbsBNtLA8vVKe0XEQlp7EZMLxa29wD
	vxJS4PiEoe5DmGOPdUVEASWxEMb5rqrazlvJIDjvkv/R/bIsFihCcv+MA8FgAmBxRamKpX1wFuA
	FM4+XzZnrGfpxSSmCmbxmyNebygSzKksBfBcY4Racp7cz65ZUd3dvKVt+ltAatG0A67Rg8Skkv0
	ol/tDsx3s0f0U6TN5DoylSbkw9pjyBROxyFQP4D2boKfj05uqdI6IdZkXApapbL6qQxgFOPhHy5
	kUn2bdXUuOw9jFcj+lfbLSR5pw==
X-Received: by 2002:a05:6402:2747:b0:6bc:5f9e:cf0c with SMTP id 4fb4d7f45d1cf-6be65dfb3e5mr1039569a12.11.1796803593133;
        Wed, 09 Dec 2026 00:06:33 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6662fb56sm499059a12.11.2026.12.09.00.06.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:06:32 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v3 1/4] dt-bindings: mfd: brcm,twd: Add BCM47622
Date: Wed,  9 Dec 2026 09:06:26 +0100
Message-ID: <20261209080629.24676-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209080629.24676-1-wafgo01@gmail.com>
References: <20261209080629.24676-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_000644_172678_89EDF6AB 
X-CRM114-Status: GOOD (  10.38  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

BCM47622 has the same timer/watchdog block as BCM4908 but a larger
register window (0x100 instead of 0x4c), so it cannot fall back to
brcm,bcm4908-twd.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/mfd/brcm,twd.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/brcm,twd.yaml b/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
index e5136a37b0a3..70d034ef2ff4 100644
--- a/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
+++ b/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
@@ -19,6 +19,7 @@ properties:
   compatible:
     items:
       - enum:
+          - brcm,bcm47622-twd
           - brcm,bcm4908-twd
           - brcm,bcm7038-twd
       - const: simple-mfd
-- 
2.56.1


