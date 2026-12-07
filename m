Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5CEC606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 08:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XHBZaAaZ;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=o92YA6bG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nSffooCsibj+Mn0m0oS7uO1vqivHQ7DYTdfr/3/FqKY=; b=XHBZaAaZkw39el
	6s4hHtIY+vifjk9Jd0Y8Z4hptWIdWv36TkQCo/Xv9ba7DuquJuondiwCSYFQGUcVQgU3EwAyqkg2u
	VLC51yDM1V8v3SIlQ/2Scl7I0v6ZHz+s440zE29RzNM1DDupWCBaU31g6XEe2roFGJdwnTo7blVb0
	R3SZq5qwU3H2irJX1P3zDCH3qFPuij0dn1+e7rNWLEp0H+NKmVLLOj7jH71/d1+pxK6YgCAULtpOq
	4NaAR8WfktyI7zUL3YSXZG/Ny2apROFnl3OE42xjFT2/Y//gq3oiBGd+F+ixml/bNWuCsIl0/8WKk
	46GfG2qBXfnYX0tr92AA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUZ3-000000051NE-3NwJ;
	Mon, 07 Dec 2026 08:59:17 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUYz-000000051Kt-3rTm
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 08:59:15 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-48e09aa5264so1893458f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 00:59:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1796633952; x=1797238752; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nSffooCsibj+Mn0m0oS7uO1vqivHQ7DYTdfr/3/FqKY=;
        b=o92YA6bG507v4uQCHYDAaqhKiEJx00h6CDIL3nZxzwyywbIDyppvr4PfPpBczNqYQY
         3fmmRlVE9aPbGvjr36e00NCu3Kv7QehSUtQUitNQfffe3+9LFFvt7Q+/nkZrm/cthIAp
         1oplGYzHpVO+0H/UtOSme+95VYV0ac5X0c646pCMCtyI6sxIqK6YlojtvT4ynmttAuxp
         UDJCH39qv434cXmLLXU3k8zcoFAujwmMfz/biOFp5MSf3qiKx6VGlEboQurc37pHHD/8
         lZRClplcEbJMZ8JYw77penQPGvMh/nKH3Izfr4M7HDWWaOw1Jnzp7DtSp3E9KB7Rv8yn
         0vhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633952; x=1797238752;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nSffooCsibj+Mn0m0oS7uO1vqivHQ7DYTdfr/3/FqKY=;
        b=MRq5uf3VHRa/Q04MSozOo2hmNIyWU5PiOYYshhoMVDxceu3ACqLlFRv90YJlKmS0IW
         9N9akSpocqUh6BRp2/F5OK/NsSP8VK9WzKOeShiaFOs07jVOAjk3rfB1BfIyuWXXFyGL
         IxyOcA9yBKIvEXAM7C/ruwmOOaThAI7vWOE2DWZeaNf8q1eykQUw9MRKawVPUlLHWvhZ
         +4JeTw1L4ja+LWvYGw8vvL6F7OcO56uDidfptOvIb0ZqX4rAYJnOFkINpwC7CKctRmSA
         SfX/taMjVM3kj9OiiKIcZKosfhIMnlx11ic08E1vkPXA0bgsP6qvYPuXEsvbXC/2FT3U
         cRmg==
X-Forwarded-Encrypted: i=1; AL+hErHXwt6/tfmgMZr+dTxyCaT8L9aafsG8WCelWizMlHwvyXKimZpbJxm+g7wXjWfsehBRvLoh9R8u9xSTKOILxNzj@lists.infradead.org
X-Gm-Message-State: AB4q+uGVYJT2K+f3Yi+tX2Gjkjs/KIljGBr7lxmocp4cibhzvGnEvNrR
	DYF5m1PYmuXEoEJRrno7dkHTpxzlzA2JLD1QLeFMaOrbTbTTxuAIgSCAcxfwT3ZTURk=
X-Gm-Gg: AZFdTZcW8/mQrzTPdk/v8jLMr9oP61hGtVJZ86SPZ0iAasxk8zbbYVtLE418JzIvTk3
	emJsZLhynqo34gVQv9IEF/uMk+bAaia4ORQTXIURyo5Og+c5LS+nTxvxt1QUw3obqPpvMCTTFHn
	/d0Ju9+nLIiz2wp/L1ZtFzCJLf7/L31bgbx8XY5wmG+YzPpv9y5IkUhOdGTe+nI5jlJ3gARqd3B
	kMB/hRdzTqptQ+i3hCSpU8qiO3gMSAtTvsQGXC15XOul+mlaiLNZqMDucmd7i6UtVClxkTj9ULQ
	IuZ9nQbTCPMe3gsilKILjFbb+Znbcf0Dq2yLD1ErPxTubngmLPEdbC2muexQuCz4yp6TUXkm1yU
	eWYOxbOoFyOi+bHgJIoZMwP1HxEtFWd7BvnQd+Sm+yG7XMElEg9miAPoWwOKPVTGm5AjDdw9ofa
	5w2epO1SSThu5ginp4Eu7nVmTTO1y6IIdYoiQv4iDM3I7TZejBRm+vITq7RHzSZtj0hxL2KB67q
	9NM6nY4y6psFrtDdV04xRLRdFUu1EPouRRIuurWw2zgsj8oPRww89TxDP6IVe4mCUEb4IooFEZQ
	VaPLsgQpEXabfORVa6FsOMa4fbLoIz/Xtidj4Ev+FUuPMWtC0s78XFmk1HHk
X-Received: by 2002:a05:6000:45c7:b0:488:88ec:59c3 with SMTP id ffacd0b85a97d-4d1e9b2095cmr13887017f8f.14.1796633952069;
        Mon, 07 Dec 2026 00:59:12 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm22505161f8f.54.2026.12.07.00.59.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:59:11 -0800 (PST)
From: Andrew Gaylard <ag@ffroot.co.za>
To: Qin Jian <qinjian@cqplus1.com>,
	Qin Jian <qinjian@sunmedia.com.cn>,
	soc@kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Andrew Gaylard <ag@ffroot.co.za>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v6 2/6] dt-bindings: arm: sunplus: add Tibbo LTPP3G2 board compatible string
Date: Mon,  7 Dec 2026 10:58:44 +0200
Message-ID: <20261207085848.397481-3-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207085848.397481-1-ag@ffroot.co.za>
References: <20261207085848.397481-1-ag@ffroot.co.za>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_005913_997643_AB789B53 
X-CRM114-Status: UNSURE (   9.36  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add tibbo,ltpp3g2 to the list of compatible boards for the Sunplus
SP7021 SoC binding.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml b/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml
index def7d0cfeb31..8ec006576f74 100644
--- a/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml
+++ b/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml
@@ -9,6 +9,7 @@ title: Sunplus SP7021 Boards
 
 maintainers:
   - qinjian <qinjian@cqplus1.com>
+  - Andrew Gaylard <ag@ffroot.co.za>
 
 description: |
   ARM platforms using Sunplus SP7021, an ARM Cortex A7 (4-cores) based SoC.
@@ -22,6 +23,7 @@ properties:
       - enum:
           - sunplus,sp7021-achip
           - sunplus,sp7021-demo-v3
+          - tibbo,ltpp3g2
       - const: sunplus,sp7021
 
 additionalProperties: true
-- 
2.53.0


