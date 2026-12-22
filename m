Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE216606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 16:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ts/+2vNl;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7hRmlI8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LXJOOdfOoEmwIK11CkB5SabjagTBNQeegQWMLVGJaGc=; b=ts/+2vNl6W3JKJ
	jizUwDPSHJLt94RLdNZx6ESBx/aDWWecF7YVzcbLHGxChnhMsUx1KoA4JI+pl12OHVPFnqIj2p+NY
	Mr1VDsilSE35eb6MGCrP9Gg8srHO/3TV+8X1WBXRXOsgdcbMja4pBnDjWyyRiuBVjj+mKexRsunn3
	TGZo5YwPp0gsP+zwLcxuc+XjF7DJcaL87DmwK8mkurA87b6GU/qNSN/tGjbdcs+8gtsnST6pW0BoC
	6aO+eSS/5BLrb9g3+twGqF2RBi8S6oNsLAsIGfej47+04yS2ZD/woV9O8zAhApxSg1VzyVDrROe+6
	prctqjkLF4IC1WUCVI4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2ai-0000000B2vn-0wEi;
	Tue, 22 Dec 2026 16:19:56 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2Zw-0000000B2C4-2pbw
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 16:19:14 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so723716f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 08:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956347; x=1798561147; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LXJOOdfOoEmwIK11CkB5SabjagTBNQeegQWMLVGJaGc=;
        b=G7hRmlI8SxNVM6IMNIH7+1xuHlIw4tC4cw+DUVzlE4WlefTCJ0CkTG2hBQlme6ELp3
         RjOPDhYlZTSwbCpmFfttoyZ4vxMP/D+R6yCih7FWLWKAqitL4fqXclaVjTyJfZdWZxoC
         MCg6SJ0oTgzzWMQhEK/049Mdu9ZA7EY85LHa+9OchmzRChcKF2E7pXQJVT9IJ3VZwRit
         qOEKcXTqZGV49MWTK1MZc2xQmGV9aOLK/KzFixBEXkPdIthp0tSd/sBYv6O/iaqTnBE8
         ANFF/fgXRn3wztWkwKEC1MfjOroUEAeQuVNnf7PRDpNfF6xL9zQXKBwj5GLrXCBJJdxK
         SAbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956347; x=1798561147;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LXJOOdfOoEmwIK11CkB5SabjagTBNQeegQWMLVGJaGc=;
        b=vus3oOO5NAQWu8wM3BJ//2lkOAUMMvump0r8ZHhra5efrTqeW+blBmFoYN+F9SG5pq
         rwEHo7GVspSvilH8tvIFuQX1BthqFWpaebAVWYo3J8mieGSfp8RgoMWhHjyc88+VaICA
         o4hkSHSvoY6XVMQsa2LVWFSnl+PmKV/jQzruW+uDKebsntrjiPgO9r7lLNdlDbwAjsRW
         BxFgCurARh0oq5ifJTDqzmaE7Op618VzL4zy/Jcbgdhf+WQ/PaWhHNYBaMAZePPNJIYr
         J+Gr9M0x3RetE9jidWI1ASvGT2At4xa2/aKHMYqxmt24nrMc2zppq4e9pUxJCGvN4Off
         hW3A==
X-Forwarded-Encrypted: i=1; AL+hErELwRLjVaBuVdeki2xaQR4IxrqZNhO7qPHgbQrU70KgP3yeN+wdg5YiNj7sgGdlxYXEh55cLYaaTnIGed9pVOT+@lists.infradead.org
X-Gm-Message-State: AB4q+uFIwgO8WNVC463LorgNvtqXG30Hkep7HR+kOynRbeUQxZ/LEq6S
	x6/JUtLh+XxPUQgEaY1zrIUZ4YQBViWdnRkEyh5pn+ocUR/OASeHmMS2
X-Gm-Gg: AZFdTZcnjxqVkFnZJBFVSTma3yzwSSVFZdcBEGAlLs91+uwZm3jtCAj7Wm7jW4t7VAk
	o3Evz3wU2Gk9UYSBrx9NQFfAyoyJBvkxoV0igGjXOZR4OYDi1/L0nUbj6bZuGcgDdtexuUOmABn
	ASsFeXWovmCG5inGuGwkSVUnrOw2JENUpRDSM7k2E4KJkMm4Dknqh1nBCCPB0VcXafX1bt3k4Je
	IjqLLALWE3F9XT4vYmnfKYcz67oTE2PKbZU4WbftL4eK23l4wr0MbqolXMGVKQDb6QMH4rJvVNw
	35TcGbbY1SElfkWwiyXDPck8jYydMf7VBfNhTehLub+OTDFIuFoZhMfVtwDfxsl9oW2n8MuLk/C
	pfMiLXiEqP2JqSDfUaCn0vQXLN/1lQEyWtlBbdEcExCeqL0jAPDM2Q1tx0l+IgiLrWgZECAvMGv
	IhOmCmJoDo1t90hI5uomEIfFS6ZIN+tyOPE6EBpCDEvofTPpHdm9POOqzQRc9/vG9Zu82FgEpud
	Szhyt/taIXj0KJguPFPEhDDd06ldP+CUf0dzY/5zHy2oIrgFPboWlEhRj1YJ5ZHYzRTVhK7SJ7P
	f9imqFAt5WIk88T/Zb5ZPtMke9T86OqG3htUbspbYSv2/Sgy4a8heF1KxGFBoVq9GKpt1dXNHAV
	8GDiddrK61VyPPJvqw7NeRYedVZV+Wf5InT+nfJAtWPw19w==
X-Received: by 2002:adf:e00e:0:10b0:4ef:959d:e83f with SMTP id ffacd0b85a97d-4f00def1505mr3603482f8f.42.1797956347009;
        Tue, 22 Dec 2026 08:19:07 -0800 (PST)
Received: from Ansuel-XPS24.localdomain ([109.52.225.136])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4eedde09e1asm20807395f8f.5.2026.12.22.08.19.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:19:06 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Tue, 22 Dec 2026 17:18:07 +0100
Subject: [PATCH net-next v27 11/15] MAINTAINERS: add myself as PCS
 subsystem maintainer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-phylink-generic-pcs-v27-11-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
In-Reply-To: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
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
 h=from:subject:message-id; bh=Gz4VjfubrQj+bDC+uHyu/RU0LJYjTfo704Peg5Cy7Bc=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrKqLCONKBfgyhYAt5+zut5i7WbU1nHmHOQRUVe
 3iwTe0afhGJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCayqiwgAKCRCsAB0Jrb/q
 18SIB/oDlowPdgRxnmEoTnpGaWrBUkhLN/BQVYMzrHEpxmIHBS4UoeQM8XrYfu+g0EcMDUIEish
 nkkZUrurZqdxuGgsUFpQ8oX379riwr1JDaD1bAqO2jAkvgbbquw4sTAg3eF18cXAYZZvC5GI9bO
 BIzYo6FsnBU1QLv2M0Tt8vLeo3LUvUD8+7m3v5R/aUNrCF1EvVobLtLdpoKowbfl3bjPgb8H0Kf
 MwjN+d8PHVVywiSFvE5YXe03X+wZSkXM7ya/MD66FvmeWn0+TNf0nvzmikuef+DgDtcvVHjEFtG
 4PR1nlPwR/lAZw3MCRq/M7M4tLFm/DA80S6cy5yUFgqJq5nw
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_081908_757837_110F1821 
X-CRM114-Status: GOOD (  10.01  )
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
index aefdb00f6a61..0e0e1dbf5c3a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -10038,6 +10038,15 @@ F:	include/uapi/linux/if_bridge.h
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


