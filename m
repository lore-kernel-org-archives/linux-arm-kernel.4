Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E402B606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 14:01:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1i+ThR9K;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DLuFV8ZM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3ymGa/DyCEKoDVqCy/6hWoD1fGjq9Jh+fGbsO44YnYM=; b=1i+ThR9KbjMiUY
	aYgmityQnGwSJGWtA7TezDiOkMIJuGRHZ6rxEW6H8lq3jKBh5AIoL0Wg6y4wKvTytB8ch/AKjt2xy
	xMw3oTXMo761OL0CwWxCziB4Ix5A4lxEdlY5eNk+aNzydl53USqo/v6bYfmV07Li/jB8CwRBvx39t
	aTIADPo+ACYNyX8puxK2OZSsUi6bm0pG1VA+++74p8TDpTqz6JBP+0IBpkM2qBBsyz4480xJwTD7d
	DeetIUyq6B1u7I2nl7LVtwfy4IH4peSdO/yo+P3o4kRwSXL7h3SwN00Rlsv/3Xgrn+lPgZ3iz2z/3
	82uGyuvuLRBjzBBo3Wdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYWI-00000002hQZ-26GN;
	Fri, 18 Dec 2026 14:01:14 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYWF-00000002hOR-0pyF
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 14:01:12 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-38a18d15c4cso3040161eec.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 06:01:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602470; x=1798207270; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ymGa/DyCEKoDVqCy/6hWoD1fGjq9Jh+fGbsO44YnYM=;
        b=DLuFV8ZMKf6KouHPQOv+2oH2+vRMKnBrNwnIEAJXOXta27INUeIW4u/7OuexvWGIKa
         N55SkWZzdVP3sUl4ui8OKfS3nIjCgYOCQgcj1W0TI0yVvZy50IDATk3yYr1ACs0BHaaS
         X2YKJt2GcpuKT9TyZ0VnrWmKCLgnPdxX0459WpwHtRjVfTC4D2DlV9MnfzcUOIC/NE7Z
         YAe8rLFWlE82bLDrYOb9ZkoQh6VeJDkctGWVKpH2l/YeZhD/IEnqyAdB3NABmRK9e+r3
         RsdV/jzqq879vCxCuuHAsiiLhNrGhBk/Wx5Te5PPOV2OrbCn2cEUaoBsqJQu+WgAKS3L
         TBUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602470; x=1798207270;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3ymGa/DyCEKoDVqCy/6hWoD1fGjq9Jh+fGbsO44YnYM=;
        b=eXjnUwaitFKvlyN0YtOPRruFnHcvp64CVVX/j0xZXuhOlZf7l/t0y7KQmxB9rRZ0/X
         c6Xqc8ontn7V0DEUmeNZLdTBAirnq1qm8f+dLr1adEr2jzmjNT3cx5aG11xpc5Ij4xCR
         XupMloK72yNxJSgXHPiN4WiWwbM/4GLnFjqaQfuvAWvy8Lbcx9AUWdgBuZivGEeNpkGC
         UZ2onb2UzeKT2tLzOAuj1VJWZi+vNQUurRI7KfsZClsHzuMnd/AO6vBc5FollaW8VTCJ
         si/sGIFV7bz1HLFCxx9/1WLQz2Gr47LWUhLmnqnkvvkZK5nC9FYGnCdp0iTxc+Cx9dt9
         gzYg==
X-Forwarded-Encrypted: i=1; AL+hErFp2xZvCIqNM+EfSIJW/6d+xIFDG1qmVSb0v1cZ3GYWT5lEmnnM9B4qJD4A7e0fxgWCx78zUUFOnBTNLpXgExXz@lists.infradead.org
X-Gm-Message-State: AB4q+uF36YK9iGKIu8BgiuBkggJRJTCxIZmlSdoXGkl9iJbGZPmodYX/
	9hH5t2TwpA62MZhRzFp7u1AnMvLWTc0tkPnDWiAFTUJ6M3UGNtcdabE4
