Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B548606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 08:26:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LdvPadDv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJZssycq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=; b=LdvPadDvU1YVyh
	Pe09W94jqHwFusUZKNVk+ZvOsEriKLXYJCZQ80evd/heEwrHM16sGTLqthjRHO7k/Z1dBZgckmqjj
	9E9HhJ2xd0QIj2NFPeJbDBT0EtjtXLqQkyHIVelUl3QYOwrLBJEcohXycWxyB6DP5rDCfLSPksw09
	WbYjvZ1isuIyjzmErax279PWYxSwm7G8VD6S2YfSrM5yB4mF2EgJDrA7BXH+iA2/X6f3gibQnvzEb
	HMxX31fnra/+EG2rqTkv08B7wWBxCZF+Ka6/SPJpXg4ZFZ93uEerh9GV15PSvnqkxpxjjW5bE7Hpj
	xgXwVcTADVUrzdzKeTpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIRL-00000002gvm-3hfl;
	Sat, 12 Dec 2026 08:26:47 +0000
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIRF-00000002gsA-47rs
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 08:26:43 +0000
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so1201195a91.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 00:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797064001; x=1797668801; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=;
        b=CJZssycqi3R5L5OR4gEL45lqzzFcRgXNNVW+KGSJMl8fj4BUgup405hdBcA2v9gXdP
         5PYa6WjBDLh+lyl0oM5IZONZks24KYGK9QK4Se8UbAnu4wXSHi+IOzhHfYUPASD8lg/S
         HHhy9rH0rt4zYGk8BBRS9YuqJ7JawXTocefPWB+H6UnAyTZbDxd3guLpFQn8FCXmtfhN
         EpbLWb+sXRej3oyfTHgyOzcR61mueE2LBA01E9QJfNHyHTJZj3455kmIfC4PHOGPAfA2
         4AYqQ0zNlT0ouM3A9wVVwMyDrmdK3aIpYXZn5wda5nGPU4Dn6holzol+gYpkWAz400Is
         exKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797064001; x=1797668801;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=;
        b=zf43kpP2uGBEya8GXS5zCnUUyyTZ0ILIZ7hKyFdt67eT7jEa9PHp6/2wWzBD/HJuqX
         lw3IlX15i6Ds7eWAm/eeqszPgJu1QcyC93VssjPCEgWrbZMZ7tp3miwnDgkKosDKTOkC
         kTJtfx/+8Co8p13C9AXCEZuVs0OqnN7CRqCIeasSX3D488eucqIZ1tzoHkcLSsFU5JDd
         V5QI6ro4BQSvGAQkng2l/WAtM2fHn9n4l3VYB033mC/iJz4FI81nYevry6gp/SIySsun
         pZ6XJ03d5L4yZ6ML4sfVounkE2tbowBJf9w+qvAxb0bAM4jmmSgUWAsdYFBRskjE3T+w
         uutA==
X-Forwarded-Encrypted: i=1; AL+hErHtsE2nIe94V3RHeQdTj//GMNvLULptor4z3cRjisi/pxz12zQj2FEFU5uVEQ6JIh0KK79xcx+dN1ZWQGijPBAq@lists.infradead.org
X-Gm-Message-State: AB4q+uE2IAsPWhsOtMoAaqKPSuemqrnYWUfwpG+R+Gy2Ar5EyJtnWyMC
	VfxwYE1KiVlm+TpqBDWue0DmUCzgaon4M1NPT76sob6/wdn4+wtgJhOl
X-Gm-Gg: AZFdTZeg259cxltITFaWgj8GaWkWoXac/rkjZAX3sjHcCV2EDjmZVUpl0qLY/ePYZKh
	G7WpdjayUbpNsu6sA+yYWlWXZbBwYS+qK5PAWT6n64O9jarhRWe+9OJA7p1n2x+la+VGMPi58h8
	HjVEe6pmb5JNaNDJpBSMLuhRl+L93Sb6cJJIC+vkKthLo79ZbAQDDno1tdC/6Of0l5iN49XPyMd
	VlCG/UGMnUHD2b2V3d6IROoxwComQGnaIE7BxTct2eW2y0lO97YFzTYtcoMQIkSHThyXzwKpupP
	ceON3lbH0C9mSovtodn+MEkfCWSXALcv0n7hcXJAm6I3sM7a/bfcA8g2rkWKu/+YWFRm8U+0teB
	FoQXXz/BkPbXp+lKLp9qx2I/XU39NnBmLrVCgm3YjFXdwu+CZnb+hNvyTFd34Q3bOroX8ibtMkU
	BAYzH+WkENwcamlKpCQIgCNTIklmMOVuq48rOJWnOHIqr4769R1dg0pU5biLHrzmngCHbBFxdPU
	un5SLcMupsz6URjFET7VVPPbIpxtwrNpFLOzczFpWvpGt3kiHFly1aWoYr1GhL/H+WWFW34r0mb
	idU0DO/qKCWxxvGphvFdyuDgIPO4og3H+pgG2ya1f8QiRoVnAo5EPqX3GSWXVIzGWeZtcICafMk
	ibm+LtPb5/+i+PjYjy+WmGjd9/QIEGNrpFQSAOBXG
X-Received: by 2002:a17:90b:5246:b0:3b3:b453:2453 with SMTP id 98e67ed59e1d1-3b8ea018310mr189344a91.37.1797064001084;
        Sat, 12 Dec 2026 00:26:41 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cabc9sm4125160a91.2.2026.12.12.00.26.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:26:40 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v5 1/3] dt-bindings: vendor-prefixes: Add Meibeike
Date: Sat, 12 Dec 2026 16:26:27 +0800
Message-ID: <20261212082629.81478-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212082629.81478-1-jerrysteve1101@gmail.com>
References: <20261212082629.81478-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_002642_048846_02EB3CCB 
X-CRM114-Status: UNSURE (   8.53  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the "meibeike" vendor prefix for Shenzhen Meibeike Technology
Co., Ltd., a company that develops and trades electronic, smart home
and cloud computing hardware and software.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 20a3b24319c4..c27ebf581947 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1069,6 +1069,8 @@ patternProperties:
     description: Medion AG
   "^megachips,.*":
     description: MegaChips
+  "^meibeike,.*":
+    description: Shenzhen Meibeike Technology Co., Ltd.
   "^mele,.*":
     description: Shenzhen MeLE Digital Technology Ltd.
   "^melexis,.*":

