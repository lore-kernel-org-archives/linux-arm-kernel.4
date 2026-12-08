Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8266F606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 11:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PUDXHar8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+HNsUFy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CkjZPWw+mlvJ5WT58bR2x4qJjNMUv5iOdpEPvHHjDIM=; b=PUDXHar8tlt8TAWp+kSbGMudnC
	O8oTIQsawMOn0fqBQjRjvZQmaxhaZQUVInfMG0Dx5bAEiM/C9bCrdootx3v9KAge4KS66JMmzV2Dm
	veCOeZZPzHB9XqvDVruFv4cT3TA80J8rlSlNDFj/vMrhlyKtICHo8aPF5I4k77UkyIO/8WlfH1N8i
	pJimxstZvmxkGqM0RdqA4JcNo9g3bJrvOd+IRwc4Kw1SamVyCXoSsxbwaRYlofFOgNsvGtaTdyA8m
	gusPipfZqlYDvlnMHwk17goDPkMyEB0GDpP/XCDsbQ5MDFaMGBvDfGOk7/OgcoZEQu5uRDHIt+gFb
	kESyLbZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xat7c-00000008qGN-2AZV;
	Tue, 08 Dec 2026 11:12:36 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xat7a-00000008qFW-2riD
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 11:12:35 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-387609bc451so709366eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 03:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728354; x=1797333154; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CkjZPWw+mlvJ5WT58bR2x4qJjNMUv5iOdpEPvHHjDIM=;
        b=C+HNsUFyzMhIJAR0w6J9Id4WGpK6rPavL7MH9Nspf1YYh3mmM1yS0BfWzoejDZ65EU
         MMjg3BZ+pCwXVGQlCt6K4l14BqxcgRHImiEDidtn5L8LSjCNCkdW/6cY9w25DoPUyChv
         +ydXwdHeFDxwblekzCwOf5jCX1i3CBDJt5efV0SIATXiL81CEerEGo6A9+zO+8/1qDs5
         Qy/5VecnNRe6zFFbUe+W0eQ450KZ2cwnN5XHe+pcnsBnvNZliGLO9vGLrGijo41fcwHM
         ugSSdHM7zPTmuWspzujcHbZopSP8Q2c3sp1Yqsea60WxjyZrD0eVJjmqpXENcvqrcQLE
         tTgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728354; x=1797333154;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CkjZPWw+mlvJ5WT58bR2x4qJjNMUv5iOdpEPvHHjDIM=;
        b=B2l3KJJt7ysxKY5id8UiuXbeLsgJyn/1h5G3UwqbIS+wRp4c5aEh8aXMYu4cnZa672
         MmuW/jLng0pNAlg2azLoVa4usAhmvWshlSXB8sKgRU4BQYNHtPL71QqhMihK6ge4wb44
         SJ+Fey8mwyvoPHw27OHAIjCSa5SZi9H1n2Rq18xbgLPt6yM78lcQU9AHtXpUtDzoUUQ9
         b/KPjp3G9GfjZgvYrl4T4WFMQo8mAnUc8iEu0ntj4fykbVgIoi9F+gIuicjP42MtJvuB
         uviCXNSe9oDKLmecRAaeQIleigUC98DpEwbOMpX3R10OEreZx6zDGLiEhSpPu7/nh/R7
         TUDg==
X-Forwarded-Encrypted: i=1; AL+hErHwaq+BdEwlURMNQJHDICGgqXwRKeEEQqHqgAAysd4AxGkRncqDQFw06MJod3EpPPGj1jx7ds96PWYfqTr/z0xz@lists.infradead.org
X-Gm-Message-State: AB4q+uHFJvGQPnslmH/bMgYbtdMALwve/XLhEB/r3FQFq4ynvEGjCHXO
	n4PbSUrkbYkRvjfopwfNLhUow2jNZ2qWTvplEZBoYAeLSI+ZZV1/977a
X-Gm-Gg: AZFdTZdDk3uZyQNwyIdQ79QIoQqseSKdNM12Rg8Zdja8o/1+5bzaP2orqHZ7oZZ/FXy
	LsTgCvftOqF0AtN6r6NIh5OcqpLkSqp6kFtJzR0gwkpAc6XyKXiMa599ZkbLvaxmMDSnTJe8Q6/
	2LXOtBMuhNZuMOvMIW9OO4VZ4RPEk1xGRwprOf63Ub55uHh+sZVglW+P48vnLkKyN7ULsJyniv6
	u1xeFaMC8A1kpdhZKRY5Yh40elZ0J5ev9jcNUgIT4oBFxj3qmFvu9xCcAugbuNaC9hpHJgVZXdq
	Mr7QjmrU+PhnZ4k0IjhBsyKSMYW9r+/kEaaCZNDcK2LSm0kjYkaE1K0UFxeZV8xB6aIwD7/sRfJ
	O6DddYncl2JKGDU6QT45U0GHLklJnRxfViu8EBwvI+vAkU+ATkJJIxoZtg/PHr440tMz5DZXCaE
	D8RIFTfavyc3KRilHI8GvVN6KnDf85R+G73ltIozPuXeObwxmrVG5tccZiLaszYFcadW4pw4ZEA
	B+fb8oH87McIYBftL45JZoIa6nB5kqGNLSe0pJQvJCPFfYWcQ6dYi3ncj2xeIiE9NCEHXUysvVL
	zIhCkrsLVSiTG1E25Onyn9tiAsiTcsSXwNkBs2KHBqnkxrBVtBj9z1kmkGFBPEkpQJ/MjQqN3Yj
	iEXGKrsTflTYbDNxiydamA7I2b0l15HWrrawnScDFVK08
X-Received: by 2002:a05:7301:7509:b0:386:ebd4:c0e4 with SMTP id 5a478bee46e88-389abfe45cemr2409826eec.16.1796728353579;
        Tue, 08 Dec 2026 03:12:33 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a800:6177:222d:bdaf:9fa3:36fe])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm59450984eec.0.2026.12.08.03.12.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:12:33 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: Frank.Li@nxp.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	bisson.gary@gmail.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH v2] ARM: dts: imx6qdl-sabrelite: Remove undocumented 'gp-gpios'
Date: Tue,  8 Dec 2026 08:12:24 -0300
Message-ID: <20261208111224.7630-1-festevam@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_031234_726410_A7C80ABB 
X-CRM114-Status: GOOD (  10.68  )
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

The 'gp-gpios' property is not document in ovti,ov5642.yaml.

As clarified by Gary Bisson, GPIO1_IO16 is connected via pin 33 of
the J5 connector to pin 1 of the KLT JAL-OV5642 V2.0 camera module,
which is the strobe signal.

Neither the driver nor the firmware supports the strobe signal.

Remove it to avoid the following dt-schema warning:

'gp-gpios' does not match any of the regexes: '^pinctrl-[0-9]+$'

Signed-off-by: Fabio Estevam <festevam@gmail.com>
Acked-by: Gary Bisson <bisson.gary@gmail.com>
---
 arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
index 308db8af7371..a94428e3c25f 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
@@ -366,7 +366,6 @@ ov5642: camera@42 {
 		reg = <0x42>;
 		reset-gpios = <&gpio1 8 GPIO_ACTIVE_LOW>;
 		powerdown-gpios = <&gpio1 6 GPIO_ACTIVE_HIGH>;
-		gp-gpios = <&gpio1 16 GPIO_ACTIVE_HIGH>;
 		status = "disabled";
 
 		port {
-- 
2.43.0


