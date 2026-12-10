Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA52606C288
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:06:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bweh4M2y;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=khb2LZew
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=f26Cnnn0XTLNRcZbN42DS8bbVKklc7go2OdBlNIqI+4=; b=bweh4M2yYV3xrz
	6pklhfZFxy83i0LH5xGzb4YLCMzSCBDnb/J8IK2WQX6wUfm16mQ+xse1Voph5WupmXdVoxx7gJTUM
	5rrA4I3MS54geQqwUMy+dJOlnzkPaNJ25+yFYxTJaeXuIoKho+sZ7Sp27UKAt726zIu+T/dljy67G
	CHx1KG1nqnECBkieovHrKRQe//00fTMVNW3AcAbwWj9W7qWnIVobSxoYnIKyMImeSkx1hkFb6s1YT
	ZML1G3a6DXejACmUi9BqXRszh+XUeUIdOYs6d2Gc2lr++z6i+XgDK+wmDEmFLj9qmvrsHHaACxCRF
	ZgCSIaL8ry+58otDYlwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbemL-0000000FPFf-1fN2;
	Thu, 10 Dec 2026 14:05:49 +0000
Received: from mail-wr1-f53.google.com ([209.85.221.53])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbela-0000000FODC-1i3E
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:05:09 +0000
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso1245432f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:05:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911499; x=1797516299; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f26Cnnn0XTLNRcZbN42DS8bbVKklc7go2OdBlNIqI+4=;
        b=khb2LZew23EF+dQiOVXFjm1E7oUTxgOkeboece6OxughXZUkQnfPLCCQgCrfCjVLI9
         LwVEdrN54SeGLlb51Tk46VpKbQzx/pO8BoPFOST19dL4ERHwKC5Sf8xRy0ACpKPVavex
         Y6KU5wmhphykB8bVXlYywzR91DVXMn0mqlp+zpOBhgd/MvRMCIsGgSoDMoaQQIJsPivh
         DA/Xvsrhm/GUgnPlLB+tdLEaAUWio9shMBW5OQatZgglJroVZCvIjH08YBT8qeWsBC9p
         TBOO0k4/OBAKiij1Iu7h1JTw9UPcELrj6JMp3npXzkIDiIpkwizHVe+0IxuIT3aoMfOp
         WIfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911499; x=1797516299;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f26Cnnn0XTLNRcZbN42DS8bbVKklc7go2OdBlNIqI+4=;
        b=HML6fM6OHiIjF3TSdGBoPChCotiQOeOiOdSm3uIuop1MjCXEgINffpU31/4IFToZxq
         3hDsl6mxEk60VCR/LtlzUHOXyoOFg+5fccD1MxBi2ygEzMCXAzgtH8uIszAuiuzJ4GAg
         QrsDyM3JLFE8RKbw0o4B3VMlj9WR8jhyHuhY6OnXnak9be/PQoDrhVXF5NcDRmz8Wr0W
         bkZFKgA+8+M5ppo55SLIZVN+Bs+GBST63nTYj4/4Tt/bxv98lLN1pqJAI0btIQkicWgd
         QiwudJVuNPz0xFVBTlBIF6PvskcHEFrXSt7j+Uqgk00MFUrBrZrp8lDa+ec0i41LmzEe
         Goxg==
X-Forwarded-Encrypted: i=1; AL+hErHYC1tWmwXyVq88NrtwQdkpu5rbkjOZvn8P2kA3XHlmCxnkRXf99uXxhy+zwUKHR6MPDuymTypJe3OqENe+EhmS@lists.infradead.org
X-Gm-Message-State: APuU4Z9Ra8+cdgpjpz6uKDQmmO8tvSCHuc525CqnLDv8t6ioUvKVYyLY
	KQfltarUNJsWiSdPY+lCPfbd4E+mQhwI1KLakfJ2oqGefK4U+fFH5lVC
X-Gm-Gg: AZFdTZe7Yau9e92G60tPE3uZaf2R/iHUnn0XEZ+GDyuNxfqXBwNs5lq+H8aZak30uSF
	10WfpwUGw3xsBRBfGSVaPMLDN+sWrWtIx4IxCXweog+SzVEqvVLR/dEsmCl6lLbnZmhIyJnTqKp
	VG9TOunLMFb8ODOsRi3TOt+WBLpk/DCM7kjZNqmwcL35jVTv51Z/CtQkSGeQQSQdwaX1UL9EVus
	0dnYhiWBXXYfqnNvX3GhpH6WhI6RMvaHwLE3XblmjEHynRECyEFXlDREy37fb6tK5XJFhI+D4K6
	dPVyCPwAO+wxkAJstXZVYqIPYabm0u5aVb+ffYhXrQrJLFVG0UHNdGdBuoxw4XVx8JGat4XrISf
	zkP86q8DT0wzI7swA4q9k9MgCX3MvB3niauUbM/waMorWxOIbIFWPxfiuhet60hdA0bP/ZAVS/l
	RkUQn2o1BZZQuT10rtnxlLZx3Hd1k7VOmcejd8H/Oei74E+TacdEWlni5MMTIVSOM/Rjn3cxXyV
	jqKcgJMtObdZ/6P8Yenf46Jff4sSDIyphonazPGUBJF5dUDcKQ0c26bnpzonAtHyJLqWqTPNZpI
	ZGZDc0zWmWhxSwi9m/wCQYbAdfHxW2cGKE1e8ml3xxq/gbxYBhGAzwHoAT7++hEfq9xweYxzENp
	V8fOUsIcbHBOM2w23NaRQTv9LqVdllYkhRg==
X-Received: by 2002:a05:600c:3484:b0:4a2:677:ad8e with SMTP id 5b1f17b1804b1-4bc0ed66388mr105375255e9.34.1796911499525;
        Thu, 10 Dec 2026 06:04:59 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c75sm54045965e9.3.2026.12.10.06.04.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:04:59 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Thu, 10 Dec 2026 15:04:28 +0100
Subject: [PATCH net-next v26 11/15] MAINTAINERS: add myself as PCS
 subsystem maintainer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-phylink-generic-pcs-v26-11-5d6de3c16e33@gmail.com>
References: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
In-Reply-To: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
To: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Christian Marangi <ansuelsmth@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=811; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=Lai1Opcjizn0t8tg0I2ZYtSD3gBQdfePE6nt09KJo40=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrGrFxI4U1qu2X9TR5zzweDXq8wyovai2AlxIOl
 9vRP0/hXliJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCaxqxcQAKCRCsAB0Jrb/q
 1+xtB/4/ufnPk0y76D1Pwo4pZMVbwFwbbtm5X6dyriRgRYCknFq+U8hvPKIVt3xg+YdONAuLt22
 KbTQ8baO3ccN1XFccO5zs1dDFE/r8mFTQzgeW6CB2NToZhxTQGYH0iiPuduFEz+ah8Z/9cP64xs
 VPXckqwHIZrFUcQdRP3F7MEI5A2RDIUEjkkSrV+NXYZSE/ED7KHXlHdQey607Jqv7898wGt/xuh
 3hAhwlkErbM62RfUvvW68qKnrsy09GiOrC4ecuGR2G1b7oW3wApqh0ttEpBwNh//3lfANK4XJDZ
 4LaDayKqpDt5XcXbRv0kQzPMpAeJtXIeypfiAwsGSmxzqdh/
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_060502_624894_6F710862 
X-CRM114-Status: UNSURE (   9.68  )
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


