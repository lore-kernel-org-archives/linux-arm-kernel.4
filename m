Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58BA6606A330
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 14:37:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fHzxZmHj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FBdH4giu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/KqN3AT57OOcdON3QfmeQtqrPpx9TDkKh+kzUajiHIw=; b=fHzxZmHjmzKXj8RI8cfNWOfPoX
	EmoI+vf08n0svQHh59+gGvL+/VEAVIU+MbGEALsiqo6CXs7NbwUWhVzn3HaGN72t2UYFBrnfrcEKW
	m+LNFFtLXeClyKzhexFCLN1JlR/2ljrh0RSSCQ+KHy4gaeQZg5HPIpyTQTLFOLLOctntOzuPnhmOF
	NY/LlgS6OFaw2SgOQZaacp0bcqamf9V9xMridtsi/lamUNh5bZm3ae7wEqC0Gyc7gBXLxk8hEtjTs
	FCd0PY1mwVEsakJmoK1sXHKOBwJEELCiRGXc/Rb89ipJKm81DXBu4sGGq0mCN/s2avQ2ny0SGTpyE
	N3wrsUSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUPV-00000000dat-4B4S;
	Fri, 04 Dec 2026 14:37:17 +0000
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUPI-00000000dY2-2Vrk
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 14:37:17 +0000
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c526cd606f0so72642966b.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 06:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796395022; x=1796999822; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/KqN3AT57OOcdON3QfmeQtqrPpx9TDkKh+kzUajiHIw=;
        b=FBdH4giujG2kqg7VEdMRn39qFRu10Mm7WPnrdtlrDoD2jm8akor3K5BCEQrsguqSHJ
         +s4Km3EliAaVoQk6vJdzoAS3oKlMJflVX7zRQo0yTgNlUUdNuwHI2QDggd1YTWPkq4Y9
         658PFHtYELckGW4h8qanJlDaI5qzWKe7J9f80FQbf4C7VDZa3PWH73vW3Q/Qmqyz2bV9
         2WJKBHBpx+pMwpUtkUQSJesvIyjPVctWsmkkm2Iaz9aOWpe3DRr+ow0/mRht7q+8KvNU
         mu94iz/XLUYgiPD9fheVpIoDLtyKlc+bzlj3esMhVjtLQmxhiKXc9YBGolBEDiLwqwLl
         JWfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395022; x=1796999822;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/KqN3AT57OOcdON3QfmeQtqrPpx9TDkKh+kzUajiHIw=;
        b=iKeARiXfmaY9sWf4kANfmrjeFfWOFzPAGzwo7PQcjR5p/35efCgb6F+1eTmI/+xjZZ
         zmofzd5ADzHUBohUmrQn75r+f1fXYMNaKGuTqkDvYRUqhQg5/eje8i+wuyeGbQCR9R5k
         Ks+cuP24io7DnbQTvjtFbz2DkhcdLzqwh0M0DOKELh1aekoZa+Z3A4pMeGm32ynXhjxH
         c5mTRD2W9gIO1a+5sku/IgVdHUWHFLnFEECf8two8yDICNQukx5uc3l8ABgwsGqw7NAH
         uey57YgirsdnQHC9xupf9bE6M3J1om63bci6xyIfRwqBVNKDxuD4hrx51QkGolHS0PKA
         im1A==
X-Forwarded-Encrypted: i=1; AL+hErEDFqTZ3ill0lxPQnmZdtz5xCy0ORjlRD+OnVjDEDCqQKsrzBr9YvOpNvfEquH7iTkugzYzIAmPL62pbZAouxWV@lists.infradead.org
X-Gm-Message-State: APuU4Z9VQFSONcPFnmIi3zM+tLUlIMKM0yscog77bcYPBxkyHIzPA6KQ
	bbgtq7RJWdFRwGZRITmO0+VeGoK7X2obWAFQPu+Wo69k8LWOJ+BAQa8h
X-Gm-Gg: AZFdTZdDPCI4r6bLYkdLSkXAHnnTbdVK0RdXXe0L/ayVG3TFW9BcevpDiActT4Y8rL6
	UKEagEOglx3q07WUwEGdjS0Z8FvmyOBmyugoiWRbI0g3VDnBO134PpF/zoxBneYi/Rj41bycu/d
	Ljhd64oRjC8Z5wQUka7BvTeVwOnf/2Q/FpWI87eqTghCwAtVkzTvtQHixSiDw+gK+9eiVkmxwUL
	2jGb6KbxeFHpSDXaecF2kL4e871chCvo8aXd2UIeFq28+Vedx6aR+tsfHHynpKWC5PtEymv0NXJ
	zMeXffgIzo7Y/Y0i1ZS2Scj5RNv9Z05v42Pz1O9c3aTdFigPlWNheLJ/88MYPZVNZYctrFAa8kj
	O8vO6n0lMmAgbv0uC/VFjlg3mXCUc4B5orcGfQmk74xPDi5pQi99wGZ65wkgUZBuEg282U1huQa
	wMIl6rxYjRa+zG/mpwCZWpcLONxX6pKO9Wg7GhNvwCVCBMS3YvoYI9TrLmgXi6j7v67APSycuSx
	q8vTEJfY3Ul/iJa7QRg2NQqdFUsiy3UIZacTe8wC+uBpyKHGPDXc+roBwZFRie+1LrZEwtwyO1B
	AzdT+iMp8z4iMlr7X3pfPInRkop/
X-Received: by 2002:a17:907:86a8:b0:c52:5ee0:dace with SMTP id a640c23a62f3a-c52624b8a60mr175447366b.35.1796395022000;
        Fri, 04 Dec 2026 06:37:02 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3ff9b2sm123451966b.48.2026.12.04.06.37.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:37:00 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH net-next 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
Date: Fri,  4 Dec 2026 15:36:50 +0100
Message-ID: <20261204143652.386911-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_063715_802952_99B812F8 
X-CRM114-Status: GOOD (  14.07  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a driver for the SYSTEMPORT Ethernet controller in BCM47622
family SoCs (BCM6755 on ASUS RT-AX56U).

UniMAC is the same as in bcmsysport, but the DMA engine is different
(DDR descriptor rings, 32 byte RX status block, TX completion written to
memory, other register layout). I made a new driver and share only
unimac.h, like genet and bcm4908_enet do.

Questions:
- Is a separate driver ok, or do you want this in bcmsysport?
- The controller is reset by the PMC in the vendor code. I use the
  TOPCTRL flush instead. Is that acceptable for now?

Only one RX queue and one TX ring, no Broadcom tag yet. Tested on the
WAN port of RT-AX56U.

The board DTS using this is in a separate series:
"ARM: bcmbca: Add BCM47622 SMP and ASUS RT-AX56U".

Wadim Mueller (2):
  dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
  net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver

 .../net/brcm,bcm47622-systemport.yaml         |  57 ++
 MAINTAINERS                                   |   7 +
 drivers/net/ethernet/broadcom/Kconfig         |  13 +
 drivers/net/ethernet/broadcom/Makefile        |   1 +
 .../net/ethernet/broadcom/bcmbca_sysport.c    | 891 ++++++++++++++++++
 5 files changed, 969 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
 create mode 100644 drivers/net/ethernet/broadcom/bcmbca_sysport.c


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1


