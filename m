Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A65C606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 13:58:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IYmxix6G;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iCNX8xDI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xGtba9sn49SUFfu+hdhc8gcsHJYsFLVEl48Qb3t9XIw=; b=IYmxix6Gnr0oPz
	jPRO915J2498SVKztWhRRo+ADWOdKk/oTIj12/E5OIveYfTbJXs7zP5UYKcHfqJ0ks7NEubc6eotz
	M0ZgrUEhqKeUxJ5jeCY8rORgTV+looLHXZd10Tih+i4/tBPnqywZ1S18Qh0ucx6fXIn9cq6HVzOzF
	KbFhB6skHNZ1lFrwuYe+nRLhGKkQHvYhU4k8VLoBRtOu6W0CSu9k1O+zJMWd9ANyJX2nA26Onqu22
	pW1fLGCFmnOQanUJ3cu/4oqUWweOM9eKJBuFUUJDfuN8d3EUqFPCr4PKAqDmzhZ+er8vFB5/OaJzg
	34rS3XoNVVUb73wO5v5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpWs-0000000Dx3Q-0J40;
	Wed, 16 Dec 2026 13:58:50 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpWW-0000000DwpY-0V0F
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 13:58:40 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso2999406eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 05:58:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429507; x=1798034307; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xGtba9sn49SUFfu+hdhc8gcsHJYsFLVEl48Qb3t9XIw=;
        b=iCNX8xDINXRs8iZOgOAXsckL8Z6LxfIIaxtYC3NEXJKOAC29E509eCMPAuXfT1VDN1
         OLCji4glWcCy1De75fIGcHtlKPKbMpDiX3DRpZj7dppMbAh1dMh8tKbZLRyOdVJ1AAif
         fmGLf/63jYTAYdCcdCIEUEEGAz/rfs+gXK/g537plNclKznFSkRncMFH+8ht+ZmUc8DV
         P2quVm/Jwc+ir7iwZdsk9Gzs9D8qn/9yNweUuC2zf7id8wgi8996/otoUmlb1QtXgno0
         bmPRbulgbmDlQtM2pbcNM6+RTLzTYdphFtJkvRSD49rIAKdz93p5pSH2GS0JxekeaBE/
         Lw6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429507; x=1798034307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xGtba9sn49SUFfu+hdhc8gcsHJYsFLVEl48Qb3t9XIw=;
        b=Tj3yx5BYoxJP75SNyODWUayACVKpFoMZ06TDfHN+bOQpOA86j3Qc5SRA9H2wHKUTeG
         7uLPsCw7AhDZsS0sn+B3YRZhOUv4EXXMisru1GXbmmkdssIE3N8FJ7N8XCgfG/CJfSfT
         06C0WuwthvlVn85SfTcZCBtJyCktzRNMNvcwU/iiiWPIliE2tpgespCNn2RHycL3wBft
         NKHU+L5boP/c6Cm1re9f1PPcaRW0n/T9LhJgXKxMbqD7llqHnx4zkcKtpuIb0J7Cz8/M
         SkbINBd1sw7aUGEHTBQ/N7konDdKjFskJ98GSmxNmIx5gyD8YJGIXCnQZ70Z6ChfXMlz
         7nkQ==
X-Forwarded-Encrypted: i=1; AL+hErG12kIcUUjM6AH0P93ehS9jNvfia9EUvQVFehFq58sPn5t79w/FXilg3ueFwXoTRjKvKz71jH4gs6VkBvO/qb75@lists.infradead.org
X-Gm-Message-State: AB4q+uHDGo7t4tK1II6yFHc5hWo96IwjehI0+2kOcqyEnc6U4d0nk5Yh
	YL21Birt6fsWA/bZP/ygM3n0XsEvcxzNS0Jcs5kA24uMKz/OSuNUvKPB
X-Gm-Gg: AZFdTZfmPYb5x9B6KC/jInCmnSgTIE6NuOWsxKr9uzfPY6FfoyA7v5dkw02UODqyvj8
	FpT3Ox326YgrQFkQrZCc6pQ9Dd1mH5MrO/lJi2D392tkPNzRBlYWx4s1lyZrkAZaHrTX13GL0/3
	ePl3ZBKtpfRYjRhDAkm4GvN0qr5Jj/kMzGbv7G+sF9ONP/ll07LiqUPPqYsQRZwqDiAyr0EtEeS
	8SSUyrWcYI8O9MPK/gUymH1DywfOnYHhyJgJajgCdVGRXE8Li3uGAuh7RHRtH85bCY+6EZs9S0z
	8DYpLHxUwbWihys32ZIi1a9jArNVIdlZObw1zf5GWmRfxcCW/xdzx1GVwTTMDm2mR9eQaI3Ymtp
	GViAVrDKu7ukINPkAv+lp2ujLlm5CS7Jz5x3R0O6TTupfFWQbBOXcycCU5b7P12uR9yM2cRN/6c
	FmBOEavP07noYzKKlXjQbnUa4GC+BIFurCFpo58mu2yL2gs9FGFz7VE1lhrb6Wc9Qy0iQxyYhF/
	AH4cfz8yMyTE0N/AgzHtUbXKDtDBu3HwqHz5JzObV+m5sJJGckNsUQPJdzT15XW4QoB+u8gh0rb
	q4PUxTKJwokZ5ZRBQuNx7Y3yy7XqK1P9VkimPCKQ9bZZrTRafBoo5+h3ToyxFlid1WNX9AW9Xuz
	FBKjYD6hUh8YlAOO4j1UkIqT4fqzBykR4XGDCfKdxxQ==
X-Received: by 2002:a05:7300:320f:b0:386:ad86:21a9 with SMTP id 5a478bee46e88-38a576580d3mr3082100eec.13.1797429506921;
        Wed, 16 Dec 2026 05:58:26 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm12212946eec.11.2026.12.16.05.58.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:58:26 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH 2/4] dt-bindings: arm: rockchip: Add YourLand CodeBook
Date: Wed, 16 Dec 2026 13:57:55 +0000
Message-ID: <20261216135757.2179563-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216135757.2179563-1-weihong.guan@gmail.com>
References: <20261216135757.2179563-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_055828_224820_F8AA0B24 
X-CRM114-Status: UNSURE (   9.70  )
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

The YourLand CodeBook is a laptop built around the Rockchip RK3588.

Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a9f196c26f..93d0a75fb7 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -1483,6 +1483,11 @@ properties:
           - const: xunlong,orangepi-cm5
           - const: rockchip,rk3588s
 
+      - description: YourLand CodeBook
+        items:
+          - const: yourland,codebook
+          - const: rockchip,rk3588
+
       - description: Youyeetoo YY3588
         items:
           - const: youyeetoo,yy3588
-- 
2.47.3


