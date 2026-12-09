Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4688606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 08:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nurGohVu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=eMXrS3GV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DHJMeEWi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=q/VTBh3wFt2yREcrFuIauHRsmwO/27SnWhlMMd5dIxk=; b=nurGohVuPWGxdR
	lwS2/wBCKphOHlUMMfzFTBn4XUUXXKu1FFmTFemNomvsnwXwoxjI7FnRzRSn2D/Vf6tHQg3NKEUOF
	u6BYoN2Yra4Qv//r953bLS/buSs8WGZhiyeSkRByStdvdob0ZeZvLS1EiVee+SvkpRF0anWHQTcsh
	Ux1wsHM+tJg0jQH4X953aReyy0Zk2oCDSQLtOrt76uNkykGFhC9xfo08bkR3175nRgbUfvk/3pEv1
	Chj2xF9xASvyu+crCeX4RAAuuM7LsaYtwCQyvxhBqEf4VzvJFgVFgo/sW3BEtkW6Pw4mJx/XeJNfc
	hz87ft+Kk7UmqPJIENHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbChJ-0000000BAcW-1rMA;
	Wed, 09 Dec 2026 08:06:45 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbChF-0000000BAZL-1weq
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 09 Dec 2026 08:06:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=q/VTBh3wFt2yREcrFuIauHRsmwO/27SnWhlMMd5dIxk=; b=eMXrS3GVu67Ms9jPxluC69lVTM
	LU068bd3Xbdyj2hlaZyKXmEbEXrp8Ipp04pBrGDBVQ/kLmtYdzG6SM7BEFwObfLEa30Fpoqjtn+az
	Tnc5lUT1MKMDKayqZ8XruYY/j7BTTO6o8p/2djSOa19S+PbpaksL46Z7ta34mVUK6plq1nV+WHmfN
	CnoA2HfI6j0QmpKXiXwpvHcWUA1hme8z+PjIEkfBeF0+x8ITaRtN/VO5jxtbhqYzHNUog8WWtmK80
	fVPiOhzqyT3dG+Q80WsL860a2vAZ2ebXIgIb+3x/NE//PkN6mLgEnpc2JPQ43FGyJuOlo45hTjm7c
	WBAuRR3w==;
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbChC-00000000Un9-0riB
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 08:06:40 +0000
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c5273da69b9so77878866b.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 00:06:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803594; x=1797408394; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q/VTBh3wFt2yREcrFuIauHRsmwO/27SnWhlMMd5dIxk=;
        b=DHJMeEWiWzjtai2nexTYJoq3HQhPqeH0Vkc0PAfdCkqZeNbRmouGtcluDm6KQSib4z
         HNH3gEFqxIy2FnwLctt6hFdsIDo+TYADldZCfnOuLUVchwmP7q+/SDodsFv+MSEfbA9V
         8iqLMjXfg+6ekJ6YPyGCmQw2kJSuv2udvMOp2MIxLvVJwfe2gSbNSIlkEePvlQ/+kKin
         7cXXApYDUu1TZLv/ZRHqy2T3p8GokCVFZyfnJMkY4jQYa8BENY+BTu/GcSS/5//+zQ0X
         jjYiUqsrGu2auvzwHPaQgmL9TrrJdHHsxAVX+AT5iwA+hlOc9Kkmm6v64ljf2iUDMLYT
         hk0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803594; x=1797408394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q/VTBh3wFt2yREcrFuIauHRsmwO/27SnWhlMMd5dIxk=;
        b=e1l0gFfW9/ERswEZENR9G8GXcfo3wC/JuV5o4Mn17t6n70QRVEMg4gELJNdtJOoUrQ
         u92I71OKERvsyFuMk61eV/uFIrGZ4hO+xgcxq4exwJf5RXle+pjpInIC3kgOQe+nit3m
         cuERRjqqwbQ7jaXSXldt78afm7GulboFEe03TFW4UJQU6DtB7MBbeZ67pmLJmazqtzca
         RqYU8DU08JUtfm+gRo6wkQkR0867Ftqu8iOb1BJ1RyzZ37Sn2edRhrzOKGpDtL3vIFyw
         Hx63UbgT5rWl5bwIKJ7avssPJU8kgnUHwRlRn5GNv6MmOIEJGBujUtfrVgrtYGyQcbbF
         q2ZA==
