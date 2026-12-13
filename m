Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D0F9606A329
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:36:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V8C/FqHS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aHReXmTh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rlQOSbNLD9D11kInBLHomNqqrNx42I+xxwQC7nY/U2U=; b=V8C/FqHSyl0oLB
	UEsrx9xnK2S0zOQQj85qZ+oVSo8MKUDbRTxNw5Uetbv66mT39QszMYBDsp/Q/lpPjCiTHFFbOMbKb
	CbFPPX+82w1iTy1gFBdoXIEcUsy3EXHyfK1maFqh1HQVpdVKywOvK1M9JcFakb8uWOoxescZq/tW0
	V5InLMpF7K9fRGe0noAobh8eTm5uR7UvL9Z3b4K1gYOl0vfyWEZUvzk4GQJq+XjgVoBb1VJLpL+45
	Et0K5aPWY1CV9rJqO71xW01W6zM8IwzuYUIwfv8iNmxqAc0SseimTV4EqAo7sXd+rAS4Ig88lfWgj
	ymU+VSsojVZiQHbvAJEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchs3-00000004kZe-1lOy;
	Sun, 13 Dec 2026 11:36:03 +0000
Received: from mail-ej1-f49.google.com ([209.85.218.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchr4-00000004jPA-2iV8
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:35:25 +0000
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c516a192844so318388766b.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 03:35:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161699; x=1797766499; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rlQOSbNLD9D11kInBLHomNqqrNx42I+xxwQC7nY/U2U=;
        b=aHReXmThUxOb5Wj+qt2F85NHArES1lOZN9ZOBDIHkC5Pm36A9ptMnkfRiCiALbWL7o
         lmCi0WAWEgiVFN5rqTG8f1nsk+UEGFP07zFL/wMxGYMC3osZozBJtamfr+BZEG7lzctM
         /YoXIjptKwtM6D0Chr8AugApeyZpngpP/sG8tUJjPLI8INc4BOa3Y//vQR1AbL7n1afn
         jDmn0YvzTJWDyuSLibFot/xLEICwU5ckTpZaSOJKYwaGylSJhKJC6UwH4ZhvasV/Ld3j
         thirZAwVYMba8ob8cIDq9vYGAg2ioeRLbzVh+dqkECvHXTICQ9Z1ONaF9r5FnLjZXbCY
         F51g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161699; x=1797766499;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rlQOSbNLD9D11kInBLHomNqqrNx42I+xxwQC7nY/U2U=;
        b=t1fqQbOwUXKDqjhdqjfRvcyIBlF6OrO3XREWNLlrakUnyFPduXkOVDGOhnt+Pjo6at
         LxSkWeyiwWI/gEPGcykrdJaRpyJVX33AaQeNjNk2uY6vEFgEoxmYThL3toWGHeIkHoxs
         IeA4wg3dxmP3fVvAVK5AQGLPVGSVgc2eAirBwtyt+VvcVTMfuazUwXrZ1kAH/7kkfljU
         8NOexmTVJvdhU8er5mccpCCqqVYdacZat8eS4GfdZOy2So1enrvkEbbpb7sINqwdOhfW
         AXKT+Gu6gNsE+uKZKOVO+bfoUwqZYC4c6b5m0qWhnbRF2gHWyBKqarduoMwANFqkveCE
         I+sQ==
X-Forwarded-Encrypted: i=1; AL+hErHCDuEz8gzQsMieTpZQ7cwVohzaC7xN+xh3mWcZ/nU4iOAlEQV22TuZou9x79w9tjNthyjg2Z4miwTuyLyFSOAg@lists.infradead.org
X-Gm-Message-State: APuU4Z9n1/ltoa//lQ+DlPd6/fueFJvGsAAS2jeVsAwQ3DIvyhFd8Qdr
	Ll39JZjCfGW+4LI+LB7KtUIW65uQnwZGed7lEwkl5bAsFYcKk7CfDLk7
X-Gm-Gg: AZFdTZfeCAt3jZYswb+S/z+RzbCYYxVjj1VVtp2z38n3gMeOkIe5sk3TGn5YW/AJ1PH
	LrzOX8nRa2dll4fwX+pd+R8z+XZqRnaMGPAjPbEEni1hDbQ0TvHTLbwB3/80K33eRRO0aRU65nf
	vyHCSC2gzV1h1xSMYXxbpzL5CcZFKDBlLMcI1SPzXcjLkCWOb/zPiMnr1xLvyBsxB7bHKQa/wkw
	3PHqzSSwQNr/Wqf05Ja9sJHq77BFBYbXnJylbPqA7SYshIjZp5tXbZTeopQ4WRiGmr9SsjQJ/wu
	kqEjPtPDrq+bBtRCp0qPND6Nq1+C7G8Nfn3mOxna3kgm0w3+KnoA/TQZMKDt3DDT/yafLsTcQEw
	3lcOFJnFgDaj8yAaKIMoplfgHbVFyTH0JKqbHn7cg0+ltAWId9sY9FKpJ6Avp0SSP7p1KwgSNrx
	zR4jlN3zfLyxUBCVc6ruIxFltcbhHtgYcQeN3cBSkBR7cHiiH79Rf6ufVDhXS7HIhksLsqmEjEj
	PlZMhylOImrKUldu4vDyK1tbYFgVi0gD1MGHqa99J/WSmk9WURNmiGjL12f+TNRNswALxNfx2y6
	yUX3YxQrs+SMO+ERBXUbia3n+g==
X-Received: by 2002:a17:907:86a5:b0:c52:77bb:df6f with SMTP id a640c23a62f3a-c55edd7a134mr175172366b.28.1797161699332;
        Sun, 13 Dec 2026 03:34:59 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601817e57sm56163766b.83.2026.12.13.03.34.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:59 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 25/25] wifi: brcmax: add Kconfig, Makefile and MAINTAINERS entry
Date: Sun, 13 Dec 2026 12:34:00 +0100
Message-ID: <20261213113411.2139181-26-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_033502_856421_0B67BA36 
X-CRM114-Status: GOOD (  18.24  )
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

Build the brcmax driver and add a MAINTAINERS entry for it.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 MAINTAINERS                                        |  6 ++++++
 drivers/net/wireless/broadcom/Makefile             |  1 +
 drivers/net/wireless/broadcom/brcm80211/Kconfig    | 14 ++++++++++++++
 drivers/net/wireless/broadcom/brcm80211/Makefile   |  1 +
 .../wireless/broadcom/brcm80211/brcmax/Makefile    |  6 ++++++
 5 files changed, 28 insertions(+)
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/Makefile

diff --git a/MAINTAINERS b/MAINTAINERS
index 9ce38a52a838..101efc7c8b13 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5345,6 +5345,12 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/media/brcm,bcm2835-unicam.yaml
 F:	drivers/media/platform/broadcom/bcm2835-unicam*
 
+BROADCOM BCM47622 802.11AX WIRELESS DRIVER
+M:	Wadim Mueller <wafgo01@gmail.com>
+L:	linux-wireless@vger.kernel.org
+S:	Maintained
+F:	drivers/net/wireless/broadcom/brcm80211/brcmax/
+
 BROADCOM BCM47XX MIPS ARCHITECTURE
 M:	Hauke Mehrtens <hauke@hauke-m.de>
 M:	Rafał Miłecki <zajec5@gmail.com>
diff --git a/drivers/net/wireless/broadcom/Makefile b/drivers/net/wireless/broadcom/Makefile
index 1a8384daed2c..fb42a9b4c5b9 100644
--- a/drivers/net/wireless/broadcom/Makefile
+++ b/drivers/net/wireless/broadcom/Makefile
@@ -4,3 +4,4 @@ obj-$(CONFIG_B43LEGACY)		+= b43legacy/
 
 obj-$(CONFIG_BRCMFMAC)	+= brcm80211/
 obj-$(CONFIG_BRCMSMAC)	+= brcm80211/
+obj-$(CONFIG_BRCMAX)	+= brcm80211/
diff --git a/drivers/net/wireless/broadcom/brcm80211/Kconfig b/drivers/net/wireless/broadcom/brcm80211/Kconfig
index 19d0c003f626..64b275d52a3c 100644
--- a/drivers/net/wireless/broadcom/brcm80211/Kconfig
+++ b/drivers/net/wireless/broadcom/brcm80211/Kconfig
@@ -22,6 +22,20 @@ config BRCMSMAC_LEDS
 	  BCMA_DRIVER_GPIO driver, and it only works if LED support
 	  is enabled and reachable from the driver module.
 
+config BRCMAX
+	tristate "Broadcom BCM47622 802.11ax SoftMAC WLAN driver"
+	depends on MAC80211
+	depends on BCMA_POSSIBLE
+	depends on ARCH_BCMBCA || COMPILE_TEST
+	select BCMA
+	select CORDIC
+	select FW_LOADER
+	help
+	  This module adds support for the 802.11ax d11 cores inside the
+	  Broadcom BCM47622 family SoCs (for example BCM6755). It needs the
+	  firmware file brcm/bcm47622-d11.bin. If you choose to build a module,
+	  the driver will be called brcmax.ko.
+
 source "drivers/net/wireless/broadcom/brcm80211/brcmfmac/Kconfig"
 
 config BRCM_TRACING
diff --git a/drivers/net/wireless/broadcom/brcm80211/Makefile b/drivers/net/wireless/broadcom/brcm80211/Makefile
index 88115d072624..33c0158f3c0f 100644
--- a/drivers/net/wireless/broadcom/brcm80211/Makefile
+++ b/drivers/net/wireless/broadcom/brcm80211/Makefile
@@ -11,3 +11,4 @@ subdir-ccflags-$(CONFIG_BRCMDBG)	+= -DDEBUG
 obj-$(CONFIG_BRCMUTIL)	+= brcmutil/
 obj-$(CONFIG_BRCMFMAC)	+= brcmfmac/
 obj-$(CONFIG_BRCMSMAC)	+= brcmsmac/
+obj-$(CONFIG_BRCMAX)	+= brcmax/
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/Makefile b/drivers/net/wireless/broadcom/brcm80211/brcmax/Makefile
new file mode 100644
index 000000000000..34620ca2b0d6
--- /dev/null
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/Makefile
@@ -0,0 +1,6 @@
+# SPDX-License-Identifier: GPL-2.0-only
+obj-$(CONFIG_BRCMAX) += brcmax.o
+brcmax-y := bmc.o cal.o core.o dma.o iqcal.o mac.o mac80211.o noise.o \
+	     phy.o phy_ac.o radio20704.o seq.o shm.o sts.o tx.o ucode.o \
+	     beacon.o key.o rate.o tpc.o
+brcmax-$(CONFIG_DEBUG_FS) += debugfs.o
-- 
2.56.1