X-Gm-Gg: AZFdTZfmT/qsJO4dq1O5SaJTRvI+RmDqSbjfrfG46O3/PV4IfK4NkppfwUpDN3ZFHsx
	0yh25ZDBKeAo0Aez7ZwfbUzeiaE4mThgZJwUU7F4ifxXIjBxQPUAiVR+vHlMbBQBQOYPTnGxrCi
	o58YbkvxrkkrQcmdboqWh77ZPmWeIEo1RcBLAQB7gpSDU7/rnY36+exPQ7oJ77W9VTpLocvaU0A
	L3nIKZRw/3bAoh3kI8Luh671FgarkRp1G/6CyFfL188EluVf8dHtNpNJoD9wdnAf8NS840ZBf+A
	CJQIxdq06XqEpcArfUNqbhhhm+9nzZk6vq7U78ZqX1VHzZusWubwkecbRKXnTOH3pJRYTANzunq
	qhFQBxeL3ksT/XXKiWxH6iXBp4/d9tFNkRMOxJXJTRSz33r/7LW4u2pC6ZgOqUKDrWZBhdfYxxk
	r/b5yeromB5pDJL2Ko6osMKLOoWeK/Q/LOlYFxI0pqgtOE6NP4I2amFg83azq1xegLYEg1CiInT
	v3rUsetTSKrqkue/Ve1KDv9b87VNoS+CzLRY7hd18Xew4mwrJgoXOCXq11hjcS1TL70AEEuk5LW
	E6G3xk4/ddJbwpsQ/B8924m88fMK11Xz/Kg+X2mZdzYbeL4d0KQDhhabIcZolBkDArWXh5sRPs9
	rukIS31MgKyN8oeFpLroR8NJqZcgAknf0KoMpLN68ELeY
X-Received: by 2002:a05:693c:2d97:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38a84c6396cmr2757040eec.2.1797602470182;
        Fri, 18 Dec 2026 06:01:10 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a801:4013:6475:f87e:217f:a218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm32284403eec.1.2026.12.18.06.01.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:01:08 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: Frank.Li@nxp.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	alexander.stein@ew.tq-group.com,
	maudspierings@gocontroll.com,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH 2/4] arm64: dts: imx8mp-tqma8mpql-mba8mp-ras314-imx219: Complete port definitions
Date: Fri, 18 Dec 2026 11:00:52 -0300
Message-ID: <20261218140054.34765-2-festevam@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218140054.34765-1-festevam@gmail.com>
References: <20261218140054.34765-1-festevam@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_060111_241391_02698E61 
X-CRM114-Status: GOOD (  11.72  )
X-Spam-Score: -0.9 (/)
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

DTC checks the overlay without the base tree and reports missing port
reg properties and unused address and size cells with W=1:

Warning (unit_address_vs_reg): /fragment@3/overlay/ports/port@1: node
has a unit name, but no reg or ranges property
Warning (unit_address_vs_reg): /fragment@3/overlay/ports/port@2: node
has a unit name, but no reg or ranges property

Describe the ISP and CSI-2 port addresses in the overlay. Drop the ISI
port block, whose delete-node directive cannot remove the endpoint from
the base DTB. Keep the ISI disabled.

Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 .../imx8mp-tqma8mpql-mba8mp-ras314-imx219.dtso      | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mp-ras314-imx219.dtso b/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mp-ras314-imx219.dtso
index 7b44ae0f19b2..728fb4c73123 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mp-ras314-imx219.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mp-ras314-imx219.dtso
@@ -65,19 +65,18 @@ sony_imx219: endpoint {
 
 &isi_0 {
 	status = "disabled";
-
-	ports {
-		port@0 {
-			/delete-node/ endpoint;
-		};
-	};
 };
 
 &isp_0 {
 	status = "okay";
 
 	ports {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
 		port@1 {
+			reg = <1>;
+
 			isp0_in: endpoint {
 				bus-type = <MEDIA_BUS_TYPE_PARALLEL>;
 				remote-endpoint = <&mipi_csi_0_out>;
@@ -94,6 +93,8 @@ ports {
 		#size-cells = <0>;
 
 		port@0 {
+			reg = <0>;
+
 			imx8mp_mipi_csi_in: endpoint {
 				remote-endpoint = <&sony_imx219>;
 				clock-lanes = <0>;
-- 
2.43.0