X-Gm-Message-State: APuU4Z8WibZTx+4Frnw5XNh7tsIQkVR8OEgnfSMDbwiHJIQR0oQZ3x4H
	f6bIS2DornT98gh+scTRDhMA9pYJnqfnDh7Rjt3W6YpqmVu4mcmEbhyS9peq+E3y
X-Gm-Gg: AZFdTZdZ6vpeko6NlbnzQ6zmRZ7VKBNqPuU7qxdEx2aVSkCdWDIDdRJ4Zm6MZf9iGvL
	rWQf4M+UOnUCr0nH6nc50Hpuy5/V1Uc9Z1XPFIshf0XiJQ7czUCmPPyrmKj0Ds4UmocN49GHH94
	fbOcESg+oiS5rP37H7lhvIORMNnRqVExkq6fTvLFc4gMTh9DjziEuMI8bieSFltjfoaSCFvnkrJ
	7BKbwfedrzm6SSqR51vEroLVDjtAwXpXag9Ejd4KA/iIV1R2c1HzQem1TjUm5bogKbSmIWWDgJX
	iRD0PuVMWxPiaJZO69zxrMdt88eQywO8/OOjHozg94aMj7rz6HQk/+Ci7sUP/ssKW3e0ds/h5jz
	9tRCRy1TKl83WFG//MW++Q4Ok0Q6iCiDLucQER81Qph+IRL5e/zkNQT4pJRqWE2G/vjFw5cjPLF
	1REvkuhCWAs9djP3niN66jSND+PypPB0+FthM79jb/GIPUwfY0k0ELiLY+bEcH4YjUjRbUJxfD7
	B2gJXoYhaSkaHRNjFIoJUl4nraE1MDiv563S//VRbyvxIMl+UHlH3Q48uBKnatqF4hfhYhxnmHd
	4chOkrqehHNos4eAfvrNWteB/dnuQ6k/qmMy/76i6Jt0hSJa
X-Received: by 2002:a17:906:ee8a:b0:c50:95a4:d2d9 with SMTP id a640c23a62f3a-c5596706b9bmr151076666b.49.1796803593982;
        Wed, 09 Dec 2026 00:06:33 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc70e0sm56693766b.22.2026.12.09.00.06.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:06:33 -0800 (PST)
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
Subject: [PATCH v3 2/4] ARM: dts: broadcom: bcm47622: Add TWD and MDIO
Date: Wed,  9 Dec 2026 09:06:27 +0100
Message-ID: <20261209080629.24676-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209080629.24676-1-wafgo01@gmail.com>
References: <20261209080629.24676-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_080638_701137_A77A5849 
X-CRM114-Status: GOOD (  12.68  )
X-Spam-Score: 0.1 (/)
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

Add the timer/watchdog block and the MDIO controller. Reboot is done
by the watchdog.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 485863f9c420..4da8466af3de 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -102,6 +102,14 @@ psci {
 		method = "smc";
 	};
 
+	mdio: mdio@80411300 {
+		compatible = "brcm,unimac-mdio";
+		reg = <0x80411300 0x10>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+		status = "disabled";
+	};
+
 	axi@81000000 {
 		compatible = "simple-bus";
 		#address-cells = <1>;
@@ -126,6 +134,19 @@ bus@ff800000 {
 		#size-cells = <1>;
 		ranges = <0 0xff800000 0x800000>;
 
+		twd: timer-mfd@400 {
+			compatible = "brcm,bcm47622-twd", "simple-mfd", "syscon";
+			reg = <0x400 0x100>;
+			ranges = <0x0 0x400 0x100>;
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			watchdog@80 {
+				compatible = "brcm,bcm6345-wdt";
+				reg = <0x80 0xc>;
+			};
+		};
+
 		hsspi: spi@1000 {
 			#address-cells = <1>;
 			#size-cells = <0>;
-- 
2.56.1


