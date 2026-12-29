Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07A57606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 13:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mnrJDsEv;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ScDS9UvR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=16bY3K6D+odE3myfnowYpb5T7n6BHRruw/ovjct1Na8=; b=mnrJDsEv2Pj0Cq
	FfYw9WRKsW+ItA0MwJW5YgaE6P+uPJBFTkCGAVYaDNCeDbI4Dvm28IUHhytjPEb5eQFXsEKdzco84
	/NR3MWtvW7BdBLZsf/88pz75B0/tHLCHQRlVgG48rN6ZUKkXCzl6u6IKwX0lXF7CUbMNtnYmZKc0p
	IPnWrbkSF0UgfzYd74PYvaVJ2lCI2NeFagvi5ejvGVuOz9KRcwT/uwxYUJvPxUQNinGouEaubAThN
	4O1HMgsak9YU3mDNDHSOW5vRFlYHMxitMTFZeLPwfWQf9NduraqkTV0C+CRaupqyqSnVBskTU6Qla
	3pxybCoufbUmWkYxR+3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWra-00000003z1h-2Hqm;
	Tue, 29 Dec 2026 13:03:38 +0000
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWrV-00000003z0l-2hkG
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 13:03:35 +0000
Received: by mail-pg1-x535.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so2518194a12.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 05:03:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798549412; x=1799154212; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=16bY3K6D+odE3myfnowYpb5T7n6BHRruw/ovjct1Na8=;
        b=ScDS9UvRG5bNDi9bPOzZFi12A8iKWl0PZvMxyQwhiNWxB9em5z9oS218N5kKW864q2
         WDu7vNbBpvaZfjq11TnSPUbc+4MJwIzC2JMX2n5Ws8rXTB4TA/6ESS9bcYJ8DnFh9Z3H
         8X7V9Zl37eWlJE5ix+MYrJ2piUv1rQjY09Hm5YExY9KTVNGKtVQmBVosJRPVtZFnys0p
         +ZMdJaaTo17AGHQSKGtm+vPBbA4Unx3B4N3p/rK0b9mkxb4s2X8bNClNBvXLB8Dm2YIA
         rKJ3qUOwVoVSaHEzYmjp1nX0QhqxiWMJfy9V89m/su8zhfM0Dl1AUwzHU0xax6lAIuRi
         aUJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549412; x=1799154212;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=16bY3K6D+odE3myfnowYpb5T7n6BHRruw/ovjct1Na8=;
        b=baAqkAlY6Mmt9ZnJ3zvTIHnros/V0nyFkZkaw04lkiBo4qayHXGHnYPRKaZmAA8B0e
         Cbk8noNB3MzvIR1S8NdPNJ8tC66jPBfjXPnsxEHphrAx0rxyxBjwHCYcBQ36Fs0KOIDj
         zUdAcVKnx7iMjAIN+a53JW4qUx+NvYZ0Y11I/MVBcGcuLKUPf1LWAcV6nHEeNTjqavlK
         LQv45J0/+MXTYLIXCsRFy1Db6B8QIiSdsrkNWZgz+24/Lq+tJ8F7UDMO8vdKULiRTOhK
         FbrFEZKqPCaUULv2QHZal6rXzlPzTiDlsqRBNjH4S+h3ylO8/5LrzcQcTCUyzSNs6YOH
         +XUg==
X-Forwarded-Encrypted: i=1; AL+hErFgoZyyTHcuxz4K4gdxHjjdXBPbAdXFdZbzt+r9T9mbDVTWxf2c8Injb204N2aAPqyuRsuhBYuvoeUbv3J4QIsV@lists.infradead.org
X-Gm-Message-State: AB4q+uE9ng+xDMaB7y1uWP3trWgiT3jLj/fGYC8H/vCddjg2xCtNzLQi
	BMiuoeEu9hAQ5vmPjTkjJkKxCqEcBAlbyuqyTyrZz2eHz/ObW96qDrIRrR2cBEvL8S4=
X-Gm-Gg: AZFdTZcC18jwB7mXY8vuwC9r/jGWCNfm1UJOV0wT6lQ9OFIsGPiXZXqfOTAS5vjrcNF
	OOBG8BPrnlNbO0gk3uH23jrp2IoIeeF1KjQIKiS56el0F1j7dZiyHMToxBYhC8f86HjV0TgeKbe
	YDsxufJjWPYaKUTgMjBT5On04WQhtL7MT9ILRDX1e8eT5ZPWOxyPzoEIQXblxZv+140a4/pgA9g
	e5JjvDWK2H6mzcphhEhFFw3mDARXQVVWZh30m1B8wtdiX/vSMJWo48qiggXqc8DCHbgL3GJZoMv
	uzQ172dfQoWVafeQfMT1J0XZ6oNgkHBdlArBS/plcylvJq4WDrEG61+v4JeR8ftWs7BFXLqiV2/
	Ma9rZFM8uygMncMm7aZ+v1jQ9X0nqz77lcohqjxYLslmwfvDz1H/ZxGgOczJnA0x0iV8OyjHCoc
	Gm6Psdkoa8Pb161TOMpjawLqv6u4N1iUAca9W4JgFI38sPVm9ApvM8OtcgWPCoWsN5ugoYfEESA
	WFqJsScCVQTWStdU8Xo+Nyz01E4XHocfJqcnYDTeOA0akz7vOokWCSqBjPqKARTZxcL9DuudfnU
	Qxmhuq7by/KqWFk4A5IYKmFN6i/WlYZtjyih+1Zq1GNkowVLc544amawTgW4B6316sDzVT5v0en
	NhxW9
X-Received: by 2002:a17:90b:5282:b0:3bc:3119:e855 with SMTP id 98e67ed59e1d1-3bc3119e8b7mr9312177a91.18.1798549412603;
        Tue, 29 Dec 2026 05:03:32 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm26176353a91.15.2026.12.29.05.03.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:03:32 -0800 (PST)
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
Subject: [PATCH v7 1/6] dt-bindings: vendor-prefixes: Add Tibbo
Date: Tue, 29 Dec 2026 15:03:06 +0200
Message-ID: <20261229130311.189856-2-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229130311.189856-1-ag@ffroot.co.za>
References: <20261229130311.189856-1-ag@ffroot.co.za>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_050333_689587_26AE3F26 
X-CRM114-Status: UNSURE (   9.21  )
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

Add the vendor prefix for Tibbo Technology, the LTPP3G2 board manufacturer.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 3dbc42c2ade9..b9796eb2013c 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1778,6 +1778,8 @@ patternProperties:
     description: Texas Instruments
   "^tianma,.*":
     description: Tianma Micro-electronics Co., Ltd.
+  "^tibbo,.*":
+    description: Tibbo Technology Inc.
   "^tlm,.*":
     description: Trusted Logic Mobility
   "^tmt,.*":
-- 
2.53.0


